# SpeedCalculation
This is a Java-based vehicle acceleration calculator that calculates acceleration and G-force using the vehicle's starting speed, target speed and elapsed time.

## Project Overview
The SpeedCalculation is a web application developed to calculate vehicle acceleration and the corresponding G-force experienced during acceleration.
Users can enter vehicle information, provide speed and time values, calculate acceleration results and save their calculations for future reference.
The application uses a MySQL database to store the vehicle information and its calculation history.

## Features
- Enter and manage vehicle names.
- Input starting speed in km/h.
- Input target speed in km/h.
- Specify acceleration time in seconds.
- Calculates the acceleration in metres per second squared (m/s²).
- Calculates the G-force.
- Stores vehicle information in a MySQL database.
- Save acceleration calculations.
- Retrieve and view previous calculation history.

## Technologies Used

- **Java** – Main application programming language.
- **JavaServer Pages (JSP)** – Web application functionality.
- **HTML** – Web page structure.
- **CSS** – User interface styling.
- **MySQL** – Database management and storage.
- **Apache Maven** – Project management and dependency management.
- **Apache Tomcat** – Web application server.
- **NetBeans IDE** – Development environment.

## Application Architecture
The application uses the **Data Access Object (DAO) design pattern** to separate database operations from the application's business logic.
The main database-related classes include:

- **DatabaseConnection:** Establishes a connection to the MySQL database.
- **VehicleDAO:** Handles vehicle-related database operations.
- **CalculationDAO:** Handles saving and retrieving vehicle acceleration calculations.

This separation of responsibilities helps keep the application organised, maintainable and easier to develop.

## Calculation Methods
The application calculates acceleration using the change in velocity divided by the elapsed time.

**Acceleration formula:**
Acceleration = (Final Velocity - Initial Velocity) / Time

The application converts the input speeds from kilometres per hour (km/h) to metres per second (m/s) before performing the calculation.

G-force is calculated by dividing the resulting acceleration by standard gravitational acceleration (9.81 m/s²).

**G-force formula:**
G-force = Acceleration / 9.81

## Database
The application uses MySQL to store vehicle information and calculation records.
The database includes two main tables:
- **Vehicles:** Stores the vehicle information, including vehicle names and creation dates.
- **Calculations:** Stores vehicle references, starting speeds, target speeds, elapsed time, calculated acceleration, G-force and creation dates.
The application uses database access classes to manage these operations.

## AI-Assisted Development
I used AI tools throughout the development of this project as a learning and development aid.
AI assistance helped me with:
- Understanding Java programming concepts and application architecture.
- Troubleshooting programming errors and debugging.
- Working through database connectivity and SQL-related challenges.
- Understanding and implementing the Data Access Object (DAO) design pattern.
- Improving code structure and resolving development challenges.
- Learning how different technologies work together within a Java web application.
AI was used as a supporting development tool, helping me learn, problem-solve and improve my understanding of the technologies used throughout this project.

## Author
Developed by: RON17
