# CSE 325 — W03 Group Project Proposal

**Project:** Reading Tracker  
**Group:** Steven Kemendics, David Esumei and Wadzanai Murombedzi  
**Repository:** https://github.com/STU6266/CSE325-Group-Project

## Project Overview

Many readers keep lists in notebooks, messages or spreadsheets, which makes it easy to lose track of books or forget what to read next. Reading Tracker gives each user one private place to manage a personal collection. People can save books they plan to read, are reading, or have finished.

The intended users are students and everyday readers who want a simple digital reading list without complex recommendations or social-network features. Our app focuses on the everyday tasks: create an account, add a title and author, update details and reading status, filter the list, and remove books that are no longer needed.

The project is useful as a practical .NET learning application because it connects a responsive Blazor interface to server-side services, account authentication and persistent database storage. It can be developed in small features by different team members and reviewed through GitHub pull requests.

## Scope: In

- Create an account, log in and log out.
- Add, list, edit and delete personal books.
- Set reading status to Want to Read, Reading or Finished.
- Filter the book list by reading status.
- Store data in SQLite through EF Core.
- Restrict book access and changes to the authenticated owner.
- Deploy a working web app that can be used on desktop and mobile browsers.

## Scope: Out

- Bookstore payments, buying or selling books.
- Social features, public reviews and shared libraries.
- External catalog search, ISBN scanning or image uploads.
- Native mobile app and advanced recommendation engine.
- Production-grade outbound email delivery (course demo does not use verified-email registration).

## User Features / Stories

1. As a reader, I can create an account so my book list is personal.
2. As a reader, I can add a book with title, author and reading status.
3. As a reader, I can see only my own saved books.
4. As a reader, I can edit a book's title, author and status.
5. As a reader, I can delete a book I no longer need.
6. As a reader, I can change a book's reading status.
7. As a reader, I can filter my collection by status.

These features correspond to the existing PF-01–PF-07 Trello cards.

## Technical Considerations

**Data:** Book ID, title, author, status and owner UserId; Identity account information.  
**Accounts:** ASP.NET Core Identity manages authentication; server-side code uses the current user identity.  
**Hosting:** Railway; persistent SQLite database and Data Protection keys on the `/data` volume.  
**Compatibility:** Browser-based UI using Bootstrap, tested on mobile and desktop.  
**Security:** Authorization on book pages, owner checks for every read/update/delete operation, and validated form inputs.  
**External services:** No third-party catalog/API required.

## Project Links

- Source code: https://github.com/STU6266/CSE325-Group-Project
- Working demo: https://cse325-group-project-production.up.railway.app/
- Board: CSE 325 – Reading Tracker (confirm publicly accessible Trello URL before Canvas submission).

## Meeting Submission Note

Complete the meeting-attendees summary with the names of people who actually attended. This proposal describes the agreed project implementation, not a claim about the attendance at any particular meeting.
