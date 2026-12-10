# SIP Arts Foundation email media

Public image hosting for SIP Arts Foundation, Inc. email graphics, newsletters, advocacy alerts and event promotions. Files here are public and stay at the same address for as long as this repository stays public.

## Folders

- `alerts/YEAR/` action alerts
- `newsletters/YEAR/` newsletters
- `events/YEAR/` event promotions
- `graphics/YEAR/` other email graphics
- `templates/` reusable email pieces: `footer.html` (standard footer) and `hero-image.html` (responsive image row)

## Permanent image address

```
https://raw.githubusercontent.com/SIP-Arts-Foundation-Inc/sip-email-media/main/FOLDER/YEAR/FILE.jpg
```

## Process

1. Run `scripts/publish.sh image.png alerts 2026-12-10-short-name`. It resizes to 1200px JPEG, commits, pushes and prints the URL.
2. Insert `templates/hero-image.html` into the Brevo campaign HTML with that URL and alt text.
3. End every campaign with `templates/footer.html`. Brevo fills in `{{ unsubscribe }}`. The same footer is saved in Brevo as template #59, "SIP Standard Footer".

Do not rename or delete files that have already been used in a sent email. That breaks the image in old emails.
