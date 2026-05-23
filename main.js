// ========================================
// Local Community Event Portal - main.js
// ========================================

console.log("Welcome to the Community Portal");

window.addEventListener('load', function() {
    alert("Page loaded successfully! Welcome to the Community Event Portal");
    initializePortal();
});

// Event data with Rs pricing
let events = [
    { id: 1, name: "Summer Festival", date: "2026-07-15", category: "festival", location: "Central Park", seats: 100, price: 25, priceDisplay: "Rs 25" },
    { id: 2, name: "Art Workshop", date: "2026-06-20", category: "workshop", location: "Community Center", seats: 20, price: 15, priceDisplay: "Rs 15" },
    { id: 3, name: "Music Night", date: "2026-06-25", category: "music", location: "Downtown Plaza", seats: 50, price: 10, priceDisplay: "Rs 10" },
    { id: 4, name: "Book Fair", date: "2026-07-01", category: "exhibition", location: "Library Hall", seats: 30, price: 0, priceDisplay: "Free" },
    { id: 5, name: "Sports Tournament", date: "2026-06-30", category: "sports", location: "Sports Complex", seats: 0, price: 20, priceDisplay: "Rs 20" }
];

const portalName = "Local Community Event Portal";

const getEventInfo = (event) => `${event.name} on ${event.date} at ${event.location}`;

function createEventManager() {
    let totalRegistrations = 0;
    return {
        register: function(category) {
            totalRegistrations++;
            console.log(`${totalRegistrations} registrations for ${category}`);
            return totalRegistrations;
        },
        getRegistrationCount: function() { return totalRegistrations; }
    };
}

const eventManager = createEventManager();

function filterEvents(events, callback) {
    return events.filter(callback);
}

class Event {
    constructor(id, name, date, category, location, seats, price) {
        this.id = id;
        this.name = name;
        this.date = date;
        this.category = category;
        this.location = location;
        this.seats = seats;
        this.price = price;
    }
    checkAvailability() {
        return this.seats > 0;
    }
    getFormattedInfo() {
        return `${this.name} - ${this.category} - ${this.seats} seats available`;
    }
}

function displayValidEvents(eventList) {
    const today = new Date().toISOString().split('T')[0];
    const container = document.getElementById('eventsContainer');
    if (!container) return;
    
    container.innerHTML = '';
    
    let hasEvents = false;
    eventList.forEach((event, index) => {
        try {
            if (event.date >= today && event.seats > 0) {
                const card = createEventCard(event);
                card.style.animationDelay = `${index * 0.1}s`;
                card.classList.add('fade-in');
                container.appendChild(card);
                hasEvents = true;
            }
        } catch (error) {
            console.error(`Error displaying event: ${error.message}`);
        }
    });
    
    if (!hasEvents) {
        container.innerHTML = '<p class="no-events">No upcoming events with available seats found.</p>';
    }
}

function createEventCard(event) {
    const card = document.createElement('div');
    card.className = 'event-card';
    card.innerHTML = `
        <h3>${event.name}</h3>
        <p><strong>Date:</strong> ${event.date}</p>
        <p><strong>Location:</strong> ${event.location}</p>
        <p><strong>Seats:</strong> ${event.seats}</p>
        <p><strong>Price:</strong> ${event.priceDisplay}</p>
        <button onclick="registerForEvent(${event.id})"><i class="fas fa-user-plus"></i> Register</button>
    `;
    return card;
}

function filterEventsByCategory(category) {
    const availableEvents = [...events];
    return availableEvents.filter(event => event.category === category);
}

function getEventNames() {
    return events.map(event => `${event.category} - ${event.name}`);
}

function registerForEvent(eventId) {
    try {
        const event = events.find(e => e.id === eventId);
        if (!event) throw new Error("Event not found");
        if (event.seats <= 0) {
            alert("Sorry, this event is fully booked!");
            return;
        }
        event.seats--;
        eventManager.register(event.category);
        alert(`Successfully registered for ${event.name}!`);
        displayValidEvents(events);
    } catch (error) {
        console.error(error.message);
        alert("Registration failed. Please try again.");
    }
}

document.addEventListener('DOMContentLoaded', function() {
    const categoryFilter = document.getElementById('categoryFilter');
    if (categoryFilter) {
        categoryFilter.addEventListener('change', function() {
            const selectedCategory = this.value;
            if (selectedCategory) {
                const filtered = filterEventsByCategory(selectedCategory);
                displayValidEvents(filtered);
            } else {
                displayValidEvents(events);
            }
        });
    }
    
    const searchInput = document.getElementById('searchInput');
    if (searchInput) {
        searchInput.addEventListener('keydown', function(e) {
            if (e.key === 'Enter') {
                searchEvents(this.value);
            }
        });
    }
});

function searchEvents(query) {
    const results = events.filter(event => 
        event.name.toLowerCase().includes(query.toLowerCase()) ||
        event.location.toLowerCase().includes(query.toLowerCase())
    );
    displayValidEvents(results);
}

async function fetchEvents() {
    const spinner = document.getElementById('loadingSpinner');
    if (spinner) spinner.style.display = 'block';
    
    try {
        const response = await new Promise((resolve) => {
            setTimeout(() => {
                resolve({ ok: true, json: () => Promise.resolve(events) });
            }, 1000);
        });
        
        if (!response.ok) throw new Error('Failed to fetch events');
        const data = await response.json();
        console.log('Events fetched:', data);
        displayValidEvents(data);
    } catch (error) {
        console.error('Error fetching events:', error);
    } finally {
        if (spinner) spinner.style.display = 'none';
    }
}

function processEvents(eventArray = []) {
    const [firstEvent, ...restEvents] = eventArray;
    const formatEvent = (event = { name: 'Unknown', date: 'TBD' }) => ({
        title: event.name,
        formattedDate: event.date,
        ...event
    });
    return restEvents.map(formatEvent);
}

function logEventDetails(event) {
    console.log('Event Details:');
    for (const [key, value] of Object.entries(event)) {
        console.log(`  ${key}: ${value}`);
    }
}

function initializePortal() {
    displayValidEvents(events);
    console.log('Available events:', getEventNames());
    if (events.length > 0) logEventDetails(events[0]);
}

window.registerForEvent = registerForEvent;
window.searchEvents = searchEvents;
window.filterEventsByCategory = filterEventsByCategory;