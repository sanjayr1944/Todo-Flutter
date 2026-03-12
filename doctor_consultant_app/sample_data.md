# Sample Data & Admin Guide

Because the Admin interface is used to approve doctors, you must manually create the first Admin user.

## Instructions to create Admin account manually:

1. **Step 1:** Run the Flutter application and navigate to the **Register Page**.
2. **Step 2:** Register a normal Patient account using an email (e.g., `admin@test.com`) and password.
3. **Step 3:** Open the [Firebase Console](https://console.firebase.google.com/), navigate to your project, then to **Firestore Database**.
4. **Step 4:** Look for the `users` collection.
5. **Step 5:** Find the document matching your newly registered account (look for the email field).
6. **Step 6:** Change the `role` field value from `"patient"` to `"admin"`. Ensure `approved` is set to `true` and `blocked` is `false`.

Now, log out and log back in, and you will be routed to the **Admin Dashboard**. From there, you can approve pending doctor registrations.

## Dummy Testing Data (Doctors/Patients):
You can register users via the App's UI directly. 
- A user registered as a **Doctor** will NOT be able to log in until an **Admin** changes their `approved` status to `true` in the Firestore database (or via the Admin dashboard when fully implemented).
- A **Patient** will have immediate access to the Patient dashboard.
