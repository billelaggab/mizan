# Google Play — App content declarations

Answers for Play Console → **Policy → App content**. They match the app behavior at version `1.0.0+1`.

| Section | Answer | Notes |
|---|---|---|
| **Privacy policy** | `https://billelaggab.github.io/mizan/privacy-policy.html` | Hosted copy of `docs/privacy-policy.html` (enable GitHub Pages from `/docs`, see [release-checklist.md](release-checklist.md)). The same policy is available offline in-app via **Privacy policy** on the home screen. |
| **App access** | All functionality is available without special access | No login, no account, no credentials, no region lock. |
| **Ads** | **Yes, my app contains ads** | Google AdMob anchored adaptive banners on the home screen and at the end of the result breakdown. No interstitials or native ads. |
| **Content rating (IARC questionnaire)** | Category: **Utility / Tools** (reference: *Mizan* in the Play listing) | Answer **No** to violence, sexual content, nudity, profanity, alcohol/tobacco/drugs, gambling, user-generated content, social interaction, location sharing, personal info sharing and digital purchases. Answer **Yes** to "contains ads" if asked. Expected outcome: Everyone / PEGI 3 / USK 0 / IARC 3+. Complete the questionnaire in Play Console to receive the official certificate. |
| **Target audience** | **13+** (age bands 13–15, 16–17, 18+); not designed for children | The app is a general-audience utility with ads; it is not enrolled in the Families programme and does not target children under 13. The privacy policy states this explicitly. |
| **Advertising ID** | **Yes, uses advertising ID** | Used by Google Mobile Ads SDK for advertising/marketing, analytics and fraud prevention. Declared on the Data safety form under *Device or other IDs*. Users can reset/delete it in Android settings. |
| **Data safety** | See [data-safety.md](data-safety.md) | Approximate location, app interactions, crash logs, diagnostics, device or other IDs — collected and shared by Google Mobile Ads SDK; encrypted in transit. |
| **Government app** | **No** | Independent tool; not operated or commissioned by a government body. |
| **News app** | **No** | No news content. |
| **Health apps** | **No** | No health data or health features. |
| **Financial features** | **None** | The app estimates utility bills; it does not provide financial accounts, payments, lending, investment, insurance, crypto or advice. Store category is Tools. |
| **Permissions declarations** | None required | No SMS/Call Log, location, media, camera, microphone, contacts, calendar, Bluetooth, all-files access or package visibility (`QUERY_ALL_PACKAGES`) permissions. See [permissions.md](permissions.md). |
| **Account deletion** | Not applicable | No accounts are created. Local history can be deleted in-app or by uninstalling. |
| **Play Games / Families / Designed for tablets** | Not enrolled / optional | Tablet screenshots are recommended but the app is responsive and tested on narrow phones. |
| **Stores / other platforms** | Android only | Package `com.dzair.mizan`. |

## Policy statements that support these answers

- **Ads policy**: banners are clearly labelled *Advertisement* (localized, with semantic label), never cover content or buttons, and are not shown on empty/error states. Ads are requested only after UMP consent allows it.
- **Misrepresentation / impersonation**: the app is called **Mizan / ميزان**, uses its own brand mark, never presents itself as an official utility or government service, and never names any utility provider.
- **Deceptive behavior**: every result screen and the home footer show *Estimates only — not an official invoice*; the full calculation breakdown is shown.
- **User data**: no account, no developer server, no third-party analytics or crash SDKs; Data safety and privacy policy disclose the Google Mobile Ads SDK data collection.
