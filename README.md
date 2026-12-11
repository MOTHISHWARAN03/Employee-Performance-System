# Employee Performance Evaluation System (EPES)

A desktop application written in **Java (Swing)** for recording, scoring and reporting
employee performance reviews. Built as a final-year project. It needs **no external
libraries and no database server** – only a JDK/JRE (Java 8 or newer).

## 1. Quick start

| Step | Windows | Linux / macOS |
|------|---------|---------------|
| Build (optional, a ready jar is in `dist/`) | `build.bat` | `./build.sh` |
| Run | `run.bat` | `./run.sh` |
| Run the automated tests | `run-tests.bat` | `./run-tests.sh` |

Or directly: `java -jar dist/EmployeePerformanceSystem.jar`

Data is saved automatically to `data/epes.dat` (created on first start with demo data).
Delete the `data` folder to reset the system to the demo data.

### Demo accounts

| Role | Username | Password |
|------|----------|----------|
| Administrator | `admin` | `admin123` |
| Manager (IT team) | `manager1` | `manager123` |
| Manager (Operations team) | `manager2` | `manager123` |
| Employee | `emp1` | `emp123` |
| Employee | `emp2` | `emp123` |

## 2. Features

* **Role-based access** – Administrator, Manager, Employee (each sees different tabs/data).
* **Employee management** (admin) – add / edit / delete, search, assign a manager, active/inactive.
* **Performance evaluations** (admin & managers) – 6 weighted criteria scored 1-5, live overall
  score and rating, strengths / improvements / goals / comments, review period (e.g. `2026-Q4`).
* **Business rules** – one review per employee per period, managers can only review their own team,
  employees only see their own results, input validation everywhere.
* **Dashboard** – key figures, rating distribution chart, department averages, pending reviews.
* **Reports** – department summary, top-performer ranking, rating distribution, per-period filter,
  **CSV export** of evaluations (opens in Excel).
* **My Performance** (employee) – own profile, average score, latest rating, score trend chart.
* **User accounts** (admin) – create users, reset passwords, delete; users can change their password.
* **Security** – passwords stored as salted SHA-256 hashes, never in plain text.

### Scoring model

| Criterion | Weight |
|-----------|-------:|
| Quality of Work | 25 % |
| Productivity & Efficiency | 20 % |
| Teamwork & Collaboration | 15 % |
| Communication | 15 % |
| Attendance & Punctuality | 10 % |
| Initiative & Innovation | 15 % |

`Overall = Σ (score × weight) / 100`  (range 1.00 – 5.00)

| Overall score | Rating |
|---------------|--------|
| 4.50 – 5.00 | Outstanding |
| 3.50 – 4.49 | Exceeds Expectations |
| 2.50 – 3.49 | Meets Expectations |
| 1.50 – 2.49 | Needs Improvement |
| below 1.50 | Unsatisfactory |

## 3. Project structure

```
EmployeePerformanceSystem/
├── src/com/epes/
│   ├── Main.java                 application entry point
│   ├── model/                    Employee, User, Evaluation, Criterion, Rating, Role, Database
│   ├── service/                  business logic (AuthService, EmployeeService,
│   │                             EvaluationService, ReportService, DataStore, SampleData)
│   ├── ui/                       Swing screens (LoginFrame, MainFrame, *Panel, *Dialog, BarChart)
│   └── util/                     PasswordUtil, ValidationException
├── test/SmokeTest.java           automated checks of the business rules
├── docs/                         project documentation (design notes, test cases)
├── dist/EmployeePerformanceSystem.jar   ready-to-run build
├── build.* / run.* / run-tests.* helper scripts (Windows .bat and Linux/macOS .sh)
└── README.md
```

Architecture: **three layers** – *UI (Swing) → Service (rules & validation) → DataStore (persistence)*.
UI classes never touch the data directly; every rule lives in the service layer, which is why
it can be tested without a GUI.

## 4. Opening in an IDE

*IntelliJ IDEA / Eclipse / NetBeans:* create a new Java project from existing sources, mark
`src` as the source folder (and `test` as a test/extra source folder), and run
`com.epes.Main`. No libraries have to be added.

## 5. Ideas for extending the project

* Replace `DataStore` with a JDBC/MySQL implementation (only that one class needs to change).
* 360° feedback (peer / self reviews), goal tracking, e-mail notifications.
* PDF export of an individual review, configurable criteria and weights.
