# RT-20 / RT-25 — Review Checklist for David

**Not yet executed.** This document is prepared to make the remaining review steps quicker; no test is claimed to pass merely because it appears here.

## RT-20 Responsive / Accessibility

- [ ] Home, Register, Login, My Books and Add/Edit/Delete usable at narrow phone width (about 360 CSS pixels).
- [ ] Cards, action buttons, filter and forms do not require horizontal page scrolling.
- [ ] Navigation and forms usable with keyboard only; visible focus indicator.
- [ ] Form inputs have accessible labels, required-field messages and appropriate status feedback.
- [ ] Semantic headings are logically ordered.
- [ ] Reading status badges convey meaning with text, not color alone.
- [ ] Contrast and zoom (200%) checked on phone/desktop.
- [ ] Confirm results and any defects in RT-20 Trello card.

## RT-25 End-to-End Acceptance

- [ ] Register account A; log in; add a book as Want to Read.
- [ ] Change the book to Reading, filter to Reading; confirm it appears.
- [ ] Set Finished, filter to Finished; confirm it appears.
- [ ] Edit title and author and reload My Books; edits remain.
- [ ] Log out of A and log in as separate account B; A's book is not listed.
- [ ] Attempt direct edit/delete of A's book ID from B; access is denied / Book not found.
- [ ] Log back into A; delete the book and confirm it no longer appears.
- [ ] Check invalid input and empty/filter-no-match state.
- [ ] Verify the same core flow on the deployed Railway URL in a fresh session.
- [ ] Record results, screenshots and bugs in RT-25 Trello card and notify Steven before closing RT-21.

## Bug report template

- **Test / requirement:**
- **Environment (device/browser/deployment):**
- **Steps to reproduce:**
- **Expected:**
- **Actual:**
- **Screenshot or console evidence:**
- **Severity / owner:**
- **Fixed and retested?:**
