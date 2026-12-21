# TaskFlow API

A task management REST API built with **NestJS, TypeScript, TypeORM, and MySQL**.

TaskFlow provides functionality for user authentication, project management, task management, file uploads, API keys, and more.

## Technology Stack

- **Backend:** NestJS
- **Language:** TypeScript
- **Database:** MySQL 8.4
- **ORM:** TypeORM
- **Authentication:** JWT
- **Runtime:** Node.js 22
- **Containerization:** Docker and Docker Compose

## Project Requirements

To run TaskFlow using Docker, install:

- Git
- Docker Engine
- Docker Compose

You do not need to install Node.js or MySQL directly on your computer when using Docker.

## Getting Started

### 1. Clone the repository

```bash
git clone YOUR_REPOSITORY_URL
cd task-management-cli
```

### 2. Configure environment variables

Create your environment file:

```bash
cp .env.example .env
```

Open `.env` and configure the required database credentials, JWT secret, frontend URL, and SMTP settings.

**Important:** Never commit your actual `.env` file or share real credentials.

### 3. Build and start the application

```bash
sudo docker compose up -d --build
```

This starts the TaskFlow API and MySQL database.

### 4. Run database migrations

For a fresh database, execute:

```bash
sudo docker compose exec app npm run migration:run
```

This creates the database tables using TypeORM migrations.

Do not blindly run migrations against an existing database. Check its migration status first.

### 5. Verify the application

Check the containers:

```bash
sudo docker compose ps
```

View application logs:

```bash
sudo docker compose logs -f app
```

Test the API:

```bash
curl http://localhost:3000
```

Expected response:

```text
Taskflow API
```

## Application

Local API URL:

```text
http://localhost:3000
```

## Database Management

Each developer runs an independent MySQL database using Docker Compose.

The project uses TypeORM migrations to maintain a consistent database structure across development environments.

Database records are not automatically shared between developers.

The MySQL database is persisted using a Docker named volume.

## File Uploads

Uploaded files are stored in the `uploads/` directory.

Docker Compose mounts this directory into the application container so uploaded files persist outside the container.

Do not commit uploaded files to Git.

## Docker Commands

Start the application:

```bash
sudo docker compose up -d
```

Stop containers:

```bash
sudo docker compose stop
```

Restart services:

```bash
sudo docker compose restart
```

View containers:

```bash
sudo docker compose ps
```

View application logs:

```bash
sudo docker compose logs -f app
```

Rebuild the application:

```bash
sudo docker compose up -d --build
```

Stop and remove containers:

```bash
sudo docker compose down
```

**Warning:** Avoid `docker compose down -v` unless you intentionally want to delete the database volume and its stored data.

## Running Without Docker

For developers who prefer running NestJS directly on their machine:

Install dependencies:

```bash
npm install
```

Start in development mode:

```bash
npm run start:dev
```

Make sure your `.env` points to a reachable MySQL database.

## Testing

Run unit tests:

```bash
npm run test
```

Run end-to-end tests:

```bash
npm run test:e2e
```

Generate test coverage:

```bash
npm run test:cov
```

## Development Workflow

1. Pull the latest changes from Git.
2. Create a feature branch.
3. Implement your changes.
4. Test your changes locally.
5. Commit and push your changes.
6. Create a pull request for review.

## Environment Variables

Refer to `.env.example` for the required environment variable names and example values.

Each developer should maintain their own private `.env` file.

## Important Development Rules

- Never commit `.env` or real credentials.
- Never commit `node_modules` or `dist`.
- Commit database migration files.
- Do not commit database backups containing private data.
- Do not commit uploaded user files.
- Test database migrations before merging changes.

## Useful Resources

- [NestJS Documentation](https://docs.nestjs.com)
- [TypeORM Documentation](https://typeorm.io)
- [Docker Documentation](https://docs.docker.com)
- [Docker Compose Documentation](https://docs.docker.com/compose)

## License

This project is currently under development.
