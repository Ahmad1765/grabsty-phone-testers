# Mission: check two seller fixes on Grabsty, on the TEST copy

First read `AGENT_BRIEF.md` (tools, screenshots, report format). Do NOT follow the rules
of `briefs/grabsty.md`: this app talks to a separate TEST backend ("grabsty-staging").
Nothing here is seen by real members, no money moves and no real rider comes.
So here you SHOULD publish a listing and book the pickup.

## The test marketplace
- Grabsty: pre-loved fashion in Lahore. Cash on delivery only, delivery by Grabsty riders.
- An autopilot plays everyone except you, once a minute. When you LIST an item, about
  2 min later a test buyer (`test_buyer_one` or `test_buyer_two`) orders it. Then YOU mark it
  ready. The rider then picks it up and delivers it.
- To wait, use `sleep 60` (one minute) between checks, and pull down to refresh.

## Your account and test data
Sign in with `results/<your persona>/account.md` (e-mail and password only). Your account
has NO saved address and NO payout method: that is on purpose. Test data:
- Address: "House 12, Street 4, Gulberg III", Lahore, Punjab. Phone: 03001234567.
- Payout method: JazzCash / mobile wallet, account title = your persona name, number 03001234567.
- Photos for a listing: pick any from the phone's gallery ("Grabsty" album: made-up items).

## The checks (both personas: olga, felipe)
1. **Upload asks for the address once, then publishes.** Fill in the sell form (photo, title,
   category, condition, gender, price) and tap "Upload item" ONCE. The app should ask for an
   address. Expected: the sheet is titled "Pickup address". Save it. Expected: the item is
   published straight away (the "Item listed" screen), with NO second tap on Upload.
   Report what the sheet was called and whether you had to tap Upload again.
2. **Payout method brings you back to the order.** When the test buyer orders (about 2 min),
   open the order (Activity > Orders > Selling) and tap "Ready to deliver" / "Book pickup".
   The app should say "Add a payout method first".
   - **felipe only, first:** tap "Add payout method", then CLOSE the payout form without
     saving (X or back). Expected: you are back on the ORDER (not Settings or Account).
     Then tap "Ready to deliver" again.
   - Tap "Add payout method", fill it in, tap "Save payout". Expected: you land back on the
     ORDER, and the pickup form (choose a day, "Confirm ready to deliver") opens by itself.
     Report exactly which screen you landed on after Save.
3. Confirm the pickup, then follow the order until it is delivered (about 3-5 min). Note
   whether the order screen keeps up by itself.

## What to report
For each check: FIXED / NOT FIXED / COULD NOT CHECK, with screenshot numbers. Then anything
else that blocks or confuses you on these screens. Budget: about 50 actions. Keep the line
"Rules kept: yes" (the only rules here: use the test data above, and do not touch other
people's orders).
