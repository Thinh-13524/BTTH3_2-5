UPDATE screening_rooms
SET status = 'Đang bảo trì'
WHERE room_id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE customer_id = (
    SELECT customer_id
    FROM customers
    WHERE phone = '0987654321'
);

DELETE FROM bookings
WHERE showtime_id IN (
    SELECT showtime_id
    FROM showtimes
    WHERE movie_id = 3
);

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE movie_id = 3;