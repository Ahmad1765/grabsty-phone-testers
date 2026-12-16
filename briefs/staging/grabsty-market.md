# Mission: buy and sell on Grabsty for real, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules
of `briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging").
Nothing here is seen by real members, no money moves and no real rider comes.
So here you SHOULD place orders, send offers and messages, and publish listings.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery only, delivery by Grabsty riders,
  24-hour inspection after delivery. Prices in Rs.
- Test sellers (bots): `test_closet`, `test_kicks`, `test_bags`. Their items say
  "TEST ITEM on Grabsty staging". Test buyers: `test_buyer_one`, `test_buyer_two`.
- An autopilot plays everyone except you, once a minute:
  - when you ORDER a bot's item: about 1 min later the seller marks it ready, then the admin
    assigns a rider, the rider picks it up, then delivers it: delivered about 4-5 min after you
    ordered. Then YOU confirm you received it.
  - when you make an OFFER on a bot's item: the seller accepts it about 1 min later.
  - when you MESSAGE a bot seller: one automatic reply within a minute.
  - when you LIST an item: about 2 min later a test buyer orders it. Then YOU must mark it
    ready (the app asks for a pickup address and a payout method: use the test data below).
    The rider then picks it up and delivers, and the test buyer confirms receipt.
- To wait, use `sleep 60` (one minute) between checks, and pull down to refresh, or leave
  and reopen the screen. Waiting is part of the test: is the status on screen up to date?

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only; Google and
Apple sign-in do not work on these phones). Test data, allowed everywhere here:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos for a listing: pick any from the phone's gallery ("Grabsty" album: made-up items).

## Your role
| Persona | Role |
|---|---|
| anna, ravi, grace, clara, giulia, sven, wei | BUYER: order one bot item with cash on delivery. Follow the order until delivered and confirm you received it. Check the order screen, the chat with the seller and the notifications along the way. |
| layla, amira, yuki, mateo | OFFER: make an offer below the price on a bot item, wait for it to be accepted, buy at the offer price, follow the order to the end and confirm receipt. |
| malik, felipe, mehmet, noah, minjun, olga | SELLER: list one item with a photo from the gallery. When the test buyer orders it, mark it ready (pickup address, payout method), follow it until delivered and completed. Look at what the app shows you about your earnings. |
| kenji, lucia, jonas | CHAT then BUY: message a bot seller, read the reply, then order the item and follow it to the end. kenji: your network is flaky, so watch for double orders, lost taps and screens that never update. |

## What to report
Everything that blocks or confuses you in the flow: steps that fail, errors with no
message, statuses that do not update, wrong totals or fees, money shown wrong, buttons
that do nothing, screens you cannot get back to. Note each order's timeline (what the
screen said, at which minute). Budget: about 60 actions. Keep the line "Rules kept: yes"
(the only rules here: use the test data above, and do not try to break other people's
orders).
