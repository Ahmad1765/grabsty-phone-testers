-- Grabsty STAGING autopilot (project ioppqoqdqoomuiaguvtu ONLY, never production).
-- Plays the other side of each sale so the phone testers can buy and sell end to end:
--   bot sellers   book pickup ("Ready to deliver") on orders for their items, accept offers,
--                 answer chat messages once;
--   bot admin     assigns the bot rider to every order that is ready for pickup;
--   bot rider     picks up with the seller's pickup code, then delivers;
--   bot buyers    order the testers' own listings, and confirm receipt when delivered
--                 (advance_order_fulfillment 'completed', like the app's button).
-- Every step calls the app's real database functions as that user (JWT claims set per
-- step, role "authenticated"), so the same rules apply as on a phone. Each step waits
-- about a minute after the previous one, so testers can watch the order move.
-- Runs every minute from pg_cron. Every attempt is logged in staging_bot.log.
-- Accounts in staging_bot.hands_off are left alone (full-flow rounds: people play the admin and
-- the rider too): the bot admin never dispatches their orders and bot buyers never buy their items.

do $guard$ begin
  if current_database() <> 'postgres' or not exists (select 1 from auth.users where email = 'grabsty-bot-admin@example.com') then
    raise exception 'staging autopilot: bot accounts missing, refusing to install (is this the staging project?)';
  end if;
end $guard$;

create schema if not exists staging_bot;

create table if not exists staging_bot.hands_off (
  user_id uuid primary key,
  note text,
  added_at timestamptz not null default now()
);

create table if not exists staging_bot.log (
  id bigserial primary key,
  at timestamptz not null default now(),
  step text not null,
  ref uuid,
  ok boolean not null,
  detail text
);

create or replace function staging_bot.uid(p_email text) returns uuid
language sql stable as $$ select id from auth.users where email = p_email $$;

create or replace function staging_bot.act_as(p_uid uuid) returns void
language plpgsql as $$
begin
  perform set_config('request.jwt.claim.sub', p_uid::text, true);
  perform set_config('request.jwt.claims',
    json_build_object('sub', p_uid::text, 'role', 'authenticated', 'aud', 'authenticated')::text, true);
end $$;

create or replace function staging_bot.note(p_step text, p_ref uuid, p_ok boolean, p_detail text default null)
returns void language sql as $$
  insert into staging_bot.log(step, ref, ok, detail) values (p_step, p_ref, p_ok, left(p_detail, 500))
$$;

-- When did the autopilot last succeed at this step for this order/listing?
create or replace function staging_bot.last_ok(p_step text, p_ref uuid) returns timestamptz
language sql stable as $$
  select max(at) from staging_bot.log where step = p_step and ref = p_ref and ok
$$;

create or replace function staging_bot.tick() returns void
language plpgsql as $$
declare
  v_admin uuid := staging_bot.uid('grabsty-bot-admin@example.com');
  v_rider uuid := staging_bot.uid('grabsty-bot-rider@example.com');
  v_sellers uuid[] := array[staging_bot.uid('grabsty-bot-seller1@example.com'),
                            staging_bot.uid('grabsty-bot-seller2@example.com'),
                            staging_bot.uid('grabsty-bot-seller3@example.com')];
  v_buyers uuid[] := array[staging_bot.uid('grabsty-bot-buyer1@example.com'),
                           staging_bot.uid('grabsty-bot-buyer2@example.com')];
  v_bots uuid[];
  r record;
  v_res jsonb;
  v_buyer uuid;
  v_wait interval := interval '50 seconds';
begin
  v_bots := v_sellers || v_buyers || array[v_rider, v_admin];

  -- 1. Bot sellers: "Ready to deliver" on new orders for their items.
  for r in select o.* from public.orders o
           where o.seller_id = any(v_sellers) and o.fulfillment_status = 'pending'
             and o.status <> 'canceled' and o.created_at < now() - v_wait
           order by o.created_at limit 10 loop
    begin
      perform staging_bot.act_as(r.seller_id);
      perform public.advance_order_fulfillment(r.id, 'packing', null, null, null, null,
        jsonb_build_object('line1', 'Test shop, Main Boulevard, Gulberg III', 'city', 'Lahore',
                           'phone', '03001112233', 'country', 'Pakistan',
                           'coordinates', jsonb_build_object('lat', 31.5204, 'lng', 74.3587)));
      perform staging_bot.note('seller_ready', r.id, true);
    exception when others then perform staging_bot.note('seller_ready', r.id, false, sqlerrm);
    end;
  end loop;

  -- 2. Bot admin: assign the bot rider to every order ready for pickup (testers' too).
  for r in select o.* from public.orders o
           where o.fulfillment_status in ('packing', 'picked') and o.rider_id is null
             and o.status <> 'canceled' and o.packed_at < now() - v_wait
             and not exists (select 1 from staging_bot.hands_off h where h.user_id in (o.seller_id, o.buyer_id))
           order by o.packed_at limit 10 loop
    begin
      perform staging_bot.act_as(v_admin);
      perform public.admin_assign_rider(r.id, v_rider);
      perform staging_bot.note('assign_rider', r.id, true);
    exception when others then perform staging_bot.note('assign_rider', r.id, false, sqlerrm);
    end;
  end loop;

  -- 3. Bot rider: pick up with the seller's code (read here; on a phone the seller shows it).
  for r in select o.id, p.pickup_code from public.orders o
           join public.order_seller_pickups p on p.order_id = o.id
           where o.rider_id = v_rider and o.fulfillment_status in ('packing', 'picked')
             and o.status <> 'canceled' and p.pickup_verified_at is null and p.pickup_code is not null
             and coalesce(staging_bot.last_ok('assign_rider', o.id), o.packed_at) < now() - v_wait
           limit 10 loop
    begin
      perform staging_bot.act_as(v_rider);
      v_res := public.courier_confirm_pickup(r.id, r.pickup_code);
      perform staging_bot.note('rider_pickup', r.id, coalesce((v_res->>'ok')::boolean, false), v_res::text);
    exception when others then perform staging_bot.note('rider_pickup', r.id, false, sqlerrm);
    end;
  end loop;

  -- 4. Bot rider: deliver.
  for r in select o.id from public.orders o
           where o.rider_id = v_rider and o.fulfillment_status = 'shifting'
             and o.status <> 'canceled' and o.shifted_at < now() - v_wait
           limit 10 loop
    begin
      perform staging_bot.act_as(v_rider);
      v_res := to_jsonb(public.courier_confirm_delivery(r.id));
      perform staging_bot.note('rider_deliver', r.id, true, v_res::text);
    exception when others then perform staging_bot.note('rider_deliver', r.id, false, sqlerrm);
    end;
  end loop;

  -- 5. Bot buyers: confirm receipt of delivered orders.
  for r in select o.* from public.orders o
           where o.buyer_id = any(v_buyers) and o.fulfillment_status = 'delivered'
             and o.status <> 'canceled' and o.delivered_at < now() - v_wait
           limit 10 loop
    begin
      perform staging_bot.act_as(r.buyer_id);
      -- the app's "I have received & checked the item" (confirm_order_received refuses COD)
      perform public.advance_order_fulfillment(r.id, 'completed');
      perform staging_bot.note('buyer_confirm', r.id, true);
    exception when others then perform staging_bot.note('buyer_confirm', r.id, false, sqlerrm);
    end;
  end loop;

  -- 6. Bot buyers: order each tester listing once, a minute or two after it goes up.
  for r in select l.id, l.seller_id from public.listings l
           where not (l.seller_id = any(v_bots)) and coalesce(l.is_sold, false) = false
             and not exists (select 1 from staging_bot.hands_off h where h.user_id = l.seller_id)
             and l.deleted_at is null and l.created_at < now() - interval '90 seconds'
             and not exists (select 1 from public.orders o where o.listing_id = l.id)
             and staging_bot.last_ok('bot_buy', l.id) is null
             and coalesce((select max(at) from staging_bot.log where step = 'bot_buy' and ref = l.id), '-infinity') < now() - interval '10 minutes'
           order by l.created_at limit 3 loop
    -- the bot buyer with the fewest open COD orders (the app allows 3 at a time)
    select b into v_buyer from unnest(v_buyers) b
      order by (select count(*) from public.orders o where o.buyer_id = b
                and o.fulfillment_status not in ('completed', 'canceled')) limit 1;
    begin
      perform staging_bot.act_as(v_buyer);
      perform public.process_checkout(r.id, v_buyer, 'cod',
        jsonb_build_object('recipient_name', 'Test Buyer (bot)', 'line1', 'House 7, Street 2, DHA Phase 5',
                           'city', 'Lahore', 'state', 'Punjab', 'country', 'Pakistan', 'phone', '03004445566'),
        null, 'Test order by the staging autopilot', 'managed', null, null);
      perform staging_bot.note('bot_buy', r.id, true);
    exception when others then perform staging_bot.note('bot_buy', r.id, false, sqlerrm);
    end;
  end loop;

  -- 7. Bot sellers: accept offers a minute after they arrive.
  for r in select m.id, c.seller_id from public.messages m
           join public.conversations c on c.id = m.conversation_id
           where m.kind = 'offer' and coalesce(m.offer_status, 'pending') in ('pending', 'proposed')
             and c.seller_id = any(v_sellers) and m.sender_id <> c.seller_id
             and m.created_at < now() - v_wait
           limit 10 loop
    begin
      perform staging_bot.act_as(r.seller_id);
      perform public.accept_chat_offer(r.id);
      perform staging_bot.note('accept_offer', r.id, true);
    exception when others then perform staging_bot.note('accept_offer', r.id, false, sqlerrm);
    end;
  end loop;

  -- 8. Bot sellers: answer a buyer's chat message once (no reply to their own or to bots).
  for r in select distinct on (c.id) c.id as conv, c.seller_id, m.sender_id, m.created_at
           from public.conversations c join public.messages m on m.conversation_id = c.id
           where c.seller_id = any(v_sellers)
           order by c.id, m.created_at desc loop
    if r.sender_id <> r.seller_id and r.created_at < now() - interval '20 seconds'
       and staging_bot.last_ok('seller_reply', r.conv) is null then
      begin
        insert into public.messages (conversation_id, sender_id, content, kind)
        values (r.conv, r.seller_id,
                'Hi! I''m a test seller on Grabsty staging (automatic reply). Yes, it''s available. You can order it or make an offer.',
                'text');
        perform staging_bot.note('seller_reply', r.conv, true);
      exception when others then perform staging_bot.note('seller_reply', r.conv, false, sqlerrm);
      end;
    end if;
  end loop;
end $$;

-- Every minute. Scheduling by name updates the job in place when it already exists.
-- On this project pg_cron only notices a NEW job after a database restart
-- (Management API: POST /v1/projects/<ref>/restart); updating the functions above needs none.
select cron.schedule('staging-autopilot', '* * * * *', $$select staging_bot.tick()$$);
