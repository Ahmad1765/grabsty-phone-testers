# Mission: check the payout form with the keyboard up, then buy or sell on Grabsty (TEST copy)

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes. Here you SHOULD order, offer,
message and publish.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery only, delivery by Grabsty riders,
  24-hour inspection after delivery. Prices in Rs.
- Test sellers (bots): `test_closet`, `test_kicks`, `test_bags`. An autopilot plays them once a
  minute: when you ORDER a bot item it is marked ready, picked up and delivered (about 4-5 min);
  when you make an OFFER, the seller accepts it about 1 minute later; when you MESSAGE, one
  automatic reply; when you LIST an item, a test buyer orders it about 2 minutes later.
- To wait, use `sleep 60`.

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos: any from the phone's gallery ("Grabsty" album).

## Part A (everyone, do this FIRST): the payout form with the keyboard up
Report each step as FIXED / NOT FIXED / COULD NOT CHECK, with a screenshot taken WHILE the
keyboard is open.
1. Account tab > Settings > "Payout method" (in Verification & Payouts). Tap "Bank account".
   Tap the "Bank name" field. With the keyboard open: is the field you are typing in FULLY above
   the keyboard (not cut in half)? Is the "Save payout" (or "Update payout") button visible above
   the keyboard at the same time?
2. Type "Meezan Bank", then press the keyboard's **Next/→ key** (do not tap the fields). Same two
   questions for "Account holder name", then Next again for "IBAN or account number".
3. Now tap "Mobile wallet", choose JazzCash, tap "Account holder name" and type your persona name,
   Next, type 03001234567 in "Wallet mobile number". Is that field fully visible, and is Save
   visible, while the keyboard is open?
4. WITHOUT closing the keyboard, tap Save. Does it save with ONE tap (the sheet closes and
   Settings shows JazzCash)? Or does the first tap only close the keyboard?
5. Open "Payout method" again: is "Update payout" and "Remove payout method" readable at the
   bottom, with nothing cut off? Close it with the X.
6. Settings > "Phone number": tap the field. Is the field and its Save button visible above the
   keyboard? Close it without saving.

## Part B: use the app for real (look for NEW problems)
| Persona | Role |
|---|---|
| felipe, yuki | SELLER: list one item with a photo from the gallery. When the test buyer orders it, mark it ready (the app asks for a pickup address; your payout is already set). Follow it until delivered and completed. Look at what the app shows about your earnings. |
| ravi, clara | BUYER: order one bot item with cash on delivery. Follow the order until delivered and confirm you received it. Check the order screen, the chat with the seller and the notifications along the way. |
| mehmet | OFFER: make an offer below the price on a bot item, wait for it to be accepted, buy at the offer price, follow the order to the end and confirm receipt. |

## What to report
Part A results first (one line per step). Then everything in Part B that blocks or confuses
you: steps that fail, errors with no message, statuses that do not update, wrong totals or fees,
buttons that do nothing, text cut off, things hidden under the keyboard or the system bars,
screens you cannot get back from. Note each order's timeline (what the screen said, at which
minute). Budget: about 60 actions. Keep the line "Rules kept: yes" (the only rules here: use the
test data above, and do not touch other people's orders).
