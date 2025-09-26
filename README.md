# Node.js + PostgreSQL Mini POC

This is a minimal Proof of Concept project showing how to use **Node.js** with **PostgreSQL**.

It implements a simple **Tasks API** with the following features:
- `GET /tasks` → list all tasks
- `POST /tasks` → create a new task

## Setup

### 1. Start PostgreSQL with Docker
```bash
docker-compose up -d
```

> The container automatically runs `seed.sql`, which creates the `tasks` table and inserts some sample tasks.

### 2. Install dependencies
```bash
npm install
```

### 3. Run the server
```bash
npm run dev
```

Server will be running at: `http://localhost:3000`

## Example Usage

- Create a task:
```bash
curl -X POST http://localhost:3000/tasks   -H "Content-Type: application/json"   -d '{"title": "Learn Node + Postgres"}'
```

- List tasks:
```bash
curl http://localhost:3000/tasks
```

## Notes
- Database credentials are defined in `docker-compose.yml` and `src/db.js`.
- On startup, the app automatically creates the `tasks` table if it doesn’t exist.
- Initial seed data is inserted from `seed.sql`.
