-- ANSI SQL (MySQL) Exercises for Community Event Portal
-- Usage:
--   USE community_portal;
--   SOURCE exercises.sql;

USE community_portal;

-- 1. User Upcoming Events
-- Show a list of all upcoming events a user is registered for in their city, sorted by date
SELECT u.full_name,
       e.title,
       e.start_date
FROM Users u
JOIN Registrations r ON r.user_id = u.user_id
JOIN Events e ON e.event_id = r.event_id
WHERE e.status = 'upcoming'
  AND e.city = u.city
ORDER BY e.start_date;

-- 2. Top Rated Events
-- Identify events with the highest average rating, considering only those that have received at least 10 feedback submissions.
SELECT e.title,
       AVG(f.rating) AS avg_rating,
       COUNT(f.feedback_id) AS feedback_count
FROM Events e
JOIN Feedback f ON f.event_id = e.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(f.feedback_id) >= 10
ORDER BY avg_rating DESC;

-- 3. Inactive Users
-- Retrieve users who have not registered for any events in the last 90 days
SELECT u.user_id, u.full_name, u.email
FROM Users u
WHERE NOT EXISTS (
    SELECT 1
    FROM Registrations r
    WHERE r.user_id = u.user_id
      AND r.registration_date >= (CURDATE() - INTERVAL 90 DAY)
);

-- 4. Peak Session Hours
-- Count how many sessions are scheduled between 10 AM to 12 PM for each event.
-- (Interpreting as sessions whose start_time hour is 10 or 11)
SELECT e.title,
       COUNT(*) AS peak_sessions
FROM Events e
JOIN Sessions s ON s.event_id = e.event_id
WHERE HOUR(s.start_time) IN (10, 11)
GROUP BY e.event_id, e.title
ORDER BY peak_sessions DESC;

-- 5. Most Active Cities
-- List the top 5 cities with the highest number of distinct user registrations
SELECT u.city,
       COUNT(DISTINCT r.user_id) AS registration_count
FROM Users u
JOIN Registrations r ON r.user_id = u.user_id
GROUP BY u.city
ORDER BY registration_count DESC
LIMIT 5;

-- 6. Event Resource Summary
-- Generate a report showing the number of resources (PDFs, images, links) uploaded for each event
SELECT e.event_id,
       e.title,
       SUM(r.resource_type = 'pdf')   AS pdf_count,
       SUM(r.resource_type = 'image') AS image_count,
       SUM(r.resource_type = 'link')  AS link_count,
       COUNT(r.resource_id) AS total_resources
FROM Events e
LEFT JOIN Resources r ON r.event_id = e.event_id
GROUP BY e.event_id, e.title
ORDER BY e.event_id;

-- 7. Low Feedback Alerts
-- List all users who gave feedback with a rating less than 3, along with their comments and associated event names.
SELECT u.full_name,
       e.title,
       f.rating,
       f.comments
FROM Feedback f
JOIN Users u ON u.user_id = f.user_id
JOIN Events e ON e.event_id = f.event_id
WHERE f.rating < 3
ORDER BY f.rating ASC;

-- 8. Sessions per Upcoming Event
-- Display all upcoming events with the count of sessions scheduled for them
SELECT e.title,
       COUNT(s.session_id) AS session_count
FROM Events e
LEFT JOIN Sessions s ON s.event_id = e.event_id
WHERE e.status = 'upcoming'
GROUP BY e.event_id, e.title
ORDER BY e.start_date;

-- 9. Organizer Event Summary
-- For each event organizer, show the number of events created and their current status.
SELECT u.user_id,
       u.full_name,
       SUM(e.status = 'upcoming')   AS upcoming,
       SUM(e.status = 'completed')  AS completed,
       SUM(e.status = 'cancelled')  AS cancelled,
       COUNT(e.event_id)            AS total_events
FROM Users u
LEFT JOIN Events e ON e.organizer_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_events DESC;

-- 10. Feedback Gap
-- Identify events that had registrations but received no feedback at all.
SELECT e.title
FROM Events e
WHERE EXISTS (
    SELECT 1
    FROM Registrations r
    WHERE r.event_id = e.event_id
)
AND NOT EXISTS (
    SELECT 1
    FROM Feedback f
    WHERE f.event_id = e.event_id
)
ORDER BY e.event_id;

-- 11. Daily New User Count
-- Find the number of users who registered each day in the last 7 days
SELECT u.registration_date,
       COUNT(*) AS new_users
FROM Users u
WHERE u.registration_date >= (CURDATE() - INTERVAL 7 DAY)
GROUP BY u.registration_date
ORDER BY u.registration_date DESC;

-- 12. Event with Maximum Sessions
-- List the event(s) with the highest number of sessions
SELECT e.title,
       COUNT(s.session_id) AS session_count
FROM Events e
JOIN Sessions s ON s.event_id = e.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(s.session_id) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM Sessions
        GROUP BY event_id
    ) x
)
ORDER BY session_count DESC;

-- 13. Average Rating per City
-- Calculate the average feedback rating of events conducted in each city
SELECT e.city,
       AVG(f.rating) AS avg_rating
FROM Events e
JOIN Feedback f ON f.event_id = e.event_id
GROUP BY e.city
ORDER BY avg_rating DESC;

-- 14. Most Registered Events
-- List top 3 events based on the total number of user registrations
SELECT e.title,
       COUNT(r.registration_id) AS total_registrations
FROM Events e
JOIN Registrations r ON r.event_id = e.event_id
GROUP BY e.event_id, e.title
ORDER BY total_registrations DESC
LIMIT 3;

-- 15. Event Session Time Conflict
-- Identify overlapping sessions within the same event
SELECT s1.event_id,
       s1.title AS session1,
       s2.title AS session2,
       s1.start_time AS s1_start,
       s1.end_time AS s1_end,
       s2.start_time AS s2_start,
       s2.end_time AS s2_end
FROM Sessions s1
JOIN Sessions s2
  ON s1.event_id = s2.event_id
 AND s1.session_id < s2.session_id
WHERE s1.start_time < s2.end_time
  AND s1.end_time   > s2.start_time;

-- 16. Unregistered Active Users
-- Find users who created an account in the last 30 days but haven’t registered for any events
SELECT u.user_id, u.full_name, u.email
FROM Users u
WHERE u.registration_date >= (CURDATE() - INTERVAL 30 DAY)
  AND NOT EXISTS (
      SELECT 1
      FROM Registrations r
      WHERE r.user_id = u.user_id
  )
ORDER BY u.registration_date DESC;

-- 17. Multi-Session Speakers
-- Identify speakers who are handling more than one session across all events
SELECT s.speaker_name,
       COUNT(*) AS session_count
FROM Sessions s
GROUP BY s.speaker_name
HAVING COUNT(*) > 1
ORDER BY session_count DESC;

-- 18. Resource Availability Check
-- List all events that do not have any resources uploaded
SELECT e.title
FROM Events e
WHERE NOT EXISTS (
    SELECT 1
    FROM Resources r
    WHERE r.event_id = e.event_id
)
ORDER BY e.event_id;

-- 19. Completed Events with Feedback Summary
-- For completed events, show total registrations and average feedback rating
SELECT e.title,
       COUNT(DISTINCT r.registration_id) AS total_registrations,
       AVG(f.rating) AS avg_feedback_rating
FROM Events e
LEFT JOIN Registrations r ON r.event_id = e.event_id
LEFT JOIN Feedback f ON f.event_id = e.event_id
WHERE e.status = 'completed'
GROUP BY e.event_id, e.title
ORDER BY e.event_id;

-- 20. User Engagement Index
-- For each user, calculate how many events they attended and how many feedbacks they submitted
SELECT u.user_id,
       u.full_name,
       COUNT(DISTINCT r.event_id) AS events_attended,
       COUNT(f.feedback_id) AS feedbacks_submitted
FROM Users u
LEFT JOIN Registrations r ON r.user_id = u.user_id
LEFT JOIN Feedback f ON f.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY events_attended DESC;

-- 21. Top Feedback Providers
-- List top 5 users who have submitted the most feedback entries
SELECT u.full_name,
       COUNT(f.feedback_id) AS feedback_count
FROM Users u
JOIN Feedback f ON f.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY feedback_count DESC
LIMIT 5;

-- 22. Duplicate Registrations Check
-- Detect if a user has been registered more than once for the same event
SELECT user_id,
       event_id,
       COUNT(*) AS registration_count
FROM Registrations
GROUP BY user_id, event_id
HAVING COUNT(*) > 1;

-- 23. Registration Trends
-- Show a month-wise registration count trend over the past 12 months
SELECT DATE_FORMAT(r.registration_date, '%Y-%m') AS month,
       COUNT(*) AS registrations
FROM Registrations r
WHERE r.registration_date >= (CURDATE() - INTERVAL 12 MONTH)
GROUP BY DATE_FORMAT(r.registration_date, '%Y-%m')
ORDER BY month;

-- 24. Average Session Duration per Event
-- Compute the average duration (in minutes) of sessions in each event
SELECT e.title,
       AVG(TIMESTAMPDIFF(MINUTE, s.start_time, s.end_time)) AS avg_session_duration_minutes
FROM Events e
JOIN Sessions s ON s.event_id = e.event_id
GROUP BY e.event_id, e.title
ORDER BY e.event_id;

-- 25. Events Without Sessions
-- List all events that currently have no sessions scheduled under them
SELECT e.title
FROM Events e
WHERE NOT EXISTS (
    SELECT 1
    FROM Sessions s
    WHERE s.event_id = e.event_id
)
ORDER BY e.event_id;

