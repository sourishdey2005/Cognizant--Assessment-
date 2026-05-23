# Community Event Portal Database

MySQL Database for Community Event Portal.

## Files
- `schema.sql` - Database schema and sample data
- `exercises.sql` - 25 SQL exercises with solutions

## Schema

### Tables
1. **Users** - User information
2. **Events** - Event details with foreign key to organizer
3. **Sessions** - Event sessions with speakers
4. **Registrations** - User event registrations
5. **Feedback** - Event ratings and comments
6. **Resources** - PDF, image, link resources per event

## Usage

```sql
-- Import schema
mysql -u root -p < schema.sql

-- Run exercises
mysql -u root -p community_portal < exercises.sql
```

## Exercises
1-25 SQL queries covering JOINs, GROUP BY, subqueries, date functions, and more.