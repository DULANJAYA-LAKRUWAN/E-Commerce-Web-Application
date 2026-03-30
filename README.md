# E-Commerce Web Application (JSP + Servlet + Hibernate)

This is a production-quality, production-ready E-commerce web application built using the Java EE stack (JSP, Servlets), Hibernate ORM, and MySQL database. It strictly follows the MVC architectural pattern.

## 🚀 Getting Started

### 1. Database Setup
- Install MySQL Server.
- Create a database named `ecommerce_db`.
- Run the provided `database.sql` script to create tables and insert sample data.
- Update `src/main/resources/hibernate.cfg.xml` with your MySQL `root` username and password.

### 2. Project Compilation
- Use Maven to build the project:
  ```bash
  mvn clean install
  ```
- This will generate a `ecommerce.war` file in the `target/` directory.

### 3. Deployment
- Copy `target/ecommerce.war` to the `webapps/` folder of your Apache Tomcat installation.
- Start Apache Tomcat.
- Access the application at: `http://localhost:8080/ecommerce/`

## 🛠️ Features Implemented

- **User Authentication**: Secure registration and login with session management.
- **Product Management**: Dynamic product listing from MySQL using Hibernate.
- **Advanced Search**: Search by name or category with functional pagination.
- **Shopping Cart**: Robust cart logic (Add, Update, Remove) stored in session.
- **Order Processing**: Checkout process that persists orders and order items to the database.
- **Responsive UI**: Built with Bootstrap 4.5 for a premium user experience.

## 📂 Key File Locations

- **Cart Logic**: `com.ecommerce.servlet.CartServlet` and `com.ecommerce.model.Cart`
- **Checkout Logic**: `com.ecommerce.servlet.CheckoutServlet`
- **Database Schema**: `database.sql`
- **Hibernate Config**: `src/main/resources/hibernate.cfg.xml`
- **Models/Entities**: `com.ecommerce.model.*` (User, Product, Order, etc.)

## 🎯 Academic Requirements
- **MVC Architecture**: Strictly separated layers (Model, View, Controller).
- **Clean Code**: Well-structured, commented, and modular.
- **Exception Handling**: Try-catch blocks in DAOs and Servlets.
- **No Scriptlets**: Used JSTL and EL in JSP files for modern standards.
