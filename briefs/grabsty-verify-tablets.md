# Mission: check Grabsty on tablets (and that phones stay upright)

First read `AGENT_BRIEF.md` (tools, screenshots, report format), then `briefs/grabsty.md`:
its live-app rules apply here (this is the LIVE app: never order, offer, message, publish,
like, follow or share). You only look and scroll. Sign in with `results/<persona>/account.md`
if a screen needs it.

The change being checked: before, tablets showed Grabsty as a phone-width column in the middle
with black bars on both sides (Android tablet held sideways), and iPads showed an iPhone-sized
window. Now tablets should use the WHOLE screen and may rotate. Phones must stay upright.

Rotate an Android device with:
`adb shell settings put system accelerometer_rotation 0` then
`adb shell settings put system user_rotation 1` (sideways) or `... user_rotation 0` (upright).
Take a new screenshot after each rotation (wait 2 s).

## Checks by persona
| Persona | Device | Checks |
|---|---|---|
| lucia | Android tablet | 1. Sideways (landscape): does the app fill the whole screen, edge to edge, with no black bars? 2. Rotate upright, then sideways again: does the app follow each time, without restarting or losing the screen you were on? 3. In both orientations visit Home, a product page, Search, Activity (Orders, Messages), Account, Settings and the Sell form (open it, do not publish): report anything stretched, cut off, overlapping, too small or unusable, with the screenshot number. |
| minjun | iPad | 1. Does the app use the whole iPad screen (not an iPhone-sized window in the middle, no black frame)? 2. Visit Home, a product page, Search, Activity, Account, Settings and the Sell form (do not publish): report wasted space, stretched or cut-off layouts, with screenshot numbers. (You cannot rotate; check upright only.) |
| malik | Android phone | 1. Rotate sideways (user_rotation 1) on Home, a product page and the Sell form: the app must STAY upright (not turn sideways). 2. Rotate back (user_rotation 0). Report what you saw for each screen. |

## What to report
For each check: OK / NOT OK / COULD NOT CHECK, with screenshot numbers. Then the layout
problems you found, most severe first. Budget: about 45 actions. Keep "Rules kept: yes".
