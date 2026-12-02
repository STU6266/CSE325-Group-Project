# Reading Tracker User Guide

## Open the App

Visit https://cse325-group-project-production.up.railway.app/ on a phone, tablet or desktop browser. The application is a course demo, so please use disposable test credentials and no sensitive personal data.

## Create an Account or Log In

1. Select **Register** in the menu or on the home page, enter an email and a password, and submit the form to create a demo account.
2. Select **Login** to sign in with an existing account.
3. Book pages need you to be signed in. If you open one while signed out, you are sent to the login page.
4. Select **Logout** in the menu when you finish.

## Manage Your Books

1. Select **My Books** in the menu. Your saved books appear as cards showing the title, author and reading status.
2. Select **+ Add Book**, enter a title and author, choose a status, and select **Save Book**. A confirmation message appears on My Books.
3. Select **Edit** on a book card to change its title, author or status, then select **Save Changes**. Select **Cancel** to leave without saving.
4. Select **Delete** on a book card to open the confirmation page. Select **Delete Book** to remove it for good, or **Cancel** to keep it.

## Reading Status and Filter

Each book has one of three statuses, shown as a labeled badge on its card:
- **Want to Read** for books you plan to read.
- **Reading** for books you are reading now.
- **Finished** for books you have completed.

To change a status, edit the book and choose a new one. Use the **Filter** dropdown on My Books to show **All Books**, **Want to Read**, **Reading** or **Finished**. If no book matches the filter, a message appears with a **Show all books** button.

## Validation and Messages

- A title and an author are required, and whitespace alone is not accepted.
- Titles can have up to 200 characters, and authors up to 120 characters.
- The app shows a message after you add, update or delete a book.
- An empty list and an empty filter result have their own messages.
- If a book does not exist or belongs to another account, the page shows **Book not found** and nothing about the other account's books.

## Privacy and Saved Data

Each account sees and edits only its own books. Books are stored in a database on a persistent volume, so they are still there after you log out and back in, and after the app restarts.

## Troubleshooting

- **Cannot open My Books:** make sure you are logged in.
- **Cannot save a book:** check that title and author are filled in and within the length limits.
- **Book not found:** the book may have been deleted or may belong to another account.
- **The list does not load:** select **Retry** if shown, or refresh the page and sign in again.
- **An error banner appears:** select **Reload** and try again.
- **Forgot your password:** the demo does not send reset emails, so register a new disposable account.

## Project Links

- Source code: https://github.com/STU6266/CSE325-Group-Project
- Trello board: https://trello.com/b/4c2CXOhC/cse-325-reading-tracker