# Release notes

## 1.2.0 (11 December 2026)

### Added

- Recall: what happens when a payer withdraws from a purchase.

### Changed

- Recall: clearer wording on what the payer should expect.
- Recall diagram: the TIPS note now says that TIPS confirms the return.

### Removed

- Recall: the `WITH` code, which is not a reason for a recall by the originator PSP.

## 1.1.0 (11 December 2026)

### Added

- Recall page with the camt.056, pacs.004 and camt.029 sequence.
- `POST /payments/{paymentId}/recall` in the API reference.

### Changed

- Instant payment flow: Verification of Payee now appears before the payer authorises the payment.

## 1.0.0 (10 December 2026)

### Added

- Instant payment flow with the accepted path and the rejected path.
- API reference for payment initiation and payment status.
