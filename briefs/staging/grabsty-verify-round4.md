# Mission: check the fixes from your last round on Grabsty, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules of
`briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging"). Nothing here
is seen by real members, no money moves and no real rider comes. Here you SHOULD order, offer,
message and publish.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery only, delivery by Grabsty riders. Prices in Rs.
- Test sellers (bots): `test_closet`, `test_kicks`, `test_bags`. An autopilot plays them once a
  minute: when you ORDER a bot item it is marked ready, picked up and delivered (about 4-5 min);
  when you make an OFFER, the seller accepts it about 1 minute later; when you LIST an item, a
  test buyer orders it about 2 minutes later.
- To wait, use `sleep 60`. Do NOT leave the screen you are checking unless the check says so.

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos: any from the phone's gallery ("Grabsty" album).

## Checks by persona (report each as FIXED / NOT FIXED / COULD NOT CHECK, with screenshots)
| Persona | Checks |
|---|---|
| felipe, ravi, mehmet | **Payout form (Android keyboard).** Settings > Payout method > Bank account. Tap "Bank name", then use ONLY the keyboard's on-screen **Next/→ key** to reach "Account holder name" and "IBAN or account number". For EACH field, screenshot while typing: is the WHOLE field box (top and bottom border) visible above the Save button, or is it cut? Then Mobile wallet > "Wallet mobile number": same question. Save with the keyboard open (one tap?). Close, reopen Payout method WITHOUT the keyboard: can you see the "Wallet mobile number" field with your number, without scrolling? Is there a thin line above the Save button? |
| mehmet | After Part 1: order any bot item (cash on delivery), follow it to Delivered. On the order screen after delivery, does the total line say "Total paid" (not "Pay the rider in cash")? Are the item photos now shown on checkout and in the order (not grey boxes)? |
| clara | **Place order (iPhone SE).** Open a bot item > Buy now. If asked, add the delivery address: tap "Add delivery address" with the phone EMPTY: a red message appears; then type the phone number: does the red message go away? Save. Then Place order (answer "Skip" to "Pin your exact location?"). Is the order placed (an order screen opens)? If NOT: what message is shown (screenshot)? If placed, follow it to Delivered and confirm receipt. |
| yuki | **Ready to deliver (iPhone 16).** List an item with a gallery photo. When the test buyer orders it, open the order > "Book pickup". When the sheet opens, WITHOUT scrolling: is "Confirm ready to deliver" visible, and the note "This books the courier and can't be undone…" fully readable above it? Confirm. Then STAY on the order screen without touching it for 6 minutes (`sleep 60` six times), screenshot after each minute: does the status change by itself (Awaiting Pickup → Picked / In Transit → Delivered)? Write the minute each change appeared. |

## What to report
The checks above first. Then anything else that blocks or confuses you on these screens. Budget:
about 50 actions. Keep the line "Rules kept: yes" (the only rules here: use the test data above,
and do not touch other people's orders).
