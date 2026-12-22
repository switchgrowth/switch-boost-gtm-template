___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Switch Boost",
  "brand": {
    "id": "switch_boost",
    "displayName": "Switch Boost Activation Template",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJYAAACXCAYAAAD3XaJHAAAACXBIWXMAAAWJAAAFiQFtaJ36AAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAARaSURBVHgB7d3LTRtRFIDhAw7seGTHAiyngyQVkDSQdJBHA0E0wKMCqABSAXRAssuSVIBlQGIVHC+RsHMuYSJAZjwOnplz7v0/yXIkZ8Hil8/4Hj9EAAAAAAAAAAAAAAAAAAAAAAAAEjIluKfZbH7RuzW9tfTW1tt+r9fb7SpBYYR1h0a1oXebQx467nQ6rwSFNQQ3lpaWWo1G4/CxhxcWFn6rH4JCpgU3Zmdnj0b8l1VBYYQl/0ZgK+//TE1NLQgKSz6sMAJl+HUVniD5sGZmZvYEE5d0WCsrKx91xK0KJi7ZsMII1Kg2BKVINiwdgZsy4oId/y/JsG5H4AdBaZILa1ExAsuXXFjz8/Mjz6zwdEmFdXtmtSYoXVJhFVjbYEKSCavI2gaTk0RYrG2ql0RYOgIPBJWKPqxwZqV3LwWVijos1jb1iTos1jb1iTYs1jb1ijIsRmD9ogxLXwWGj3C1BLWJLizWNjZEFxZrGxuiCou1jR3RhMXaxpZowmIE2hJFWLdf5NESmOE+LF4F2uQ+LNY2NrkOi7WNXW7DYm1jm9uwGIG2uQxreXl5lRFom8uwpqen+YYY49yFxdrGB1dhsbbxw1VYrG38cBMWaxtfXITFCPTHRVi3Z1aLAjfMh8XaxifTYbG28ct0WKxt/DIbFmsb38yGxdrGN5Nhsbbxz+oz1keBa1bDaglcsxpWW+Ca1bC+Clwz+5vQeuK+b+y4oat/z7EYMBgMfl5dXe1cXFy0xSjTPzYe1jl67PCu3+/XvifUqMLfYOm7TLvX19dvzs/PTcT+EL9iX1A4sNXIrb0frNvr9V50lRjDb0L7tjg3N/deDCIs53REt8QgwvLvRAwiLN9O9LrvuxhEWL5ttZUY9Ezgkp5lHZ2enpo9SOYZy6lGo/FZDCMsn8yOwAxh+XPS6XQ2xTjCckZfBb4VBwjLlx3rIzBDWH6EM6stcYKw/AgX7OaWzY8hLAd0H7ivF+yu3vxIWPadaFhuRmCGsOwzf2Y1DCsdw3Rtc2B5bZOHZyzDdG2zLk4Rll0uR2CGsGxysbbJQ1gGeVnb5CEse1yPwAxh2RLWNjsSAcIyRI8X1j2tbfIQlhFhbaNnVocSCcKyweXaJg9h2RDFBftdhFUzj+9cKIKw6tWNbQRmCKteu7GNwAxh1cf92iYPYdUkhrVNHsKqR3SvAh8irOpFPQIzhFWxfr9v+jsXJoWwKhTOrM7Ozr5JAgirOtGtbfIQVnWiv2C/i7AqEOvaJg9hle8ypRGYIazybac0AjOEVa5wZhXFW43HRVglin1tk4ewypPUq8CHCKscSaxt8hBWCXRt80kSR1iTt6drG5M/Q1Ilwpqs8IHTbQFhFTUYDEZ9kHSgt82UL9jv4hdWx9BsNn/p3fMhD4WowtomibfEFMEz1hj0WSuEMxjyUJsReB9hjSF8BF4Deh1+eUv+BnYZ/h0OQhmBAAAAAAAAAAAAAAAAAAAAAAAAACbrD87ZGJzFdja/AAAAAElFTkSuQmCC"
  },
  "description": "A template for installing Switch Boost.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___
[
  {
    "type": "SELECT",
    "name": "tagType",
    "displayName": "Tag Type",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "setup",
        "displayValue": "Setup (page load)"
      },
      {
        "value": "knownCapture",
        "displayValue": "Send known email and phone"
      }
    ],
    "simpleValueType": true,
    "defaultValue": "setup",
    "help": "Setup loads Boost on every page. Send known email and phone passes a form\u0027s email and phone to Boost; fire it with your Enhanced Conversions for Leads tag."
  },
  {
    "type": "GROUP",
    "name": "setupGroup",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "TEXT",
        "name": "pixelCode",
        "displayName": "Switch Pixel ID",
        "simpleValueType": true,
        "help": "This is your Switch account\u0027s pixel ID. If you don\u0027t know your pixel ID, please reach out to your Switch representative.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "pixelUrl",
        "displayName": "First Party Pixel Domain",
        "simpleValueType": true,
        "help": "This value should only be set if Switch has setup the Boost pixel to fire from within the clients infrastructure via DNS records. \u003cstrong\u003eDefaults to api.s10h.io\u003c/strong\u003e",
        "valueHint": "pixel.clientwebsite.com (no https or slashes needed)"
      },
      {
        "type": "CHECKBOX",
        "name": "automaticMode",
        "checkboxText": "Automatic Mode",
        "simpleValueType": true,
        "help": "Automatic mode will monitor the page and capture advertising identifiers automatically for submission.",
        "defaultValue": true
      },
      {
        "type": "LABEL",
        "name": "advancedMatchingLabel",
        "displayName": "\u003cstrong\u003eAdvanced Matching is on unless you tick the box below.\u003c/strong\u003e Boost also collects the first and last name typed on the page, hashed in the visitor\u0027s browser before they\u0027re sent to Switch.",
        "enablingConditions": [
          {
            "paramName": "automaticMode",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "advancedMatchingOptOutNames",
        "checkboxText": "Don\u0027t collect first and last name",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Boost will not read first and last names.",
        "enablingConditions": [
          {
            "paramName": "automaticMode",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "generateMetaIds",
        "checkboxText": "Generate Meta IDs when missing",
        "simpleValueType": true,
        "help": "The Boost pixel sets Meta\u0027s browser ID cookie (_fbp) if the Meta pixel hasn\u0027t yet, and the click ID cookie (_fbc) on each new Meta ad click, so Boost can send them from the first event. An existing _fbp is kept. Use only on sites that also run the Meta pixel. Nothing is set when ad_storage consent is denied as this tag first fires on the page.",
        "defaultValue": false
      },
      {
        "type": "CHECKBOX",
        "name": "waitForConsent",
        "checkboxText": "Wait for ad consent before loading",
        "simpleValueType": true,
        "help": "Boost loads only once ad_storage and ad_user_data consent are granted, including when the visitor accepts after the page has loaded. Use this in place of Additional Consent Checks on this tag. Those checks skip the tag for the rest of the page when consent comes late, so the page a visitor accepts on gets no Boost, and Realtime events sent from it are lost.",
        "defaultValue": false
      },
      {
        "type": "TEXT",
        "name": "sessionLimit",
        "displayName": "Session Size Limit",
        "simpleValueType": true,
        "defaultValue": 4048,
        "help": "The maximum bytes that a session size can be.",
        "valueUnit": "bytes"
      },
      {
        "type": "TEXT",
        "name": "excludedIds",
        "displayName": "CSS Element IDs to exclude",
        "simpleValueType": true,
        "textAsList": true,
        "help": "Enter IDs (one per line) that Boost should ignore",
        "lineCount": 10
      },
      {
        "type": "TEXT",
        "name": "excludedAttributes",
        "displayName": "Attributes to exclude",
        "simpleValueType": true,
        "textAsList": true,
        "help": "Attributes Boost should not collect, one per line. Click IDs: gclid, gbraid, wbraid, dclid, fbclid, msclkid, ttclid, twclid, li_fat_id, epik, sccid, rdt_cid, ndclid, oppref. URL parameters: utm_source, utm_medium, utm_campaign, gad_source, gad_campaignid. Cookies: fbp, fbc, ga, rdt_uuid, gcl_aw, gcl_dc, uetmsclkid. Visit details: ipaddress, useragent, landing_page_url, landing_page_referrer. Names: first_name, last_name. Realtime: phone (stops Realtime filling in the visitor\u0027s phone; Boost still captures phones). Excluding a click ID also excludes the cookie that stores it (for example gclid covers gcl_aw and gcl_dc).",
        "lineCount": 10
      },
      {
        "type": "TEXT",
        "name": "excludedInputTypes",
        "displayName": "Input Types to Exclude",
        "simpleValueType": true,
        "textAsList": true,
        "help": "Input types Boost should ignore. By default, Boost ignores password, hidden and file input types.",
        "lineCount": 5
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "knownCapture",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "knownCaptureGroup",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "TEXT",
        "name": "email",
        "displayName": "Email",
        "simpleValueType": true,
        "help": "Variable holding just the user\u0027s email. If your ECL tag uses code or automatic user-provided data, see the README for which variable to use."
      },
      {
        "type": "TEXT",
        "name": "phone",
        "displayName": "Phone",
        "simpleValueType": true,
        "help": "Variable holding the user\u0027s phone number. Any common format."
      },
      {
        "type": "TEXT",
        "name": "phoneCountry",
        "displayName": "Phone Country",
        "simpleValueType": true,
        "valueHint": "US",
        "help": "Two-letter country code for numbers entered without one. Defaults to US."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "tagType",
        "paramValue": "knownCapture",
        "type": "EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const encodeUriComponent = require('encodeUriComponent');
const log = require('logToConsole');
const setInWindow = require('setInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const getType = require('getType');
const generateRandom = require('generateRandom');
const getUrl = require('getUrl');
const templateStorage = require('templateStorage');
const callInWindow = require('callInWindow');
const isConsentGranted = require('isConsentGranted');
const addConsentListener = require('addConsentListener');

const pixelId = data.pixelCode;
const pixelUrl = data.pixelUrl;
const excludedIds = data.excludedIds || "";
const excludedInputTypes = data.excludedInputTypes || "";
const excludedAttributes = data.excludedAttributes || "";
const automaticMode = data.automaticMode;
// On unless the client opts out. A tag saved before the opt-out box existed has no value for
// it, so it comes out on once the template update is accepted and published. Names are only
// collected in Automatic Mode, so a manual-mode tag doesn't report Advanced Matching as on.
const optOutNames = data.advancedMatchingOptOutNames === true;
const advancedMatching = automaticMode && !optOutNames;
const generateMetaIds = data.generateMetaIds === true;
const sessionLimit = data.sessionLimit;
const cacheKey = "switch-" + pixelId;
// templateStorage is per-template and lives for the page, which is exactly the
// scope of "have we already installed the stub here?".
const STUB_INSTALLED = 'sgStubInstalled';
const waitForConsent = data.waitForConsent === true;
// What Wait for consent waits for. A type the site never sets counts as granted.
const CONSENT_TYPES = ['ad_storage', 'ad_user_data'];
const CONSENT_LISTENING = 'sgConsentListening';
// The dataLayer key pixel.js keeps its event ID under: RANDOM_NUMBER_NAME in
// pixel/src/switch.ts. The two must stay the same.
const TRANSACTION_ID = 'sg-transaction-id';
const TRANSACTION_ID_PUBLISHED = 'sgTransactionIdPublished';

// sg_debug=1 in the page URL turns on the queue-lifecycle logs below.
// Mirrors the gating in pixel/src/debug.ts so one URL flag controls both
// halves of the stub -> pixel-drain timeline.
const queryString = getUrl('query') || '';
const debugEnabled = queryString.indexOf('sg_debug=1') !== -1;
function dlog() {
  if (!debugEnabled) return;
  // logToConsole has no .apply in the sandboxed runtime - switch on arity.
  if (arguments.length === 1) { log(arguments[0]); return; }
  if (arguments.length === 2) { log(arguments[0], arguments[1]); return; }
  if (arguments.length === 3) { log(arguments[0], arguments[1], arguments[2]); return; }
  log(arguments[0], arguments[1], arguments[2], arguments[3]);
}

// Pre-load event queue.
//
// Before pixel.js loads, this template:
//   1. Initializes a page-side global array at window.__sgQueue via GTM's
//      createQueue API. This array survives the sandbox boundary, so both the
//      sandboxed stub methods (below) and page-context pixel.js read/write the
//      same array. A closure array attached to the stub would not — GTM's
//      setInWindow copies objects across the sandbox boundary rather than
//      exposing them by reference.
//   2. Installs a stub on window.Switch whose methods push [methodName, args]
//      to window.__sgQueue.
//
// When pixel.js arrives, its drainQueueIntoSwitch() reads window.__sgQueue,
// replays each buffered call on the real Switch instance, swaps window.Switch
// over, and marks __sgReady=true.
//
// Keep this `methods` array in sync with QUEUEABLE_METHODS in
// pixel/src/eventQueue.ts. Anything missing here will throw TypeError if
// called pre-load.
function installSwitchStub() {
  // Install once per page. The stub only exists to buffer calls made before
  // pixel.js parses, and pixel.js parses once — so a second run can only do
  // harm. GTM's default tag firing option is "Once per event", not "Once per
  // page", so this function really does get re-entered on most containers.
  //
  // templateStorage is the signal rather than window.Switch because
  // copyFromWindow cannot copy a class instance with private fields: it returns
  // undefined for the real Switch, so the old
  // `copyFromWindow("Switch").__sgReady` guard here could never fire. That is
  // how a stub came to replace a fully loaded Switch, and since injectScript's
  // cacheKey stops pixel.js re-executing, nothing ever drained it again.
  if (templateStorage.getItem(STUB_INSTALLED)) {
    dlog("[queue] stub already installed on this page, skipping");
    return;
  }

  // A second GTM container carrying its own copy of this template has its own
  // templateStorage and cannot see the check above, so fall back to the plain
  // boolean pixel.js publishes. An older pixel.js leaves it undefined and we
  // install as before.
  if (copyFromWindow('__sgReady') === true) {
    dlog("[queue] real Switch already loaded, stub install skipped");
    return;
  }

  // createQueue is idempotent: repeated calls return a push function tied to
  // the same window.__sgQueue array, so multiple Switch Boost tags across
  // containers all cooperate without conflict.
  const pushSgQueue = createQueue('__sgQueue');

  const stub = {};
  const methods = [
    "applySetupSettings",
    "sendEvent",
    "sendTemplateEvent",
    "sendManualCapture",
    "sendKnownCapture",
    "setSecureCookieValues",
    "getSecureCookieValues",
    "deleteSecureCookie",
    "sha256",
    "transactionId",
    "getUserAgent",
    "getIp"
  ];
  methods.forEach(function (m) {
    stub[m] = function () {
      const args = [];
      for (let i = 0; i < arguments.length; i++) args.push(arguments[i]);
      dlog("[queue] buffering", m, args);
      pushSgQueue([m, args]);
    };
  });
  setInWindow("Switch", stub, true);
  templateStorage.setItem(STUB_INSTALLED, true);
  dlog("[queue] stub installed (" + methods.length + " methods)");
}

function localFail(script) {
  log("Failed:", script);
}

// GTM loads one pixel.js per cacheKey, and the Switch Realtime and Secure Session Data templates
// load theirs under the same key when Boost isn't on the page yet. This tag's URL, the only place
// the client's settings travel, then never loads, and the pixel runs on its defaults: no
// exclusions, Advanced Matching off. injectScript still calls back once pixel.js has loaded,
// whichever tag loaded it, so the settings are handed over here. pixel.js applies them
// (Switch.applySetupSettings): a setting stated here replaces its current one, and exclusions only
// add up. When this tag loaded pixel.js itself, the pixel already has them and nothing changes.
//
// It doesn't undo what the pixel sent before this tag fired: a Realtime tag that fires first sends
// its event on the defaults. Firing this tag first avoids that, since Realtime then queues its event
// for the pixel this tag loads (see the README).
function handSettingsToPixel(script, query) {
  log("Loaded:", script);
  callInWindow('Switch.applySetupSettings', query);
  dlog("[settings] handed to the pixel: " + query);
}

// The client's settings as the query string pixel.js reads, from its URL or from the hand-off.
function pixelQuery() {
  let options = "";

  if (excludedIds.length > 0) {
    options += "&skipped-input-ids=" + excludedIds.toString();
  }

  // The pixel reads names for Realtime events whatever Advanced Matching says, so opting out
  // excludes them outright: "don't collect" means not reading them from the page at all.
  let excludedList = excludedAttributes.length > 0 ? excludedAttributes.toString() : "";
  if (optOutNames) {
    excludedList += (excludedList.length > 0 ? "," : "") + "first_name,last_name";
  }
  if (excludedList.length > 0) {
    options += "&excluded-attributes=" + excludedList;
  }

  if (excludedInputTypes.length > 0 ) {
    options += "&skipped-input-types=" + excludedInputTypes.toString();
  }

  let autoQuery = automaticMode ? "&auto=true" : "&auto=false";
  options += autoQuery;

  if (advancedMatching) {
    options += "&advanced-matching=true";
  }

  // pixel.js writes the cookies without checking consent, so the tag gates the option here.
  // Checked on every Setup fire: when consent is granted later on the page, the next fire hands the
  // option over and the pixel writes the cookies then. A tag that doesn't fire again waits for the
  // next page.
  if (generateMetaIds && isConsentGranted('ad_storage')) {
    options += "&generate-meta-ids=true";
  }

  // pixel.js floors the value to 500 minimum on the receiving side
  options += "&session-byte-limit=" + sessionLimit;

  return 'id=' + encodeUriComponent(pixelId) + options;
}

function embedScripts(onSuccess, onFail) {
  const scriptsToEmbed = [];
  const query = pixelQuery();

  const urlForPixel = pixelUrl ? pixelUrl : 'api.s10h.io';
  scriptsToEmbed.push('https://' + urlForPixel + '/pixel.js?' + query);
  log("Scripts to embed:", scriptsToEmbed);

  while(scriptsToEmbed.length) {
    let script = scriptsToEmbed.pop();
    injectScript(script,
                 function() { handSettingsToPixel(script, query); },
                 function() { localFail(script); },
                 cacheKey
                );
  }

  if (scriptsToEmbed.length === 0) {
    onSuccess();
  } else {
    onFail();
  }
}

// "Send known email and phone" tag: fires on a form submit (the ECL trigger)
// and hands the form's raw email and phone to the pixel, which hashes them
// the way automatic mode does. It relies on Boost already being on the page
// (a Setup tag, or pixel.js installed directly), and never installs the stub
// or loads pixel.js itself, because that needs the Setup tag's pixel ID and
// settings.
function sendKnownCapture() {
  const email = data.email;
  const phone = data.phone;
  // Blank means "use the pixel's default". pixel.js already falls back for an
  // empty string, but passing undefined states that intent at the call.
  const phoneCountry = data.phoneCountry || undefined;

  // A form submitted without either field is normal (the variables resolve
  // empty), not a tag failure.
  if (!email && !phone) {
    dlog("[known capture] no email or phone, nothing to send");
    data.gtmOnSuccess();
    return;
  }

  // window.__sgReady is set once pixel.js has loaded, however it was installed.
  // Before that, a call lands in the pre-load queue and is replayed when
  // pixel.js loads, so it is lost if the form submit navigates away first. GTM
  // reports success either way; the dispatch log is the only place the
  // difference shows.
  const ready = copyFromWindow('__sgReady') === true;

  // Something must receive the call: either the loaded pixel, or the pre-load
  // queue a Setup tag creates. Both are checked because pixel.js only reads
  // window.__sgQueue and never creates it, so on a page that loads pixel.js
  // outside GTM the queue never exists. window.Switch can't be checked
  // directly: copyFromWindow returns undefined for the loaded Switch (an
  // instance of a class with private fields).
  if (!ready && !copyFromWindow('__sgQueue')) {
    log("Switch Boost - Send known email and phone needs a Setup tag on the page");
    data.gtmOnFailure();
    return;
  }

  callInWindow('Switch.sendKnownCapture', email, phone, phoneCountry);

  dlog("[known capture] dispatched to " + (ready
    ? "the loaded Switch"
    : "the pre-load queue (lost if the page navigates before pixel.js loads)"));

  data.gtmOnSuccess();
}

function consentGranted() {
  return CONSENT_TYPES.every(function (type) { return isConsentGranted(type); });
}

// Other vendors' tags send sg-transaction-id as their event ID on the client's own
// trigger, whether or not pixel.js has loaded by then. So the ID is made here, when
// Setup first fires, and pixel.js adopts the first one it finds in dataLayer. A second
// ID would be the one GTM variables read and not the one the pixel sends, so none is
// made when this template made one already, when a loaded pixel has fixed its own, or
// when one is on the page from another container or a pixel loaded outside GTM.
function publishTransactionId() {
  if (templateStorage.getItem(TRANSACTION_ID_PUBLISHED)) return;
  templateStorage.setItem(TRANSACTION_ID_PUBLISHED, true);

  if (copyFromWindow('__sgReady') === true || transactionIdOnPage()) return;

  const transaction = {};
  transaction[TRANSACTION_ID] = generateRandom(1, 9007199254740990);
  createQueue('dataLayer')(transaction);
  dlog("[transaction] published " + TRANSACTION_ID);
}

// Scans window.dataLayer, not copyFromDataLayer: read_data_layer only accepts keys that are
// JS identifiers, and GTM rejects the whole template over the hyphens in sg-transaction-id.
function transactionIdOnPage() {
  const dataLayer = copyFromWindow('dataLayer');
  if (getType(dataLayer) !== 'array') return false;
  return dataLayer.some(function (entry) {
    return getType(entry) === 'object' && !!entry[TRANSACTION_ID];
  });
}

function setup(onSuccess, onFail) {
  // Install the queue stub before kicking off pixel.js download.
  installSwitchStub();
  embedScripts(onSuccess, onFail);
}

// A container's Additional Consent Checks only decide whether a tag fires on its
// trigger. GTM never fires the tag again when consent arrives later on the same
// page, so a Setup tag gated that way stays off for the page view on which the
// visitor accepts: no pixel, no sg-transaction-id for other tags to share, and
// nothing to receive a Realtime event. Waiting here loads Boost the moment
// consent is granted instead.
function setupWhenConsentGranted() {
  // "Once per event" re-enters the tag on every event while it waits; one set
  // of listeners is enough.
  if (templateStorage.getItem(CONSENT_LISTENING)) return;
  templateStorage.setItem(CONSENT_LISTENING, true);

  let started = false;
  CONSENT_TYPES.forEach(function (type) {
    addConsentListener(type, function () {
      if (started || !consentGranted()) return;
      started = true;
      dlog("[consent] granted, loading Boost");
      setup(
        () => { log("Switch Boost embedded"); },
        () => { log("Switch Boost unable to initialize"); }
      );
    });
  });
  dlog("[consent] waiting for " + CONSENT_TYPES.join(", "));
}

// Tags saved before Tag Type existed have no value for it, so anything other
// than knownCapture is a Setup tag and behaves exactly as before.
if (data.tagType === 'knownCapture') {
  sendKnownCapture();
} else {
  publishTransactionId();

  if (waitForConsent && !consentGranted()) {
    setupWhenConsentGranted();
    // Waiting is the tag working, not failing: sequenced tags must not be held up.
    data.gtmOnSuccess();
  } else {
    setup(
      () => {
        log("Switch Boost embedded");
        data.gtmOnSuccess();
      },
      () => {
        log("Switch Boost unable to initialize");
        data.gtmOnFailure();
      }
    );
  }
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://*.s10h.io/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Switch"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__sgQueue"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__sgReady"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Switch.sendKnownCapture"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Switch.applySetupSettings"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "queriesAllowed",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Has a Pixel ID
  code: |2-


    // Call runCode to run the template's code.
    runCode(mockData);

    // Verify that the tag finished successfully.
    assertApi('gtmOnSuccess').wasCalled();
- name: Queue Event Test
  code: |
    let installedSwitch = null;
    const sgQueue = [];

    mock('copyFromWindow', (key) => key === 'Switch' ? installedSwitch : undefined);
    mock('setInWindow', (key, value) => {
      if (key === 'Switch') installedSwitch = value;
      return true;
    });
    // Model createQueue's idempotency: every call returns a push function tied
    // to the same underlying array. In production this is window.__sgQueue.
    mock('createQueue', (name) => function (entry) { if (name === '__sgQueue') sgQueue.push(entry); });
    mock('injectScript', (url, onSuccess) => onSuccess());

    // First Boost run installs the stub.
    runCode({ pixelCode: "test_pixel_id" });

    // Realtime Event tag fires between Boost runs and queues a call.
    installedSwitch.sendEvent('api-key', 'pipeline-A', { foo: 'bar' });
    assertThat(sgQueue.length).isEqualTo(1);

    // Second Boost run must NOT wipe the queue. It no longer reinstalls the stub
    // at all — templateStorage says one is already on the page — so the entry
    // queued between the two runs has to survive untouched.
    runCode({ pixelCode: "test_pixel_id" });

    assertThat(sgQueue.length).isEqualTo(1);
    assertThat(sgQueue[0][0]).isEqualTo('sendEvent');
    assertThat(sgQueue[0][1][0]).isEqualTo('api-key');

    // The stub from the first run is still the one on window.Switch, and still
    // pushes to the same queue.
    installedSwitch.transactionId();
    assertThat(sgQueue.length).isEqualTo(2);
    assertThat(sgQueue[1][0]).isEqualTo('transactionId');
- name: URL options separators are not URI-encoded
  code: |
    // Regression guard for commit 67a879a "Fix options encoding".
    // If encodeUriComponent is ever applied to (pixelId + options) instead
    // of just pixelId, every '&' separator in options becomes %26 and the
    // query params silently never reach pixel.js.
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({
      pixelCode: "abc123",
      automaticMode: true,
      sessionLimit: 1000
    });

    assertThat(capturedUrl).contains('&auto=true');
    assertThat(capturedUrl).contains('&session-byte-limit=1000');
    assertThat(capturedUrl).doesNotContain('%26auto');
    assertThat(capturedUrl).doesNotContain('%26session-byte-limit');

    assertApi('gtmOnSuccess').wasCalled();
- name: pixelId with special characters is URI-encoded
  code: |
    // Protects the other direction: if encodeUriComponent is removed from
    // around pixelId, an id with reserved chars would break the URL.
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({
      pixelCode: "abc 123",
      automaticMode: false,
      sessionLimit: 500
    });

    assertThat(capturedUrl).contains('id=abc%20123');
    assertThat(capturedUrl).doesNotContain('id=abc 123');
- name: Excluded lists and options appear in URL
  code: |-
    // Covers the option-building branches: each exclusion list, the
    // automaticMode=false branch of the ternary, and the byte limit.
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({
      pixelCode: "abc123",
      excludedIds: "foo,bar",
      excludedAttributes: "gclid",
      excludedInputTypes: "checkbox",
      automaticMode: false,
      sessionLimit: 750
    });

    assertThat(capturedUrl).contains('&skipped-input-ids=foo,bar');
    assertThat(capturedUrl).contains('&excluded-attributes=gclid');
    assertThat(capturedUrl).contains('&skipped-input-types=checkbox');
    assertThat(capturedUrl).contains('&auto=false');
    assertThat(capturedUrl).contains('&session-byte-limit=750');
- name: Advanced Matching is on by default, including for tags saved before the opt-out existed
  code: |-
    let urls = [];

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      urls.push(url);
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, advancedMatchingOptOutNames: false, sessionLimit: 4048 });
    // A tag saved before the opt-out box existed has no value for it.
    runCode({ pixelCode: "abc123", automaticMode: true, sessionLimit: 4048 });
    // A tag saved with the old opt-in box unticked: that box no longer exists, so it is ignored.
    runCode({ pixelCode: "abc123", automaticMode: true, advancedMatching: false, sessionLimit: 4048 });

    assertThat(urls.length).isEqualTo(3);
    assertThat(urls[0]).contains('&advanced-matching=true');
    assertThat(urls[1]).contains('&advanced-matching=true');
    assertThat(urls[2]).contains('&advanced-matching=true');
- name: Opting out of names leaves Advanced Matching out of the pixel URL
  code: |-
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, advancedMatchingOptOutNames: true, sessionLimit: 4048 });

    assertThat(capturedUrl.indexOf('advanced-matching')).isEqualTo(-1);
    // The pixel also reads names for Realtime events, so opting out excludes them outright.
    assertThat(capturedUrl).contains('&excluded-attributes=first_name,last_name');
- name: Opting out of names adds to the client's own exclusions
  code: |-
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, advancedMatchingOptOutNames: true, excludedAttributes: "gclid", sessionLimit: 4048 });

    assertThat(capturedUrl).contains('&excluded-attributes=gclid,first_name,last_name');
- name: Advanced Matching is left out of the pixel URL in manual mode
  code: |-
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: false, sessionLimit: 4048 });

    assertThat(capturedUrl.indexOf('advanced-matching')).isEqualTo(-1);
- name: Generate Meta IDs adds its option to the pixel URL
  code: |-
    let capturedUrl = null;
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, generateMetaIds: true, sessionLimit: 4048 });

    assertThat(capturedUrl).contains('&generate-meta-ids=true');
- name: Generate Meta IDs is left out of the pixel URL when unticked or missing
  code: |-
    let urls = [];
    mock('injectScript', (url, onSuccess) => {
      urls.push(url);
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, generateMetaIds: false, sessionLimit: 4048 });
    // A tag saved before the option existed has no value for it.
    runCode({ pixelCode: "abc123", automaticMode: true, sessionLimit: 4048 });

    assertThat(urls.length).isEqualTo(2);
    assertThat(urls[0].indexOf('generate-meta-ids')).isEqualTo(-1);
    assertThat(urls[1].indexOf('generate-meta-ids')).isEqualTo(-1);
- name: Generate Meta IDs is left out of the pixel URL without ad_storage consent
  code: |-
    adStorageGranted = false;
    let capturedUrl = null;
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({ pixelCode: "abc123", automaticMode: true, generateMetaIds: true, sessionLimit: 4048 });

    assertThat(capturedUrl.indexOf('generate-meta-ids')).isEqualTo(-1);
    assertApi('gtmOnSuccess').wasCalled();
- name: Wait for consent holds Boost back until the visitor accepts on the same page
  code: |-
    // GTM never fires a consent-blocked tag again when consent arrives later, so the
    // template has to do the waiting itself.
    adStorageGranted = false;
    adUserDataGranted = false;
    let urls = [];
    let stubInstalls = 0;
    mock('injectScript', (url, onSuccess) => { urls.push(url); onSuccess(); });
    mock('setInWindow', (name) => { if (name === 'Switch') stubInstalls++; return true; });

    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: true, sessionLimit: 4048 });

    assertThat(urls.length).isEqualTo(0);
    assertThat(stubInstalls).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();

    adStorageGranted = true;
    adUserDataGranted = true;
    consentListeners.forEach((entry) => entry[1](entry[0], true));

    assertThat(urls.length).isEqualTo(1);
    assertThat(stubInstalls).isEqualTo(1);
- name: Wait for consent needs every consent type before it loads
  code: |-
    adStorageGranted = false;
    adUserDataGranted = false;
    let injectCount = 0;
    mock('injectScript', (url, onSuccess) => { injectCount++; onSuccess(); });

    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: true, sessionLimit: 4048 });

    adStorageGranted = true;
    consentListeners.filter((entry) => entry[0] === 'ad_storage').forEach((entry) => entry[1](entry[0], true));
    assertThat(injectCount).isEqualTo(0);

    adUserDataGranted = true;
    consentListeners.filter((entry) => entry[0] === 'ad_user_data').forEach((entry) => entry[1](entry[0], true));
    assertThat(injectCount).isEqualTo(1);
- name: Wait for consent loads at once when consent is already granted
  code: |-
    let injectCount = 0;
    mock('injectScript', (url, onSuccess) => { injectCount++; onSuccess(); });

    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: true, sessionLimit: 4048 });

    assertThat(injectCount).isEqualTo(1);
    assertThat(consentListeners.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
- name: Wait for consent listens once however often the tag fires, and loads once
  code: |-
    // "Once per event" re-enters the tag on every dataLayer event while it waits.
    adStorageGranted = false;
    let injectCount = 0;
    mock('injectScript', (url, onSuccess) => { injectCount++; onSuccess(); });
    const waitingData = { pixelCode: "abc123", automaticMode: true, waitForConsent: true, sessionLimit: 4048 };

    runCode(waitingData);
    runCode(waitingData);
    runCode(waitingData);

    assertThat(consentListeners.length).isEqualTo(2);

    adStorageGranted = true;
    consentListeners.forEach((entry) => entry[1](entry[0], true));

    assertThat(injectCount).isEqualTo(1);
- name: Wait for consent carries Generate Meta IDs once consent arrives
  code: |-
    adStorageGranted = false;
    let capturedUrl = null;
    mock('injectScript', (url, onSuccess) => { capturedUrl = url; onSuccess(); });

    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: true, generateMetaIds: true, sessionLimit: 4048 });

    adStorageGranted = true;
    consentListeners.forEach((entry) => entry[1](entry[0], true));

    assertThat(capturedUrl).contains('&generate-meta-ids=true');
- name: A tag without Wait for consent loads whatever the consent state
  code: |-
    // Every tag saved before the option existed has no value for it. Those tags are
    // gated by the container, if at all, and must keep loading as they always have.
    adStorageGranted = false;
    adUserDataGranted = false;
    let injectCount = 0;
    mock('injectScript', (url, onSuccess) => { injectCount++; onSuccess(); });

    runCode({ pixelCode: "abc123", automaticMode: true, sessionLimit: 4048 });
    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: false, sessionLimit: 4048 });

    assertThat(injectCount).isEqualTo(2);
    assertThat(consentListeners.length).isEqualTo(0);
- name: Custom pixelUrl overrides default domain
  code: |-
    let capturedUrl = null;

    mock('copyFromWindow', () => undefined);
    mock('setInWindow', () => true);
    mock('injectScript', (url, onSuccess) => {
      capturedUrl = url;
      onSuccess();
    });

    runCode({
      pixelCode: "abc123",
      pixelUrl: "pixel.clientwebsite.com",
      automaticMode: true,
      sessionLimit: 500
    });

    assertThat(capturedUrl).contains('https://pixel.clientwebsite.com/pixel.js');
    assertThat(capturedUrl).doesNotContain('api.s10h.io');
- name: Queue logs suppressed without sg_debug=1
  code: |
    // No sg_debug=1 in the URL -> queue logs must not appear in console.
    // Existing non-queue logs (Loaded:, Scripts to embed:, Switch Boost embedded)
    // still fire so this also guards against accidentally gating them too.
    const loggedLines = [];
    let installedSwitch = null;

    mock('getUrl', (component) => component === 'query' ? '' : '');

    mock('logToConsole', function () {
      const args = [];
      for (let i = 0; i < arguments.length; i++) args.push(arguments[i]);
      loggedLines.push(args);
    });

    mock('copyFromWindow', (key) => key === 'Switch' ? installedSwitch : undefined);
    mock('setInWindow', (key, value) => {
      if (key === 'Switch') installedSwitch = value;
      return true;
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({ pixelCode: "test_pixel_id" });

    // Trigger a stub call to exercise the per-call buffering branch.
    installedSwitch.sendEvent('api-key', 'pipeline-A', { foo: 'bar' });

    const startsWith = (args, prefix) =>
      args.length > 0 && typeof args[0] === 'string' && args[0].indexOf(prefix) === 0;

    // Zero [queue] lines should reach the console.
    const queueLines = loggedLines.filter((a) => startsWith(a, '[queue]'));
    assertThat(queueLines.length).isEqualTo(0);

    // Existing non-queue logs are unaffected — at least one "Loaded:" got through.
    const loadedLines = loggedLines.filter((a) => a[0] === 'Loaded:');
    assertThat(loadedLines.length).isEqualTo(1);

    assertApi('gtmOnSuccess').wasCalled();
- name: Queue logs fire when sg_debug=1 is set
  code: |-
    // sg_debug=1 in the URL -> queue logs must fire. Verifies the fresh-install
    // branch log and the per-call buffering log both make it to logToConsole.
    const loggedLines = [];
    let installedSwitch = null;

    mock('getUrl', (component) => component === 'query' ? 'sg_debug=1' : '');


    mock('logToConsole', function () {
      const args = [];
      for (let i = 0; i < arguments.length; i++) args.push(arguments[i]);
      loggedLines.push(args);
    });

    mock('copyFromWindow', (key) => key === 'Switch' ? installedSwitch : undefined);
    mock('setInWindow', (key, value) => {
      if (key === 'Switch') installedSwitch = value;
      return true;
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({ pixelCode: "test_pixel_id" });

    // Trigger a stub call so we can verify [queue] buffering fires with args.
    installedSwitch.sendEvent('api-key', 'pipeline-A', { foo: 'bar' });

    const startsWith = (args, prefix) =>
      args.length > 0 && typeof args[0] === 'string' && args[0].indexOf(prefix) === 0;

    // Fresh-install branch fired exactly once with the 11-method count.
    const installLines = loggedLines.filter((a) => startsWith(a, '[queue] stub installed'));
    assertThat(installLines.length).isEqualTo(1);
    assertThat(installLines[0][0]).isEqualTo('[queue] stub installed (12 methods)');

    // Per-call buffering fired with the method name as the second arg and the
    // caller's args as the third arg (preserves PII-in-debug behavior).
    const bufferingLines = loggedLines.filter((a) => startsWith(a, '[queue] buffering'));
    assertThat(bufferingLines.length).isEqualTo(1);
    assertThat(bufferingLines[0][1]).isEqualTo('sendEvent');
    assertThat(bufferingLines[0][2][0]).isEqualTo('api-key');

    assertApi('gtmOnSuccess').wasCalled();
- name: createQueue is called with __sgQueue
  code: |-
    let createQueueName;
    mock('createQueue', (name) => { createQueueName = name; return function () {}; });

    runCode(mockData);

    assertThat(createQueueName).isEqualTo('__sgQueue');
- name: Stub no longer has __queue (regression guard for closure-array reintroduction)
  code: |-
    let installedStub;
    mock('setInWindow', (name, value) => { installedStub = value; return true; });

    runCode(mockData);

    // The old closure-array pattern attached __queue directly to the stub. The
    // new pattern uses window.__sgQueue (via createQueue) so the stub must NOT
    // carry __queue — otherwise pixel.js's legacy-fallback drain path would
    // double-read the same entries.
    assertThat(installedStub.__queue).isEqualTo(undefined);
- name: Stub methods push via createQueue's push function
  code: |
    let installedStub;
    const pushed = [];
    mock('setInWindow', (name, value) => { installedStub = value; return true; });
    mock('createQueue', (name) => function (entry) { if (name === '__sgQueue') pushed.push(entry); });

    runCode(mockData);

    installedStub.sendTemplateEvent({ apiKey: 'k', pipelineId: 'p' });
    installedStub.transactionId();

    assertThat(pushed.length).isEqualTo(2);
    assertThat(pushed[0][0]).isEqualTo('sendTemplateEvent');
    assertThat(pushed[1][0]).isEqualTo('transactionId');
- name: Stub buffers sendKnownCapture with its raw arguments
  code: |-
    // A "Send known email and phone" tag fires on a form submit that can beat
    // pixel.js to the page, so the stub must accept its call and keep the raw
    // values for pixel.js to hash on replay.
    let installedStub;
    const pushed = [];
    mock('setInWindow', (name, value) => { installedStub = value; return true; });
    mock('createQueue', (name) => function (entry) { if (name === '__sgQueue') pushed.push(entry); });

    runCode(mockData);

    installedStub.sendKnownCapture('jane@example.com', '(415) 555-2671', 'US');

    assertThat(pushed.length).isEqualTo(1);
    assertThat(pushed[0][0]).isEqualTo('sendKnownCapture');
    assertThat(pushed[0][1]).isEqualTo(['jane@example.com', '(415) 555-2671', 'US']);
- name: Stub install order createQueue and setInWindow both happen before injectScript
  code: |-
    const calls = [];
    mock('setInWindow', (name) => { if (name === 'Switch') calls.push('setInWindow'); return true; });
    mock('createQueue', () => { calls.push('createQueue'); return function () {}; });
    mock('injectScript', (url, onSuccess) => { calls.push('injectScript'); onSuccess(); });

    runCode(mockData);

    // Both halves of the stub install must complete before pixel.js download
    // starts — otherwise the brief window between injectScript and the stub
    // being installed would drop calls.
    const setInWindowIdx = calls.indexOf('setInWindow');
    const createQueueIdx = calls.indexOf('createQueue');
    const injectScriptIdx = calls.indexOf('injectScript');

    assertThat(setInWindowIdx).isGreaterThan(-1);
    assertThat(createQueueIdx).isGreaterThan(-1);
    assertThat(setInWindowIdx).isLessThan(injectScriptIdx);
    assertThat(createQueueIdx).isLessThan(injectScriptIdx);
- name: Stub install skipped when window __sgReady is true (real Switch already loaded)
  code: |-
    // This scenario used to mock copyFromWindow('Switch') as returning a plain
    // { __sgReady: true } and assert the guard skipped. A plain object copies
    // fine across the sandbox, so the guard passed here and failed in
    // production, where copyFromWindow returns undefined for a class instance
    // with private fields. That mock is why a stub shipped that could replace a
    // fully loaded Switch. It now returns undefined for 'Switch' — production
    // truth — and the guard reads the plain boolean pixel.js publishes instead.
    let setInWindowCalled = false;
    let createQueueCalled = false;
    mock('copyFromWindow', (name) => {
      if (name === 'Switch') return undefined;
      if (name === '__sgReady') return true;
    });
    mock('setInWindow', () => { setInWindowCalled = true; return true; });
    mock('createQueue', () => { createQueueCalled = true; return function () {}; });

    runCode(mockData);

    assertThat(setInWindowCalled).isEqualTo(false);
    assertThat(createQueueCalled).isEqualTo(false);
- name: Stub is installed only once per page even when the tag fires repeatedly
  code: |-
    // GTM's default tag firing option is "Once per event", so Boost re-enters on
    // every dataLayer event. Before the templateStorage guard the second run
    // called setInWindow again, which on a page where pixel.js had already
    // drained replaced the real Switch with a buffering stub that nothing would
    // ever drain — injectScript's cacheKey stops pixel.js re-executing.
    let setInWindowCount = 0;
    mock('setInWindow', (name) => {
      if (name === 'Switch') setInWindowCount++;
      return true;
    });

    runCode(mockData);
    runCode(mockData);
    runCode(mockData);

    assertThat(setInWindowCount).isEqualTo(1);
- name: Repeat fires still reach embedScripts and gtmOnSuccess
  code: |-
    // The early return lives inside installSwitchStub(), not at the top of the
    // tag. Turning it into a whole-tag exit would break Set-up Tag sequencing on
    // every container that uses Boost that way.
    let injectCount = 0;
    mock('injectScript', (url, onSuccess) => { injectCount++; onSuccess(); });

    runCode(mockData);
    runCode(mockData);

    assertThat(injectCount).isEqualTo(2);
    assertApi('gtmOnSuccess').wasCalled();
- name: Setup publishes the event ID before the pixel has loaded
  code: |-
    // Other vendors' tags read sg-transaction-id as their event ID on the client's own
    // trigger, whether or not pixel.js has arrived. The pixel adopts an ID it finds.
    mock('injectScript', () => {});

    runCode(mockData);

    assertThat(dataLayerPushes.length).isEqualTo(1);
    assertThat(dataLayerPushes[0]['sg-transaction-id']).isGreaterThan(0);
- name: Setup publishes the event ID while it waits for consent
  code: |-
    adStorageGranted = false;
    mock('injectScript', () => {});

    runCode({ pixelCode: "abc123", automaticMode: true, waitForConsent: true, sessionLimit: 4048 });

    assertThat(dataLayerPushes.length).isEqualTo(1);

    adStorageGranted = true;
    consentListeners.forEach((entry) => entry[1](entry[0], true));

    assertThat(dataLayerPushes.length).isEqualTo(1);
- name: Setup publishes one event ID however often the tag fires
  code: |-
    // A second ID would be the one GTM variables read, and not the one the pixel sends.
    runCode(mockData);
    runCode(mockData);
    runCode(mockData);

    assertThat(dataLayerPushes.length).isEqualTo(1);
- name: Setup keeps an event ID that is already on the page
  code: |-
    // Another container's Setup tag, or a pixel loaded outside GTM, got there first.
    mock('copyFromWindow', (key) => key === 'dataLayer'
      ? [{ event: 'gtm.js' }, { 'sg-transaction-id': 4242 }]
      : undefined);

    runCode(mockData);

    assertThat(dataLayerPushes.length).isEqualTo(0);
- name: Setup publishes no event ID once the pixel has loaded
  code: |-
    // A loaded pixel has fixed its own ID, and that push may not have reached GTM yet.
    mock('copyFromWindow', (key) => key === '__sgReady' ? true : undefined);

    runCode(mockData);

    assertThat(dataLayerPushes.length).isEqualTo(0);
- name: Send known email and phone publishes no event ID
  code: |-
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: 'visitor@example.com' });

    assertThat(dataLayerPushes.length).isEqualTo(0);
- name: A tag saved before Tag Type existed still runs Setup
  code: |-
    // mockData has no tagType, like every Boost tag already in a container.
    let injected = false;
    mock('injectScript', (url, onSuccess) => { injected = true; onSuccess(); });

    runCode(mockData);

    assertThat(injected).isTrue();
    // Its only call into the page is handing its settings to the pixel, not a known capture.
    assertThat(windowCalls.length).isEqualTo(1);
    assertThat(windowCalls[0][0]).isEqualTo('Switch.applySetupSettings');
    assertApi('gtmOnSuccess').wasCalled();
- name: Known capture sends the email, phone and country to the pixel
  code: |-
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: 'jane@example.com', phone: '(415) 555-2671', phoneCountry: 'GB' });

    assertThat(windowCalls.length).isEqualTo(1);
    assertThat(windowCalls[0]).isEqualTo(['Switch.sendKnownCapture', 'jane@example.com', '(415) 555-2671', 'GB']);
    assertApi('gtmOnSuccess').wasCalled();
- name: Known capture passes values through raw, including a numeric phone
  code: |-
    // Hashing belongs to pixel.js so it matches automatic mode; the tag must
    // not lowercase, trim or hash anything itself.
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: ' Jane.Doe@Gmail.com ', phone: 4155552671 });

    assertThat(windowCalls[0][0]).isEqualTo('Switch.sendKnownCapture');
    assertThat(windowCalls[0][1]).isEqualTo(' Jane.Doe@Gmail.com ');
    assertThat(windowCalls[0][2]).isEqualTo(4155552671);
    assertThat(windowCalls[0][3]).isUndefined();
- name: Known capture leaves a blank country undefined so the pixel uses its default
  code: |-
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: 'jane@example.com', phone: '', phoneCountry: '' });

    assertThat(windowCalls[0][3]).isUndefined();
- name: Known capture sends with only a phone
  code: |-
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: '', phone: '(415) 555-2671' });

    assertThat(windowCalls.length).isEqualTo(1);
    assertApi('gtmOnSuccess').wasCalled();
- name: Known capture succeeds without sending when both values are empty
  code: |-
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: '', phone: undefined });

    assertThat(windowCalls.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Known capture fails without sending when no Setup tag has run
  code: |-
    // The shared setup's copyFromWindow returns undefined for everything, so
    // there is no __sgQueue on this page.
    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    assertThat(windowCalls.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Known capture sends when pixel loaded outside GTM with no Setup tag
  code: |-
    // pixel.js publishes __sgReady wherever it is installed, but only a Setup
    // tag creates __sgQueue, so a site loading pixel.js directly has no queue.
    mock('copyFromWindow', (key) => key === '__sgReady' ? true : undefined);

    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    assertThat(windowCalls.length).isEqualTo(1);
    assertThat(windowCalls[0][0]).isEqualTo('Switch.sendKnownCapture');
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Known capture never installs the stub or loads the pixel
  code: |-
    let stubInstalled = false;
    let injected = false;
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);
    mock('setInWindow', () => { stubInstalled = true; return true; });
    mock('injectScript', (url, onSuccess) => { injected = true; onSuccess(); });

    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    assertThat(stubInstalled).isFalse();
    assertThat(injected).isFalse();
- name: Known capture names the loaded Switch under sg_debug=1
  code: |-
    const logged = [];
    mock('getUrl', (component) => component === 'query' ? 'sg_debug=1' : '');
    mock('logToConsole', function (m) { logged.push(m); });
    mock('copyFromWindow', (key) => {
      if (key === '__sgQueue') return [];
      if (key === '__sgReady') return true;
      return undefined;
    });

    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    const dispatched = logged.filter((m) => m.indexOf('dispatched to') !== -1);
    assertThat(dispatched.length).isEqualTo(1);
    assertThat(dispatched[0]).contains('the loaded Switch');
- name: Known capture names the pre-load queue under sg_debug=1
  code: |-
    const logged = [];
    mock('getUrl', (component) => component === 'query' ? 'sg_debug=1' : '');
    mock('logToConsole', function (m) { logged.push(m); });
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    const dispatched = logged.filter((m) => m.indexOf('dispatched to') !== -1);
    assertThat(dispatched.length).isEqualTo(1);
    assertThat(dispatched[0]).contains('the pre-load queue');
    // A queued call is pending, not failed.
    assertApi('gtmOnSuccess').wasCalled();
- name: Known capture dispatch log is silent without sg_debug=1
  code: |-
    const logged = [];
    mock('logToConsole', function (m) { logged.push(m); });
    mock('copyFromWindow', (key) => key === '__sgQueue' ? [] : undefined);

    runCode({ tagType: 'knownCapture', email: 'jane@example.com' });

    const dispatched = logged.filter((m) => m.indexOf('dispatched to') !== -1);
    assertThat(dispatched.length).isEqualTo(0);
- name: Setup hands its settings to the pixel once the pixel has loaded
  code: |-
    // A Realtime or Secure Session Data tag can load pixel.js first under the same cacheKey, so
    // this tag's URL never loads. GTM still calls back once pixel.js is on the page, and the
    // settings go over then, in the same form as the URL.
    let injectedUrl = null;
    mock('injectScript', (url, onSuccess) => { injectedUrl = url; onSuccess(); });

    runCode({
      pixelCode: 'abc123',
      automaticMode: true,
      advancedMatchingOptOutNames: true,
      excludedAttributes: ['ipaddress'],
      sessionLimit: 2000
    });

    const settings = 'id=abc123&excluded-attributes=ipaddress,first_name,last_name&auto=true&session-byte-limit=2000';
    assertThat(injectedUrl).isEqualTo('https://api.s10h.io/pixel.js?' + settings);
    assertThat(windowCalls).isEqualTo([['Switch.applySetupSettings', settings]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Setup hands over manual mode, so a pixel another tag started stops reading forms
  code: |-
    runCode({ pixelCode: 'abc123', automaticMode: false, sessionLimit: 4000 });

    assertThat(windowCalls).isEqualTo([['Switch.applySetupSettings', 'id=abc123&auto=false&session-byte-limit=4000']]);
- name: Setup hands nothing over when the pixel fails to load
  code: |-
    // A failed load only logs, as before this change; what matters here is that no settings go to a
    // pixel that isn't there.
    mock('injectScript', (url, onSuccess, onFailure) => { onFailure(); });

    runCode(mockData);

    assertThat(windowCalls.length).isEqualTo(0);
- name: Setup waiting for consent hands its settings over only once consent is granted
  code: |-
    adStorageGranted = false;
    runCode({ pixelCode: 'abc123', automaticMode: true, sessionLimit: 4000, waitForConsent: true });
    assertThat(windowCalls.length).isEqualTo(0);

    adStorageGranted = true;
    consentListeners.forEach((entry) => entry[1]());

    assertThat(windowCalls.length).isEqualTo(1);
    assertThat(windowCalls[0][0]).isEqualTo('Switch.applySetupSettings');
- name: Stub buffers applySetupSettings like any other queueable method
  code: |-
    // Keeps the stub's list in step with QUEUEABLE_METHODS in pixel/src/eventQueue.ts.
    let installedStub;
    const pushed = [];
    mock('setInWindow', (name, value) => { installedStub = value; return true; });
    mock('createQueue', (name) => function (entry) { if (name === '__sgQueue') pushed.push(entry); });

    runCode(mockData);

    installedStub.applySetupSettings('id=abc123&auto=true');

    assertThat(pushed).isEqualTo([['applySetupSettings', ['id=abc123&auto=true']]]);
setup: |
  const mockData = {
    pixelCode: 'test-pixel-id',
    pixelUrl: '',
    excludedIds: '',
    excludedInputTypes: '',
    excludedAttributes: '',
    automaticMode: true,
    sessionLimit: 4000
  };
  // Scenarios set this to false to deny ad_storage.
  let adStorageGranted = true;

  mock('getUrl', () => '');
  let adUserDataGranted = true;
  mock('isConsentGranted', (type) => {
    if (type === 'ad_storage') return adStorageGranted;
    if (type === 'ad_user_data') return adUserDataGranted;
    return true;
  });
  // Scenarios play a consent change by calling these. Each entry is [type, listener].
  const consentListeners = [];
  mock('addConsentListener', (type, listener) => { consentListeners.push([type, listener]); });
  mock('copyFromWindow', () => undefined);
  mock('setInWindow', () => true);
  // Everything the tag pushes to the page's dataLayer, for scenarios about the event ID.
  const dataLayerPushes = [];
  mock('createQueue', (name) => function (entry) {
    if (name === 'dataLayer') dataLayerPushes.push(entry);
  });
  mock('injectScript', (url, onSuccess) => { onSuccess(); });
  mock('logToConsole', () => {});

  // Record each callInWindow as [path, ...args] so known-capture scenarios can
  // assert on exactly what reached the pixel.
  const windowCalls = [];
  mock('callInWindow', function () {
    const call = [];
    for (let i = 0; i < arguments.length; i++) call.push(arguments[i]);
    windowCalls.push(call);
  });

  // The Tests runner does NOT reset real template storage between scenarios —
  // verified: leaving it real made the first runCode set the install key, and
  // every later scenario that asserts on a stub install then failed with
  // "Can't read property sendEvent of null". installSwitchStub() now depends on
  // that key, so each scenario needs its own store.
  //
  // mockObject, not mock: mock() takes a return value or a replacement function,
  // so an object whose properties are functions loses them and you get
  // "TypeError: Object has no 'getItem' property". mockObject exists for
  // object-shaped APIs like this one.
  //
  // `setup` runs before each scenario, so `store` is fresh every time.
  let store = {};
  mockObject('templateStorage', {
    getItem: function (k) { return store[k]; },
    setItem: function (k, v) { store[k] = v; },
    removeItem: function (k) { store[k] = undefined; },
    clear: function () { store = {}; }
  });


___NOTES___

Created on 8/9/2024, 2:29:54 PM


