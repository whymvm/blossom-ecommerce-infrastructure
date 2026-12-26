# Blossom E-commerce Infrastructure

Starts the full shop with one command: the web application, the API and the database.

You need only Docker. You do not need the source code, Java or Node.js. Docker downloads the released images of the two projects:

| Part | Image | Source code |
| --- | --- | --- |
| Web application | `ghcr.io/whymvm/blossom-ecommerce-frontend` | [blossom-ecommerce-frontend](https://github.com/whymvm/blossom-ecommerce-frontend) |
| API | `ghcr.io/whymvm/blossom-ecommerce-backend` | [blossom-ecommerce-backend](https://github.com/whymvm/blossom-ecommerce-backend) |
| Database | `postgres` | |

The answers to the theoretical questions are in [THEORY.md](THEORY.md).

## Start the shop

You need:

- Docker with Docker Compose, and it must be running.
- Ports 3000 and 8080 must be free.

**1. Get the files**

```bash
git clone https://github.com/whymvm/blossom-ecommerce-infrastructure.git
cd blossom-ecommerce-infrastructure
```

**2. Create your settings file**

```bash
cp .env.example .env
```

Open `.env` and fill in the values:

| Name | What it is |
| --- | --- |
| `JWT_SECRET` | Signs the tokens. It needs 32 characters or more. |
| `POSTGRES_PASSWORD` | The password of the database. Choose any text. |
| `ADMIN_EMAIL` | The email of the first admin. |
| `ADMIN_PASSWORD` | The password of the first admin. It needs 8 characters or more. |

This command creates a good value for `JWT_SECRET`:

```bash
openssl rand -base64 32
```

Git ignores the `.env` file, so your secrets stay on your computer.

**3. Start**

```bash
docker compose up -d
```

The first time, Docker downloads the images. When the command ends, the shop is ready, with 12 example products:

- The shop: [http://localhost:3000](http://localhost:3000)
- The API in Swagger: [http://localhost:8080/swagger-ui.html](http://localhost:8080/swagger-ui.html)

To buy something, create an account with **Sign up**. To change the products, sign in with the email and the password of the admin.

## Stop the shop

```bash
docker compose down
```

The data stays in Docker. When you start again, your users, products and orders are still there.

## Delete the data

This command stops the shop and deletes all its data. You cannot get the data back.

```bash
docker compose down -v
```

The next start creates a new database, with the admin and the example products.

## How it works

The parts start in this order:

1. `postgres`, the database.
2. `backend`, the API. It creates the tables.
3. `seed`. It adds the admin and the example products, and then stops. It adds the products only if there are no products.
4. `frontend`, the web application. It sends the `/api` calls to the backend.

The database has no open port, so only the other containers can use it.

## Use a new version

The versions are in `compose.yaml`. Change the number of the image, and then run `docker compose up -d` again.

## Problems

| Problem | What to do |
| --- | --- |
| `required variable ... is missing a value` | Fill in this value in the `.env` file. |
| `port is already allocated` or `address already in use` | Another program uses port 3000 or 8080. Stop it and start again. |
| `service "seed" didn't complete successfully` | Run `docker compose logs seed` to see the reason. |
| `backend` is `unhealthy` or stops | Run `docker compose logs backend` to see the reason. |
| You changed `POSTGRES_PASSWORD` or `ADMIN_PASSWORD` and the new one does not work | The database keeps the first passwords. Use them again, or [delete the data](#delete-the-data). |
