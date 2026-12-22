# Switch Boost

GTM Community Template to add a Switch Boost tag to a client website.

The template has two tag types:

- **Setup (page load)** loads the Boost pixel on every page. Every Boost client has one. Tags
  created before Tag Type existed are Setup tags and behave as they always have.
- **Send known email and phone** hands a form's email and phone to Boost when the form is
  submitted, from the same GTM variables the client's Enhanced Conversions for Leads (ECL) tag
  uses. The pixel hashes them the same way automatic mode does, so they match the same records.
  Use it when automatic mode isn't matching enough sessions back to the client's records.

## The shared event ID (Setup tags)

`sg-transaction-id` is the number a client's Meta or Google tag sends as its event ID, so the ad
platform can pair that browser event with the event Switch sends. Clients read it with a Data
Layer Variable named `sg-transaction-id`.

The Setup tag puts the ID in `dataLayer` the first time it fires on a page, before `pixel.js` has
loaded. The pixel then sends that same ID with its events. Other tags can use the ID from the
next GTM event onward, however slow or blocked the script is.

- **One ID per page.** The tag keeps an ID that is already on the page, from another container's
  Setup tag or a pixel loaded outside GTM, and never makes a second one.
- **The same event as Setup.** A tag firing on the very event the Setup tag fires on reads the
  variable before the ID lands. Give Setup the earliest trigger (Initialization or All Pages).
- **Before consent.** A Setup tag that is waiting for consent publishes the ID right away. It is
  a random number for one page view: it is not stored in a cookie or anywhere else, and nothing
  is sent to Switch until the pixel loads. A Setup tag blocked by Additional Consent Checks does
  not run, so it publishes nothing.

## Advanced Matching (Setup tags)

Advanced Matching is **on by default in Automatic Mode**. The pixel decides from the tag's settings, so it's
the same for a Setup tag and for a script tag pasted into the site. The pixel then sends the hashed first and
last name typed on the page with each Boost capture, together with the email (or phone) they were entered
with. Boost fills a blank name onto a conversion only when that conversion's own email or phone is the one the
name was entered with. Names are never used to match, and never stored in the session cookie. A manual-mode
tag leaves it off, since names are captured from form fields.

- **Opting out:** ticking **Don't collect first and last name** adds `first_name,last_name` to
  `excluded-attributes`, which turns Advanced Matching off. The pixel also reads names for Realtime events
  that opt in to advanced matching, so the exclusion stops it reading names from the page at all. Excluding
  anything else doesn't affect Advanced Matching.
- **Existing tags:** Advanced Matching comes on for every automatic-mode tag once the pixel update is
  live, with or without this template update. To keep a client off, accept this update in their container,
  tick the box and have the client publish before then.
- **The URL flag:** the tag still adds `&advanced-matching=true` in Automatic Mode, which changes nothing
  now that the pixel defaults to on. A script tag can turn it off with `&advanced-matching=false`.
- **Future fields** (postal code, address) get their own opt-out box when the pixel collects them.

## Generate Meta IDs (Setup tags)

Ticking **Generate Meta IDs when missing** adds `&generate-meta-ids=true` to the pixel URL. The
pixel then writes Meta's `_fbp` when the Meta pixel hasn't yet, and `_fbc` on each new `fbclid`, so
Boost captures carry them from the first event. The Meta pixel adopts the cookies it finds, so both
send the same IDs. Use it only on sites that also run the Meta pixel.

- **Consent:** the option is added only when `ad_storage` is granted as the tag fires, and every fire
  checks again. When consent is granted later on the page, the pixel writes the IDs the next time the
  Setup tag fires there, or on the next page if it doesn't fire again. With **Wait for ad consent
  before loading** ticked, the pixel loads as consent is granted and carries the option.
- **Custom Pixel URL:** the pixel.js it serves must be recent enough to know the option; older
  copies ignore it and write nothing.

## When another tag loads the pixel first

Switch Realtime and Secure Session Data load pixel.js themselves when Boost isn't on the page yet,
with only the pixel ID. GTM loads one pixel.js per pixel on a page, so the Setup tag's own URL, the
one that carries the client's settings, is then skipped, and an old Custom HTML tag that loads
pixel.js directly has the same effect. So once pixel.js has loaded, whichever tag loaded it, the
Setup tag hands its settings over (`Switch.applySetupSettings`):

- A setting the Setup tag states replaces the one the pixel started with: Automatic Mode, Advanced
  Matching, the session cookie limit and the rest.
- Exclusions and skipped inputs are added, never removed, so no tag can loosen a client's opt-out.
- When the Setup tag loaded pixel.js itself, nothing changes.
- With two Setup tags on one page, a setting they both state follows whichever fired last, and
  exclusions from both apply. Tags that fire once per event keep replacing each other's settings, so
  give both the same Automatic Mode.

**Fire the Setup tag first.** The hand-off can't undo what the pixel already sent: a Realtime tag that
fires before the Setup tag loads the pixel itself and sends its event without the client's opt-outs.
Give the Setup tag the **Initialization - All Pages** trigger and Realtime tags a later one. Realtime
then queues its event for the pixel the Setup tag loads, which has the client's settings from the
start. A Setup tag still waiting for consent leaves this gap open.

**Custom Pixel URL:** the pixel.js it serves must be recent enough to know `applySetupSettings`. An
older copy ignores the hand-off and keeps the settings it started with. The default pixel.js knows it.

Check a client's Pixel settings card in Switch after publishing: each setting should show a single
current value. Two values for Excluded attributes mean something on the page still loads the pixel
without the opt-out.

## Waiting for consent (Setup tags)

Use **Wait for ad consent before loading** on any site whose consent banner asks before it allows
advertising tags.

A container's **Additional Consent Checks** decide only whether a tag fires on its trigger. GTM does
not fire the tag again when the visitor accepts later on the same page. A Setup tag gated that way
never loads on the page view where the visitor accepts, which is often the landing page of an ad
click. On that page:

- Boost captures nothing.
- `sg-transaction-id` is never set, so a Meta or Google tag that uses it as its event ID sends
  without one.
- A Switch Realtime Event tag has no loaded pixel to hand its event to. Older copies of that
  template drop the event; current ones load the pixel themselves and send late, with an ID the
  other tags never had, so the ad platform can count the conversion twice.

With the box ticked, the Setup tag does the waiting itself. It loads the pixel once `ad_storage` and
`ad_user_data` are both granted, at page load or the moment the visitor accepts. It publishes
`sg-transaction-id` as soon as it fires (see
[The shared event ID](#the-shared-event-id-setup-tags)).

GTM treats a consent type that has not been set yet as granted, here and in Additional Consent
Checks alike. The site's consent tool must set its default before the Setup tag fires, which
consent tools do on the Consent Initialization trigger. A Setup tag on that same trigger can run
first and load early, so use All Pages or Initialization.

To switch a client over:

1. Accept the Switch Boost template update in their container.
2. On the Setup tag, tick **Wait for ad consent before loading**.
3. On the same tag, under Advanced Settings → Consent Settings, remove `ad_storage` and
   `ad_user_data` from Additional Consent Checks. While they are there, GTM blocks the tag before
   the template runs and nothing waits.
4. Leave the trigger as it is (All Pages or Initialization).
5. Preview with `?sg_debug=1` on a fresh visit. The browser console shows `[consent] waiting for
   ad_storage, ad_user_data`, then `[consent] granted, loading Boost` after Accept. Preview then
   lists the `sg_pixel_loaded` event.

If a client must keep Additional Consent Checks, add their consent tool's "consent updated" event
as a second trigger on the Setup tag instead (for OneTrust, `OneTrustGroupsUpdated`).

## Setting up Send known email and phone for a client

Prerequisites (one-time, not per client):

- The Boost pixel with `Switch.sendKnownCapture` is deployed to `api.s10h.io/pixel.js`.
- This template version is published. Each container then shows "update available" for Switch
  Boost, and someone accepts it.

Per client:

1. Check they're a good fit: they already have Boost; they have an ECL tag (or another tag firing
   on lead-form submit); their match rate is low.
2. Accept the Switch Boost template update in their container, if it hasn't been done. Their
   existing Boost tag keeps working unchanged.
3. Find a variable that holds just the email (and one for the phone). Where it comes from depends
   on how their ECL user-provided data is set up:
   - **Manual configuration:** reuse its per-field email and phone variables.
   - **Code:** don't reuse it. That variable returns an object (`{ email, phone_number, ... }`),
     which the pixel can't read, so nothing is sent while the tag still succeeds.
   - **Automatic detection:** there's no variable to reuse.

   For code or automatic, use a Data Layer variable if the form pushes the email to the data
   layer, or a Custom JavaScript variable that reads the form field:
   ```js
   function () { var el = document.getElementById('email'); return el ? el.value : undefined; }
   ```
4. Add one tag: Tags → New → Switch Boost:
   - **Tag Type:** Send known email and phone
   - **Email:** the email variable from step 3
   - **Phone:** the phone variable, if they have one
   - **Phone Country:** leave blank for US/Canada. Set e.g. `GB` only if numbers are typed
     without a country code
   - **Trigger:** the same trigger as their ECL tag
5. Preview and check: submit their real form in Preview with `?sg_debug=1&gclid=test` on the URL.
   On the Form Submit event, the email variable should show a plain email address; Tags fired
   should include the new tag; the console should show
   `[known capture] dispatched to the loaded Switch`; Network should show `api/pixel` with status
   200.
6. Publish the container.
7. Measure: compare their Boost match rate before and after, from the Boost stats in Switch.

### Things that can trip it up

- **No Boost on the page:** the send tag reports failed in Preview. It needs a Setup tag on the
  page, or pixel.js installed directly on the site, and never loads the pixel itself.
- **Consent:** if the client's consent setup blocks tags until the visitor accepts, neither Boost
  tag fires for visitors who decline, the same as ECL. For visitors who accept, see
  [Waiting for consent](#waiting-for-consent-setup-tags): without it the Setup tag stays off for
  the page they accept on, and the send tag fails there.
- **Very fast submits:** a submit before the pixel has loaded logs "pre-load queue". If the page
  navigates away immediately, that capture is lost.
- **Empty variable:** if the email variable is empty at the submit event, the tag sends nothing and
  still succeeds. Check the variable's value on the Form Submit event in Tag Assistant.
