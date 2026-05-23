# TODO - Community Event Portal Database (MySQL)

- [x] Create/adjust database schema.sql to properly match the requested schema (users/events/sessions/registrations/feedback/resources)

- [ ] Fix constraints: organizer_id FK, NOT NULL where needed, and remove/replace invalid CHECK for MySQL if necessary
- [ ] Add missing SQL fixes for correct MySQL execution (including creating database and enabling FK checks)
- [ ] Ensure sample data inserts work without duplications
- [x] Fix/verify exercises.sql: correct queries for all 25 exercises and remove mismatches (e.g., date filtering logic)

- [x] Test: run schema.sql then exercises.sql using mysql client

- [ ] (Optional) Update Database/README.md with exact run steps

