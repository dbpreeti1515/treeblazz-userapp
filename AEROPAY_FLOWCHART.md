# Aeropay Payment Integration Flowchart

This document provides a comprehensive flowchart of the Aeropay split payment implementation for TreeBlazz.

## Overview

The implementation supports three payment flows:
1. **New User Flow**: User links a bank account for the first time
2. **Network User Flow**: User has an existing Aeropay account (requires MFA verification)
3. **Returning User Flow**: User selects from previously linked bank accounts

All flows end with **Split Payment** across 3 merchants:
- TreeBlazz (Service Fee)
- Dispensary Partner (Subtotal)
- Delivery Partner (Shipping)

---

## Main Payment Flow

```mermaid
flowchart TD
    Start([User Clicks Place Order]) --> ShowBottomSheet[Show Payment Bottom Sheet]
    ShowBottomSheet --> DisplayOptions{Display Payment Options}
    
    DisplayOptions --> Option1[Existing Linked Banks]
    DisplayOptions --> Option2[Link New Bank]
    
    Option1 --> SelectBank[User Selects Bank]
    Option2 --> ClickContinue[User Clicks Continue]
    SelectBank --> ClickContinue
    
    ClickContinue --> CheckSelection{Check Selection}
    CheckSelection -->|No Selection| ShowError[Show Error Message]
    CheckSelection -->|Existing Bank| ReturningFlow[Returning User Flow]
    CheckSelection -->|Link New Bank| NewUserFlow[New User Flow]
    
    ReturningFlow --> InitReturning[Initialize Returning User]
    NewUserFlow --> InitNewUser[Initialize New User]
    
    InitReturning --> SplitPayment[Create Split Transactions]
    InitNewUser --> CheckUserType{Check createUser Response}
    
    CheckUserType -->|New User| OpenAerosync[Open Aerosync Widget]
    CheckUserType -->|Existing User| NetworkUserFlow[Network User Flow]
    
    OpenAerosync --> LinkBank[Link Bank Account]
    NetworkUserFlow --> MFADialog[Show MFA Dialog]
    
    MFADialog --> VerifyMFA{User Verified?}
    VerifyMFA -->|No| ShowError
    VerifyMFA -->|Yes| LoadAccounts[Load Bank Accounts from Aeropay]
    
    LoadAccounts --> SelectAccount[User Selects Account]
    SelectAccount --> PrepareTokens[Prepare Merchant Tokens]
    PrepareTokens --> SplitPayment
    
    LinkBank --> SplitPayment
    
    SplitPayment --> ProcessTransactions[Process 3 Split Transactions]
    ProcessTransactions --> CheckSuccess{All Successful?}
    
    CheckSuccess -->|No| ShowError
    CheckSuccess -->|Yes| CreateOrder[Create Order in Firebase]
    CreateOrder --> ClearCart[Clear Cart]
    ClearCart --> OrderPlaced[Show Order Placed Screen]
    
    ShowError --> End([End])
    OrderPlaced --> End
    
    style Start fill:#e1f5ff
    style OrderPlaced fill:#c8e6c9
    style ShowError fill:#ffcdd2
    style SplitPayment fill:#fff9c4
```

---

## Detailed Flow: New User

```mermaid
flowchart TD
    Start([New User Flow Starts]) --> SetLoading[Set isLoading = true]
    SetLoading --> GetMerchantToken1[Get Merchant Token - TreeBlazz]
    
    GetMerchantToken1 --> CreateUser1[Create User for Merchant - TreeBlazz]
    CreateUser1 --> UnverifyMFA[Unverify User for MFA Testing]
    UnverifyMFA --> CreateUser2[Create User with Header - TreeBlazz]
    
    CreateUser2 --> CheckResponse{Check createUser Response}
    
    CheckResponse -->|existingUser found| NetworkFlow[Switch to Network User Flow]
    CheckResponse -->|user created| GetUserToken1[Get User-for-Merchant Token - TreeBlazz]
    
    GetUserToken1 --> GetAerosync1[Get Aerosync Widget Credentials - TreeBlazz]
    
    GetAerosync1 --> GetMerchantToken2[Get Merchant Token - Dispensary]
    GetMerchantToken2 --> CreateUser3[Create User - Dispensary]
    CreateUser3 --> GetUserToken2[Get User-for-Merchant Token - Dispensary]
    GetUserToken2 --> GetAerosync2[Get Aerosync Widget Credentials - Dispensary]
    
    GetAerosync2 --> GetMerchantToken3[Get Merchant Token - Delivery]
    GetMerchantToken3 --> CreateUser4[Create User - Delivery]
    CreateUser4 --> GetUserToken3[Get User-for-Merchant Token - Delivery]
    GetUserToken3 --> GetAerosync3[Get Aerosync Widget Credentials - Delivery]
    
    GetAerosync3 --> OpenWidget[Open Aerosync SDK Widget]
    OpenWidget --> UserLinksBank[User Links Bank via Widget]
    
    UserLinksBank --> OnSuccess{Widget onSuccess?}
    OnSuccess -->|Yes| LinkAccount[Call linkBankAccount API]
    OnSuccess -->|No| HandleError[Handle Error/Close]
    
    LinkAccount --> SaveAccount[Save Bank Account Locally]
    SaveAccount --> SplitPayment[Create Split Transactions]
    
    NetworkFlow --> End([End])
    HandleError --> End
    SplitPayment --> End
    
    style Start fill:#e1f5ff
    style SplitPayment fill:#fff9c4
    style NetworkFlow fill:#ffccbc
    style HandleError fill:#ffcdd2
```

---

## Detailed Flow: Network User (MFA Required)

```mermaid
flowchart TD
    Start([Network User Flow Starts]) --> GetMerchantToken[Get Merchant Token - TreeBlazz]
    GetMerchantToken --> CreateUser1[Create User - TreeBlazz]
    CreateUser1 --> UnverifyMFA[Unverify User for MFA Testing]
    UnverifyMFA --> CreateUser2[Create User with Header - TreeBlazz]
    
    CreateUser2 --> CreateUsersOther[Create Users for Dispensary & Delivery]
    CreateUsersOther --> ShowMFADialog[Show MFA Confirmation Dialog]
    
    ShowMFADialog --> UserEntersOTP[User Enters OTP Code]
    UserEntersOTP --> VerifyOTP[Call confirmUserWithMFA API]
    
    VerifyOTP --> CheckVerification{Verification Successful?}
    CheckVerification -->|No| ShowError[Show Error Message]
    CheckVerification -->|Yes| GetUserToken[Get User-for-Merchant Token]
    
    GetUserToken --> LoadAccounts[Load Bank Accounts from Aeropay API]
    LoadAccounts --> CheckAccounts{Accounts Found?}
    
    CheckAccounts -->|No| ShowError
    CheckAccounts -->|Yes| ShowSelection[Show Bank Account Selection Dialog]
    
    ShowSelection --> UserSelects[User Selects Bank Account]
    UserSelects --> PrepareTokens[Prepare All Merchant Tokens]
    
    PrepareTokens --> SplitPayment[Create Split Transactions]
    
    ShowError --> End([End])
    SplitPayment --> End
    
    style Start fill:#e1f5ff
    style SplitPayment fill:#fff9c4
    style ShowError fill:#ffcdd2
    style VerifyOTP fill:#fff9c4
```

---

## Detailed Flow: Returning User

```mermaid
flowchart TD
    Start([Returning User Flow Starts]) --> SetLoading[Set isLoading = true]
    SetLoading --> GetUserToken1[Get User-for-Merchant Token - TreeBlazz]
    
    GetUserToken1 --> GetAerosync1[Get Aerosync Widget Credentials - TreeBlazz]
    GetAerosync1 --> GetUserToken2[Get User-for-Merchant Token - Dispensary]
    
    GetUserToken2 --> GetAerosync2[Get Aerosync Widget Credentials - Dispensary]
    GetAerosync2 --> GetUserToken3[Get User-for-Merchant Token - Delivery]
    
    GetUserToken3 --> GetAerosync3[Get Aerosync Widget Credentials - Delivery]
    GetAerosync3 --> SplitPayment[Create Split Transactions]
    
    SplitPayment --> End([End])
    
    style Start fill:#e1f5ff
    style SplitPayment fill:#fff9c4
```

---

## Split Payment Transaction Flow

```mermaid
flowchart TD
    Start([Create Split Transactions]) --> SetLoading[Set isLoading = true]
    SetLoading --> CalculateAmounts[Calculate Split Amounts]
    
    CalculateAmounts --> Amount1[Service Fee - TreeBlazz]
    CalculateAmounts --> Amount2[Subtotal - Dispensary]
    CalculateAmounts --> Amount3[Shipping - Delivery]
    
    Amount1 --> Transaction1[Create Transaction - TreeBlazz]
    Amount2 --> Transaction2[Create Transaction - Dispensary]
    Amount3 --> Transaction3[Create Transaction - Delivery]
    
    Transaction1 --> WaitAll[Wait for All 3 Transactions]
    Transaction2 --> WaitAll
    Transaction3 --> WaitAll
    
    WaitAll --> CheckResults{All Successful?}
    
    CheckResults -->|No| ShowError[Show Error Message]
    CheckResults -->|Yes| CreateTransactionModel[Create Transaction Model]
    
    CreateTransactionModel --> SaveToFirestore[Save to Firestore]
    SaveToFirestore --> CreateOrder[Create Order in Firebase]
    
    CreateOrder --> UpdateStock[Update Product Stock]
    UpdateStock --> ClearCart[Clear Cart]
    ClearCart --> Navigate[Navigate to Order Placed Screen]
    
    ShowError --> SetLoadingFalse[Set isLoading = false]
    Navigate --> SetLoadingFalse
    SetLoadingFalse --> End([End])
    
    style Start fill:#e1f5ff
    style Navigate fill:#c8e6c9
    style ShowError fill:#ffcdd2
    style WaitAll fill:#fff9c4
```

---

## API Endpoints Used

### Authentication & User Management
1. **POST /token** - Get merchant token
   - Scope: `merchant`
   - Returns: `token`

2. **POST /token** - Get user-for-merchant token
   - Scope: `userForMerchant`
   - Returns: `token`

3. **POST /user** - Create user
   - Headers: `authorizationToken: Bearer {merchantToken}`
   - Response: `{success: true, user: {...}}` or `{success: true, existingUser: {...}}`

4. **POST /confirmUser** - Confirm user with MFA
   - Headers: `authorizationToken: Bearer {merchantToken}`
   - Body: `{userId, code, phone_number}`

5. **GET /user?userId={userId}** - Get user details
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Returns: `{success: true, user: {bankAccounts: [...]}}`

### Bank Linking
6. **GET /aggregatorCredentials?aggregator=aerosync** - Get Aerosync widget credentials
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Returns: `{token, fastlinkURL, username}`

7. **POST /linkAccountFromAggregator** - Link bank account
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Body: `{user_id, user_password, aggregator: 'aerosync'}`
   - Returns: `{success: true, userBankInfo: {...}}`

### Transactions
8. **POST /transaction** - Create transaction
   - Headers: `authorizationToken: Bearer {userForMerchantToken}`
   - Body: `{amount, merchantId, uuid, userUuid, bankAccountId}`
   - Returns: `{success: true, transactionId, ...}`

### Testing
9. **DELETE /userMerchantVerification** - Unverify user for MFA testing
   - Headers: `authorizationToken: Bearer {merchantToken}`
   - Body: `{userId, merchantId}`

---

## Merchant IDs

- **TreeBlazz**: `1584`
- **Dispensary Partner**: `2004`
- **Delivery Partner**: `2005`

---

## Key Components

### Controllers
- **AeropayController**: Main controller for Aeropay API interactions
- **PaymentHandleController**: Handles payment flow logic and user interactions

### UI Components
- **BankConnectBottomSheet**: Payment method selection bottom sheet
- **PaymentMethodList**: List of payment options (existing banks + link new)
- **BankAccountSelectionDialog**: Dialog for selecting bank accounts
- **ConfirmUserWithMFADialog**: MFA verification dialog

### Models
- **BankAccountModelDetails**: Bank account data model
- **TransactionModel**: Transaction data model with split transactions
- **OrderModel**: Order data model

---

## Error Handling

All flows include comprehensive error handling:
- Network errors
- API errors (with error codes)
- User cancellation
- Timeout errors
- Validation errors

Errors are displayed via `Get.snackbar` and loading state is properly reset.

---

## Loading State Management

The `isLoading` observable is managed throughout the entire flow:
- **Set to `true`**: When Continue button is clicked
- **Maintained `true`**: During all API calls and processing
- **Set to `false`**: Only when:
  - Transaction completes successfully
  - An error occurs
  - User cancels/closes widget

The Continue button shows a loading spinner while `isLoading.value == true`.

---

## Notes

1. **Split Payment**: All three transactions are executed concurrently using `Future.wait()` for better performance.

2. **Token Management**: Different token types are used:
   - Merchant tokens for user creation
   - User-for-merchant tokens for bank operations and transactions

3. **MFA Testing**: The flow includes `unverifyUserForMfaTesting` to reset MFA status for testing purposes.

4. **Account Persistence**: Linked bank accounts are saved locally in Firestore and displayed in the payment bottom sheet.

5. **Transaction Amounts**: Currently using test amounts (1.00) for all three merchants. In production, these should be:
   - TreeBlazz: Service Fee
   - Dispensary: Cart Subtotal
   - Delivery: Shipping Fee

---

## Flow Summary

```
User Action → Payment Selection → Flow Determination
    ↓
[New User] → Create Users → Open Aerosync Widget → Link Bank → Split Payment
    ↓
[Network User] → Create Users → MFA Verification → Select Account → Split Payment
    ↓
[Returning User] → Get Tokens → Split Payment
    ↓
Split Payment → 3 Concurrent Transactions → Create Order → Success
```

---

*Last Updated: Based on current implementation in `aeropay_controller.dart` and `payment_handle_controller.dart`*

