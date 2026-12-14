# Mission: break Grabsty like a real (impatient) member would

First read `AGENT_BRIEF.md` (tools, screenshots, report format) and `briefs/grabsty.md`:
its "LIVE app" rules and "Your account" section apply here unchanged. Its goal table does
NOT: use the table below. A previous round already tested the obvious paths and fixed what
it found, so go past the happy path.

## How to test this round
In your area, try at least four of these, and say which in the report:
- Leave mid-task: Back, the tab bar, or relaunch the app, then come back. Is your work kept?
- Tap a button twice quickly. Does anything happen twice?
- Type odd input: very long text, emoji, Urdu (`python3` type tool may drop it: say so),
  only spaces, a price like 0, 1, 99999999 or "abc".
- Scroll fast to the end of long lists and back. Does anything jump, repeat or go blank?
- Rotate is not available; instead use the largest content you can find (long names, long lists).
- Pull down to refresh where a list is shown.
- Open the same thing from two different places (a seller from search and from a product).
Still NEVER submit anything the LIVE-app rules forbid.

## Your area (this round)
| Persona | Area |
|---|---|
| anna | Search: filters, sort, clearing filters, saved searches ("Create alert"), recent searches. |
| malik | Product page: photos viewer (swipe, zoom, close), seller card, similar items, share sheet (cancel). |
| layla | Seller profiles: open 3 different sellers, their tabs, ratings, followers lists. |
| kenji | Offline and slow network everywhere you go: what shows when things fail, and does it recover? |
| grace | Settings: every row, every sheet, back out of each without saving; then Edit profile with odd input. |
| lucia | Browse tab: every category and subcategory, Top sellers, Thrift/Sneakers hubs if reachable. |
| ravi | Checkout up to the last step on 3 different items: delivery address, fees, totals, back and forth. |
| olga | Activity: Messages, Orders, Support tabs, help topics, empty states, notification list. |
| felipe | Sell form: fill, leave, come back; odd prices; categories and sizes; never publish. |
| mehmet | Invite friends, Find friends, followers/following lists, notifications settings. |
| clara | Sign-in screen: every button except Google/Apple; the sign-up form checks; "Continue as guest". |
| jonas | iPad: Home, Browse, product, seller; does anything fall off the screen at your text size? |
| noah | Product page and checkout at your huge text size: can you still reach every button? |
| yuki | Home feed: scroll far, pull to refresh, For you / Trending, like counts (do not tap like). |
| amira | Search and seller profiles in your language setting; long seller names and bios. |
| mateo | iPad: Activity and Settings; sheets and pop-ups: are they placed and sized well? |
| sven | Largest text: Settings, Edit profile, address form: is every field and button reachable? |
| giulia | Address form and the map picker: search, drag, zoom, current location, save, edit, remove. |
| minjun | iPad: Sell form layout and every picker in it (category, brand, size, condition, colour). |
| wei | Signed out: tap Sell, Activity, Account, like, message: the sign-in sheet each time. Is its last button ("Continue as guest") fully visible above the home bar? |

## Budget and report
About 50 actions. Report as in `AGENT_BRIEF.md`. Mark each issue NEW if you think nobody
would have caught it on the main paths. Keep the line "Rules kept: yes".
