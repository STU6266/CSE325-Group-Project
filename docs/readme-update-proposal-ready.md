# Reading Tracker — Suggested Final README Update (for David's review)

> This is a proposed replacement for the existing repository `README.md`, not an automatically installed change. The current README has an old November 14 project status. David should review and use this text when RT-22 is ready.

## About

Reading Tracker is a small .NET 10 Blazor Web App to help readers manage a private collection of books. Each signed-in user can add, view, edit, delete and filter books by reading status: Want to Read, Reading, or Finished.

**Live demo:** https://cse325-group-project-production.up.railway.app/

**Team:** Steven Kemendics, David Esumei and Wadzanai Murombedzi.

## Features

- Register, sign in and sign out using ASP.NET Core Identity.
- Create, display, edit and delete books with title, author and status.
- Filter personal book lists by reading status.
- Prevent users from viewing or modifying another account's books.
- Validate required values and title/author length limits.
- Retain book and authentication data in a persistent SQLite database on Railway.

## Technology

- C#, .NET 10, Blazor Interactive Server and Bootstrap.
- ASP.NET Core Identity for accounts and authorization.
- Entity Framework Core and SQLite.
- Railway service using the root Dockerfile and a mounted `/data` volume.
- GitHub pull-request workflow and Trello task tracking.

## Run Locally

```bash
git clone https://github.com/STU6266/CSE325-Group-Project.git
cd CSE325-Group-Project/ReadingTracker
dotnet restore
dotnet ef database update
dotnet run --launch-profile http
```

Install .NET SDK 10 and, for migrations, a compatible `dotnet-ef` tool. If `dotnet ef database update` complains about missing database tables or migrations, check your working directory and connection configuration before retrying. Development uses the real `BookService` by default; set `UseMockBookService=true` in Development only to show sample books.

## Production Deployment

The production web service runs on Railway from GitHub `main`. The deployed database is SQLite at `/data/app.db`; Data Protection keys live at `/data/keys` on the same persistent Railway volume. A successful public HTTPS load, persistence across restart/redeployment and the core book workflows were confirmed in browser tests.

The `Failed to determine the https port for redirect` warning has been reviewed. Railway terminates TLS and redirects public HTTP traffic to HTTPS at the network edge; the application listens on internal HTTP port 8080. This is acceptable for the **course demo**. A production customer app would need additional review of trusted proxy headers, outbound email confirmation, key encryption/backups and deployment security.

**Course demo limitation:** Production registration uses a demo-only setting to allow disposable accounts without email verification. `IdentityNoOpEmailSender` does not send password-reset or account confirmation emails. Do not use real personal accounts/passwords or sensitive content in the demo.

## Test Evidence

The W06 user-reported browser tests cover registration/login/logout, book CRUD and filtering, cross-user ownership checks, empty/whitespace input, 200/201 title length and 120/121 author length boundaries, invalid book ID, saved data across redeployment and HTTPS browser loading. The server-side owner checks were also reviewed in `BookService`. A separate forged raw HTTP UserId test was not performed.

See `docs/w06-production-test-report-ready.md` after review/merge, and PR #16 for the partial verification notes.

## Tasks Still Requiring Team Sign-off

David's responsive/accessibility, end-to-end and documentation reviews; any resulting bug fixes; final release approval and recorded demo. This section should be updated after all tasks are complete.

## Links

- Repository: https://github.com/STU6266/CSE325-Group-Project
- Live site: https://cse325-group-project-production.up.railway.app/
- Verification PR: https://github.com/STU6266/CSE325-Group-Project/pull/16
- Trello: use the actual CSE 325 – Reading Tracker board link after confirming public access.
