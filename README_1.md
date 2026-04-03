# Task Manager – Railway PaaS Assignment

A simple CRUD web app (Node.js + Express + PostgreSQL) deployed on Railway.

## Local Setup

```bash
git clone <your-repo-url>
cd task-manager-railway
npm install
cp .env.example .env   # edit .env with your local DB details
npm run dev
```
Open http://localhost:3000

## Railway Deployment Steps

1. **Push to GitHub**
   ```bash
   git init && git add . && git commit -m "Initial commit"
   git remote add origin https://github.com/<you>/task-manager-railway
   git push -u origin main
   ```

2. **Create Railway project**
   - Go to https://railway.app → New Project → Deploy from GitHub repo
   - Select your repository

3. **Add PostgreSQL**
   - In your Railway project → New → Database → PostgreSQL
   - Railway auto-generates `DATABASE_URL`

4. **Set environment variables**
   - Project → Variables tab → Add:
     - `NODE_ENV` = `production`
     - `DATABASE_URL` is set automatically by Railway

5. **CI/CD**
   - Every `git push` to `main` automatically triggers a redeploy on Railway

## API Endpoints

| Method | Endpoint         | Description        |
|--------|------------------|--------------------|
| GET    | /api/tasks       | List all tasks     |
| GET    | /api/tasks/:id   | Get single task    |
| POST   | /api/tasks       | Create task        |
| PUT    | /api/tasks/:id   | Update task        |
| DELETE | /api/tasks/:id   | Delete task        |
| GET    | /health          | Health check       |

## POST /api/tasks – Request Body
```json
{ "title": "My task", "description": "Optional details" }
```

## PUT /api/tasks/:id – Request Body
```json
{ "status": "completed" }
```
