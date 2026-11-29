# W02 Group Project Plan — Reading Tracker

**Project:** Reading Tracker | **Course:** CSE 325 | **Team:** Steven Kemendics, David Esumei, Wadzanai Murombedzi

## Goal
Build a small, reliable .NET web app for private book tracking. Users need a simple way to save books they want to read, update progress, and find their own books by status.

## Core requirements / user stories

1. **PF-01 Account:** As a reader, I can register, log in and log out so that my list belongs to me.
2. **PF-02 Add:** As a reader, I can save a book title, author and reading status.
3. **PF-03 View:** As a reader, I can see only my own books after signing in.
4. **PF-04 Edit:** As a reader, I can correct a book's information.
5. **PF-05 Delete:** As a reader, I can remove a book, after confirmation.
6. **PF-06 Status:** As a reader, I can mark books Want to Read, Reading or Finished.
7. **PF-07 Filter:** As a reader, I can show books in one reading-status category.

## Architecture / technology

- Blazor Server with .NET 10, C#, ASP.NET Core Identity.
- EF Core and SQLite, with a persistent Railway volume for the live database.
- Bootstrap responsive UI; GitHub feature branches / pull requests; Trello for task tracking.
- Database queries and mutations are restricted by signed-in user ID.

## Responsibilities

- Steven: Book model, service/CRUD, database/Identity, security and cloud deployment.
- David: Navigation, book pages/forms, frontend integration and final testing/doc/video (current W06 ownership).
- Wadzanai: Reusable status/filter components, styling and related preparation; later work was redistributed.

## Workflow

1. Agree on model/service contract before editing shared code.
2. Implement in small feature branches and request review before merge.
3. Integrate UI with real services, then perform browser checks using separate accounts.
4. Deploy from reviewed `main`; preserve database on Railway `/data` volume.
5. Record progress and blockers in Trello and share a weekly meeting summary.

**Repository:** https://github.com/STU6266/CSE325-Group-Project

**Trello:** Refer to the team's existing CSE 325 – Reading Tracker board. Check its public sharing permissions before submitting it to Canvas.

## Decisions to confirm with team

Meeting attendance, original W02 project-plan approval, assignment of team leader, estimated hours and Canvas submission must match the actual group record. Do not invent these values.
