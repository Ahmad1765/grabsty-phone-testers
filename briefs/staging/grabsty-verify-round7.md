# Mission: check the round-6 fixes, then buy and sell on Grabsty, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes. Here you SHOULD order, offer,
message and publish.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery only, delivery by Grabsty riders,
  24-hour inspection after delivery. Prices in Rs.
- Test sellers (bots): `test_closet`, `test_kicks`, `test_bags`. Their items say "TEST ITEM on
  Grabsty staging". **Buy only from these three**: other testers' items have nobody to ship them.
- An autopilot plays the bots once a minute: when you ORDER a bot item it is marked ready, picked
  up and delivered (about 4-5 min); when you make an OFFER, the seller accepts about 1 minute
  later; when you MESSAGE, one automatic reply; when you LIST an item, a test buyer orders it
  about 2 minutes later.
- To wait, use `sleep 60`, and stay on the screen you are watching.

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos: any from the phone's gallery ("Grabsty" album).

## Part A: fix checks (report each as FIXED / NOT FIXED / COULD NOT CHECK, with screenshots)
| Persona | Checks |
|---|---|
| felipe, yuki | Sell an item: add a photo and a title, SKIP Category, tap the grey "Upload item". Is the WHOLE message readable in the dialog (no "…" at the end)? Then open **Price**, tap a preset (e.g. Rs 1,000) and press the **back arrow** (NOT "Set Price"). Back on the form, does the Price row show the price you picked? Do the presets read "Rs 1,000" (comma), like prices elsewhere? Then finish the listing and upload. |
| clara | Account > Settings > Shipping address (or Edit at checkout): clear the phone number and tap Save / Add. Is the phone field then FULLY visible (top and bottom border, its label) above the red message and the Save button, with the cursor in it, without you scrolling? Type the number and save. |
| ravi | Edit your delivery address (Settings > Shipping address, or Edit at checkout). Type the street exactly as "House 12, Street 4, Gulberg III" and the city "Lahore". Does the app keep "Gulberg" as typed (no autocorrect to another word)? Save and check what checkout shows. |

## Part B: buy and sell for real (look for NEW problems)
| Persona | Role |
|---|---|
| ravi, clara | BUYER: order one bot item with cash on delivery. Follow the order until delivered and confirm you received it. Check the order screen, the chat with the seller and the notifications along the way. |
| mehmet | OFFER: make an offer below the price on a bot item, wait for it to be accepted, buy at the offer price, follow the order to the end and confirm receipt. |
| felipe, yuki | SELLER: (your listing from Part A) when the test buyer orders it, tap Book pickup / Ready to deliver, follow it until delivered and completed, then open Earnings. |

## What to report
Part A first (one line per check). Then everything in Part B that blocks or confuses you: steps
that fail, errors with no message, statuses that do not update, wrong totals or fees, buttons that
do nothing, text cut off, things hidden under the keyboard or the system bars. Note each order's
timeline (what the screen said, at which minute). Budget: about 60 actions. Keep the line
"Rules kept: yes" (the only rules here: use the test data above, buy only bot items, and do not
touch other people's orders).
