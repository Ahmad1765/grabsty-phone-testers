# Mission: check this week's fixes on Grabsty, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes. Here you SHOULD order, offer,
message and publish.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery, delivery by Grabsty riders. Prices in Rs.
- Test sellers (bots): `test_closet`, `test_kicks`, `test_bags`. An autopilot plays them once a
  minute: when you ORDER a bot item it is marked ready, picked up and delivered (about 4-5 min);
  when you make an OFFER, the seller accepts it about 1 minute later; when you MESSAGE, one
  automatic reply; when you LIST an item, a test buyer orders it about 2 minutes later.
- To wait, use `sleep 60`. Do NOT leave the screen you are checking unless the check says so.

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos: any from the phone's gallery ("Grabsty" album).

## Checks by persona (report each as FIXED / NOT FIXED / COULD NOT CHECK, with screenshots)
| Persona | Checks |
|---|---|
| felipe | 1. Sell an item. When the "Pickup address" form opens, tap the first field and use the keyboard's **Next/→ key** to move field to field (do not tap the fields). Does Next go name → street → line 2 → city → province → postal code → country → phone? How many fields can you see with the keyboard up? Does anything jump under your finger? 2. When the test buyer orders, open the order, add the payout method (same Next check). 3. On the order screen, scroll to the very bottom: is the last card ("Items to pack" / "Order details") fully readable ABOVE the Back/Home/Recents buttons? |
| kenji | 1. Open a bot item, tap "Message seller", tap the message field. With the keyboard open, can you see the message field and the Send button above the keyboard while you type? Send one message. 2. On the item page: does it show a "+Rs … delivery" line, and does "Buy now for Rs …" equal the checkout Total? |
| layla | 1. Make an offer below the price on a bot item and STAY in the chat (do not leave or reopen it). Within about 2 minutes the seller accepts. Does the chat show it by itself ("It's a deal" / accepted, with Buy now)? Note the minute it appeared. 2. Buy at the offer price and follow the order: after delivery, is "I have received & checked the item" near the top of the order screen, with its whole label visible? |
| lucia | 1. On Activity > Orders, turn the tablet: `adb shell settings put system accelerometer_rotation 0` then `adb shell settings put system user_rotation 0` (wide) / `... user_rotation 1` (tall), several times, screenshot after each (wait 2 s). Does Orders fill the screen, starting at the left edge, every time? 2. Open an item while wide: are the heart and save buttons ON the photo (not in the white space beside it)? |

## What to report
The checks above first. Then anything else that blocks or confuses you on these screens. Budget:
about 50 actions. Keep the line "Rules kept: yes" (the only rules here: use the test data above,
and do not touch other people's orders).
