# 🎓 Oracle SQL Certification Path: Mastering Database Skills

This repository is a structured, hands-on guide for mastering SQL, from
foundational concepts to advanced queries. The project is designed as a
**learning roadmap**, where each session delves into critical topics
required for professional database certifications.

------------------------------------------------------------------------

## 🚀 Learning Roadmap (Sessions)

The course is organized into modular, independent sessions. You can
navigate through each one to find solved exercises and specific
environment configurations:

  -----------------------------------------------------------------------
  Session                 Main Topic              Focus
  ----------------------- ----------------------- -----------------------
  **Session 2**           Fundamentals & JOINs    Relational databases
                                                  and types of JOINs.

  **Session 3**           Aggregate Functions     Data analysis and
                                                  statistical
                                                  calculations.

  **Session 4**           Views & Advanced        Query optimization and
                          Queries                 inventory control.

  **Session 5**           Correlated Subqueries   Complex logic and query
                                                  nesting.
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 🛠️ How to Start Each Session

Each session folder is an independent **Docker** environment. To start
practicing, follow these steps in the folder of the session you wish to
work on:

1.  **Navigate to the session:**

``` bash
cd "Session X"
```

2.  **Launch the environment:**

``` bash
docker-compose up -d
```

3.  **Access the Manager:**

Open `http://localhost:8080` and log in with:

-   **User:** practice\
-   **Password:** practice\
-   **Server:** db

------------------------------------------------------------------------

## 📋 Project Structure

The repository follows a consistent standard in every session to
facilitate your study:

    root/
    ├── Session 2/
    ├── Session 3/
    ├── Session 4/
    ├── Session 5/
    └── README.md 

### Anatomy of a Session

-   **01-setup.sql:** Initialization script for schemas and test data.
-   **02-exercises.sql:** Proposed exercises and logical solutions.
-   **docker-compose.yml:** Infrastructure configuration (MySQL/Oracle).
-   **Ejercicios-Resueltos/:** Screenshots (`.png`) showing expected
    results.

------------------------------------------------------------------------

## 💡 How Sessions Complement Each Other

This project is designed with an incremental approach:

**Knowledge Connection:**\
Concepts learned in Session 2 (JOINs) form the foundation for
understanding Aggregate Functions (Session 3).

**Continuous Practice:**\
I recommend completing the exercises in order. Techniques like
Subqueries (Session 5) usually require a solid grasp of the JOINs
covered in earlier sessions.

**Environment Reset:**\
If you modify SQL files and want to reset your database to test changes
from scratch, use:

``` bash
docker-compose down -v && docker-compose up -d
```

------------------------------------------------------------------------

## 📦 Requirements

-   **Docker & Docker Compose:** Required to run the database
    containers.
-   **Image Viewer:** To view the `Ejercicio-X.png` screenshots within
    each folder.

------------------------------------------------------------------------

## 📧 Contact

Feel free to reach out or contribute:

-   **LinkedIn:** Cesar Gonzalez
-   **GitHub:** ICaesarI
-   **Email:** cesar.gonzalez.anayadev@gmail.com
# Oracle-Ceritificado
