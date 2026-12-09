# ARKWELL · Bio-AI Health Check booking form

Booking form for the Bio-AI Health Assessment, in the ARKWELL brand
(ARKWELL in partnership with SuperShyft).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The live form. Drop-in replacement for the current booking page on the SuperShyft backend. |
| `preview.html` | Self-contained interactive mockup. Time slots are simulated and nothing is submitted. Fonts are embedded, so it opens offline. |

## How `index.html` talks to the backend

Unchanged endpoints:

- `GET /api/config/minimum_days_ahead` → `{ "minimum_days_ahead": 2 }`
- `GET /api/time_slots?date=YYYY-MM-DD` → `{ "success": true, "time_slots": [{ "time", "display_time", "available", "available_spots" }] }`
- `POST /submit_booking` (form-encoded)

Fields posted:

`first_name`, `last_name`, `phone`, `email`, `age`, `gender` (`M` / `F`),
`address_line1`, `address_line2`, `city`, `pin_code`,
`address` (line 1 + line 2 + city joined with ", ", for backwards compatibility),
`appointment_date` (`YYYY-MM-DD`), `time_slot` (e.g. `07:00`).

`reference` (Referred by) is no longer sent.

All fields are required. Validation matches the previous form:
names are letters only, phone is a 10-digit number or `+CC-number`, pincode is 6 digits.

## Booking window

Only 7 days can be picked in the calendar, starting from the first bookable day
(today + `minimum_days_ahead` from the server). With the default of 2 days,
on the 9th the 11th to the 17th are open and every other date is disabled.
Change `bookableDays` in `index.html` to widen or narrow the window.

## Brand

- Colours: Sangria `#6B1E2E`, Butter `#F4DF8B` (only on Sangria), Linen `#F8F1E7`, Ink `#2A1418`, Lagoon `#1E5468`
- Fonts: Tanker (headlines, always capitals) and Supreme (everything else), from fontshare.com.
  `index.html` loads each family with its own `<link>`: Fontshare returns the wrong font when both are in one request.
- The ARKWELL wordmark is set in Tanker. Swap in the official logo file when available.
