# Blossom E-commerce

An online shop with a Java API and a React web application. This repository explains the full project and starts all of it with one command.

| Part | Made with | Source code |
| --- | --- | --- |
| Web application | React 19, TypeScript, Vite, Tailwind CSS 4 | [blossom-ecommerce-frontend](https://github.com/whymvm/blossom-ecommerce-frontend) |
| API | Java 25, Spring Boot 4, Spring Security with JWT, Spring Data JPA (Hibernate) | [blossom-ecommerce-backend](https://github.com/whymvm/blossom-ecommerce-backend) |
| Database | PostgreSQL 18 | |

The answers to the theoretical questions are in [THEORY.md](THEORY.md).

## Contents

- [What it does](#what-it-does)
- [Demo](#demo)
- [Run it on your computer](#run-it-on-your-computer)
  - [Option 1: with Docker](#option-1-with-docker)
  - [Option 2: from the source code](#option-2-from-the-source-code)
- [Endpoints](#endpoints)
- [Design decisions](#design-decisions)
- [Challenges](#challenges)
- [Known limits](#known-limits)
- [Tests](#tests)
- [More about the Docker option](#more-about-the-docker-option)
- [Problems](#problems)

## What it does

- Everyone can see the products and search them by name, category and price.
- A new user can sign up and sign in.
- Everyone can fill a cart. A signed-in user can place the order and see their old orders.
- An admin can add, change and delete products.

## Demo

These short videos show the shop. They have captions and soft music, but no voice.

<table>
<tr>
<td width="50%">

**Registration and login**

https://github.com/user-attachments/assets/6ef4324a-f513-4da7-9f99-77a25acc0982

</td>
<td width="50%">

**Product list and search**

https://github.com/user-attachments/assets/bf399218-7cb4-4879-bea7-05c726bf5fd9

</td>
</tr>
<tr>
<td width="50%">

**Create an order**

https://github.com/user-attachments/assets/c3e8fad3-f754-4123-b91d-f6631f19ef2e

</td>
<td width="50%">

**Order history**

https://github.com/user-attachments/assets/eacb2e18-d7a6-4778-b5b0-3507a76fd6d6

</td>
</tr>
<tr>
<td width="50%">

**Admin**

https://github.com/user-attachments/assets/0d8b1892-29b5-4041-9162-9b31415dea44

</td>
<td width="50%">

**Swagger**

https://github.com/user-attachments/assets/45b9760b-97eb-4b9d-97d6-0493e32aba45

</td>
</tr>
</table>

## Run it on your computer

There are two options:

- **[Option 1](#option-1-with-docker) is the fastest.** You need only Docker. It uses the released images of the two projects.
- **[Option 2](#option-2-from-the-source-code) runs the source code.** You need Java, Node.js and Docker.

Use one option at a time, because both use port 8080.

### Option 1: with Docker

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

### Option 2: from the source code

You need:

- Java 25
- Node.js 22.22.2 or later
- Docker with Docker Compose, and it must be running. The API uses it to start PostgreSQL.
- Ports 8080, 5432 and 5173 must be free. If you used option 1, [stop it](#stop-the-shop) first.

You do not need to install Maven. The backend has its own copy, `./mvnw`.

**1. Get the code**

Put the three repositories in the same folder:

```bash
git clone https://github.com/whymvm/blossom-ecommerce-infrastructure.git
git clone https://github.com/whymvm/blossom-ecommerce-backend.git
git clone https://github.com/whymvm/blossom-ecommerce-frontend.git
```

**2. Start the backend**

```bash
cd blossom-ecommerce-backend
cp .env.example .env
```

Open `.env` and fill in `JWT_SECRET`, `ADMIN_EMAIL` and `ADMIN_PASSWORD`. They are the same as in option 1. This file does not need a database password. Then start the API:

```bash
./mvnw spring-boot:run
```

This command starts PostgreSQL first, and then the API. The API creates the tables. It is ready at `http://localhost:8080`.

**3. Add the admin and the example products**

Do this only the first time. The API must be running. Open a second terminal in the `blossom-ecommerce-backend` folder and run:

```bash
docker compose run --rm seed-admin
docker compose exec -T postgres psql -U blossom -d blossom < ../blossom-ecommerce-infrastructure/seed/products.sql
```

The first command creates the admin with the values in your `.env` file. The second one adds 12 example products.

**4. Start the frontend**

Open a third terminal in the `blossom-ecommerce-frontend` folder and run:

```bash
npm ci
npm run dev
```

The frontend does not need a settings file. Now you can open:

- The shop: [http://localhost:5173](http://localhost:5173)
- The API in Swagger: [http://localhost:8080/swagger-ui.html](http://localhost:8080/swagger-ui.html)

To stop, press `Ctrl + C` in the terminals of the frontend and the backend.

## Endpoints

**Swagger** has the full documentation, and you can try the endpoints there. Start the shop with option 1 or 2, and open [http://localhost:8080/swagger-ui.html](http://localhost:8080/swagger-ui.html).

| Method | Path | What it does | Who can use it |
| --- | --- | --- | --- |
| `POST` | `/api/v1/auth/sign-up` | Create a customer | Everyone |
| `POST` | `/api/v1/auth/sign-in` | Get a token | Everyone |
| `GET` | `/api/v1/products` | List and search products | Everyone |
| `GET` | `/api/v1/products/{id}` | See one product | Everyone |
| `POST` | `/api/v1/products` | Add a product | Admin |
| `PUT` | `/api/v1/products/{id}` | Change a product | Admin |
| `DELETE` | `/api/v1/products/{id}` | Delete a product | Admin |
| `POST` | `/api/v1/orders` | Create an order | Signed-in user |
| `GET` | `/api/v1/orders` | See your own orders, the newest first | Signed-in user |

**Use a token.** The endpoints for admins and signed-in users have a lock in Swagger:

1. Send your email and password to `POST /api/v1/auth/sign-in`.
2. Copy the `accessToken` from the answer.
3. Click **Authorize**, paste the token and confirm.

The token works for 1 hour.

**Search products.** The filters are `name`, `category`, `minPrice` and `maxPrice`. You can use all of them, some of them or none. The categories are `ELECTRONICS`, `CLOTHING`, `HOME`, `BOOKS` and `SPORTS`.

```bash
curl "http://localhost:8080/api/v1/products?name=lamp&category=HOME&maxPrice=50"
```

**Create an order.** Send the products and the quantities:

```json
{
  "items": [
    { "productId": "00000000-0000-4000-8000-000000000006", "quantity": 1 }
  ]
}
```

You can also send an `Idempotency-Key` header with a UUID. If you send the same order again with the same key, the API returns the first order. It does not create a second one.

**Errors.** All errors have the same JSON format, with a `code` that does not change. The [backend README](https://github.com/whymvm/blossom-ecommerce-backend#errors) has the list.

## Design decisions

These are the most important decisions. Each project explains more in its README: [backend](https://github.com/whymvm/blossom-ecommerce-backend#design-decisions) and [frontend](https://github.com/whymvm/blossom-ecommerce-frontend#design-decisions).

### Backend

**The business rules are in the domain.** The code has three layers: `domain`, `application` and `infrastructure`. The domain is plain Java. We can test its rules without Spring and without a database.

**The repositories are interfaces in the domain.** The classes that use JPA are in `infrastructure`. If we change the database, the business rules stay the same.

**Users have inheritance, in one table.** `Customer` and `Admin` extend `User`. The two types have the same fields, so one table is simple and needs no joins.

**An order item keeps the name and the price of the product.** If the price changes tomorrow, old orders stay the same.

**The API is closed by default.** If someone adds an endpoint and forgets its access rule, nobody can use it.

**The user of an order comes from the token.** The request does not have a user id, so a user cannot see or create the orders of another person.

### Frontend

**Context API, not Redux.** Only two things are shared by many screens: the session and the cart. React Context is enough for them, and it needs no extra package.

**The filters are in the URL.** They stay after a refresh, and you can share the link of a search.

**The token is in `sessionStorage`.** The user stays signed in after a refresh. When the tab closes, the token goes away.

**The cart keeps only the product ids and the quantities.** The prices and the stock always come from the API, so they are never old.

### Docker

**Each release creates a Docker image.** This repository uses fixed versions of the images, so the shop starts in the same way on every computer.

**The first admin comes from Docker, not from the API.** No endpoint can create an admin.

**There are no passwords in the repository.** You write them in the `.env` file, and Git ignores it.

## Challenges

**Two people buy the last unit at the same time.** Each product has a version number (`@Version`). The first order saves the new stock. The second one finds a different version and gets a `409` error. The stock and the order are saved in one transaction, so the API saves both or nothing.

**The same order arrives two times.** The connection can fail after the API saves the order. The user sees an error and tries again. So the frontend sends a key with each order, in the `Idempotency-Key` header. A new try sends the same key, and the API returns the first order.

**Many orders at the same time blocked each other.** Two orders with the same products could update them in a different sequence, and each one waited for the other (a deadlock). Now Hibernate always updates the products in the same sequence, with `hibernate.order_updates=true`.

**A test passed on macOS but failed on Linux.** The clock on Linux gave nanoseconds, but PostgreSQL saves microseconds, so the two dates were different. Now the API always uses microseconds. This problem stopped the image of version 1.0.0, so the first backend image is 1.0.1.

**The parts must start in the correct order.** The admin and the products need the tables, and the API creates the tables. So Docker Compose waits until each part is ready before it starts the next one.

## Known limits

- When an admin saves a product, the API replaces all its data, also the stock. If a customer buys the product while the form is open, the admin can save an old stock number.
- There is no payment. A new order has the status `PENDING`, and no endpoint changes it.
- The product list has no pages. It returns all the products that match the search.
- Hibernate creates and updates the tables. For production, a migration tool like Flyway is better.

## Tests

You need the source code from [option 2](#option-2-from-the-source-code).

| Project | Command | What it runs |
| --- | --- | --- |
| Backend | `./mvnw verify` | Unit and integration tests, with MockMvc and a real PostgreSQL in Docker. The build fails if the tests cover less than 80% of the lines. |
| Frontend | `npm run test:coverage` | Tests with Vitest and React Testing Library. They use a fake API, so they do not need the backend. |

## More about the Docker option

### Stop the shop

```bash
docker compose down
```

The data stays in Docker. When you start again, your users, products and orders are still there.

### Delete the data

This command stops the shop and deletes all its data. You cannot get the data back.

```bash
docker compose down -v
```

The next start creates a new database, with the admin and the example products.

### How it works

The parts start in this order:

1. `postgres`, the database.
2. `backend`, the API. It creates the tables.
3. `seed`. It adds the admin and the example products, and then stops. It adds the products only if there are no products.
4. `frontend`, the web application. It sends the `/api` calls to the backend.

The database has no open port, so only the other containers can use it.

### Use a new version

The versions are in `compose.yaml`. Change the number of the image, and then run `docker compose up -d` again.

## Problems

These problems can happen with option 1:

| Problem | What to do |
| --- | --- |
| `required variable ... is missing a value` | Fill in this value in the `.env` file. |
| `port is already allocated` or `address already in use` | Another program uses port 3000 or 8080. Stop it and start again. |
| `service "seed" didn't complete successfully` | Run `docker compose logs seed` to see the reason. |
| `backend` is `unhealthy` or stops | Run `docker compose logs backend` to see the reason. |
| You changed `POSTGRES_PASSWORD` or `ADMIN_PASSWORD` and the new one does not work | The database keeps the first passwords. Use them again, or [delete the data](#delete-the-data). |
