# ARKWELL · Bio-AI Health Check booking form

Booking form for the Bio-AI Health Assessment, in the ARKWELL brand
(ARKWELL in partnership with SuperShyft).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The live form. Drop-in replacement for the current booking page on the SuperShyft backend. |
| `what-to-expect.html` | The full guide: fasting, what's tested, the in-app health assessment, the Bio-AI report, consults, rescheduling and who sees results. Linked from the form. |
| `images/` | Screens used on `what-to-expect.html`: two from this booking form (`book-*.webp`) and one per health assessment section from the app (`assess-*.webp`) the app home screen with the report (`report-*.webp`). Keep this folder next to `what-to-expect.html`. |
| `preview.html` | Self-contained interactive mockup of both pages (switch with `#book` / `#what-to-expect`). Time slots are simulated and nothing is submitted. Fonts are embedded, so it opens offline. |

## How `index.html` talks to the backend

Unchanged endpoints:

- `GET /api/config/minimum_days_ahead` → `{ "minimum_days_ahead": 2 }`
- `GET /api/time_slots?date=YYYY-MM-DD` → `{ "success": true, "time_slots": [{ "time", "display_time", "available" }] }` (no seat counts: slots only show as "Available")
- `POST /submit_booking` (form-encoded)

Fields posted:

`first_name`, `last_name`, `phone`, `email`, `age`, `gender` (`M` / `F`),
`address_line1`, `address_line2`, `city`, `pin_code`,
`address` (line 1 + line 2 + city joined with ", ", for backwards compatibility),
`appointment_date` (`YYYY-MM-DD`), `time_slot` (e.g. `07:00`),
`consent` (`yes`: the consent box must be ticked to book; new field).

`reference` (Referred by) is no longer sent.

All fields are required, including the consent box. Validation matches the previous form:
names are letters only, phone is exactly 10 digits (digits only), age is 18 to 100, pincode is 6 digits.

## Booking window

Only 6 days can be picked in the calendar, starting from the first bookable day
(today + `minimum_days_ahead` from the server). With the default of 2 days,
on the 9th the 11th to the 16th are open and every other date is disabled.

Time slots show only the start and end time (e.g. "6:00 – 7:00 AM"), with no
availability label. The API's `HH:MM:SS` times are shown as hours and minutes.
Change `bookableDays` in `index.html` to widen or narrow the window.

## Brand

- Colours: Sangria `#6B1E2E`, Butter `#F4DF8B` (only on Sangria), Linen `#F8F1E7`, Ink `#2A1418`, Lagoon `#1E5468`
- Fonts: Tanker (headlines, always capitals) and Supreme (everything else), from fontshare.com.
  `index.html` loads each family with its own `<link>`: Fontshare returns the wrong font when both are in one request.
- The ARKWELL wordmark is set in Tanker. Swap in the official logo file when available.

## Tests in the package

The guide lists the 8 test groups in the package, 71 tests in all: Liver Profile (12), Kidney Function with K (12), Thyroid Profile (3), Lipid Profile (9), Complete Hemogram (25), Vitamin Profile (2), Diabetes Profile Pro (3) and Iron Studies with Ferritin (5). Update `what-to-expect.html` if the package changes.

## Support

The form and the guide both point people to support@supershyft.com for questions about bookings, reports and consults, and to harsh@thearkwell.com for anything else. Both addresses are also in the footer.

## Content to confirm

These are placeholders until the real details are in:

- Every step on `what-to-expect.html` now uses real screens or simple timelines: the booking form (step 1), the 5 assessment sections (step 4), and the SuperShyft app home screen shown as two screens, top and scrolled (step 5). Steps 2, 3 and 6 use simple timelines. If the app design changes, replace the matching file in `images/`.
- Rescheduling and cancelling (sample collection and consults) is described as Profile → All Appointments in the SuperShyft app.
- Consults: people don't choose an expert. When the report is ready, the app shows a pop-up to book doctor and nutritionist consults, and an expert is assigned to the chosen slot.
- The consent wording and the "who sees your results" list should be checked by whoever owns privacy and legal.
