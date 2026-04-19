-- Proyecto 4: SQL
-- Base de datos: demo (bookings)

-- 1. Vuelos con status On Time
SELECT flight_id, status
FROM bookings.flights
WHERE status = 'On Time';

-- 2. Reservas con total mayor a 1.000.000
SELECT *
FROM bookings.bookings
WHERE total_amount > 1000000;

-- 3. Modelos de aviones disponibles
SELECT *
FROM bookings.airplanes_data;

-- 4. Vuelos con Boeing 737 (código 7M7 en esta versión de la base de datos)
SELECT f.flight_id
FROM bookings.flights f
JOIN bookings.routes r ON f.route_no = r.route_no
WHERE r.airplane_code = '7M7';

-- 5. Tickets de personas llamadas Irina
SELECT t.*
FROM bookings.tickets t
WHERE t.passenger_name ILIKE 'Irina%';

-- 6. Ciudades con más de un aeropuerto
SELECT city, COUNT(*) AS num_aeropuertos
FROM bookings.airports_data
GROUP BY city
HAVING COUNT(*) > 1;

-- 7. Número de vuelos por modelo de avión
SELECT a.airplane_code, COUNT(f.flight_id) AS num_vuelos
FROM bookings.airplanes_data a
LEFT JOIN bookings.routes r ON a.airplane_code = r.airplane_code
LEFT JOIN bookings.flights f ON f.route_no = r.route_no
GROUP BY a.airplane_code;

-- 8. Reservas con más de un billete (varios pasajeros)
SELECT book_ref, COUNT(*) AS num_tickets
FROM bookings.tickets
GROUP BY book_ref
HAVING COUNT(*) > 1;

-- 9. Vuelos con retraso de salida superior a una hora
SELECT flight_id, actual_departure, scheduled_departure
FROM bookings.flights
WHERE actual_departure > scheduled_departure + INTERVAL '1 hour';
