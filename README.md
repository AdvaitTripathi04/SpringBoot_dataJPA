Project Title: JPA Bank Account Management System 🏦

Description:

This repository hosts a Spring Boot web application designed for managing bank accounts using Spring Data JPA. The system provides core banking functionalities, including account creation, deletion, deposits, withdrawals, transfers, and comprehensive account reporting. It offers a user-friendly interface for seamless interaction with account data.

Key Features:

Account Management:
Add New Account: Create new bank accounts with unique account numbers, account holder names, account types, and initial balances ➕.
Close Account: Permanently delete existing bank accounts from the system ❌.
Transaction Management:
Deposit Amount: Add funds to a specified account 💰.
Withdraw Amount: Deduct funds from a specified account 💸.
Transfer Money: Facilitate transfers between two different accounts ➡️⬅️.
Account Inquiry:
Search Account by Number: Quickly retrieve details of a specific account using its account number 🔎.
Generate Report: View a comprehensive list of all accounts in the system 📋.
Technology Stack:
Backend: Spring Boot 🍃, Spring Data JPA 💾
Database: MySQL (configured with mysql-connector-j) 🐬
Frontend: JSP (JavaServer Pages) 📄, HTML 🌐, CSS (Bootstrap) 🎨
Build Tool: Maven 🛠️
Project Structure:

The project adheres to a standard Spring Boot application structure, ensuring modularity and maintainability:

src/main/java: Contains the core Java source code, including:
com.advait.jpastep.JPAController: Handles web requests and orchestrates interactions between the frontend and backend services 🌐.
com.advait.jpastep.entites.Account: JPA entity representing a bank account, mapped to the accounts table in the database 🏦.
com.advait.jpastep.repositries.AccountRepository: Spring Data JPA repository for Account entities, providing methods for database operations (CRUD and custom queries) 🗄️.
com.advait.jpastep.services.AccountServices: Service layer encapsulating business logic for account operations (add, delete, deposit, withdraw, transfer, search, report) ⚙️.
com.advait.jpastep.JpastepApplication: The main Spring Boot application entry point ▶️.
src/main/resources: Configuration files, including application.properties for database connection settings and other Spring Boot configurations ⚙️.
src/main/webapp: Web content, primarily JSP and HTML files for the user interface:
index.jsp: The application's homepage 🏠.
closeAccount.html: Form for closing an account 🗑️.
DepositForm.html: Form for depositing money into an account ⬆️.
Search.html: Form for searching an account by number 🔍.
Transfer.html: Form for transferring money between accounts ↔️.
Withdraw.html: Form for withdrawing money from an account ⬇️.
ActivityStatus.jsp: Displays the status of various account operations ✅.
Report.jsp: Displays a report of all accounts 📊.
SearchNumber.jsp: Displays the details of a searched account ℹ️.
pom.xml: Maven Project Object Model file, managing project dependencies (Spring Boot Starters for Web, Data JPA, DevTools, MySQL Connector, Tomcat Jasper, JSTL) and build plugins 🏗️.
Getting Started:

To set up and run this project locally, please follow these steps:

Prerequisites:
Java Development Kit (JDK) 21 or higher ☕
Apache Maven 🐘
MySQL Database 🗄️
Database Setup:
Create a MySQL database (e.g., jpastep_db).
Update the src/main/resources/application.properties file with your MySQL database credentials and connection details. Ensure the spring.jpa.hibernate.ddl-auto property is set appropriately (e.g., update or create) for schema generation.
Build the Project:
Navigate to the project root directory (/jpastep/) in your terminal 📁.
Run mvn clean install to build the project and download dependencies 🚀.
Run the Application:
Execute mvn spring-boot:run from the project root ▶️.
Alternatively, run the JpastepApplication.java file directly from your Integrated Development Environment (IDE) 💻.
Access the Application:
Open your web browser and navigate to http://localhost:8080/ 🌐.
Contribution:

Contributions to this project are highly encouraged. If you have suggestions for improvements, new features, or bug fixes, please feel free to fork the repository 🍴, implement your changes ✨, and submit a pull request 🤝.

License:

This project is licensed under the Apache License, Version 2.0. For more details, please refer to the LICENSE file in the repository 📄.
