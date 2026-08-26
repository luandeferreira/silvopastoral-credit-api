# Silvopastoral Credit API 🌱

A RESTful Java backend system designed to evaluate and process rural credit applications, focusing specifically on sustainable agriculture and silvopastoral reforestation projects.

## 🎯 Domain Context
This API automates the credit evaluation process for agricultural properties, with special attention to regions requiring strict environmental compliance (such as APAs - Environmental Protection Areas like Vale do Peruaçu). The system validates reforestation parameters, calculates long-term compound interest for rural investments, and integrates with simulated government environmental databases.

## 🚀 Features
- **Credit Evaluation Engine:** Processes rural credit requests based on property size and crop type.
- **Silvopastoral Validation:** Applies complex business rules to ensure the proposed reforestation area meets minimum environmental standards.
- **Financial Calculations:** Calculates compound interest tailored for long-term agricultural grace periods.
- **Government Integration (Simulated):** Mocks REST calls to external environmental compliance systems.

## 🛠️ Tech Stack
- **Java 17+**
- **Spring Boot** (Web, Validation)
- **Spring Data JPA / JDBC**
- **PostgreSQL / MySQL**
- **Flyway** (Database Migrations)

## 🏗️ Architecture
The project follows a standard layered architecture (Controllers -> Services -> Repositories) ensuring clear separation of concerns, making the complex business rules easy to test and maintain.
