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
- Modern navigation bar with responsive mobile menu
- Welcome banner with animated heading and call-to-action buttons
- Clean light background theme with gradient effects
- Animated sections with fade-in and slide-in effects
- Interactive stat cards, service cards, and event cards with hover effects
- Multi-column news article layout
- Responsive design for mobile and tablet devices

---

## Front-end Technical Documentation

### HTML Elements & Structure

#### Navigation (`<nav>`)
- **Class**: `navbar` - Fixed position with dark background and blur effect
- **Elements**: Logo, navigation links, mobile menu toggle
- **Links**: Home, Events, Services, Gallery, News, Contact, Help

#### Welcome Banner (`<div id="welcomeBanner">`)
- **Class**: `banner-content` - Centered content container
- **Elements**:
  - `.banner-badge` - Styled badge showing "Community Event Portal"
  - `<h1>` - Main heading with slide-in animation
  - `.banner-tagline` - Descriptive subtitle text
  - `.cta-buttons` - Container for action buttons
    - `.btn-primary` - "Browse Events" button
    - `.btn-secondary` - "Register Now" button
  - `.offer-badge` - Promotional badge with early bird offer

#### Home Section (`<section id="home">`)
- **Stat Cards** (4 cards in grid): Total Events, Community Members, Locations, Satisfaction Rate

#### Services Section (`<section id="services">`)
- **Service Cards** (3 cards): Event Registration, Event Location, Notifications

#### Events Section (`<section id="events">`)
- **Search Filter**: Text input for event search
- **Category Filter**: Dropdown with Festival, Workshop, Music, Sports options
- **Event Grid**: Dynamic container for event cards

#### Gallery Section (`<section id="gallery">`)
- **Static Event Cards**: 6 event images with titles and locations

#### Registration Section (`<section id="registration">`)
- **Form Fields**:
  - Name (text input)
  - Email (email input)
  - Event Date (date picker)
  - Event Type (dropdown with fees)
  - Message (textarea with character counter)
- **Output**: Fee display and confirmation message

#### Feedback Section (`<section id="feedback">`)
- **Phone Validation**: 10-digit number validation
- **Promo Video**: Embedded video player
- **Image Gallery**: Double-click to enlarge functionality

#### Location Section (`<section id="location">`)
- **Geolocation Button**: "Find Nearby Events" with browser geolocation API

#### Preferences Section (`<section id="preferences">`)
- **Event Type Preference**: Saved to localStorage/sessionStorage
- **Clear Preferences Button**

#### News Section (`<section id="news">`)
- **Multi-column Article**: Community bulletin with upcoming events

### CSS Styling Classes

| Class | Purpose |
|-------|---------|
| `.navbar` | Fixed navigation bar styling |
| `.logo` | Brand logo with span color |
| `.nav-links` | Horizontal navigation links |
| `.menu-toggle` | Mobile hamburger menu |
| `#welcomeBanner` | Hero section with gradient background |
| `.banner-badge` | Introductory badge styling |
| `.banner-tagline` | Tagline paragraph styling |
| `.offer-badge` | Promotional ribbon styling |
| `.cta-buttons` | Button container with flex layout |
| `.btn-primary/.btn-secondary` | Gradient button styling |
| `.stats-grid` | 4-column grid for statistics |
| `.stat-card` | Individual stat card styling |
| `.services-grid` | 3-column grid for services |
| `.service-card` | Service card with icon |
| `.search-filter` | Search and filter controls |
| `.event-grid` | 3-column event card grid |
| `.event-card` | Event card with image and text |
| `.form-row` | 2-column form layout |
| `.fee-display` | Fee information box |
| `.success-message` | Success confirmation styling |
| `.feedback-content` | 2-column feedback layout |
| `.video-container` | Centered video wrapper |
| `.location-result` | Location information display |
| `.news-article` | Multi-column news layout |
| `.loading-spinner` | Centered loading indicator |
| `footer` | Dark footer section |

### JavaScript Functions

| Function | Description |
|----------|-------------|
| `toggleMenu()` | Toggles mobile navigation menu |
| `handleSubmit(event)` | Form submission handler with confirmation |
| `savePreference()` | Saves preferred event type to localStorage |
| `clearPreferences()` | Clears localStorage and sessionStorage |
| `showFee()` | Displays selected event registration fee |
| `countChars()` | Updates character count for message field |
| `validatePhone()` | Validates 10-digit phone number |
| `handleFeedbackSubmit()` | Validates phone for feedback submission |
| `showConfirmation()` | Shows alert for feedback submitted |
| `enlargeImage(img)` | Toggles image enlargement on double-click |
| `findNearbyEvents()` | Uses Geolocation API to get user location |
| `searchEvents()` | Filters events by search term |
| `filterEventsByCategory()` | Filters events by category |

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
