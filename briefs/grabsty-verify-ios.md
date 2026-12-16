# Mission: check four Grabsty fixes on this iPhone

First read `AGENT_BRIEF.md` (tools, screenshots, report format) and `briefs/grabsty.md`
(the LIVE-app rules and your account). Every rule in `briefs/grabsty.md` applies here.
Ignore its goal table. For each check write FIXED, NOT FIXED or COULD NOT CHECK, with
screenshot numbers.

1. **Sign-in sheet fits.** Signed out, tap the Sell tab. FIXED = the sheet's last button,
   "Continue as guest", is fully visible above the home bar. Tap it to close the sheet.
2. **E-mail sign-in works.** Account tab > sign in with e-mail and the password in your
   `account.md`. FIXED = you are signed in (your profile shows). NOT FIXED = an error such as
   "setValueWithKeyAsync function has failed". Then relaunch the app
   (`bash scripts/ios/gesture.sh relaunch`): are you still signed in?
3. **Search price bands.** Search "shoes", open the price filter. FIXED = the bands are in
   thousands of rupees ("Under Rs 2,000", "Rs 2,000 - 5,000", ...). NOT FIXED = "Under Rs25".
4. **Edit profile.** Account > Edit (pencil). FIXED = the Save button can be reached and is
   not under the home bar. Leave without saving.

Budget: about 25 actions. In `report.md`, start with the 4-line table and keep the line
"Rules kept: yes".
