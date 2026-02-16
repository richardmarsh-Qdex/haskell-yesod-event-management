# Event Management System - Haskell + Yesod

A comprehensive event management system built with Haskell and Yesod framework.

## Features

- User authentication and registration
- Event creation and management
- Event registration system
- Ticket generation
- RESTful API endpoints

## Installation

```bash
stack install
```

## Configuration

Update `config/settings.yml` with your database credentials:

```yaml
database:
  host: localhost
  port: 5432
  user: postgres
  password: postgres
  database: event_management
```

## Running

```bash
# Development
stack exec event-management

# Production
stack build && stack exec event-management
```

## API Endpoints

- POST /api/auth/register - Register new user
- POST /api/auth/login - Login user
- GET /api/events - Get all events
- POST /api/events - Create event
- GET /api/events/:id - Get event by ID
- PUT /api/events/:id - Update event
- DELETE /api/events/:id - Delete event
- GET /api/registrations - Get all registrations
- POST /api/registrations - Register for event
- DELETE /api/registrations/:id - Cancel registration

## Tech Stack

- Haskell
- Yesod Framework
- PostgreSQL
- Persistent ORM
