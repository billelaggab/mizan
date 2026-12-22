# Play Store listing

Ready-to-paste store listing text for all five supported languages. Play Console limits: **app name ≤ 30**, **short description ≤ 80**, **full description ≤ 4000**, **release notes ≤ 500** characters.

| Language | File | App name | Short | Full | What's new |
|---|---|---|---|---|---|
| English | [`en.md`](en.md) | 29 | 66 | 1701 | 129 |
| العربية | [`ar.md`](ar.md) | 29 | 56 | 1372 | 117 |
| Français | [`fr.md`](fr.md) | 26 | 65 | 1955 | 160 |
| Español | [`es.md`](es.md) | 28 | 65 | 1859 | 142 |
| Deutsch | [`de.md`](de.md) | 29 | 65 | 1920 | 142 |

## How to enter the listing

1. Play Console → **Grow → Store presence → Main store listing**.
2. Set the default language (English is recommended as the default; Arabic is the app's primary UI language and is added as a translation).
3. Paste the title, short description and full description from `en.md`.
4. Use **Manage translations** to add `ar`, `fr`, `es`, `de` and paste each file's fields.
5. Paste the **What's new** text when creating the first release (max 500 characters).

## Listing rules followed by these texts

- No utility provider, government body or third-party brand is named; the listing never claims official status.
- Every description carries the estimates-only disclaimer and the independence statement.
- No superlatives, rankings, "best", "No. 1", "free official" or keyword-stuffed titles.
- Ads and privacy are described accurately: free with AdMob banners, consent-gated, privacy options when required, no account and no personal details requested by the app.
- Links only to the public issue tracker (`https://github.com/billelaggab/mizan/issues`).

## Graphic assets checklist

Generated and committed in [`assets/`](assets/); the Android launcher icons (`mipmap-*/ic_launcher.png`) use the same brand mark.

- [x] **App icon**: [`assets/play_icon_512.png`](assets/play_icon_512.png) — `512 × 512` 24-bit PNG, full-bleed emerald gradient with the white balance glyph (Play applies its own mask; the legacy launcher icons use the same mark with rounded corners). Upload it in Play Console → **Main store listing → App icon**.
- [x] **Feature graphic (English)**: [`assets/feature_graphic_1024x500.png`](assets/feature_graphic_1024x500.png) — `1024 × 500` 24-bit PNG (no transparency), drawn with the bundled **Alyamama** font: brand name **Mizan**, tagline, `FREE • OFFLINE • 5 LANGUAGES` and the estimates-only disclaimer; no badges, ratings, store logos or misleading claims. Upload it in **Feature graphic**.
- [x] **Feature graphic (Arabic)**: [`assets/feature_graphic_ar_1024x500.png`](assets/feature_graphic_ar_1024x500.png) — `1024 × 500` 24-bit PNG, right-to-left composition in **Alyamama**: **ميزان**، «حاسبة الفواتير الذكية»، «مجاني • بدون إنترنت • 5 لغات» وتنبيه «تقدير فقط — ليست فاتورة رسمية». Use it for the Arabic store listing where localized graphics are supported (otherwise keep the English graphic as the shared asset).
- [x] **Phone screenshots**: 8 PNG files per language (24-bit RGB, 1080 × 2340, ~20:9 within Play's ≤ 2.3:1 phone limit), captured on a Redmi Note 8 (Android 11) from release build `1.0.0+1` with production AdMob IDs. Real UI only, no device frames or added claims. Files live in [`assets/screenshots/`](assets/screenshots/).
  - **Arabic** (`_ar`, UI in Arabic with the **Alyamama** font):
    1. [`phone_01_home_ar.png`](assets/screenshots/phone_01_home_ar.png) — home with hero banner, calculator cards and recent estimates
    2. [`phone_02_calculator_ar.png`](assets/screenshots/phone_02_calculator_ar.png) — electricity tariff and consumption input
    3. [`phone_03_electricity_result_ar.png`](assets/screenshots/phone_03_electricity_result_ar.png) — electricity estimate with progressive brackets and taxes
    4. [`phone_04_gas_input_ar.png`](assets/screenshots/phone_04_gas_input_ar.png) — gas volume and PCS input
    5. [`phone_05_gas_result_ar.png`](assets/screenshots/phone_05_gas_result_ar.png) — gas estimate breakdown
    6. [`phone_06_history_ar.png`](assets/screenshots/phone_06_history_ar.png) — saved estimates history
    7. [`phone_07_charts_ar.png`](assets/screenshots/phone_07_charts_ar.png) — monthly spending chart and energy mix
    8. [`phone_08_privacy_ar.png`](assets/screenshots/phone_08_privacy_ar.png) — in-app privacy policy
  - **English** (`_en`, same **Alyamama** font, with the home "Coming soon" badge layout fixed before capture):
    1. [`phone_01_home_en.png`](assets/screenshots/phone_01_home_en.png) — home with hero banner, calculator cards and recent estimates
    2. [`phone_02_calculator_en.png`](assets/screenshots/phone_02_calculator_en.png) — electricity tariff and consumption input
    3. [`phone_03_electricity_result_en.png`](assets/screenshots/phone_03_electricity_result_en.png) — electricity estimate with progressive brackets and taxes
    4. [`phone_04_gas_input_en.png`](assets/screenshots/phone_04_gas_input_en.png) — gas volume and PCS input
    5. [`phone_05_gas_result_en.png`](assets/screenshots/phone_05_gas_result_en.png) — gas estimate breakdown
    6. [`phone_06_history_en.png`](assets/screenshots/phone_06_history_en.png) — saved estimates history
    7. [`phone_07_charts_en.png`](assets/screenshots/phone_07_charts_en.png) — monthly spending chart and energy mix
    8. [`phone_08_privacy_en.png`](assets/screenshots/phone_08_privacy_en.png) — in-app privacy policy
- [ ] **7-inch and 10-inch tablet screenshots** (recommended): 2–8 landscape/portrait screenshots if tablet layouts are supported; the app is responsive and tested on narrow phones.
- [ ] **Optional promotional video**: a 30-second YouTube link if available (not required).

## Metadata answers outside the listing

- **App category**: Tools (utility/calculator). Finance is not used because the app does not provide financial accounts, payments or advice.
- **Tags**: calculator, utility bills, budget, charts, offline.
- **Contact details**: developer email address (required in Play Console; keep it monitored) and optional website/issue tracker `https://github.com/billelaggab/mizan/issues`.
