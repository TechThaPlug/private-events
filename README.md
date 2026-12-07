# Private Events

A Ruby on Rails application inspired by Eventbrite. Users can create events, browse public events, attend events, and manage their profiles. Private events are visible only to their creators and registered attendees.

## Features

- User registration, login, and authentication with Devise
- Create and browse events
- Public and private events
- Event attendance registration
- Event creators can register existing users by email
- Private event access control
- User profiles showing created, upcoming, and past events
- Event date and location information

## Built With

- Ruby
- Ruby on Rails
- SQLite
- Devise
- Minitest
- RuboCop

## Getting Started

### Prerequisites

- Ruby 4.0.10
- Rails 8.1.4.1
- Bundler

### Installation

Clone the repository:

```bash
git clone https://github.com/TechThaPlug/private-events.git
cd private-events
```

Install dependencies:

```bash
bundle install
```

Set up the database:

```bash
bin/rails db:create
bin/rails db:migrate
```

Start the development server:

```bash
bin/rails server
```

Visit http://localhost:3000 in your browser.

## Running Tests

Run the full test suite:

```bash
bin/rails test
```

## Code Quality

Run RuboCop:

```bash
bin/rubocop
```

## Project Structure

- `app/models` — User, Event, and EventAttendee models
- `app/controllers` — Events, users, and attendance controllers
- `app/views` — Application pages and forms
- `db/migrate` — Database migrations
- `test` — Automated tests

## License

This project was created as part of The Odin Project Ruby on Rails curriculum.
