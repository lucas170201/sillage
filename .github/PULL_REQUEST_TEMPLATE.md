## Summary

-

## Privacy check

- [ ] No journal data leaves the device except via explicit user export
- [ ] No new analytics / crash / ad SDKs touching journal content
- [ ] No secrets, keystores, or `.env` files in the diff

## Test plan

- [ ] `flutter analyze`
- [ ] `flutter test`
- [ ] Manual check on Android and/or iOS simulator when UI changed
