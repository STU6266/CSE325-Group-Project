# Reading Tracker — User Guide

## Open the App

Visit https://cse325-group-project-production.up.railway.app/ on a modern phone or desktop browser. The application is a course demo; use disposable test credentials and no sensitive personal data.

## Create an Account or Log In

Select **Register** on the home page to create a demo account, or **Log in** to use an existing account. Book pages require authentication. Use **Log out** to finish your session.

## Manage Your Books

1. Select **My Books** (route `/books`). Your own saved books appear in cards.
2. Select **+ Add Book** (`/books/add`). Enter a title and author, choose a status, and select **Save Book**.
3. Select **Edit** on one of your book cards to change details or status. Select **Save Changes**.
4. Select **Delete** to review a book's information; choose **Delete Book** to confirm or **Cancel** to keep it.
5. Use the status filter to show **All**, **Want to Read**, **Reading**, or **Finished** books.

## Validation and Messages

- A title and author are required. Whitespace alone is not accepted.
- Titles may contain up to 200 characters; authors up to 120 characters.
- The app displays feedback after adding, updating or deleting a book.
- Empty lists and empty filter results have their own messages.
- An unknown or unauthorized book ID displays **Book not found** rather than exposing another account's book.

## Privacy and Persistence

Each account sees and edits only its own books. Book data is stored on a persistent SQLite database volume, so normal application restarts do not clear saved books. This demo does not provide production email confirmation or password-recovery email delivery.

## Troubleshooting

- **Cannot open My Books:** confirm you are logged in.
- **Cannot save:** check the required title/author fields and their length limits.
- **Book not found:** the book may not exist or may belong to another account.
- **List does not load:** select Retry if shown, or refresh the page and sign in again.
- **Forgot password:** automatic email reset is not configured for the course demo; use a disposable demo account and contact the team if needed.

## Maintainer Links

- Source: https://github.com/STU6266/CSE325-Group-Project
- Work tracking: CSE 325 – Reading Tracker Trello board
