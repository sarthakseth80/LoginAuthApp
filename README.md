# Login Authentication using Servlet & JSP

A complete login/registration system built with Jakarta Servlets, JSP, JDBC (MySQL),
BCrypt password hashing, and a Filter-based session guard — no Spring involved,
matching the plain Java EE stack.

## Concepts covered
- Servlet lifecycle (`doGet` / `doPost`)
- JSP views with embedded scriptlets + EL/JSTL-style expressions (`${sessionScope...}`)
- MVC separation: Servlet (controller) → DAO (model access) → JSP (view)
- Session management (`HttpSession`) for login state
- Filter-based route protection (`AuthenticationFilter`)
- JDBC with `PreparedStatement` (SQL-injection safe)
- BCrypt password hashing (never store plain-text passwords)

## Project structure
```
LoginAuthApp/
├── pom.xml
├── database.sql                          # run this first in MySQL Workbench
└── src/main/
    ├── java/com/internship/
    │   ├── model/User.java
    │   ├── dao/UserDAO.java              # JDBC queries
    │   ├── util/DBConnection.java        # update credentials here
    │   ├── util/PasswordUtil.java        # BCrypt hash/verify
    │   ├── servlet/RegisterServlet.java
    │   ├── servlet/LoginServlet.java
    │   ├── servlet/LogoutServlet.java
    │   ├── servlet/DashboardServlet.java
    │   └── filter/AuthenticationFilter.java
    └── webapp/
        ├── index.jsp                     # redirects to login.jsp
        ├── login.jsp
        ├── register.jsp
        ├── dashboard.jsp                 # protected page
        └── WEB-INF/web.xml
```

## Setup (IntelliJ + Tomcat + MySQL, matching your usual toolchain)

1. **Database**: open MySQL Workbench and run `database.sql`. It creates
   `login_auth_db` with a `users` table.
2. **Credentials**: open `DBConnection.java` and set your MySQL password:
   ```java
   private static final String PASSWORD = "your_mysql_password";
   ```
3. **Open in IntelliJ**: `File → Open` the `LoginAuthApp` folder. Since it's a
   Maven project, IntelliJ will pick up `pom.xml` and download dependencies
   automatically (Servlet API, JSTL, MySQL Connector/J, jBCrypt).
4. **Configure Tomcat**: `Run → Edit Configurations → + → Tomcat Server → Local`.
   Point it at your local Tomcat install, and under "Deployment" add the
   artifact `LoginAuthApp:war exploded`.
5. **Run** the configuration. Tomcat will start and open the app —
   `index.jsp` redirects to `login.jsp` automatically.

## Flow to test
1. Go to **Register**, create an account (password ≥ 6 chars).
2. You're redirected to **Login** with a success message.
3. Log in → `LoginServlet` verifies the BCrypt hash and creates a session →
   redirect to `/dashboard`.
4. Try opening `/dashboard` in a new incognito tab (no session) — the
   `AuthenticationFilter` bounces you back to `login.jsp?sessionExpired=true`.
5. Click **Logout** — session is invalidated, and you land back on the login
   page with a confirmation message.

## Notes / possible extensions
- Currently only `/dashboard` is filter-protected; if you add more protected
  pages, add more `@WebFilter` mappings or switch to a `urlPatterns` array on
  one filter.
- Passwords are hashed with BCrypt (cost factor 12) — never compared or
  stored as plain text.
- `UserDAO.findByEmail` + `LoginServlet` deliberately return the same generic
  "Invalid email or password" message whether the email doesn't exist or the
  password is wrong, so an attacker can't enumerate valid emails.
