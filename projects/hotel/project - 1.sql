CREATE DATABASE Hotel_Reservation;
use Hotel_Reservation;

-- 1. HOTELS
CREATE TABLE hotels (
    hotel_id VARCHAR(20) PRIMARY KEY,
    hotel_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    star_rating INT NOT NULL,
    total_rooms INT NOT NULL,
    opened_date DATE NOT NULL
);

select * from hotels;


-- 2. GUESTS
CREATE TABLE guests (
    guest_id VARCHAR(20) PRIMARY KEY,
    guest_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    guest_type VARCHAR(20) NOT NULL,
    preferred_room_type VARCHAR(20),
    loyalty_tier VARCHAR(20),
    account_since DATE NOT NULL
);

select * from guests;


-- 3. STAFF
CREATE TABLE staff (
    staff_id VARCHAR(20) PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    rating DECIMAL(3, 2),
    department VARCHAR(30) NOT NULL,
    is_active VARCHAR(3) NOT NULL
);

select * from staff;


-- 4. ROOMS
CREATE TABLE rooms (
    room_id VARCHAR(20) PRIMARY KEY,
    hotel_id VARCHAR(20) NOT NULL,
    room_type VARCHAR(20) NOT NULL,
    floor_number INT NOT NULL,
    max_occupancy INT NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    is_active VARCHAR(3) NOT NULL,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

select * from rooms;


-- 5. BOOKINGS
CREATE TABLE bookings (
    booking_id VARCHAR(20) PRIMARY KEY,
    guest_id VARCHAR(20) NOT NULL,
    hotel_id VARCHAR(20) NOT NULL,
    booking_date DATE NOT NULL,
    room_type_requested VARCHAR(20) NOT NULL,
    booking_channel VARCHAR(30) NOT NULL,
    nights_booked INT NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

select * from bookings;


-- 6. STAYS
CREATE TABLE stays (
    stay_id VARCHAR(20) PRIMARY KEY,
    booking_id VARCHAR(20) NOT NULL,
    room_id VARCHAR(20) NOT NULL,
    staff_id VARCHAR(20) NOT NULL,
    check_in_date DATE,
    check_out_date DATE,
    status VARCHAR(20) NOT NULL,
    nights_stayed INT,
    service_requests INT,
    stay_duration_hrs INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

select * from stays;
