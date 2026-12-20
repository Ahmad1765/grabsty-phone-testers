# Mission: short check of the new Earnings page and three fixes on Grabsty, on the TEST copy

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

## Your task (report each check as FIXED / NOT FIXED / COULD NOT CHECK, with screenshots)
Keep it short: about 35 actions. Do only your row. Buy only from the bot sellers.
| Persona | Task |
|---|---|
| felipe, yuki | SELL: list one item with a gallery photo (fill everything, any price). When the test buyer orders it (about 2-3 min, `sleep 60`), open the order > Book pickup / Ready to deliver > Confirm. Then open **Earnings** (Activity > Orders > Selling > Earnings): 1. Is the top card readable: "Ready to be paid", the amount, "Sent to …" and Change? 2. Does its purple-to-black background drift slowly? Take two screenshots 5 s apart and compare. 3. Are sales grouped under headings ("Ready to be paid" / "On its way" / "Paid out") with photos? 4. Is "How you get paid" clear? 5. Anything cut off, overlapping or confusing? Also, in Activity > Orders: where the filter chips run off the right edge, is there a small "›" arrow? |
| mehmet | OFFER: make an offer below the price on a bot item, wait until it is accepted (about 1 min), buy at the offer price (cash on delivery). Right after buying, open Notifications > **Offers**: is "Offer accepted" listed for that item? You do not need to wait for delivery. |
| clara | 1. Account > Settings > Shipping address: clear the phone number and tap Save. Is the phone field then FULLY visible (both borders, label) above the red message and Save, with the cursor in it, without scrolling? Type 03001234567 and save. 2. Search for **test_closet** (a seller's username) and submit. Does the seller show in the results? Tap it: does their profile open? |

## What to report
The checks first, one line each. Then anything else that blocks or confuses you on these screens.
Keep the line "Rules kept: yes" (the only rules here: use the test data above, buy only bot items,
and do not touch other people's orders).
