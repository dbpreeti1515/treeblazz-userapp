# Aeropay Payment Flow - Figma Flowchart Guide

This document provides a complete guide for creating the Aeropay payment flowchart in Figma, including all merchants, transactions, and flow details.

---

## 🎨 Figma Design Specifications

### Color Scheme
- **Start/Entry Points**: `#E1F5FF` (Light Blue)
- **Success/Completion**: `#C8E6C9` (Light Green)
- **Errors/Failures**: `#FFCDD2` (Light Red)
- **Process Steps**: `#FFF9C4` (Light Yellow)
- **Decision Points**: `#FFCCBC` (Light Orange)
- **API Calls**: `#E1BEE7` (Light Purple)
- **Merchant Transactions**: `#BBDEFB` (Light Blue)
- **User Actions**: `#F3E5F5` (Light Purple)

### Shape Types
- **Rectangle**: Process steps
- **Diamond**: Decision points
- **Rounded Rectangle**: User actions/UI screens
- **Parallelogram**: API calls
- **Cylinder**: Database operations
- **Hexagon**: Merchant transactions

---

## 📊 Complete Flow Structure

### Level 1: Entry Point

```
┌─────────────────────────────┐
│   User Clicks "Place Order" │
│      (Start - Blue)         │
└──────────────┬──────────────┘
               │
               ▼
```

---

### Level 2: Payment Bottom Sheet

```
┌─────────────────────────────────────┐
│   Show Payment Bottom Sheet         │
│   (UI Screen - Rounded Rectangle)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Display Payment Options           │
│   - Existing Linked Banks (if any) │
│   - Link New Bank Option            │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   User Selects Payment Method       │
│   (User Action - Rounded Rectangle) │
└──────────────┬──────────────────────┘
               │
               ▼
        ┌──────┴──────┐
        │             │
        ▼             ▼
```

---

### Level 3: Flow Branching

#### Branch A: Existing Bank Selected (Returning User)

```
┌─────────────────────────────────────┐
│   Selected: Existing Bank Account   │
│   (Decision - Diamond)              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Returning User Flow               │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Get User-for-Merchant Tokens      │
│   for All 3 Merchants               │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Get Aerosync Widget Credentials  │
│   for All 3 Merchants              │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
               ▼
        [Go to Split Payment Flow]
```

#### Branch B: Link New Bank Selected

```
┌─────────────────────────────────────┐
│   Selected: Link New Bank           │
│   (Decision - Diamond)              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   New User Flow Initiation          │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
```

---

### Level 4: New User Flow - Merchant Setup

#### For Each Merchant (TreeBlazz, Dispensary, Delivery):

```
┌─────────────────────────────────────┐
│   MERCHANT: TreeBlazz (ID: 1584)    │
│   ────────────────────────────────  │
│   1. Get Merchant Token              │
│      POST /token (scope: merchant)   │
│   2. Create User                     │
│      POST /user                      │
│   3. Unverify for MFA Testing       │
│      DELETE /userMerchantVerification│
│   4. Create User (with header)      │
│      POST /user (X-API-Version: 1.1)│
│   5. Get User-for-Merchant Token    │
│      POST /token (scope: userForMerchant)│
│   6. Get Aerosync Credentials      │
│      GET /aggregatorCredentials     │
└──────────────┬──────────────────────┘
```

**Repeat for:**
- **Dispensary Partner (ID: 2004)**
- **Delivery Partner (ID: 2005)**

---

### Level 5: User Type Detection

```
┌─────────────────────────────────────┐
│   Check createUser Response         │
│   (Decision - Diamond)              │
└──────────────┬──────────────────────┘
        ┌──────┴──────┐
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────────┐
│  New User    │  │  Existing User    │
│  (user obj)  │  │  (existingUser)   │
└──────┬───────┘  └────────┬──────────┘
       │                   │
       ▼                   ▼
```

---

### Level 6A: New User Path

```
┌─────────────────────────────────────┐
│   Open Aerosync SDK Widget          │
│   (UI Screen - Rounded Rectangle)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   User Links Bank via Widget        │
│   (User Action - Rounded Rectangle) │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Widget onSuccess Callback         │
│   (Event - Hexagon)                  │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Link Bank Account                 │
│   POST /linkAccountFromAggregator   │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Save Bank Account to Firestore   │
│   (Database - Cylinder)              │
└──────────────┬──────────────────────┘
               │
               ▼
        [Go to Split Payment Flow]
```

---

### Level 6B: Network User Path (MFA Required)

```
┌─────────────────────────────────────┐
│   Show MFA Confirmation Dialog      │
│   (UI Screen - Rounded Rectangle)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   User Enters OTP Code              │
│   (User Action - Rounded Rectangle) │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Confirm User with MFA             │
│   POST /confirmUser                 │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────┐
│  Verified?   │  │  Failed      │
│  (Decision)  │  │  (Error - Red)│
└──────┬───────┘  └──────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│   Get User-for-Merchant Token       │
│   POST /token (userForMerchant)     │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Load Bank Accounts from Aeropay  │
│   GET /user?userId={userId}         │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────┐
│  Accounts    │  │  No Accounts │
│  Found?      │  │  (Error - Red)│
└──────┬───────┘  └──────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│   Show Bank Account Selection       │
│   (UI Screen - Rounded Rectangle)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   User Selects Bank Account         │
│   (User Action - Rounded Rectangle) │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Prepare All Merchant Tokens       │
│   for Split Payment                 │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
        [Go to Split Payment Flow]
```

---

### Level 7: Split Payment Flow (3 Concurrent Transactions)

```
┌─────────────────────────────────────┐
│   Create Split Transactions         │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Calculate Split Amounts           │
│   - Service Fee (TreeBlazz)         │
│   - Subtotal (Dispensary)           │
│   - Shipping (Delivery)             │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
        ┌──────┴──────┐
        │             │
        │   ┌─────────┴─────────┐
        │   │                   │
        ▼   ▼                   ▼
```

#### Transaction 1: TreeBlazz (Service Fee)

```
┌─────────────────────────────────────┐
│   TRANSACTION 1                     │
│   ────────────────────────────────  │
│   Merchant: TreeBlazz               │
│   ID: 1584                          │
│   Amount: Service Fee               │
│   ────────────────────────────────  │
│   POST /transaction                 │
│   Headers:                          │
│   - authorizationToken: tokenA      │
│   - X-API-Version: 1.1             │
│   Body:                             │
│   - amount: serviceFee              │
│   - merchantId: 1584                │
│   - uuid: {generated}               │
│   - userUuid: userUuidA             │
│   - bankAccountId: {selected}       │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
```

#### Transaction 2: Dispensary Partner (Subtotal)

```
┌─────────────────────────────────────┐
│   TRANSACTION 2                     │
│   ────────────────────────────────  │
│   Merchant: Dispensary Partner      │
│   ID: 2004                          │
│   Amount: Cart Subtotal             │
│   ────────────────────────────────  │
│   POST /transaction                 │
│   Headers:                          │
│   - authorizationToken: tokenB      │
│   - X-API-Version: 1.1             │
│   Body:                             │
│   - amount: subtotal                │
│   - merchantId: 2004                │
│   - uuid: {generated}               │
│   - userUuid: userUuidB             │
│   - bankAccountId: {selected}       │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
```

#### Transaction 3: Delivery Partner (Shipping)

```
┌─────────────────────────────────────┐
│   TRANSACTION 3                     │
│   ────────────────────────────────  │
│   Merchant: Delivery Partner        │
│   ID: 2005                          │
│   Amount: Shipping Fee              │
│   ────────────────────────────────  │
│   POST /transaction                 │
│   Headers:                          │
│   - authorizationToken: tokenC       │
│   - X-API-Version: 1.1             │
│   Body:                             │
│   - amount: shipping                │
│   - merchantId: 2005                │
│   - uuid: {generated}               │
│   - userUuid: userUuidC             │
│   - bankAccountId: {selected}       │
│   (API Call - Parallelogram)        │
└──────────────┬──────────────────────┘
```

---

### Level 8: Transaction Results Processing

```
        ┌──────┴──────┐
        │             │
        │   ┌─────────┴─────────┐
        │   │                   │
        ▼   ▼                   ▼
┌──────────┐  ┌──────────┐  ┌──────────┐
│  Tx 1    │  │  Tx 2    │  │  Tx 3    │
│  Result  │  │  Result  │  │  Result  │
└────┬─────┘  └────┬─────┘  └────┬─────┘
     │             │             │
     └─────────────┴─────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│   Wait for All 3 Transactions       │
│   (Future.wait - Process)            │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Check All Transaction Results     │
│   (Decision - Diamond)              │
└──────────────┬──────────────────────┘
        ┌──────┴──────┐
        │             │
        ▼             ▼
┌──────────────┐  ┌──────────────────┐
│  All Success │  │  Any Failed      │
│  (Green)     │  │  (Error - Red)   │
└──────┬───────┘  └──────────────────┘
       │
       ▼
```

---

### Level 9: Success Path

```
┌─────────────────────────────────────┐
│   Create Transaction Model          │
│   - transactionId                   │
│   - splitTransactionId              │
│   - splitTransactions[]             │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Save Transaction to Firestore     │
│   Collection: "Transactions"         │
│   (Database - Cylinder)              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Create Order in Firebase          │
│   - Generate Order ID               │
│   - Build SubOrders                 │
│   - Save to Firestore               │
│   (Database - Cylinder)              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Update Product Stock              │
│   (Database - Cylinder)              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Clear Cart                        │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Navigate to Order Placed Screen   │
│   (UI Screen - Rounded Rectangle)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Set isLoading = false             │
│   (Process - Yellow)                │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   ✅ Payment Complete               │
│   (Success - Green)                 │
└─────────────────────────────────────┘
```

---

## 🔄 Error Handling Flows

### Error Paths (All in Red)

1. **Network Error** → Show Error → Set loading false → End
2. **API Error** → Show Error → Set loading false → End
3. **Transaction Failure** → Show Error → Set loading false → End
4. **MFA Verification Failed** → Show Error → Set loading false → End
5. **No Accounts Found** → Show Error → Set loading false → End
6. **User Cancellation** → Set loading false → End

---

## 📋 Merchant Details Table

| Merchant | ID | Purpose | Amount Type | User UUID | Token |
|----------|----|---------|-------------|-----------|-------|
| **TreeBlazz** | 1584 | Platform/Service | Service Fee | userUuidA | tokenA |
| **Dispensary Partner** | 2004 | Product/Items | Cart Subtotal | userUuidB | tokenB |
| **Delivery Partner** | 2005 | Shipping | Shipping Fee | userUuidC | tokenC |

---

## 🔗 API Endpoints Reference

### Authentication
1. **POST /token** (Merchant Token)
   - Scope: `merchant`
   - ID: merchantId
   - Returns: `token`

2. **POST /token** (User-for-Merchant Token)
   - Scope: `userForMerchant`
   - ID: merchantId
   - userId: userUuid
   - Returns: `token`

### User Management
3. **POST /user** (Create User)
   - Headers: `authorizationToken: Bearer {merchantToken}`
   - Body: `{first_name, last_name, phone_number, email}`
   - Response: `{success: true, user: {...}}` OR `{success: true, existingUser: {...}}`

4. **POST /confirmUser** (MFA Verification)
   - Headers: `authorizationToken: Bearer {merchantToken}`, `X-API-Version: 1.1`
   - Body: `{userId, code, phone_number}`
   - Response: `{success: true}`

5. **GET /user?userId={userId}** (Get User Details)
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`, `X-API-Version: 1.1`
   - Response: `{success: true, user: {bankAccounts: [...]}}`

### Bank Linking
6. **GET /aggregatorCredentials?aggregator=aerosync**
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Response: `{token, fastlinkURL, username}`

7. **POST /linkAccountFromAggregator**
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Body: `{user_id, user_password, aggregator: 'aerosync'}`
   - Response: `{success: true, userBankInfo: {...}}`

### Transactions
8. **POST /transaction** (Create Transaction)
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`, `X-API-Version: 1.1`
   - Body: `{amount, merchantId, uuid, userUuid, bankAccountId}`
   - Response: `{success: true, transactionId, ...}`

### Testing
9. **DELETE /userMerchantVerification**
   - Headers: `authorizationToken: Bearer {merchantToken}`
   - Body: `{userId, merchantId}`

---

## 🎯 Figma Layer Structure

### Suggested Layers (Top to Bottom):
1. **Connectors/Arrows** (All flow arrows)
2. **Error Paths** (Red error flows)
3. **Success Path** (Green completion flow)
4. **Split Transactions** (3 merchant transaction boxes)
5. **API Calls** (All API endpoint boxes)
6. **Process Steps** (Yellow process boxes)
7. **Decision Points** (Orange diamond shapes)
8. **UI Screens** (Rounded rectangles)
9. **User Actions** (Purple rounded rectangles)
10. **Background/Grid**

---

## 📐 Recommended Dimensions

- **Main Flow Boxes**: 200px × 80px
- **Decision Diamonds**: 120px × 120px
- **API Call Boxes**: 250px × 100px
- **Merchant Transaction Boxes**: 280px × 150px
- **Spacing Between Boxes**: 40px vertical, 60px horizontal
- **Canvas Size**: 3000px × 5000px (or use Auto Layout)

---

## 🎨 Visual Elements to Include

1. **Legend/Key** (Top right corner):
   - Color-coded shapes with descriptions
   - API endpoint types
   - Flow types

2. **Merchant Badges**:
   - TreeBlazz: Blue badge with ID 1584
   - Dispensary: Green badge with ID 2004
   - Delivery: Orange badge with ID 2005

3. **Status Indicators**:
   - ✅ Success checkmarks
   - ❌ Error X marks
   - ⏳ Loading spinners
   - 🔄 Concurrent operations

4. **Transaction Details**:
   - Show amount types for each merchant
   - Show UUIDs and tokens used
   - Show response structure

---

## 📝 Notes for Figma Implementation

1. **Use Auto Layout** for consistent spacing
2. **Create Components** for reusable shapes (API calls, decisions, etc.)
3. **Use Variants** for different states (success, error, loading)
4. **Add Annotations** with detailed API information
5. **Create Interactive Prototype** showing the flow
6. **Export as PDF** for documentation
7. **Use Frames** to group related flows

---

## 🔍 Key Decision Points

1. **Payment Method Selection** → Existing Bank vs Link New
2. **User Type Detection** → New User vs Existing User
3. **MFA Verification** → Success vs Failed
4. **Account Loading** → Accounts Found vs No Accounts
5. **Transaction Results** → All Success vs Any Failed

---

## 📊 Flow Statistics

- **Total API Calls**: 15-20 per complete flow
- **Merchants**: 3 (TreeBlazz, Dispensary, Delivery)
- **Concurrent Transactions**: 3
- **User Flows**: 3 (New User, Network User, Returning User)
- **Decision Points**: 5
- **Error Paths**: 6

---

*This guide provides all the information needed to recreate the complete Aeropay payment flow in Figma with all merchants and transactions clearly documented.*

