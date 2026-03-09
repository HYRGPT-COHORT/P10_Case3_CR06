# FlightReservation

A Spring MVC + JDBC web application for flight search, booking, and admin flight management.

## Tech Stack

- Java 17
- Spring MVC 5
- Spring JDBC
- JSP + JSTL
- Maven (WAR packaging)
- MySQL (runtime)
- JUnit 5 + Mockito + Spring Test + H2 (tests)

## Features

### User

- Search flights
- Book tickets for multiple passengers
- Capture passenger details including age and gender
- View available seats before booking
- My Dashboard links:
  - My Bookings
  - Search Flights
- My Bookings page:
  - Lists only logged-in user bookings
  - View Ticket
  - Cancel Ticket
  - Cancel button disabled after cancellation

### Admin

- Add flights
- View all flights
- Real-time dashboard metrics:
  - Active Bookings
  - Total Bookings
  - Registered Users
- Flight panel shows departure date and computed status:
  - SCHEDULED
  - COMPLETED

## Exception Handling

Custom exceptions are integrated and handled through `GlobalExceptionHandler`:

- `UserAlreadyExistsException`
- `InvalidCredentialsException`
- `UserNotFoundException`
- `SeatNotAvailableException`
- `FlightNotFoundException`
- `BookingFailedException`

## SQL Query Externalization

`src/main/resources/query.properties` stores named SQL statements used at runtime by DAOs.

Example format:

```properties
user.login=SELECT * FROM Users WHERE email = ? AND password = ?
flight.getByNo=SELECT * FROM Flights WHERE flightNo = ?
```

## Project Structure

- `src/main/java` - application source
- `src/main/resources` - runtime resources (`query.properties`)
- `src/main/webapp` - JSP views and web resources
- `src/test/java` - unit/integration tests
- `src/test/resources` - test resources

## Database Setup (MySQL)

Use your existing schema and ensure the following migration updates are applied.

### Flights table updates

```sql
ALTER TABLE Flights
    ADD COLUMN departureDate DATE NULL AFTER destination;

UPDATE Flights
SET departureDate = CURDATE()
WHERE id > 0 AND departureDate IS NULL;

ALTER TABLE Flights
    MODIFY COLUMN departureDate DATE NOT NULL;

ALTER TABLE Flights
    MODIFY COLUMN seatCapacity INT DEFAULT 100;
```

### Tickets table updates

```sql
ALTER TABLE Tickets
    ADD COLUMN age INT NULL AFTER passengerLastName,
    ADD COLUMN gender VARCHAR(20) NULL AFTER age;
```

Optional constraints:

```sql
ALTER TABLE Tickets
    ADD CONSTRAINT chk_ticket_age CHECK (age IS NULL OR age BETWEEN 1 AND 120),
    ADD CONSTRAINT chk_ticket_gender CHECK (gender IS NULL OR UPPER(gender) IN ('MALE','FEMALE','OTHER'));
```

## Configure Database Connection

Update DB credentials in:

- `src/main/java/com/deloitte/flight/config/DBConfig.java`

Set:

- URL
- Username
- Password

## Build and Run

### Compile

```bash
mvn clean compile
```

### Run tests

```bash
mvn test
```

### Build WAR

```bash
mvn clean package
```

Deploy generated WAR from `target/FlightReservation.war` to Tomcat.

## Tests Added

### Unit tests

- `UserServiceImplTest`
- `BookingServiceImplTest`

### Integration-style DAO test

- `UserDaoIntegrationTest`

Test config:

- `src/test/java/com/deloitte/flight/test/config/TestConfig.java`

Uses H2 in-memory DB (`MODE=MySQL`) for isolated test execution.

## Notes

- Tests run during build and are not displayed in website UI.
- Booking/ticket statuses and admin dashboard values are calculated from live data.
- SQL queries are centralized in `query.properties` for maintainability.
