# EWU Event and Workshop Database

A database-driven Event and Workshop Management System developed for East West University (EWU). The system provides a centralized platform for managing university events, workshops, participant registrations, clubs, venues, and event activity history through a graphical user interface.

## Project Overview

The EWU Event and Workshop Database is designed to simplify and organize event management within the university. It supports three types of users: Participants, Organizers, and Admins, each with different responsibilities and access permissions.

Participants can explore and register for events and workshops, Organizers can create and manage events, and Admins can approve or reject event requests.

The system uses a relational database to maintain data consistency, manage relationships, and preserve important event records through an audit history mechanism.

## Key Features

### 1. User Management
- User registration and login.
- Role-based access for Participants, Organizers, and Admins.
- Separate permissions based on user roles.
- User information management.

### 2. Event and Workshop Management
- Create and manage university events and workshops.
- Store event titles, categories, dates, times, and maximum seat capacity.
- Track event approval status (Pending, Approved, Rejected).
- Associate events with university clubs and venues.

### 3. Participant Registration
- Allow participants to register for events.
- Maintain registration records using a composite primary key.
- Store participant IDs, event IDs, and registration timestamps.
- Establish a many-to-many relationship between users and events through registrations.

### 4. Club Management
- Maintain university club information.
- Store club names, short names, and moderator information.
- Associate clubs with their organized events.

### 5. Venue Management
- Maintain venue information, including room numbers, buildings, and capacity.
- Associate venues with scheduled events.

### 6. Event Audit and History Tracking
- Maintain a separate audit table for event history.
- Store event details, including event ID, title, club, venue, date, and status.
- Record the time of each audit action.
- Preserve historical audit records even after the original event is deleted.

## User Roles

| Role | Responsibilities |
|---|---|
| Participant | Browse available events and workshops and register for events. |
| Organizer | Create and manage events and workshops. |
| Admin | Review, approve, or reject event requests and oversee event management. |

## Database Design

The database is designed using ER/EER modeling and relational schema concepts.

### Main Database Tables

The system consists of six main tables:

| Table | Description |
|---|---|
| `users` | Stores user information, email, password, EWU ID, and role. |
| `clubs` | Stores university club information and moderator details. |
| `venues` | Stores venue information, building, room number, and capacity. |
| `events` | Stores event details, scheduling information, status, and related club and venue information. |
| `registrations` | Maintains participant registration records for events. |
| `event_audit` | Stores historical event information and audit timestamps independently of the main event records. |

### ER/EER Diagram

The ER/EER model illustrates the entities, attributes, primary keys, foreign keys, relationships, and cardinality constraints.

It also represents the specialization of the USER entity into Participant, Organizer, and Admin, along with the weak REGISTRATION entity.

![ER Diagram](docs/images/ER_Diagram.png)

### Relational Schema

The relational schema represents the database tables, their attributes, primary keys, foreign keys, and relationships.

![Relational Schema](docs/images/Relational_Schema.png)

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational database management. |
| XAMPP | Local server environment for database development. |
| phpMyAdmin | Database administration and SQL execution. |
| Visual Studio Code | Application development and code editing. |
| Draw.io | ER/EER diagram design. |
| Git and GitHub | Version control and team collaboration. |
| [Application Language / Framework] | Development of the graphical user interface. |

## Project Structure

```text
EWU-Event-and-Workshop-Database/
│
├── README.md
│
├── database/
│   └── ewu_event_workshop.sql
│
├── src/
│   └── [Application source code]
│
├── docs/
│   ├── images/
│   │   ├── ER_Diagram.png
│   │   └── Relational_Schema.png
│   │
│   ├── screenshots/
│   │   └── [GUI screenshots]
│   │
│   └── Project_Report.pdf
│
└── .gitignore
```

*The structure is illustrative and should be adjusted to match the actual repository.*

## Installation and Setup

### Prerequisites
- XAMPP
- MySQL
- phpMyAdmin
- Visual Studio Code
- Required application dependencies

### Steps to Run

1. Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/EWU-Event-and-Workshop-Database.git
```

2. Open XAMPP and start Apache and MySQL.

3. Open phpMyAdmin:

```text
http://localhost/phpmyadmin
```

4. Create a new database for the project.

5. Select the database and import the SQL script from the `database` folder.

6. Open the project folder in Visual Studio Code.

7. Configure the application's database connection using your local MySQL settings.

8. Install the required dependencies, if applicable.

9. Run the application using the appropriate command for the selected programming language and framework.

## Project Objectives

- Design a relational database for a real-world university event management scenario.
- Apply ER/EER modeling and database normalization.
- Implement primary keys, foreign keys, and integrity constraints.
- Establish relationships between users, events, clubs, venues, and registrations.
- Implement multiple user roles and access permissions.
- Maintain historical event information through audit tracking.
- Develop a graphical interface for database interaction.
- Validate database operations and maintain data consistency.

## Contributors

This project was collaboratively developed by:

- **Fahmida Afroz**
- **Afrin Jahan**

## Academic Information

- **Project Name:** EWU Event and Workshop Database
- **University:** East West University
- **Course:** Database Management Systems
- **Course Code:** CSE302
- **Project Type:** Academic Group Project

## Future Improvements

- Email notifications for event registration and approval.
- Automated seat availability management.
- Event attendance tracking.
- Advanced event reporting and analytics.
- Enhanced audit reporting and activity monitoring.

---

Developed as an academic database project at East West University.
