# Community Event Portal (HTML + CSS + JavaScript)

A local community event portal that lets users explore upcoming events, register, leave feedback, and view an event gallery. The project also includes a complete **MySQL** database schema + **25 SQL exercises** for practicing joins, subqueries, grouping, and date/time queries.

---

## Project Structure

- **`index.html`** – Main front-end UI (single-page layout)
- **`styles.css`** – Professional light-themed UI styling
- **`main.js`** – Client-side JS for events rendering, filtering, and form interactions
- **`help.html`** – Help page
- **`Database/`** – SQL scripts
  - **`schema.sql`** – Creates DB, tables, constraints, and sample data
  - **`exercises.sql`** – 25 solved SQL exercises
  - **`README.md`** – Database usage notes

---

## Features

### UI/UX
- Modern navigation bar + responsive layout
- Clean light background theme
- Animated sections and interactive cards

### Front-end
- Event search + category filter
- Event registration form (client-side demo confirmation)
- Feedback form validation (client-side)
- Geolocation “nearby events” (client-side)

---

## Database (MySQL)

### Requirements
- MySQL Server 8.x
- MySQL client (CLI)

### Run `schema.sql`
In MySQL client:

```sql
SOURCE d:/Cognizant Nurture/Community Event Portal/Database/schema.sql;
USE community_portal;
SHOW TABLES;
```

### Run `exercises.sql`
```sql
SOURCE d:/Cognizant Nurture/Community Event Portal/Database/exercises.sql;
```

---

## How to Run the Website

1. Open **`index.html`** in a browser (Chrome recommended).
2. The page is static and runs fully on the client.

---

## Notes
- The website is currently a front-end demo; it does not directly connect to MySQL from the browser.
- SQL scripts are provided for database practice and validation.

---

## Developer
**Sourish Dey**  
23051223, KIIT University

Portfolio: https://sourishdeyportfolio.vercel.app/

