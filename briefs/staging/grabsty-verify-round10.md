# Mission: short check of three small fixes, then buy and sell on Grabsty, on the TEST copy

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
| clara | 1. Account > Settings: the "Phone number" row. Your delivery address has 03001234567. Does the row show that number (marked as from your address) instead of "Add"? Tap it: is the number filled in? Close without saving. 2. Search for **test_closet** and submit: the seller shows; is there any "0 results" or "No listings found" text next to it? 3. BUY one bot item (cash on delivery), follow it to Delivered and confirm receipt. |
| ravi | BUY one bot item (cash on delivery), follow it to Delivered and confirm receipt. On Home, tap "For you" and "Trending": easy to hit? |
| felipe | SELL one item (gallery photo, any price). When the test buyer orders it, Book pickup > Confirm, follow it to Completed, then open Earnings. Anything wrong or cut off? |

## What to report
The checks first, one line each. Then anything else that blocks or confuses you.
Keep the line "Rules kept: yes" (the only rules here: use the test data above, buy only bot items,
and do not touch other people's orders).
