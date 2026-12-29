# Bug log

| # | Complaint(s) | Symptom (what people saw) | Root cause (file, function, why it was wrong) | Fix | Test that proves it |
|---|---|---|---|---|---|
| 1 | C2 | Saturday 11 PM slot was missing from the booking website. | `src/slots.js` — `openHours()`: the logic used the regular closing time instead of the late closing time for Friday and Saturday. | Used the venue's late closing time when the weekday is listed in `lateClose.days`. | VN-C1 on a Saturday also has the late 23:00 slot. |
| 2 | C3 | Thursday 5 PM booking was charged ₹800 instead of ₹1,400. | `src/pricing.js` — `priceFor()`: the condition `hour > 17` excluded 5 PM. | Changed the condition to `hour >= 17`. | weekday box cricket: off-peak before 17:00, peak from 17:00. |
| 3 | C5 | Indian mobile numbers entered with +91 were rejected. | `src/phone.js` — `normalisePhone()`: validation accepted only 10-digit numbers without country codes. | Added normalization to remove +91, 91, or leading 0 before validation. | one phone number may hold at most 2 slots at a time, however it is written; invalid phone numbers are refused with 400 INVALID_PHONE. |

## The migration I added

The starter project includes `db/migrations/001_create_tables.sql`. It creates two tables: `holds` for temporary reservations and `bookings` for confirmed bookings. It also creates indexes for slot and phone lookups.

The migration is applied by `src/db.js`, which tracks applied migrations in `schema_migrations` and runs new migrations inside a transaction.

A JavaScript-only check cannot reliably prevent two simultaneous requests from creating conflicting bookings. Database-level constraints and transaction-based checks are needed to protect shared booking data.
## Replay results

## Replay results

## Replay results

- Self-check day 2026-11-28: 101 response(s) differ from what was expected. The final reported mismatch was: lines 91-93 (burst b4, VN-C1-2026-12-05-21): expected [201, 409 SLOT_TAKEN, 409 SLOT_TAKEN] got [201, 201, 201].
- Proof day 2026-12-05: fingerprint 97e57d07c7
## One thing I learned

I learned how small mistakes in booking logic can affect customers. I also learned how to read customer complaints, identify root causes, fix JavaScript code, run tests, and upload changes to GitHub.