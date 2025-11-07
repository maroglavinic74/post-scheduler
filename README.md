# README

This is a Ruby on Rails application.

## Prerequisites

* Ruby 3.4.7 (see `.ruby-version`)
* Bundler gem
* Rails 8.1.1

## Getting Started

### 1. Install Dependencies

```bash
bundle install
```

### 2. Setup the Database

Rails 8 uses SQLite3 by default and auto-configures the database. Prepare the database:

```bash
rails db:create
rails db:migrate
```

Or use the setup script which does everything:

```bash
bin/setup
```

### 3. Run the Server

Start the Rails development server:

```bash
rails server
```

Or use the shorter version:

```bash
rails s
```

Or use the development script (includes asset watching):

```bash
bin/dev
```

The application will be available at `http://localhost:3000`

## Additional Commands

* Run the console: `rails console` or `rails c`
* Run tests: `rails test`
* Generate a migration: `rails generate migration MigrationName`
* Generate a model: `rails generate model ModelName`
* Generate a controller: `rails generate controller ControllerName`

## Project Structure

* `app/` - Application code (models, views, controllers, etc.)
* `config/` - Configuration files
* `db/` - Database files and migrations
* `test/` - Test files
* `public/` - Static files served directly
* `bin/` - Executable scripts

## Troubleshooting

### SQLite3 Native Extension Error on Windows

If you encounter the error `cannot load such file -- sqlite3/sqlite3_native` or `The specified procedure could not be found`, this is a known compatibility issue with sqlite3 2.8.0 and Ruby 3.4 on Windows.

**Solution:** Use sqlite3 version 2.1.0 instead:

1. Update your `Gemfile` to pin the version:
   ```ruby
   gem "sqlite3", "2.1.0"
   ```

2. Update the bundle:
   ```bash
   bundle update sqlite3
   ```

3. Create the database:
   ```bash
   rails db:create
   ```

4. Start the server:
   ```bash
   rails server
   ```

The server should now start successfully on `http://localhost:3000`.
