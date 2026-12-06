# User Stories — HabitPulse Mobile Application

Below are the nine user stories defining the core features and acceptance criteria for the mobile application.

---

### User Story 1: User Registration (Sign-Up)
**As a** new user,  
**I want to** create an account using a username, email address, and password,  
**So that** I can personalize and access my mobile app profile securely.  

**Acceptance Criteria:**
- The sign-up screen displays three input fields: Username, Email, and Password.
- Includes a prominent **Sign Up** button and a navigation link to the **Login** screen.
- Displays a clear error message if any field is empty, the email format is invalid, or the password is shorter than 6 characters.

---

### User Story 2: User Authentication (Login)
**As a** registered user,  
**I want to** log in using my email address and password,  
**So that** I can access my saved habits, preferences, and personalized dashboard.  

**Acceptance Criteria:**
- The login screen displays two input fields: Email and Password.
- Includes a **Log In / Sign In** button and a link to navigate to the **Sign Up** screen.
- Displays a clear authentication error banner/message when invalid credentials or empty fields are submitted.

---

### User Story 3: Home Screen & Branded Header
**As a** logged-in user,  
**I want to** view a clean, organized home screen featuring the app logo in the header and my daily items,  
**So that** I can immediately orient myself and manage my daily tasks or habits.  

**Acceptance Criteria:**
- The `AppBar` displays the application logo alongside the app title.
- Users can add new items, toggle completion status, and access navigation controls from the home screen.

---

### User Story 4: Item Detail View & Navigation
**As a** user browsing items on the home screen,  
**I want to** tap a detail navigation icon on any item to open a dedicated detail screen,  
**So that** I can inspect full item descriptions, category tags, schedules, and completion status.  

**Acceptance Criteria:**
- Each item row on the home screen includes a visible detail navigation icon (`Icons.arrow_forward_ios` / `Icons.info_outline`).
- Tapping the icon navigates to the Detail Screen and renders complete item metadata.

---

### User Story 5: Persistent Local Storage
**As a** mobile app user,  
**I want** my added items, profile settings, and notification preferences to be saved in local storage,  
**So that** my data persists even after closing or restarting the application.  

**Acceptance Criteria:**
- Application data is serialized and persisted via `SharedPreferences`.
- On app launch, stored records are automatically loaded from local storage and rendered on the front-end UI.
- A local storage inspector view or debug log confirms the persisted JSON/key-value entries.

---

### User Story 6: External API Data Integration
**As a** user looking for wellness and productivity tips,  
**I want** the app to fetch live data from an external REST API,  
**So that** I can explore fresh recommendations and add them to my personal list.  

**Acceptance Criteria:**
- Uses asynchronous HTTP `GET` requests (`http` package) and `dart:convert` (`jsonDecode`) to parse remote JSON data.
- Displays loading indicators (`CircularProgressIndicator`), error states, and fetched items cleanly in the UI.

---

### User Story 7: Settings Navigation Menu
**As a** user navigating the app,  
**I want** a dedicated settings menu icon in the app bar that opens a structured menu of options,  
**So that** I can quickly jump to Account Settings, Notifications, API Explore, or Log Out.  

**Acceptance Criteria:**
- A visible settings menu icon (`Icons.settings` / `Icons.menu`) appears in the main screen header.
- Opening the menu reveals clearly labeled navigation items (`ListTile`) for each sub-feature.

---

### User Story 8: Configurable Settings Screen
**As a** user,  
**I want** a settings screen where I can update my display name, select my preferred theme/frequency, and save changes,  
**So that** the app adapts to my personal preferences.  

**Acceptance Criteria:**
- Includes `TextFormField` inputs, `DropdownButton` selectors, and `SwitchListTile` toggles.
- Saves updated preferences persistently using `SharedPreferences` and confirms updates via a `SnackBar`.

---

### User Story 9: Push / Local Notifications Management
**As a** user building daily habits,  
**I want** to enable or disable reminders, configure my notification alert time, and trigger a test notification,  
**So that** I stay on track with timely alerts on my device.  

**Acceptance Criteria:**
- Provides a master `SwitchListTile` to enable/disable notifications for the entire app.
- Allows selecting reminder frequency/time and includes a **Send Test Notification** button that triggers an immediate device/in-app notification alert.
