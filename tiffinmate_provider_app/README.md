# 🍳 TiffinMate Provider App

TiffinMate Provider App is a Flutter mobile application designed for home cooks, local tiffin providers, small kitchens, and meal subscription businesses. It empowers culinary creators to manage their daily business, publish today's lunch/dinner selections, configure 7-day weekly menu planners, review and approve trial or monthly subscription requests, track deliveries, and maintain their digital kitchen profile.

This application is currently in **V1 Mock Mode**, utilizing high-fidelity static and mock data to test end-to-end frontend management flows before integrating the Supabase backend.

---

## 🎯 Target Users
* **Home Cooks:** Who want to monetize their cooking skills and offer homemade food to a larger audience.
* **Local Tiffin Providers:** Looking to digitize their manual ledger records, order collections, and menu distributions.
* **Small Commercial Kitchens:** Seeking a simple mobile solution to manage subscription meal programs.
* **Meal Subscription Businesses:** Running structured dietary, fitness, or ethnic meal-plan subscription services.

---

## 🚦 App Flow
```text
Splash ──> Login ──> Dashboard ──> Menu/Weekly Menu/Orders/Profile ──> Order Detail ──> Accept/Reject/Delivered
```

---

## ✨ Core Features
* **Mock Provider Login:** Secure mock-authenticated entry with credentials verification and simulated network processing.
* **Kitchen Dashboard:** High-level summary cards showing active subscription counts, pending trial bookings, today's meal delivery counts, and cumulative earnings.
* **Daily Menu Updates:** Simple forms enabling providers to publish or update today's lunch, dinner, and custom daily specials for their customer-facing profiles.
* **7-Day Weekly Menu Planner:** Manage the recurring subscription menu rotations (Monday to Sunday) with distinct lunch and dinner dishes and weekly specialty items.
* **Order Request Management:** Real-time (simulated) notification list containing pending trial bookings and monthly subscription requests.
* **Accept/Reject Operations:** Process incoming customer requests, updating status indicators immediately.
* **Delivery Progress Tracking:** Easily mark prepared meals as "Delivered" to update the historical logs and customer tracking interfaces.
* **Digital Profile Customization:** View and edit essential kitchen details including Kitchen Name, Owner Name, Contact Phone, Full Address, and active delivery areas.
* **Business Configurations (Settings):** Toggles to turn on/off automatic trial bookings, monthly subscriptions, and delivery availability.
* **Clean Layout:** Smooth bottom navigation bar and detailed status chips for quick scannability.

---

## 🔑 Demo Credentials

Test the provider management flows with these credentials:

| Account Type | Email | Password | Behavior / Simulation |
| :--- | :--- | :--- | :--- |
| **Active Provider** | `provider@test.com` | `123456` | Logs in successfully to the provider dashboard. |

---

## 🛠️ Tech Stack
* **Framework:** [Flutter Mobile](https://flutter.dev)
* **Language:** [Dart](https://dart.dev)
* **State Management:** [Provider](https://pub.dev/packages/provider)
* **Navigation:** Navigator 1.0 (Named Routes with argument passing)
* **Dependencies:** `url_launcher` (for external triggers), `intl` (for date formatting)
* **Backend Status:** Supabase PostgreSQL database schema is fully planned and prepared, but not integrated yet.

---

## 🏗️ Folder Structure
```text
lib/
  core/         # Color themes, spacing tokens, routes, and mock data sources
  models/       # JSON-serializable data models (TiffinProvider, Menu, Order, WeeklyMenu, Review)
  providers/    # Mock state management controllers (AuthProvider, ProviderStateProvider, OrderProvider)
  screens/      # Screen interfaces organized by domain
    splash/     # professional fade-in entry screen
    auth/       # Login interface
    provider/   # Dashboard, Menu Updates, Weekly Planner, Order Actions, Profile, Settings
    error/      # Fallback error screens
  services/     # Empty/Skeleton service definitions prepared for Supabase API integration
  widgets/      # Reusable UI widgets (AppButton, AppInput, AppCard, StatusChip, AppInlineLoader)
```

---

## 💡 Mock Mode Notes
* **No Live Backend:** No remote database is currently connected; all operations are executed in memory.
* **State Volatility:** All modified data (daily menu changes, weekly planner inputs, order accept/reject actions, and profile edits) will reset back to default mock values when the application restarts.
* **No Real Operations:** Accepting order requests does not send physical delivery partners, nor does it process real credit card payments.
* **Simulated Delay:** Network-like loading indicators are simulated using artificial futures to verify loading states.

---

## 🚫 Out of Scope for V1
* Online payment collection gateways or direct bank settlement modules
* Google Maps API integrations for route planning, distance calculators, or real-time delivery boy locations
* Real-time push notifications or in-app live chat with customers
* Virtual merchant wallet withdrawals or transaction histories
* Automated nutritional breakdown calculations (Calories, Protein, Carbs, Fats) per meal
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

Follow these instructions to get the TiffinMate Provider App running on your machine:

1. **Prerequisites:** Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
2. **Get Dependencies:** Run the following command in the provider directory:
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
5. **Launch App:** Run the application on your connected simulator or device:
   ```bash
   flutter run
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
