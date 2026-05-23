# Community Event Portal

A browser-based portal for residents to register for events, check locations, and access community services. Built with HTML5, CSS3, JavaScript, and MySQL.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Features](#features)
- [Technical Documentation](#technical-documentation)
  - [HTML5 Exercises](#html5-exercises)
  - [CSS3 Exercises](#css3-exercises)
  - [JavaScript Exercises](#javascript-exercises)
  - [MySQL Exercises](#mysql-exercises)
- [Database Schema](#database-schema)
- [Setup Instructions](#setup-instructions)
- [Developer](#developer)

---

## Project Overview

The Local Community Event Portal serves residents by providing:

- Event registration and management
- Location-based event discovery
- Community service access
- User feedback collection

---

## Features

### Front-end
| Feature | Description |
|---------|-------------|
| Responsive Navigation | Mobile-friendly hamburger menu |
| Welcome Banner | Animated hero section with CTA buttons |
| Event Gallery | Image grid of past events |
| Registration Form | Form validation and submission |
| Feedback System | Phone validation and character counter |
| Geolocation | Browser-based location detection |
| User Preferences | localStorage/sessionStorage integration |

### Database
- User management
- Event scheduling
- Session tracking
- Registration system
- Feedback collection
- Resource management

---

## Technical Documentation

---

## HTML5 Exercises

### 1. HTML5 Base Template
**Scenario**: Setting up the base document for the portal.

**Implementation**:
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Community Event Portal</title>
</head>
<body>
    <!-- Navigation -->
    <!-- Main -->
    <!-- Footer -->
</body>
</html>
```

### 2. Navigation and Linking
**Scenario**: Navigate between Home, Events, and Contact sections.

**Implementation**:
- `<nav>` with anchor tags linking to section IDs
- External link to `help.html` with `target="_blank"`

### 3. Welcome Message with Styling
**Scenario**: Display styled welcome banner for logged-in users.

**Implementation**:
- `<div id="welcomeBanner">` with blue background
- Inline styles for special offers
- `.highlight` class for visual emphasis

### 4. Image Gallery
**Scenario**: Show images from past events.

**Implementation**:
- `<table>` with 2 rows × 3 columns of `<img>` tags
- `alt`, `title`, and styled borders via class

### 5. Event Registration Form
**Scenario**: Residents register for events.

**Implementation**:
- Input types: text, email, date, select, textarea
- `placeholder`, `required`, `autofocus` attributes
- `<output>` for confirmation message

### 6. Event Feedback with Events Handling
**Scenario**: Collect real-time user feedback.

**Implementation**:
- `onblur` for phone validation
- `onchange` for event fee display
- `onclick` for confirmation alerts
- `ondblclick` for image enlargement
- `oninput` for character counting

### 7. Video Invite with Media Events
**Scenario**: Event promo video with media events.

**Implementation**:
- `<video>` with `controls` attribute
- `oncanplay` for ready message
- `onbeforeunload` for navigation warning

### 8. Saving User Preferences
**Scenario**: Store preferred event type for returning users.

**Implementation**:
- Save to `localStorage` on selection
- Retrieve and pre-select on page load
- "Clear Preferences" button for `localStorage.clear()` and `sessionStorage.clear()`

### 9. Geolocation for Event Mapping
**Scenario**: Locate nearest event to user.

**Implementation**:
- "Find Nearby Events" button
- `getCurrentPosition()` for coordinates
- Error handling for permission denial/timeouts
- `enableHighAccuracy: true` option

### 10. Debugging with Chrome DevTools
**Scenario**: Debug layout and script issues.

**Implementation**:
- "Inspect Element" for live style modification
- Console tab for script logs
- Breakpoints for variable inspection

---

## CSS3 Exercises

### 1. CSS Inclusion Methods
**Scenario**: Experiment with inline, internal, and external styles.

**Implementation**:
- Inline: `<h1 style="color: red">`
- Internal: `<style>` in `<head>` for body background
- External: `<link rel="stylesheet" href="styles.css">`
- Comments: `/* Header styles */`

### 2. CSS Syntax and Comments
**Scenario**: Maintain clean, readable stylesheet.

**Implementation**:
```css
/* Style for main CTA button */
.cta-button {
    background-color: #007BFF;
    color: white;
}
```

### 3. Selectors Playground
**Scenario**: Style elements using various selector types.

**Implementation**:
- Universal: `* { margin: 0; padding: 0; }`
- Element: `h2 { font-size: 1.5rem; }`
- ID: `#mainHeader { color: blue; }`
- Class: `.eventCard { border: 1px solid #ddd; }`
- Grouping: `h3, p { font-family: Arial; }`

### 4. Color & Background Styling
**Scenario**: Theme portal per city council branding.

**Implementation**:
- HEX: `color: #333333`
- RGBA: `background: rgba(0,0,0,0.1)`
- Gradients: `background: linear-gradient(135deg, #e3f2fd, #bbdefb)`

### 5. Typography
**Scenario**: Enhance font appearance and readability.

**Implementation**:
- Google Fonts via `<link>`
- Properties: `font-family`, `font-size`, `font-weight`
- Text: `text-align`, `text-transform`, `line-height`

### 6. Link and List Styling
**Scenario**: Customize default link and list appearance.

**Implementation**:
- `:link`, `:hover`, `:active`, `:visited` pseudo-classes
- `list-style-type: none` for nav menus

### 7. Table Styling
**Scenario**: Clean admin table layout.

**Implementation**:
- `border-collapse: collapse`
- `nth-child(even)` for zebra striping
- `text-align: center`

### 8. Box Model & Layout Control
**Scenario**: Control element spacing.

**Implementation**:
- `margin`, `padding`, `border`
- `outline` for form field highlighting
- Compare `visibility: hidden` vs `display: none`

### 9. Multiple Columns
**Scenario**: Newspaper-style community bulletin.

**Implementation**:
```css
.news-article {
    column-count: 2;
    column-gap: 30px;
    column-rule: 1px solid gray;
}
```

### 10. Responsive Web Design
**Scenario**: Support mobile, tablet, desktop users.

**Implementation**:
```css
@media screen and (max-width: 768px) {
    .nav-links { flex-direction: column; }
}
```

---

## JavaScript Exercises

### 1. JavaScript Basics
**Scenario**: Configure portal JavaScript environment.

**Implementation**:
- `<script src="main.js"></script>`
- `console.log("Welcome to the Community Portal")`
- `window.onload` for page load notification

### 2. Syntax, Data Types, Operators
**Scenario**: Store event details.

**Implementation**:
```javascript
const eventName = "Tech Meetup";
const eventDate = "2025-06-10";
let seats = 100;
seats--; // Decrement on registration
```

### 3. Conditionals, Loops, Error Handling
**Scenario**: Display valid events only.

**Implementation**:
```javascript
events.forEach(event => {
    if (event.date > today && event.seats > 0) {
        displayEvent(event);
    }
});
```

### 4. Functions, Scope, Closures
**Scenario**: Create reusable event operations.

**Implementation**:
```javascript
function createTracker() {
    let count = 0;
    return () => ++count;
}
const trackRegistrations = createTracker();
```

### 5. Objects and Prototypes
**Scenario**: Model events as objects.

**Implementation**:
```javascript
class Event {
    constructor(title, date) {
        this.title = title;
        this.date = date;
    }
    checkAvailability() { return this.seats > 0; }
}
```

### 6. Arrays and Methods
**Scenario**: Manage event array.

**Implementation**:
```javascript
events.push(newEvent);
const musicEvents = events.filter(e => e.type === 'music');
const cards = events.map(e => `<div>${e.title}</div>`);
```

### 7. DOM Manipulation
**Scenario**: Display events dynamically.

**Implementation**:
```javascript
const container = document.querySelector('#eventsContainer');
const card = document.createElement('div');
container.appendChild(card);
```

### 8. Event Handling
**Scenario**: Interactive buttons and filters.

**Implementation**:
```javascript
button.onclick = register;
select.onchange = filterEvents;
input.onkeydown = searchEvents;
```

### 9. Async JS, Promises, Async/Await
**Scenario**: Fetch event data from API.

**Implementation**:
```javascript
async function fetchEvents() {
    const response = await fetch('/api/events');
    return response.json();
}
```

### 10. Modern JavaScript Features
**Scenario**: Concise, maintainable code.

**Implementation**:
```javascript
const { name, email } = form.elements;
const updatedEvents = [...events].filter(e => e.active);
```

### 11. Working with Forms
**Scenario**: Connect form to JavaScript.

**Implementation**:
```javascript
form.addEventListener('submit', e => {
    e.preventDefault();
    validateForm();
});
```

### 12. AJAX & Fetch API
**Scenario**: Send registration to server.

**Implementation**:
```javascript
fetch('/api/register', {
    method: 'POST',
    body: JSON.stringify(userData)
});
```

### 13. Debugging and Testing
**Scenario**: Debug registration failures.

**Implementation**:
- Chrome DevTools Console for logs
- Network tab for API requests
- Breakpoints for variable inspection

### 14. jQuery and JS Frameworks
**Scenario**: Simplify DOM tasks with jQuery.

**Implementation**:
```javascript
$('#registerBtn').click(register);
$('.eventCard').fadeIn();
```

---

## MySQL Exercises

### Database Schema

| Table | Columns |
|-------|---------|
| **Users** | user_id, full_name, email, city, registration_date |
| **Events** | event_id, title, description, city, start_date, end_date, status, organizer_id |
| **Sessions** | session_id, event_id, title, speaker_name, start_time, end_time |
| **Registrations** | registration_id, user_id, event_id, registration_date |
| **Feedback** | feedback_id, user_id, event_id, rating, comments, feedback_date |
| **Resources** | resource_id, event_id, resource_type, resource_url, uploaded_at |

### SQL Exercises

| # | Exercise |
|---|----------|
| 1 | User Upcoming Events - Show upcoming events by city |
| 2 | Top Rated Events - Events with avg rating (min 10 feedbacks) |
| 3 | Inactive Users - No registrations in 90 days |
| 4 | Peak Session Hours - Sessions between 10 AM - 12 PM |
| 5 | Most Active Cities - Top 5 cities by registrations |
| 6 | Event Resource Summary - Count resources per event |
| 7 | Low Feedback Alerts - Users rating < 3 |
| 8 | Sessions per Upcoming Event - Count sessions |
| 9 | Organizer Event Summary - Events by organizer |
| 10 | Feedback Gap - Events with registrations but no feedback |
| 11 | Daily New User Count - Last 7 days |
| 12 | Event with Maximum Sessions |
| 13 | Average Rating per City |
| 14 | Most Registered Events - Top 3 |
| 15 | Event Session Time Conflict - Overlapping sessions |
| 16 | Unregistered Active Users - 30 days, no events |
| 17 | Multi-Session Speakers - Speakers with multiple sessions |
| 18 | Resource Availability Check - Events without resources |
| 19 | Completed Events with Feedback Summary |
| 20 | User Engagement Index - Events + feedbacks per user |
| 21 | Top Feedback Providers - Top 5 users |
| 22 | Duplicate Registrations Check |
| 23 | Registration Trends - Month-wise last 12 months |
| 24 | Average Session Duration per Event |
| 25 | Events Without Sessions |

---

## Setup Instructions

### Website
1. Open `index.html` in a browser

### Database
```sql
SOURCE Database/schema.sql;
USE community_portal;
SOURCE Database/exercises.sql;
```

---

## Developer

**Sourish Dey**  
23051223, KIIT University  
Portfolio: https://sourishdeyportfolio.vercel.app/
