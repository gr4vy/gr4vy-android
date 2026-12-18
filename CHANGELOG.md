# Changelog

What changed in each release of the Gr4vy Embed SDK for Android. The Release workflow publishes a version's section as its GitHub release notes, and the [docs](https://docs.gr4vy.com/updates/android) show them. Add the section in the PR that bumps the version: see [RELEASE.md](RELEASE.md).

Each section uses some of these headings, in this order: `Breaking changes`, `Added`, `Changed`, `Fixed`. Every entry is a list item, written for a merchant's developer. Links may only go to `github.com/gr4vy` or `docs.gr4vy.com`.

## 2.2.1 - 2026-12-04

### Changed

- The SDK is now on Maven Central as `com.gr4vy:gr4vy-android`. Add `mavenCentral()` to your repositories and depend on `com.gr4vy:gr4vy-android:2.2.1`. JitPack still works with `com.github.gr4vy:gr4vy-android:v2.2.1`, so you don't need to change anything.

## 2.2.0 - 2026-09-21

### Added

- `Gr4vyEvent.TransactionFailed` has a new `responseCode` property with the decline reason, so you can show the buyer a specific message. It is `null` when the response doesn't include one.

## 2.1.0 - 2026-07-20

### Added

- `launch` takes an optional `approvalExpiresAt`, an ISO 8601 date-time string that sets when the buyer's approval of a transaction expires, for example for push payments.

## 2.0.0 - 2026-07-08

### Breaking changes

- The `store` parameter of `launch` is now a `Gr4vyStore` enum instead of a `String`. Replace `store = "true"` with `Gr4vyStore.TRUE`, and use `Gr4vyStore.FALSE`, `Gr4vyStore.ASK` or `Gr4vyStore.PRESELECT` for the other values. Code that passes a string no longer compiles.

### Fixed

- `store` set to true now stores the payment method. Before, the SDK sent the value as a string, and the payment method was not stored.

## 1.14.0 - 2026-06-01

### Added

- `launch` takes an optional `excludedMethods`, a list of payment methods to hide from the buyer.

## 1.13.2 - 2026-02-02

### Fixed

- The payment sheet no longer draws under the status bar and navigation bar when your app shows content edge to edge, which is the default on Android 15 and later.

## 1.13.1 - 2026-01-26

### Added

- `launch` takes an optional `installmentCount`, the number of installments the buyer has to pay.

## 1.13.0 - 2026-01-26

### Changed

- No changes to the SDK. The README now documents the `Gr4vyEvent.CardDetailsChanged` event that 1.12.0 added.

## 1.12.0 - 2025-07-10

### Breaking changes

- `Gr4vyEvent` has a new case, `CardDetailsChanged`. If your `onGr4vyEvent` has a `when` over `Gr4vyEvent` without an `else`, add a branch for it, or the app won't compile.

### Added

- `onGr4vyEvent` receives `Gr4vyEvent.CardDetailsChanged` when the buyer enters card details. It has the card's `bin`, `cardType` and `scheme`.

## 1.11.3 - 2025-03-11

### Added

- `CartItem` has an optional `sellerCountry`, the country of the seller of the item.

## 1.11.2 - 2025-02-18

### Changed

- No changes to the SDK. The README now documents `preselect` as a value for `store`.

## Older releases

Older releases are on [GitHub](https://github.com/gr4vy/gr4vy-android/releases).
