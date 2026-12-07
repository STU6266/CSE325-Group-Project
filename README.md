# Reading Tracker

CSE 325 Group Project, BYU-Idaho, .NET Software Development

## About the Project

Reading Tracker is a .NET 10 Blazor web app that helps readers manage a private book list. Each signed-in user can create an account, add books, change their reading status (Want to Read, Reading or Finished), and edit, delete and filter their own list.

**Live demo:** https://cse325-group-project-production.up.railway.app/
**Demo video:** https://youtu.be/fZkZahg8tBA
**Source code:** https://github.com/STU6266/CSE325-Group-Project
**Trello board:** https://trello.com/b/4c2CXOhC/cse-325-reading-tracker
## Team Members

- Steven Kemendics
- David Esumei
- Wadzanai Murombedzi

## Features

- Register, log in and log out with ASP.NET Core Identity.
- Add, view, edit and delete books with a title, author and reading status.
- Filter your list by reading status.
- Each account sees and changes only its own books.
- Validation: title and author are required (up to 200 and 120 characters), and whitespace alone is rejected.
- Responsive layout for phone, tablet and desktop, with keyboard-friendly forms and links.
- Data is stored in SQLite and kept across restarts and redeployments on Railway.

## Technology

- C# and .NET 10
- ASP.NET Core Blazor Web App (Interactive Server) and Bootstrap
- ASP.NET Core Identity
- Entity Framework Core and SQLite
- Docker and Railway (persistent volume at `/data`)
- GitHub and Trello

## Project Status (December 7, 2026)

Implemented and merged into `main`:
- .NET 10 Blazor app with ASP.NET Core Identity (registration, login and logout).
- Book model, ReadingStatus enum and IBookService interface.
- EF Core SQLite migration and persistent BookService with server-side owner checks.
- Optional development-only MockBookService with sample books.
- Navigation, layout, Home page, My Books page with status filter, and Add, Edit and Delete pages.
- Reusable ReadingStatusBadge and StatusFilter components.
- Docker image and Railway deployment with a persistent volume.
- Architecture, interface, deployment, UI planning and user documentation.

Final status:
- All planned features are implemented, tested and deployed, and the demo video is published (see the link above).
- Before any public production use: email delivery, trusted proxy settings and Data Protection key encryption (see Deployment).

## How to Run the Project

### Requirements

Install the .NET 10 SDK.

### Step 1: Clone the Repository

```bash
git clone https://github.com/STU6266/CSE325-Group-Project.git
cd CSE325-Group-Project/ReadingTracker
```

### Step 2: Restore Packages

```bash
dotnet restore
```

### Step 3: Prepare the Database

The application uses a local SQLite database.

Install the EF Core command-line tool if needed:

```bash
dotnet tool install --global dotnet-ef --version 10.0.13
```

If the tool is already installed, skip this command.

Create the local database:

```bash
dotnet ef database update
```

### Step 4: Start the Application

```bash
dotnet run --launch-profile http
```

Open http://localhost:5261, register an account and log in. Local registration shows a confirmation link on the registration confirmation page, because no email is sent.

Development uses the real BookService by default. To use temporary sample books instead, set `UseMockBookService=true` (in PowerShell: `$env:UseMockBookService="true"`).

## Team Responsibilities and Contributions

### Planned roles

- **Steven, backend:** authentication, Book model and services, database, security, deployment.
- **David, frontend:** navigation and layout, book list, add, edit and delete forms, frontend integration.
- **Wadzanai, components and design:** reading status components, status filters, responsive design, documentation and testing.

### What each member did

- **Steven Kemendics:** backend, authentication, the Book model and BookService with owner checks, the SQLite database, Railway deployment, security testing, and the reading status badge and filter components.
- **David Esumei:** navigation and layout, the Home page, My Books, the Add, Edit and Delete pages, end-to-end and accessibility testing, and documentation.
- **Wadzanai Murombedzi:** originally assigned the reading status and filter components and responsive design. Steven implemented the badge and filter components in the end. Wadzanai merged that pull request into `main`, cleaned up formatting on the Forgot Password page, and presents the Reading Status and Filtering part of the demo video.

## Deployment

The app runs on Railway from the `main` branch using the root Dockerfile. SQLite data and Data Protection keys are stored on a persistent volume at `/data`.

**Course demo limitations:** registration on the live site is configured for disposable demo accounts without email verification, and password-reset emails are not sent. Please use fake accounts and no personal data. A real production service would also need trusted proxy settings, email delivery and key backups.

## Testing

- Backend: 25 automated tests passed (CRUD and owner checks).
- Live site, end to end (December 2, 2026): registration, login and logout, add, edit, delete, status changes, filters, validation, two-account isolation, direct URL access to another user's book, and persistence all passed.
- Security: another account cannot see, edit or delete a user's books by URL ("Book not found"). A forged raw request with a tampered UserId was not tested.
- Accessibility (Lighthouse): 100 on My Books, Add Book and Login, in both mobile and desktop emulation. An early run found identical "Edit" links, which now have unique accessible names.
- Responsive and keyboard testing on phone, laptop and browser device mode passed.
- Bugs found and fixed during testing: a crash while typing in the Add and Edit forms on the live site (fixed by a hotfix) and the accessible link names.
- Setup steps in this README were tested on a fresh clone.

## GitHub Workflow and File Ownership

1. Run `git switch main && git pull --ff-only origin main`.
2. Start a branch such as `feature/david-books-page` or `feature/wadzanai-status-filter`.
3. Edit only the files in your responsibility area; coordinate shared changes.
4. Run `dotnet build ReadingTracker/ReadingTracker.csproj` from the repo root.
5. Commit, push, open a pull request targeting `main`, and review before merge.
6. After merge, teammates pull `main` again. Avoid direct commits to `main`.

**Ownership:** Steven owns `Models/`, `Services/`, `Data/`, Identity integration, `Program.cs` and deployment. David owns book pages, forms and main navigation and layout. Wadzanai owns standalone status and filter components, design guidance and responsive testing. Shared interfaces must be discussed before changing them. Do not edit a teammate's Razor files without agreement.

Never commit SQLite databases, passwords, tokens, API keys or secret files.

## Project Documentation

- [Architecture](docs/architecture.md)
- [Book interface contract](docs/book-contract.md)
- [Frontend development guide](docs/frontend-start.md)
- [UI page plan](docs/ui-planning.md)
- [UI style guide](docs/ui-style-guide.md)
- [Deployment and security notes](docs/deployment.md)
- [User guide](docs/user-guide.md)