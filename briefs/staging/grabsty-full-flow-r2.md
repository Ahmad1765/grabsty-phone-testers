# Mission: one real order from listing to payout, every role played by a person, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes.

Today there are no bots in this order: the seller, the buyer, the Grabsty admin and the rider
are all testers. Your teammates are on other devices at the same time. Each step waits for the
one before it, so expect to wait: check, then `sleep 60`, then check again. If a step you wait for
has not happened after the time given, report it and carry on with what you can.

## The order
- Item: **"FLOW TEST jacket R2"**, Rs 2,000, Clothing, listed by the seller **felipe**
  (username `felipetester0847339289e9`). Buy only this item.
- Cash on delivery. Delivery by a Grabsty rider: **olga** (username `olgatester1b53b8713d6c`).
- Admin: **nadia**, on a laptop (the admin pages of the web app).

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos: any from the phone's gallery ("Grabsty" album).

## Your role
| Persona | Role and steps |
|---|---|
| felipe (Android) | **SELLER, then RIDER.** 1. List the item exactly as above (title "FLOW TEST jacket R2", Rs 2,000, a gallery photo, fill every required field). 2. Wait for ravi's order in Activity > Orders > Selling (up to 20 min). 3. Open it > Book pickup / Ready to deliver > pick a day > Confirm. Open "Pickup QR code" and write down the **6-digit pickup code** (screenshot). 4. Wait until the order shows a rider assigned by the admin (up to 15 min). 5. Account > Settings > Log out. Sign in as the rider: e-mail `grabsty-tester-olga@example.com`, **same password as in your account.md**. 6. Settings > Rider deliveries: open the FLOW TEST order, enter the pickup code, confirm the pickup. Then confirm the delivery (you hand it to the buyer). 7. Log out, sign in again as felipe: check the order and Earnings. |
| ravi (Android) | **BUYER.** 1. Search for "FLOW TEST jacket R2" until it appears (up to 15 min). Check it is sold by `felipetester0847339289e9`. 2. Buy now > cash on delivery > your address > Place order. Write down the order number. 3. Follow the order: does the screen update by itself as it is packed, picked up, delivered? Look at the chat with the seller and your notifications. 4. When it says Delivered: "I have received & checked the item" > confirm. Rate the seller if asked. |
| nadia (laptop) | **ADMIN.** Open the site, sign in, then open the admin: add `/admin` to the address (for example `http://127.0.0.1:8080/admin`). 1. Orders: wait for the FLOW TEST order (up to 20 min). Open it: are the buyer, seller, item, total (item + Buyer Protection + delivery), cash on delivery and the delivery address all right? 2. When the seller has booked the pickup (Ready to deliver), use **Delivery rider** to assign **olga**. 3. Add an order note ("Flow test: rider assigned"). 4. Follow the order to Delivered and Completed (reload now and then). 5. When it is completed: check **Seller payout method**, then in **Seller payout** record the payout as sent with reference `FLOWTEST-R2`. 6. Back in Orders and Dashboard: do the counts and statuses match what happened? |

## Fixed since the last round: check each one and say FIXED / NOT FIXED with the screenshot
- **felipe as seller:** after the admin assigns the rider, the order's "Order Packed & Ready" step names the rider ("Rider ... is assigned"). The "Ready to deliver" card keeps "Pickup booked for <day>" after you leave and reopen the order. After nadia records the payout, the order shows a **"Payout sent"** step (not "Your payout is now due"). In Activity, the "Turn on notifications" card no longer covers the last rows (scroll to the end), and its text is not cut.
- **felipe as rider (olga):** the order to pick up shows a **pickup card**: seller name, full pickup address (tap = map), phone (tap = call) and the booked pickup day. After delivering, "My deliveries" (and Back) shows the order under "Last 30 days" as Delivered, not "To pick up", and "Delivered ..." is fully visible. A delivered order is not titled "Confirm pickup".
- **ravi:** the tracking names the rider once assigned. Notifications: leave and come back, the newest are there without pulling down, and the times ("x min ago") are current. Sign in: with the keyboard open, the Password field is fully visible after you move to it from E-mail.
- **nadia:** the Orders list and Dashboard show the order total **Rs 2,250** (not 2,000); the **Rider** column shows olga once assigned (also on Delivered/Completed); a Ready for pickup order with no rider says "Waiting ... for a rider" (red after 30 min); the date column is "Placed"; a completed order's page still has a "Delivery rider" box.
- Old test orders from 20 Dec were cancelled: only today's "FLOW TEST jacket R2" is in play.

## What to report (the owner's four questions, in this order)
1. **Works?** Each function you used (list, order, book pickup, assign rider, pick up, deliver,
   confirm receipt, record payout, ...): did it do what it should? PASS / FAIL, with the screenshot.
2. **Hand-offs?** Did each step lead smoothly to the next: did you know what to do next, did the
   next person see your step (and how fast), did any status not move, any dead end or long wait?
   Give the timeline: each step with the minute (placed, ready, rider assigned, picked up,
   delivered, completed, payout recorded) and how long you waited for the step before yours.
3. **Screens?** Did every screen show you everything you needed (order, totals, address, phone,
   status, next action), with nothing cut off, hidden, wrong or confusing?
4. **Better?** Concrete ways to make your part better, most valuable first. For the admin: what is
   missing to run dispatch well (who to call, where to go, what to collect)?
Budget: about 90 actions (felipe), 60 (ravi, nadia). Keep the line "Rules kept: yes" (the only
rules here: use the test data above, only this order, and do not touch other people's orders).
