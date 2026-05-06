# 💻 TiffinMate Admin Panel

TiffinMate Admin Panel is a Flutter Web application designed for the app owner, operational administrators, and quality control teams. It acts as the command center of the TiffinMate ecosystem, allowing operators to monitor system-wide statistics, review and approve incoming kitchen provider applications, manage or block registered users, audit trial and subscription orders, and resolve customer complaints.

This application is currently in **V1 Mock Mode**, utilizing high-fidelity static and mock data to test end-to-end administration interfaces and responsive web layouts before integrating the Supabase backend.

---

## 🎯 Target Users
* **App Owner:** For tracking business metrics, total active kitchens, subscriber statistics, and overall platform health.
* **Operational Admin/Operator:** Responsible for verifying kitchen hygiene, managing provider lists, and maintaining active user records.
* **Quality Control Team:** Auditing complaints, monitoring customer ratings, and blacklisting policy-violating providers or customers.

---

## 🚦 App Flow
```text
Splash ──> Login ──> Dashboard ──> Providers/Users/Orders/Complaints/Profile ──> Approval/Block/Status Management
```

---

## ✨ Core Features
* **Mock Admin Login:** Secure administrative credentials verification with custom cross-role authentication blocking.
* **Dashboard Analytics:** Visual statistics showing system health metrics, including Total Customers, Registered Kitchens, Active Monthly Subscriptions, and Total Complaints.
* **Provider Verification & Approval:** Interactive workspace for reviewing new provider applications, verifying kitchen locations, and updating statuses (Approve/Reject/Pending).
* **Provider Blacklisting Flow:** Revoke approvals, block accounts, or flag kitchens that violate food quality or operational standards.
* **User Records Management:** Audit lists of registered customers, including contact information and current statuses (Active vs. Blocked).
* **Ecosystem Order Audits:** View ongoing subscription requests, finished trial order histories, and real-time status updates from active kitchens.
* **Complaint Investigation Workspace:** Manage customer-filed complaints, read detail descriptions, and mark them as resolved or pending.
* **Responsive Sidebar Layout:** Flexible sidebar navigation designed specifically for wide desktop monitors, tablets, and mobile screens.
* **Administrative Profile Control:** View and edit local administrative account parameters.

---

## 🔑 Demo Credentials

Test the administrative operations with these credentials:

| Account Type | Email | Password | Behavior / Simulation |
| :--- | :--- | :--- | :--- |
| **Operational Admin** | `admin@test.com` | `123456` | Logs in successfully to the administrative web dashboard. |

---

## 🛠️ Tech Stack
* **Framework:** [Flutter Web](https://flutter.dev)
* **Language:** [Dart](https://dart.dev)
* **State Management:** [Provider](https://pub.dev/packages/provider)
* **Navigation:** Navigator 1.0 (Named Routes with argument passing)
* **Backend Status:** Supabase PostgreSQL database schema is fully planned and prepared, but not integrated yet.

---

## 🏗️ Folder Structure
```text
lib/
  core/         # Color themes, spacing tokens, routes, and mock data sources
  models/       # JSON-serializable data models (TiffinProvider, Menu, Order, WeeklyMenu, Review)
  providers/    # Mock state management controllers (AuthProvider, AdminStateProvider)
  screens/      # Screen interfaces organized by domain
    splash/     # professional fade-in entry screen
    auth/       # Login interface
    admin/      # Dashboard, Provider List, Provider Detail, Users, Orders, Complaints, Profile
    error/      # Fallback error screens
  services/     # Empty/Skeleton service definitions prepared for Supabase API integration
  widgets/      # Reusable UI widgets organized by category
    navigation/ # Sidebar navigation, responsive header bars
    tables/     # Interactive data grids, row actions, custom paginated sheets
```

---

## 💡 Mock Mode Notes
* **No Live Backend:** No remote database is currently connected; all operations are executed in memory.
* **State Volatility:** All modified data (provider approval states, customer blocking actions, complaint resolutions) will reset back to default mock values when the web page is reloaded.
* **No Real Operations:** Approving a kitchen does not send real confirmation emails, nor does blocking a user affect real external sessions.
* **Simulated Delay:** Network-like loading indicators are simulated using artificial futures to verify loading states.

---

## 🚫 Out of Scope for V1
* Direct real-time bank payout systems or financial ledger accounting
* Google Maps API integrations for administrative region mapping or provider coverage heatmaps
* In-app chat systems for direct communication between admin and provider/customer
* Virtual customer wallet adjustments or manual refund settlements
* Automated image moderation tools for user/kitchen-submitted media files
* Real image file uploads (uses beautiful local assets or network URLs)

---

## 📅 Planned Supabase Integration Roadmap
Once the V1 frontend mock stage is finalized, Supabase will be integrated in the following order:
1. **Shared Database Schema:** Deploy the PostgreSQL schema with tables, relationships, and Row Level Security (RLS) rules.
2. **Customer Authentication:** Connect login/register flows to Supabase GoTrue Auth.
3. **Provider Authentication:** Connect provider app login to Supabase Auth.
4. **Admin Authentication:** Integrate roles and permissions for administrative login.
5. **Provider Approval Flow:** Wire up the admin provider approval interface to update the provider's active status in the database.
6. **Provider Listing API:** Fetch verified tiffin providers dynamically based on user selection and area search.
7. **Today’s Menu Updates:** Enable providers to push daily menus, updating customers in real time.
8. **Weekly Menu Planner:** Sync the 7-day subscription planners between providers and customers.
9. **Order Management Database:** Track orders, trials, and active subscription states in a centralized orders table.
10. **Reviews & Feedback:** Persist customer ratings and comments in a dedicated reviews database.
11. **Complaints Panel:** Allow customers to file issues and admins to resolve them directly in the database.

---

## 🚀 How to Run Locally

Follow these instructions to get the TiffinMate Admin Panel running on your web browser:

1. **Prerequisites:** Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and Google Chrome (or any modern web browser).
2. **Get Dependencies:** Run the following command in the admin directory:
   ```bash
   flutter pub get
   ```
3. **Run Code Analyzer:** Ensure the project has zero compilation warnings or static analysis issues:
   ```bash
   flutter analyze
   ```
4. **Identify Incomplete Files:** Confirm that there are no empty placeholder files in your codebase:
   ```bash
   find lib -type f -empty
   ```
5. **Launch App:** Run the application on your Google Chrome browser:
   ```bash
   flutter run -d chrome
   ```

---

## 🎯 Project Purpose
TiffinMate is developed as a real-world, high-fidelity Flutter portfolio project designed to demonstrate:
- **Clean Architecture:** Separation of concerns between UI layers, business models, providers, and mock services.
- **Role-Based App Ecosystem:** Building three distinct panels (Customer, Provider, Admin) targeting different user personas.
- **Robust State Management:** Clean, structured usage of Flutter Provider to manage state, simulate delayed API calls, and maintain local state.
- **User Experience (UX) Excellence:** Pixel-perfect responsive designs, cohesive custom color palettes, custom alerts, form validations, and status tracking.

---

## 👤 Author
**Nikesh Prajapati**  
*Flutter Developer in training*  
Building **TiffinMate** as a real-world tiffin discovery and subscription platform to bridge the gap between hungry individuals and local homemade kitchens.
