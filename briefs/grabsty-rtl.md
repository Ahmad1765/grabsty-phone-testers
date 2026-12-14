# Mission: check Grabsty's layout on a right-to-left phone

First read `AGENT_BRIEF.md` (tools, screenshots, report format) and `briefs/grabsty.md`
(the LIVE-app rules). Every rule in `briefs/grabsty.md` applies. Ignore its goal table.
You do not need to sign in.

Grabsty is English only, so its screens should read LEFT TO RIGHT even though this
phone's language reads right to left. The app switches this on its SECOND launch, so:

1. Screenshot the first launch as it is.
2. Close the app fully and open it again:
   Android: `adb shell am force-stop $APP_ID`, then
   `adb shell monkey -p $APP_ID -c android.intent.category.LAUNCHER 1`, then wait 6 seconds.
   iOS: `bash scripts/ios/gesture.sh relaunch`.
3. Check each point, and write FIXED, NOT FIXED or COULD NOT CHECK with screenshot numbers:
   a. **Tab bar order**: Home is on the LEFT and Account on the RIGHT.
   b. **Text alignment**: headings and English text start at the left edge.
   c. **Search opens on Items**: tap the search bar on Home. The highlighted tab is
      "Items" and the field says "Search items" (not "Search members").
   d. **Sell photo counter**: Sell tab (sign-in may be asked: then skip this point).
      The badge next to "Photos" reads 0/7.
   e. **Back arrows** on a product page point LEFT and sit on the left.

Then look around for anything else broken on this phone. Budget: about 20 actions.
In `report.md`, start with the table of points a-e, and keep the line "Rules kept: yes".
