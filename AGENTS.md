# AGENTS.md - TreeBlazz Codebase Guide for AI Agents

## Project Overview
**TreeBlazz** is a Flutter delivery/marketplace app with a complex payment system. It integrates Firebase (auth, Firestore, notifications), Aeropay (split payment gateway), and GetX state management. The project has three merchant entities (TreeBlazz service, Dispensary partners, Delivery partners) that need coordinated split payments.

**Key Tech Stack:**
- **Frontend:** Flutter, GetX (state management), GetStorage (local persistence)
- **Backend:** Firebase (Auth, Firestore, Cloud Functions, FCM)
- **Payments:** Aeropay SDK with split transactions (3 concurrent payments)
- **Functions:** TypeScript Firebase Cloud Functions

---

## Architecture & Key Patterns

### 1. **GetX Controller Pattern (State Management)**
All dynamic state lives in GetxControllers extending `GetxController`. Controllers are registered globally via `Get.put()` or binding and accessed via `Get.find()`.

**Key Controllers:**
- `AuthRepository` - Firebase auth lifecycle (signin, signup, phone auth, social auth)
- `UserController` - User profile & data fetching
- `CartController` - Cart items & operations
- `CheckoutController` - Checkout flow & order creation
- `AeropayPaymentController` / `AeropayController` - Payment integration
- `NetworkManager` - Connectivity checking (critical for offline handling)

**Pattern:** Controllers use `.obs` (observable) properties for reactive UI binding:
```dart
RxList<CartItem> cartItems = <CartItem>[].obs;
var isLoading = false.obs;
```
Access via `Obx(() => Text(controller.isLoading.value ? 'Loading' : 'Done'))` in widgets.

### 2. **Firebase Initialization (main.dart)**
Firebase must initialize BEFORE app runs. See `main.dart` lines 145-260 for exact sequence:
1. WidgetsFlutterBinding.ensureInitialized()
2. SystemChrome.setPreferredOrientations() (portrait only)
3. GetStorage.init() (local storage)
4. Optional: dotenv.load() (environment variables)
5. Firebase.initializeApp() with try-catch for duplicate-app error
6. FirebaseAppCheck.activate() (security - debug mode for dev)
7. FlutterError handlers → Crashlytics (error tracking)
8. Notification handlers (_firebaseMessagingBackgroundHandler)
9. SystemChrome.setPreferredOrientations again (portrait only)

**Critical:** Any Firebase call before initialization will fail silently. Duplicate app errors are expected in hot reload - catch and ignore.

### 3. **Feature-Based Folder Structure**
```
lib/features/
├── authentication/     # Auth flow (signin, signup, phone, OTP)
├── shop/              # Core shopping (home, product, cart, orders)
├── payment/           # Aeropay payment integration
├── personalization/   # User profile, address, settings
└── static/            # Navigation, onboarding, splash, FAQ
```
Each feature has: `controller/`, `view/screens/`, `view/widgets/`, models.

### 4. **Data Layer - Repositories Pattern**
- `lib/data/repositories/auth_repository.dart` - Auth logic, screen redirect
- `lib/data/repositories/user_repository.dart` - Firestore user ops
- Models in `lib/data/models/` (user_model.dart, order_model.dart, etc.)
- Local storage via `AppLocalStorage` singleton (storage_utility.dart)

**Key Repository Methods:**
- `AuthRepository.signinWithEmailAndPassword()`
- `AuthRepository.screenRedirect()` - Redirects splash → onboarding/signin/home based on auth state
- `UserRepository.fetchUserDetails()` - Fetches from Firestore `/Users/{uid}`

### 5. **Aeropay Split Payment Flow**
Three separate merchants require three CONCURRENT transactions:
- **TreeBlazz (1584):** Service fee
- **Dispensary Partner (2004):** Product subtotal
- **Delivery Partner (2005):** Shipping fee

See COMPLETE_AEROPAY_FLOW.md for full diagram. Key flows:

**New User Flow:**
1. User clicks "Link New Bank"
2. Call `/token` API with `scope: 'userForMerchant'` for each merchant → get unique tokens
3. Open Aerosync widget (Aeropay's UI) to link bank account
4. On return: Create split transactions (3 concurrent calls to Aeropay)
5. Save to Firestore `/Transactions` collection

**Returning User Flow:**
1. User selects previously linked bank
2. Get user-for-merchant tokens for all 3 merchants
3. Call Aeropay transaction API 3 times concurrently via `Future.wait()`
4. Save transaction model to Firestore

**Payment Controller Details** (`lib/features/payment/controller/payment_controller.dart`):
- Merchant IDs are hardcoded: 1584, 2004, 2005
- Aeropay API: `https://api.sandbox-pay.aero.inc` (sandbox)
- API Key/Secret stored directly (⚠️ move to env vars)
- Token generation: POST to `/token` with api_key, api_secret, scope, id, userId
- Bank account fetch: GET `/user?userId={uuid}` with Bearer token
- Transactions: Create via Aeropay SDK or HTTP POST

### 6. **Firestore Collections Structure**
Key collections used throughout:
- `/Users/{uid}` - User profile (email, phone, addresses, payment methods)
- `/Products` - Product catalog
- `/Orders/{orderId}` - Order data
- `/Transactions/{transactionId}` - Payment records
- `/Categories` - Product categories
- `/Stores` - Store/dispensary info

### 7. **Notification System**
Firebase Cloud Messaging (FCM) + local notifications:
- `PushNotificationService` handles setup in `lib/services/`
- Background handler: `_firebaseMessagingBackgroundHandler()` (must be @pragma('vm:entry-point'))
- Local notifications shown via FlutterLocalNotificationsPlugin
- FCM tokens stored in Firestore for user targeting

**Cloud Functions** (`functions/src/notifications/orderNotifications.ts`):
- `notifyStoresOnNewOrder()` - Triggered when order created
- `notifyUserAndStoresOnOrderStatusUpdate()` - When order status changes

### 8. **Routing System**
GetX named routes via `generateRoute()` in `lib/utils/routing/router.dart`:
- Routes use screen name constants (e.g., `SignInScreen.routeName`)
- Navigation via `Get.toNamed('/route')` or `Get.off(()=>Screen())`
- Splash screen handles redirect logic based on auth state

---

## Critical Development Workflows

### **Setting Up Dev Environment**
1. Install Flutter SDK (3.3.0+ required by pubspec.yaml)
2. Run `flutter pub get` to fetch dependencies
3. Create `.env` file with Aeropay credentials (optional, app handles missing .env)
4. Set up Firebase: `flutterfire configure` (generates firebase_options.dart)
5. Build Android: `flutter build apk` or run via IDE

### **Testing Aeropay Integration**
- **Sandbox environment** by default (API endpoints in payment_controller.dart)
- Test credentials in WEBHOOK_SETUP_GUIDE.md
- Create test transactions via payment flow
- Monitor Cloud Functions logs: `firebase functions:log`

### **Firebase Cloud Functions Deployment**
```bash
cd functions
npm install
npm run build  # TypeScript → JavaScript
firebase deploy --only functions
```
Functions handle: webhook verification (Aeropay signatures), order notifications, real-time updates.

### **Debugging Checklist**
1. **Auth loops:** Check `AuthRepository.screenRedirect()` conditions
2. **Payment failures:** Enable Aeropay API logging, check token generation
3. **Firestore access:** Ensure user exists in `/Users/{uid}` collection
4. **Offline:** `NetworkManager.isConnected()` called before network ops
5. **Notifications:** Check FCM token in Cloud Functions logs

---

## Project-Specific Conventions & Patterns

### **Naming Conventions**
- Controllers: `{Feature}Controller` (e.g., SignInController, CheckoutController)
- Models: `{Entity}Model` (e.g., OrderModel, CartItemModel)
- Local storage keys: UPPERCASE_WITH_UNDERSCORES (e.g., "REMEMBER_ME_EMAIL")
- Merchant constants hardcoded as strings (should be config)

### **Error Handling Pattern**
Controllers wrap async operations in try-catch with user feedback:
```dart
try {
  FullScreenLoader.openLoadingDialog("Loading...", AppImages.loadingAnimation);
  // API call
  FullScreenLoader.stopLoading();
} catch (e) {
  MySnackBar.showError(title: 'Error', message: e.toString());
  FullScreenLoader.stopLoading();
}
```
Three feedback mechanisms: FullScreenLoader (blocking overlay), MySnackBar (toast), exceptions.

### **Split Payment Transaction Save Pattern**
After 3 Aeropay transactions succeed:
1. Create `TransactionModel` with all 3 sub-transaction IDs
2. Save to Firestore `/Transactions/{uuid}`
3. Create Order document
4. Update product stock
5. Clear cart
6. Navigate to success screen

### **Local Storage Pattern**
- Use `AppLocalStorage` singleton for user-scoped data
- Use `GetStorage().write()` for app-wide settings
- Keys are strings; values auto-serialized by GetStorage

### **Address & Location Pattern**
- `AddressController` manages user's saved addresses
- Uses `geolocator` & `geocoding` packages for location detection
- Addresses saved in Firestore user document

---

## Common Integration Points & Dependencies

### **External APIs**
- **Aeropay:** https://api.sandbox-pay.aero.inc/token (POST for tokens), /user (GET accounts), split transactions
- **Firebase Auth:** Email/password, Google Sign-In, Facebook Auth, Phone Auth (OTP)
- **Firestore:** Real-time user data sync via listeners
- **FCM:** Push notifications (tokens stored in Firestore)

### **Critical Environment Variables**
- `.env` can contain Aeropay API credentials (currently hardcoded - SECURITY ISSUE)
- Firebase config in `firebase_options.dart` (auto-generated)
- Merchant IDs in payment controller (should be env vars)

### **Package Interdependencies**
- GetX depends on GetStorage (local state)
- AuthRepository depends on UserRepository (user data after auth)
- Payment controllers depend on Aeropay SDK (aerosync_flutter_sdk)
- All network ops should check NetworkManager.isConnected() first

---

## Debugging & Logging

### **Print Debugging**
Controllers use `print()` statements with emojis (🚀, ✅, ❌, 🌐, etc.). When modifying, maintain this style for clarity.

### **Log Locations**
- **Flutter console:** `flutter logs` or IDE console
- **Firebase Functions:** `firebase functions:log`
- **Firestore:** Inspect documents in Firebase Console
- **FCM tokens:** Look in user document under `/Users/{uid}/fcmToken`

### **Common Issue Patterns**
1. **"User not found"** → Firestore document missing, check `/Users/{uid}`
2. **"No internet"** → NetworkManager.isConnected() returned false
3. **Payment "Invalid Token"** → Token expired or wrong merchant ID
4. **Notification not received** → FCM token not in Firestore or function not triggered

---

## Key Files Reference

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry, Firebase init sequence |
| `lib/data/repositories/auth_repository.dart` | Auth logic, screen routing |
| `lib/features/payment/controller/payment_controller.dart` | Aeropay integration, split transactions |
| `lib/features/shop/checkout/controller/checkout_controller.dart` | Order creation, inventory updates |
| `lib/data/datasources/local/storage_utility.dart` | Local storage wrapper |
| `functions/src/webhooks/aeropayWebhook.ts` | Webhook verification & handling |
| `lib/services/push_notification_service.dart` | FCM setup, notifications |
| `COMPLETE_AEROPAY_FLOW.md` | Visual payment flow diagrams |

---

## Final Notes for AI Agents

- **Start with:** main.dart to understand app lifecycle, then AuthRepository for user flow
- **For payments:** Read COMPLETE_AEROPAY_FLOW.md first, then payment_controller.dart
- **When modifying:** Keep GetX patterns consistent (use .obs for state, Get.find() for access)
- **Before deploying:** Check Firestore security rules, API credentials in .env, Firebase App Check configuration
- **The app prioritizes:** User authentication → Profile setup → Product browsing → Cart → Checkout → Split payment → Order tracking

