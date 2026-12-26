# Theoretical Questions

## 1. Explain how you would implement the Repository pattern in this project.

I implemented the Repository pattern with dependency inversion. The business code depends on an interface, not on the database.

- **The interface is in the domain layer.** For example, `ProductRepository` says what the application needs: save a product, find it, or search for products. It does not know about JPA or PostgreSQL.
- **The implementation is in the infrastructure layer.** `ProductRepositoryAdapter` implements this interface. It uses Spring Data JPA and changes the database entities into domain objects.
- **The use cases know only the interface.** `CreateOrderUseCase` receives its repositories in the constructor.

This has two advantages. If I change the database, I write a new adapter and the business rules stay the same. I can also test the business rules without a real database.

The cost is more classes, because I must convert the data between the two layers. For me, this is worth it, because the business rules stay clean.

## 2. Differences between JPA and Hibernate, and in which cases you would use each.

JPA is a set of standard rules to connect Java objects to a database. It does not do the work by itself. Hibernate is a tool that follows these rules and does the real work: it saves and reads the data. It also has extra features that are not in JPA.

**I use only JPA** when the application has normal operations: create, read, update and delete. The code stays simple, and it is easier to change Hibernate for another tool later.

**I use the extra Hibernate features** when I have a special problem, for example saving a lot of data, making slow queries faster, or working with an old and complex database.

They are not really two options, because JPA always needs a tool like Hibernate. In this project, my entities use the JPA annotations, and Hibernate works behind them. I use one special Hibernate setting, `order_updates`. It updates the products always in the same order, so two orders do not block each other.

My rule is: start with JPA, and use the Hibernate features only when there is a real need.

## 3. What advantages does React offer compared to other frontend frameworks?

- **A very large community.** It is easy to find libraries, guides and developers with experience.
- **Flexibility.** React is a library for user interfaces, not a full framework like Angular. I can choose the other tools. In this project, I chose React Router, React Hook Form and Tailwind CSS.
- **Reusable components.** I build small parts, like a button or a product card, and use them in many screens.
- **Easy to add step by step.** I can add React to one part of an old website, without changing everything.
- **Mobile applications.** With React Native, a team can use the same knowledge to build mobile apps.

This flexibility also has a cost: the team must choose its tools and agree on a clear structure. Angular gives more of these decisions from the start. Vue is also a good option, and it is easy to learn.

## 4. Explain how you would organize your time over 2 days to deliver this assignment.

I would build the backend first, because the frontend needs the API. I would finish the required features first, and then do the extras.

**Day 1: plan and backend**

1. Read the document, make a list of the requirements and create the issues in GitHub.
2. Create the projects, the domain model and the database entities.
3. Build the API: users and JWT, products and search, and orders.
4. Write the tests together with each feature, and document the API with Swagger.

**Day 2: frontend and delivery**

1. Build the screens in the order that a customer uses them: sign up and sign in, products, cart and order history.
2. Add the form validations, and the loading and error messages.
3. Test the full flow by hand and fix the problems.
4. Create the Docker images, write the README, publish the release and record the demo.

I would work in small steps, with one issue, one branch and one pull request for each feature. If I had little time, I would leave out the extras, but not the tests or the README.
