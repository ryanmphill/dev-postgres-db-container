# Local PostgreSQL Database Container

A complete PostgreSQL development environment using Docker and Docker Compose. Perfect for local development, testing, and database management.

## Quick Start

### Prerequisites
- **Docker** - [Install Docker](https://docs.docker.com/get-docker/), or any provider you like that lets you run the docker commands
- **Docker Compose** - Usually included with Docker Desktop

### Get Started in 4 Steps

1. **Clone and navigate to this directory**
   ```bash
   cd dev-postgres-db-container
   ```

2. **Copy the contents of `.env.example` to `.env` and replace placholders with acutal values**
   ```bash
   cp .env.example .env
   ```

3. **Start everything with one command**
   ```bash
   ./start.sh
   ```

4. **Open the database management interface**
   - Go to [http://localhost:8080](http://localhost:8080) in your browser
   - Use the connection details displayed in your terminal

That's it! You now have a running PostgreSQL database with a web interface. The credentials outputted under `EXTERNAL CONNECTION INFO` will be what you use to connect your project to this database. When you want to shut it down just run `docker compose down`. Read on to learn how to easily seed and reset your database.

---
### Load the Database With Data
The database will always be seeded with the sql dump file located at `/app/sql/seed/pg_seed.sql`.

If you provided the environment variables for a remote database (the ones prefixed with `PROD_DB_`), you can generate the `pg_seed.sql` file automatically.

1. **Enter the container**
   ```bash
   ./container.sh
   ```
2. **Generate the SQL dump from the remote database**
   ```bash
   ./pull-remote-db.sh --set-seed
   ```
   This will add a timestamped file to `app/sql/seed`, and will also set a copy of that file to `pg_seed.sql` so it can be used to load the containerized database.
3. **Seed the database**
   ```bash
   ./reset-and-seed.sh
   ```
And now your local database is set up with its own data!

## What You Get

This setup provides:
- **PostgreSQL 17** database server
- **Adminer** - Web-based database management tool
- **Pre-loaded seed data** from production
- **Database backup/restore tools**
- **Remote database sync capabilities**

## Access Your Database

### Web Interface (Recommended for Beginners)
- **URL**: [http://localhost:8080](http://localhost:8080)
- **System**: PostgreSQL
- **Server**: `db-postgres`
- **Username**: `pgdb`
- **Password**: `pgdb`
- **Database**: `pgdb`

### Command Line Access
```bash
# Connect via psql
./psql.sh

# Or access the container directly
./container.sh
```

### External Applications
If you want to connect from a database client (like pgAdmin, DBeaver, etc.):
- **Host**: `localhost` or `127.0.0.1`
- **Port**: `32753` (or `PG_DB_HOST_PORT`)
- **Username**: `pgdb` (or `PG_DB_USER`)
- **Password**: `pgdb` (or `PG_DB_PASSWORD`)
- **Database**: `pgdb` (or `PG_DB_NAME`)

## Common Tasks

### Starting and Stopping

```bash
# Start everything (shows connection info)
./start.sh

# Stop everything
docker compose down

# Start in background (no connection info)
docker compose up -d
```

### Database Management

```bash
# Access the container for database operations
./container.sh

# Inside the container, you can:
./clear-db.sh              # Clear all data
./seed-db.sh               # Load seed data
./reset-and-seed.sh        # Clear + reload fresh data
./export-db.sh             # Backup database to file
```

### Get Help Anytime

```bash
# See all available commands
./help.sh
```

## 📁 Project Structure

```
dev-postgres-db-container/
├── compose.yaml                    # Docker services configuration
├── .env.example                   # Environment variables template
├── start.sh                       # Main startup script
├── psql.sh                        # Connect to database
├── container.sh                   # Access container shell
├── help.sh                        # List all commands
└── app/                           # Root of container
    ├── Dockerfile                 # Container build instructions
    ├── info.sh                    # Show connection details
    ├── clear-db.sh               # Database reset
    ├── seed-db.sh                # Load seed data
    ├── export-db.sh              # Database backup
    ├── pull-remote-db.sh         # Sync from production
    └── sql/
        └── seed/
            ├── pg_seed.sql       # Seed data file
            └── instructions.md   # Seed data info
```

## Configuration

### Environment Variables

Create a `.env` file for custom configuration:

```bash
# Copy the example file
cp .env.example .env

# Edit with your preferred settings
nano .env
```

**Local Database Settings:**
```bash
PG_DB_USER=pgdb
PG_DB_PASSWORD=pgdb
PG_DB_NAME=same-as-prod-db-name
PG_DB_HOST_PORT=32753      # Port for external connections
PG_DB_CONTAINER_PORT=5432  # Internal container port
```

**Production Database (for syncing):**
```bash
PROD_DB_HOST=your-prod-host.com
PROD_DB_NAME=your-prod-db-name
PROD_DB_PORT=5432
PROD_DB_USER=your-prod-user
PROD_DB_PASSWORD=your-prod-password
```

## Working with Production Data

### Pull Fresh Data from Production

```bash
# Access the container
./container.sh

# Pull production data to a timestamped file
./pull-remote-db.sh

# OR pull and set as new seed data
./pull-remote-db.sh --set-seed
```

### Reset Database with Fresh Seed Data

```bash
./container.sh
./reset-and-seed.sh
```

## Troubleshooting

### Container Won't Start
```bash
# Check if containers are running
docker compose ps

# Check logs
docker compose logs

# Restart everything
docker compose down
./start.sh
```

### Database Connection Issues
```bash
# Verify database is ready
./container.sh
./info.sh

# Check if port is available
netstat -tulpn | grep 32753
```

### Permission Issues
```bash
# Make scripts executable
chmod +x *.sh
chmod +x app/*.sh
```

### Reset Everything
```bash
# Stop and remove all containers and data
docker compose down -v

# Start fresh
./start.sh
```

## 💡 Tips

1. **Always use `./start.sh`** for your first startup each day
2. **Bookmark** [http://localhost:8080](http://localhost:8080) for easy database access
3. **Use the web interface** (Adminer) for most database tasks
4. **Run `./help.sh`** when you forget commands
5. **The database data persists** between container restarts
6. **Use `./container.sh`** to access advanced database tools

## Common Workflows

### Daily Development
```bash
./start.sh                    # Start your day
# Work with database via http://localhost:8080
docker compose down           # End your day
```

### Testing with Fresh Data
```bash
./container.sh
./reset-and-seed.sh          # Reset to clean seed data
# Test your application
```

### Backing Up Your Work
```bash
./container.sh
./export-db.sh               # Creates timestamped backup
```

Or to make your current database the new seed file
```bash
./container.sh
./export-db.sh --set-seed   # Creates timestamped backup and overwrites pg_seed.sql
```

### Syncing with Production
```bash
# Set up production credentials in .env first
./container.sh
./pull-remote-db.sh --set-seed
./reset-and-seed.sh
```

## Learn More

- **Docker Compose**: [Official Documentation](https://docs.docker.com/compose/)
- **PostgreSQL**: [Official Documentation](https://www.postgresql.org/docs/)
- **Adminer**: [Official Website](https://www.adminer.org/)

## Need Help?

1. Run `./help.sh` for all available commands
2. Check the troubleshooting section above
3. Look at container logs: `docker compose logs`
