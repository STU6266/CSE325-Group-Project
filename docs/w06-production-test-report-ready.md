# W06 Production Test Report — Reading Tracker

**Tested application:** https://cse325-group-project-production.up.railway.app/  
**Test reporter:** Steven Kemendics  
**Source:** RT-19 and RT-21 Trello checklists, user-confirmed browser results, code review and Railway checks.  
**Date of consolidation:** 29 November 2026

## Browser results

| Area | Case | Expected | Reported outcome |
|---|---|---|---|
| Accounts | Register two disposable users, log in/log out | Both accounts operate separately | Pass |
| Books | Add/edit/delete and status filters | CRUD and filtering work | Pass |
| Access control | User B lists account A's books | A's books invisible to B | Pass |
| Access control | User B opens/edits/deletes A's book ID | Access blocked | Pass |
| Validation | Empty required title and author | Reject invalid submission | Pass |
| Validation | Title only whitespace | Reject | Pass |
| Validation | Title length = 200 | Accept | Pass |
| Validation | Title length = 201 | Reject | Pass |
| Validation | Author length = 120 | Accept | Pass |
| Validation | Author length = 121 | Reject | Pass |
| Error handling | Edit nonexisting ID 999999 | Book not found | Pass |
| Persistence | View saved book after Railway restart/redeployment | Book is retained | Pass (user reported) |
| HTTPS browser | Load hosted site over HTTPS | No certificate warning | Pass (user reported) |

## Code review, not a penetration test

The real `BookService` obtains the signed-in user's ID from server-side authentication state and filters reads, edits and deletes by `UserId`. Input `UserId` is not trusted as an ownership source when adding a book. The manual browser workflow **did not inject a forged UserId into a raw HTTP request**.

## Hosting verification

- .NET 10 Blazor app deployed successfully to Railway.
- Production SQLite and Data Protection key files use persistent `/data` storage.
- EF Core logs reported the database already up to date after deployment.
- Public HTTPS load tested. The `Failed to determine the https port for redirect` warning was reviewed on 29 Nov 2026: Railway handles public TLS/HTTP redirects at its edge, so no urgent code change is needed for the course demo. See `w06-railway-https-review-ready.md`.

## Outstanding work before final release

- David: RT-20 responsive/accessibility and RT-25 end-to-end acceptance results.
- Team: retest any defects found during those tasks.
- Steven: HTTPS log review documented; apply production hardening only if the team expands beyond the course demo.
- Team: final approval, documentation/video and Canvas submission.

**Conclusion:** The user-confirmed browser tests passed. The application is not yet formally approved as a production-grade service or signed off for the final group submission.
