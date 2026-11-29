# CSE 325 — W04–W06 Sprint Record and Personal Retrospective Draft

**Author:** Steven Kemendics | **Project:** Reading Tracker  
**Team repository:** https://github.com/STU6266/CSE325-Group-Project

> Only completed, verifiable work is stated below. Replace `[verify]` fields from your own meeting records before Canvas submission. Estimated and actual hours have intentionally not been fabricated.

## W04 — Authentication and data foundation

**Completed tasks:** RT-10 registration/login, RT-11 EF Core + SQLite database.

**Work performed:** Implemented ASP.NET Core Identity and SQLite data layer, prepared initial migrations and continued team integration through GitHub. Established the server-side foundation for user-owned book records.

**Challenges / blockers:** Identity setup and persistence needed testing in each working copy and environment. Database migrations were required before registering a user in some local worktrees.

**What worked well:** Splitting authentication and data persistence into small testable areas.

**Improvement:** Test migrations on a clean clone and document local setup more explicitly.

**Hours / links:** `[verify hours and W04 commit URL from GitHub history]`.

## W05 — CRUD and frontend integration

**Completed tasks:** RT-14 BookService CRUD/owner checks; RT-16 status/filter components (integrated through team pull requests); first working Railway deployment.

**Work performed:** Connected the real book service to the My Books, Add/Edit/Delete and filter UI. Verified local builds and common CRUD behavior. Helped integrate the status/filter components and deployed the app with a persistent SQLite data directory.

**Challenges / blockers:** Work was split between different branches; a worktree initially lacked Identity tables and required local migrations. Some teammate items were reassigned to finish the integration.

**What worked well:** Review via small pull requests, keeping server-side owner checks in BookService.

**Improvement:** Integrate and test each part earlier so cross-branch differences appear sooner.

**Hours / links:** `[verify hours and W05 commit URL from GitHub history]`.

## W06 — Testing and release preparation

**Completed tasks:** RT-19 security/CRUD testing (16 checklist items complete); partial RT-21 Railway readiness; project verification notes in PR #16.

**Verified browser behavior:** New accounts could register, log in and log out. Add/edit/delete/status filters worked. Account B could not see or edit account A's books. Invalid book ID was rejected. Empty/whitespace titles and author/title length boundaries behaved correctly. Books persisted across a Railway restart/redeploy as reported by Steven. The public HTTPS page opened without browser certificate warnings.

**Open review items:** RT-20 responsive/accessibility test results; RT-25 end-to-end sign-off; final release approval. The HTTPS log warning was reviewed and documented as nonblocking for the course demo. David was requested as reviewer on PR #16.

**What worked well:** Testing invalid and boundary values, not just the happy path, and recording evidence in Trello.

**Improvement:** Close the loop on regression testing and deployment logs before final sign-off.

**Hours / links:** `[verify hours]`; https://github.com/STU6266/CSE325-Group-Project/pull/16

## Meeting summary format (for each required week)

- **Week / date:** `[actual meeting date]`
- **Participants:** `[actual attendees]`
- **Topics discussed:** progress, blockers, review of completed features and priorities.
- **Decisions / owner:** `[actual decisions and assignment owner]`
- **Goals before next meeting:** `[approved next steps]`

Do not submit this draft as a verbatim meeting transcript; it is based on project work records, not a recording of the meetings.
