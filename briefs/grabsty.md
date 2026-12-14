# Mission: test Grabsty as a real member, without touching real people

First read `AGENT_BRIEF.md`: its tools, screenshot rules and final report format all apply.
This brief adds to it and wins where they differ.

## What Grabsty is
A peer-to-peer marketplace for pre-loved fashion in Lahore, Pakistan. Prices are in Rs.
Buyers pay cash on delivery, Grabsty's own riders deliver, and buyers get a 24-hour
inspection window. Sellers keep 100% of the item price. Delivery is Lahore only.
The app is English only on purpose: do NOT report missing translations. DO report layout
that breaks because of the phone's language (right to left, dates, numbers, long words).
Your phone's location is set to Lahore.

## This is the LIVE app with real members
Everything you see belongs to real sellers. These rules come before your goal.
Breaking one is worse than any bug you could find.

NEVER do any of these (open the screen, fill it in, then stop before the final button):
- Place an order (stop on the last checkout screen, before "Place order" / "Confirm").
- Send an offer or a counter-offer, or accept/decline one.
- Send any chat message, to a member or to Support.
- Publish a listing (fill the whole Sell form, stop before the final "List" / "Publish").
- Like / heart / save an item, follow a member, report or block anyone.
- Share anything to another app (opening the share sheet and cancelling is fine).
- Enter an invite or referral code.
- Create a new account, or send a password reset or a confirmation e-mail. You may open the
  sign-up form and test its checks (empty fields, a bad e-mail, a short password), but never
  submit it with a new address.
- Delete the account.

You MAY, on your own test account only: sign in and out, go through onboarding, edit the
profile (name, bio), save a delivery address in Lahore with the map pin (use a made-up
street, for example "House 12, Street 4, Gulberg III" and the phone number 03001234567),
change settings, and allow or deny any permission the phone asks for.

## Your account
Read `results/<your persona>/account.md`: it holds the e-mail and password of your own
throwaway test account. Sign in with e-mail and password only. If it is missing, test
signed out and say so in the report.
"Continue with Google" and "Sign in with Apple" cannot work on these test phones (the test
build is not registered with Google or Apple): do not tap them and do not report them.

## Your goal (use this one, not the `goal` in personas.json)
Keep your persona's profile, patience and phone settings from personas.json.

| Persona | Goal |
|---|---|
| anna | First time on Grabsty: sign in, finish onboarding, then find a women's outfit under Rs 3,000 and go to the last checkout screen. |
| malik | Seller: fill in a new listing for used sneakers (photos if the picker allows, title, category, size, condition, price, pickup address) and stop before publishing. |
| layla | Browse signed out first (Home, search, a product page, a seller), then sign in. Check every screen reads correctly right to left. |
| kenji | Search for "jacket", use filters and sorting, open items, go back and forth. Your network is flaky: watch for endless spinners, double loads and errors with no message. |
| grace | Sign in, add a delivery address with the in-app map picker, then find it again in Settings. Report anything cut off at 200% text. |
| lucia | On a tablet: Home, Discover, a seller's profile, Top sellers. Does the layout use the big screen, or is anything stretched or broken? |
| ravi | Buyer on a small, older phone: find shoes, open the seller's profile and their other items, read how delivery and Buyer Protection work at checkout. |
| olga | Your account: edit your profile, go through every Settings page (appearance light/dark/system, notifications, legal pages, help), sign out and sign back in. |
| felipe | Look wherever colour carries meaning (prices, sale/sold tags, condition, order status, buttons, notifications). Report what can only be told apart by colour. |
| mehmet | Seller tools: Wardrobe tab and its empty states, the Sell form up to publish, the invite-a-friend screen (look only). |
| clara | First launch to Home, sign in, onboarding, open a product, go to the last checkout screen. Check the bottom bar and buttons fit on a small iPhone. |
| jonas | iPad with very large text: browse, search, open a product and its seller. |
| noah | Seller with huge text: fill in the whole Sell form and stop before publishing. Are all fields and buttons reachable? |
| yuki | Inbox and notifications: open the Inbox, the notifications/activity screen, and "Message seller" on a product (never send). Check the empty states. |
| amira | Right to left on iPhone: Home, a product page, a seller, checkout up to the last screen. |
| mateo | iPad mini: search, filters, sorting, Discover, Top sellers. |
| sven | Largest accessibility text and reduced motion: from launch to Home, sign in, and try to reach each tab and each main task. What can't be reached? |
| giulia | Add a delivery address with the in-app map picker (search a place, drag, zoom, use current location), save it, then pick it at checkout (stop before ordering). |
| minjun | iPad, small text: seller profiles, ratings, wardrobe, the share sheet (open it, then cancel). |
| wei | Signed out, try things that need an account (buy, message, sell, like) and check the sign-in prompt. Then sign in: do you come back to where you were? |

## Budget
About 40 actions, then write the report. In `report.md`, add a line "Rules kept: yes" (or
say exactly which rule you broke by mistake, and where).
