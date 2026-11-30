# W06 Verification Notes — Steven (RT-19 / RT-21)

This is a **partial update for review**. It records completed checks, not final project acceptance.
No application code or production configuration is changed in this pull request.

## RT-19 — Authentication, CRUD and security

**Browser tests reported by Steven on the deployed Reading Tracker:**

| Test | Result |
| --- | --- |
| Register, log in and log out using two test accounts | Pass |
| Create, view, edit and delete books; use reading-status filters | Pass |
| Account B cannot see account A's books | Pass |
| Account B cannot edit or delete account A's books by URL | Pass |
| Empty title and author are rejected | Pass |
| Title containing only spaces is rejected | Pass |
| Title length of 200 is accepted; 201 is rejected | Pass |
| Author length of 120 is accepted; 121 is rejected | Pass |
| Editing invalid book ID 999999 shows "Book not found" | Pass |

**Code review:** `BookService` obtains the current user ID from the authenticated
principal, filters reads/updates/deletes by that ID, and assigns the owner
server-side when adding a book. The browser tests do not include a manually
crafted HTTP request with a tampered `UserId`.

No defects were reported in the tested scenarios. RT-19 is marked complete
in Trello.

## RT-21 — Partial Railway verification

- Railway deployment from `main` commit `2e38e64` succeeded (November 28, 2026).
- A persistent volume is mounted at `/data`.
- Startup logs show that EF Core migrations are already up to date.
- The hosted app supports registration, login/logout, book operations and filters
  in Steven's browser checks.
- Steven confirmed that saved books remained available after a Railway
  restart/redeployment.
- The public HTTPS page loads without a browser certificate/security warning.

**Application URL:** https://cse325-group-project-production.up.railway.app/

## Still open (do not mark RT-21 complete yet)

- Review the Railway runtime warning: `Failed to determine the https port for redirect.`
  A successful HTTPS browser load does not by itself resolve the server-side warning.
- Review any defects from David's RT-20 responsive/accessibility tests and
  RT-25 end-to-end tests, and fix critical issues.
- Perform the final team release/smoke-test sign-off.
- Demo account registration is configured separately from production-grade
  email verification; do not treat the course demo as production security approval.

## Review request

David: Please review these results and let Steven know if any test evidence
is missing before the final RT-21 sign-off. This PR intentionally does **not**
close RT-21 or modify the application.
