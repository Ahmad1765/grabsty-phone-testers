# Mission: one real order from listing to payout, every role played by a person, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes.

Today there are no bots in this order: the seller, the buyer, the Grabsty admin and the rider
are all testers. Your teammates are on other devices at the same time. Each step waits for the
one before it, so expect to wait: check, then `sleep 60`, then check again. If a step you wait for
has not happened after the time given, report it and carry on with what you can.

## The order
- Item: **"FLOW TEST jacket R4"**, Rs 2,000, Clothing, listed by the seller **felipe**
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
| felipe (Android) | **SELLER, then RIDER.** 1. List the item exactly as above (title "FLOW TEST jacket R4", Rs 2,000, a gallery photo, fill every required field). 2. Wait for ravi's order in Activity > Orders > Selling (up to 20 min). 3. Open it > Book pickup / Ready to deliver > pick a day > Confirm. Open "Pickup QR code" and write down the **6-digit pickup code** (screenshot). 4. Wait until the order shows a rider assigned by the admin (up to 15 min). 5. Account > Settings > Log out. Sign in as the rider: e-mail `grabsty-tester-olga@example.com`, **same password as in your account.md**. 6. Settings > Rider deliveries: open the FLOW TEST order, enter the pickup code, confirm the pickup. Then confirm the delivery (you hand it to the buyer). 7. Log out, sign in again as felipe: check the order and Earnings. |
| ravi (Android) | **BUYER.** 1. Search for "FLOW TEST jacket R4" until it appears (up to 15 min). Check it is sold by `felipetester0847339289e9`. 2. Buy now > cash on delivery > your address > Place order. Write down the order number. 3. Follow the order: does the screen update by itself as it is packed, picked up, delivered? Look at the chat with the seller and your notifications. 4. When it says Delivered: "I have received & checked the item" > confirm. Then rate the seller (5 stars) on the completed order. |
| nadia (laptop) | **ADMIN.** Open the site, sign in, then open the admin: add `/admin` to the address (for example `http://127.0.0.1:8080/admin`). 1. Orders: wait for the FLOW TEST order (up to 20 min). Open it: are the buyer, seller, item, total (item + Buyer Protection + delivery), cash on delivery and the delivery address all right? 2. When the seller has booked the pickup (Ready to deliver), use **Delivery rider** to assign **olga**. 3. Add an order note ("Flow test: rider assigned"). 4. Follow the order to Delivered and Completed (reload now and then). 5. When it is completed: check **Seller payout method**, then in **Seller payout** record the payout as sent with reference `FLOWTEST-R4`. 6. Back in Orders and Dashboard: do the counts and statuses match what happened? |

## New since the last round: check each one and say WORKS / DOES NOT WORK with the screenshot
(This TEST copy sends no push notifications to phones, so judge the in-app screens only.)
- **Rider on the order (felipe as seller, ravi):** once nadia assigns olga, the order's "Delivery Details" card has a **Rider** row with the rider's name and, if the rider has a phone number, "Call <number>". Tap it and check the phone dialer opens with that number (do NOT place the call). The row is gone after the order is completed.
- **Rating (ravi):** after you confirm "I have received & checked the item", the completed order shows **"How was @felipe...?"** with 5 stars. Tap 5 stars: it must change to "You rated ...". Leave and reopen the order: it still says "You rated". Tapping again changes nothing.
- **Rating on the profile (ravi):** after rating, open felipe's profile (tap the seller on the item page or in the order): it shows the rating (for example "5.0★ / 1 rating") next to Following / Followers / Likes.
- **Chat list (ravi):** Activity > Messages: the automatic order messages (for example "Buyer confirmed delivery ...") no longer start with "You:".
- **Admin note (nadia):** after you assign olga, the order's notes show "Rider ... assigned" by itself (you no longer need to type it; still add your own note as before).
- Also recheck, if you pass them: pickup day with time window, the rider code sent on the 6th digit, the Buy bar gap.
- **nadia:** browser confirmation pop-ups are now accepted for you automatically (the tool notes what they asked). So record the payout as before, and do NOT press "Mark out for delivery" in the Orders list this time (it would be accepted and skip the rider's pickup).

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
