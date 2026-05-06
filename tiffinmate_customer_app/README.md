# 🍽️ TiffinMate Customer App

TiffinMate Customer App is a Flutter mobile application designed to help students, office workers, PG residents, and bachelors discover local homemade tiffin providers. It enables users to browse active kitchens, check today's menu, view 7-day weekly subscription menus, request trial meals, subscribe for monthly packages, track orders, and submit reviews.

This application is currently in **V1 Mock Mode**, utilizing high-fidelity static and mock data to test end-to-end frontend user flows before integrating the Supabase backend.

---

## 🎯 Target Users
* **Students:** Looking for daily, healthy, and budget-friendly homemade meals away from home.
* **Office Workers:** Seeking convenient, hot, and hygienic lunch or dinner options at their workplaces.
* **PG Residents & Bachelors:** Who don't have access to kitchens and want authentic homemade tastes.
* **Homemade Food Lovers:** Anyone looking for curated local cooking over standard restaurant food.

---

## 🚦 App Flow
```text
Splash ──> Login/Register ──> Home ──> Provider Detail ──> Today/Weekly Menu ──> Trial/Subscription Request ──> My Orders ──> Order Detail ──> Review/Profile
```

---

## ✨ Core Features
* **Mock Authentication:** Fully functional login flow with status-specific state simulations (including blocked/unblocked states and cross-role error handling).
* **Provider Discovery:** Browse local home kitchens with real-time text search and advanced filters (by Area, Food Type, and Delivery availability).
* **Provider Detail View:** Explore provider pricing, contact information, operational status, delivery regions, and ratings.
* **Today's Menu Updates:** Instant read-only view of today's lunch, dinner, and daily special offerings.
* **Weekly Subscription Menu:** View a 7-day (Monday to Sunday) read-only subscription meal planner to understand weekly rotations before purchasing.
* **Trial Meal Booking:** Submit a request for a one-time trial tiffin to test food quality.
* **Monthly Subscription Request:** Seamlessly request monthly repeating lunch and/or dinner plans.
* **My Orders & Tracking:** Keep track of trial bookings and subscription statuses in a structured historical list.
* **Order Cancellation:** Cancel any pending trial or subscription requests directly with an interactive confirmation dialog.
* **Review & Rating System:** Provide a 5-star rating and textual review for completed orders, preventing duplicate reviews per order.
* **Customer Profile:** View and edit personal profile details (Name, Phone, Address, Area) locally.
* **Clean Navigation:** Smooth, responsive bottom navigation bar and Hero animations for detail transitions.

---

## 🔑 Demo Credentials

Test the role-based flows and error scenarios with these credentials:

| Account Type | Email | Password | Behavior / Simulation |
| :--- | :--- | :--- | :--- |
| **Active Customer** | `customer@test.com` | `123456` | Logs in successfully to the home dashboard. |
| **Blocked Customer** | `blocked@test.com` | `123456` | Triggers a custom blocked error screen. |
| **Wrong Role User** | `provider@test.com` | `123456` | Triggers an access denied error (wrong panel). |

---

## 🛠️ Tech Stack
* **Framework:** [Flutter Mobile](https://flutter.dev)
* **Language:** [Dart](https://dart.dev)
* **State Management:** [Provider](https://pub.dev/packages/provider)
* **Navigation:** Navigator 1.0 (Named Routes with argument passing)
* **Dependencies:** `url_launcher` (for contacting providers via WhatsApp/Phone), `intl` (for date formatting)
* **Backend Status:** Supabase PostgreSQL database schema is fully planned and prepared, but not integrated yet.

---

## 🏗️ Folder Structure
```text
lib/
  core/         # Color themes, spacing tokens, routes, and mock data sources
  models/       # JSON-serializable data models (TiffinProvider, Menu, Order, WeeklyMenu, Review)
  providers/    # Mock state management controllers (AuthProvider, CustomerProvider, OrderProvider, ReviewProvider)
  screens/      # Screen interfaces organized by domain
    splash/     # professional fade-in entry screen
    auth/       # Login, Register, Forgot Password, Profile Onboarding
    customer/   # Home, List, Details, Menus, Booking, Orders, Profile
  services/     # Empty/Skeleton service definitions prepared for Supabase API integration
  widgets/      # Reusable UI widgets (AppButton, AppInput, AppCard, StatusChip, AppInlineLoader)
```

---

## 💡 Mock Mode Notes
* **No Live Backend:** No remote database is currently connected; all operations are executed in memory.
* **State Volatility:** All modified data (profile edits, placed orders, submitted reviews) will reset back to default mock values when the application restarts.
* **No Real Transactions:** Booking trial orders or subscriptions does not charge actual money, nor does it send real delivery alerts.
* **Simulated Delay:** Network-like loading indicators are simulated using artificial futures to verify loading states.

---

## 🚫 Out of Scope for V1
* Online payment gateway integrations (e.g., Razorpay, Stripe)
* Google Maps API integrations for live delivery tracking or geographical search
* Real-time push notifications or in-app live chat
* Virtual customer wallets or discount coupon managers
* AI-based meal recommendation or diet plan generator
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

Follow these instructions to get the TiffinMate Customer App running on your machine:

1. **Prerequisites:** Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
2. **Get Dependencies:** Run the following command in the customer directory:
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