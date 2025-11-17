# 🌍 n8n Earthquake Monitor

A simple test project demonstrating n8n workflow automation by monitoring real-time earthquakes from USGS API.

## What it does

- Fetches earthquake data from USGS API every minute
- Filters significant earthquakes (magnitude >= 2.5)
- Stores data in PostgreSQL database
- Writes human-readable logs to file

## Tech Stack

- **n8n** - Workflow automation
- **PostgreSQL** - Database
- **pgAdmin** - Database UI
- **Docker** - Containerization

## Quick Start

```bash
# Start all services
docker-compose up -d

# Access n8n UI
open http://localhost:5678

# Access pgAdmin (optional)
open http://localhost:5050
```

### Setup

1. Open n8n and create a local account
2. Import workflow from `workflows/earthquake-monitor.json`
3. Add Postgres credentials (host: `postgres`, db: `earthquake_db`, user: `earthquake_user`, pass: `earthquake_pass`)
4. Activate workflow with the toggle

## Project Structure

```
├── docker-compose.yml          # Docker services
├── init-db.sql                 # Database schema
├── workflows/
│   └── earthquake-monitor.json # n8n workflow
└── logs/
    └── earthquake_log.txt      # Output logs
```

## Database

**Tables:**
- `earthquake_checks` - Monitoring history
- `earthquakes` - Individual earthquake records

**Credentials:**
- Host: `postgres`
- Database: `earthquake_db`
- User: `earthquake_user`
- Password: `earthquake_pass`

---

## Resources

- [n8n Documentation](https://docs.n8n.io/)
- [USGS Earthquake API](https://earthquake.usgs.gov/earthquakes/feed/v1.0/geojson.php)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Documentation](https://docs.docker.com/)
- [pgAdmin Documentation](https://www.pgadmin.org/docs/)

---

Simple test project to learn n8n workflow automation 🚀
