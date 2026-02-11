# Complete Aeropay Payment Flow - All Merchants & Transactions

## Complete Flow with All 3 Merchants

```mermaid
flowchart TD
    Start([User Clicks Place Order]) --> ShowSheet[Show Payment Bottom Sheet]
    ShowSheet --> DisplayOptions{User Selects Payment Method}
    
    DisplayOptions -->|Existing Bank| ReturningFlow[Returning User Flow]
    DisplayOptions -->|Link New Bank| NewUserFlow[New User Flow]
    
    %% Returning User Flow
    ReturningFlow --> GetTokensReturning[Get User-for-Merchant Tokens<br/>for All 3 Merchants]
    GetTokensReturning --> GetAerosyncReturning[Get Aerosync Credentials<br/>for All 3 Merchants]
    GetAerosyncReturning --> SplitPayment[Create Split Transactions]
    
    %% New User Flow
    NewUserFlow --> SetupTreeBlazz[Setup TreeBlazz Merchant<br/>ID: 1584]
    SetupTreeBlazz --> SetupDispensary[Setup Dispensary Partner<br/>ID: 2004]
    SetupDispensary --> SetupDelivery[Setup Delivery Partner<br/>ID: 2005]
    
    SetupDelivery --> CheckUserType{Check createUser Response}
    
    CheckUserType -->|New User| OpenAerosync[Open Aerosync Widget]
    CheckUserType -->|Existing User| NetworkFlow[Network User Flow]
    
    OpenAerosync --> LinkBank[Link Bank Account]
    LinkBank --> SplitPayment
    
    NetworkFlow --> MFADialog[Show MFA Dialog]
    MFADialog --> VerifyMFA{User Verified?}
    VerifyMFA -->|No| Error1[Show Error]
    VerifyMFA -->|Yes| LoadAccounts[Load Bank Accounts]
    LoadAccounts --> SelectAccount[User Selects Account]
    SelectAccount --> PrepareTokens[Prepare All Merchant Tokens]
    PrepareTokens --> SplitPayment
    
    %% Split Payment - 3 Concurrent Transactions
    SplitPayment --> CalculateAmounts[Calculate Split Amounts<br/>Service Fee | Subtotal | Shipping]
    
    CalculateAmounts --> Tx1[Transaction 1: TreeBlazz<br/>Merchant ID: 1584<br/>Amount: Service Fee<br/>User UUID: userUuidA<br/>Token: tokenA]
    CalculateAmounts --> Tx2[Transaction 2: Dispensary<br/>Merchant ID: 2004<br/>Amount: Subtotal<br/>User UUID: userUuidB<br/>Token: tokenB]
    CalculateAmounts --> Tx3[Transaction 3: Delivery<br/>Merchant ID: 2005<br/>Amount: Shipping<br/>User UUID: userUuidC<br/>Token: tokenC]
    
    Tx1 --> WaitAll[Wait for All 3 Transactions<br/>Future.wait]
    Tx2 --> WaitAll
    Tx3 --> WaitAll
    
    WaitAll --> CheckResults{All Successful?}
    CheckResults -->|No| Error2[Show Error<br/>Set loading = false]
    CheckResults -->|Yes| CreateModel[Create Transaction Model<br/>with Split Transactions]
    
    CreateModel --> SaveTransaction[Save to Firestore<br/>Collection: Transactions]
    SaveTransaction --> CreateOrder[Create Order in Firebase]
    CreateOrder --> UpdateStock[Update Product Stock]
    UpdateStock --> ClearCart[Clear Cart]
    ClearCart --> OrderPlaced[Navigate to Order Placed Screen]
    OrderPlaced --> SetLoadingFalse[Set isLoading = false]
    SetLoadingFalse --> Success([✅ Payment Complete])
    
    Error1 --> End([End])
    Error2 --> End
    
    style Start fill:#e1f5ff
    style Success fill:#c8e6c9
    style Error1 fill:#ffcdd2
    style Error2 fill:#ffcdd2
    style SplitPayment fill:#fff9c4
    style Tx1 fill:#bbdefb
    style Tx2 fill:#bbdefb
    style Tx3 fill:#bbdefb
    style CheckUserType fill:#ffccbc
    style VerifyMFA fill:#ffccbc
    style CheckResults fill:#ffccbc
```

---

## Detailed Merchant Setup Flow

```mermaid
flowchart TD
    Start([Start Merchant Setup]) --> Merchant1[Merchant 1: TreeBlazz<br/>ID: 1584]
    
    Merchant1 --> MT1[Get Merchant Token<br/>POST /token<br/>scope: merchant<br/>id: 1584]
    MT1 --> CU1[Create User<br/>POST /user<br/>withHeader: false]
    CU1 --> UV1[Unverify for MFA Testing<br/>DELETE /userMerchantVerification]
    UV1 --> CU2[Create User with Header<br/>POST /user<br/>X-API-Version: 1.1]
    CU2 --> UMT1[Get User-for-Merchant Token<br/>POST /token<br/>scope: userForMerchant<br/>userId: userTreeblazz]
    UMT1 --> AC1[Get Aerosync Credentials<br/>GET /aggregatorCredentials]
    
    AC1 --> Merchant2[Merchant 2: Dispensary Partner<br/>ID: 2004]
    
    Merchant2 --> MT2[Get Merchant Token<br/>POST /token<br/>scope: merchant<br/>id: 2004]
    MT2 --> CU3[Create User<br/>POST /user]
    CU3 --> UMT2[Get User-for-Merchant Token<br/>POST /token<br/>scope: userForMerchant<br/>userId: userDispensaryPartner]
    UMT2 --> AC2[Get Aerosync Credentials<br/>GET /aggregatorCredentials]
    
    AC2 --> Merchant3[Merchant 3: Delivery Partner<br/>ID: 2005]
    
    Merchant3 --> MT3[Get Merchant Token<br/>POST /token<br/>scope: merchant<br/>id: 2005]
    MT3 --> CU4[Create User<br/>POST /user]
    CU4 --> UMT3[Get User-for-Merchant Token<br/>POST /token<br/>scope: userForMerchant<br/>userId: userDeliveryPartner]
    UMT3 --> AC3[Get Aerosync Credentials<br/>GET /aggregatorCredentials]
    
    AC3 --> CheckResponse{Check createUser Response}
    CheckResponse -->|user object| NewUserPath[New User Path]
    CheckResponse -->|existingUser object| NetworkUserPath[Network User Path]
    
    style Merchant1 fill:#bbdefb
    style Merchant2 fill:#c8e6c9
    style Merchant3 fill:#ffccbc
    style CheckResponse fill:#fff9c4
```

---

## Split Transaction Details

```mermaid
flowchart LR
    Start([Split Payment Start]) --> Calc[Calculate Amounts]
    
    Calc --> A1[Service Fee<br/>TreeBlazz]
    Calc --> A2[Subtotal<br/>Dispensary]
    Calc --> A3[Shipping<br/>Delivery]
    
    A1 --> T1[POST /transaction<br/>Merchant: 1584<br/>Token: tokenA<br/>UUID: userUuidA]
    A2 --> T2[POST /transaction<br/>Merchant: 2004<br/>Token: tokenB<br/>UUID: userUuidB]
    A3 --> T3[POST /transaction<br/>Merchant: 2005<br/>Token: tokenC<br/>UUID: userUuidC]
    
    T1 --> Wait[Future.wait<br/>Concurrent Execution]
    T2 --> Wait
    T3 --> Wait
    
    Wait --> Process[Process Results]
    Process --> Check{All Success?}
    Check -->|Yes| Success[Create Transaction Model]
    Check -->|No| Error[Show Error]
    
    style T1 fill:#bbdefb
    style T2 fill:#c8e6c9
    style T3 fill:#ffccbc
    style Wait fill:#fff9c4
    style Success fill:#c8e6c9
    style Error fill:#ffcdd2
```

---

## Merchant Information Table

| # | Merchant Name | Merchant ID | Purpose | Amount Source | User UUID Variable | Token Variable |
|---|--------------|-------------|---------|---------------|-------------------|----------------|
| 1 | **TreeBlazz** | `1584` | Platform/Service Fee | `cartController.serviceFee.value` | `userUuidA` (userTreeblazz) | `tokenA` (tokenTreeblazzForMerchantToken) |
| 2 | **Dispensary Partner** | `2004` | Product/Items Subtotal | `cartController.totalCartAmount.value` | `userUuidB` (userDispensaryPartner) | `tokenB` (tokenDispensaryPartnerForMerchantToken) |
| 3 | **Delivery Partner** | `2005` | Shipping Fee | `cartController.orderShipping.value` | `userUuidC` (userDeliveryPartner) | `tokenC` (tokenDeliveryPartnerzForMerchantToken) |

---

## Transaction Request Details

### Transaction 1: TreeBlazz (Service Fee)
```json
{
  "endpoint": "POST /transaction",
  "headers": {
    "authorizationToken": "Bearer {tokenA}",
    "X-API-Version": "1.1",
    "Content-Type": "application/json"
  },
  "body": {
    "amount": "{serviceFee}",
    "merchantId": "1584",
    "uuid": "{generatedUUID}",
    "userUuid": "{userUuidA}",
    "bankAccountId": "{selectedBankAccountId}"
  }
}
```

### Transaction 2: Dispensary Partner (Subtotal)
```json
{
  "endpoint": "POST /transaction",
  "headers": {
    "authorizationToken": "Bearer {tokenB}",
    "X-API-Version": "1.1",
    "Content-Type": "application/json"
  },
  "body": {
    "amount": "{subtotal}",
    "merchantId": "2004",
    "uuid": "{generatedUUID}",
    "userUuid": "{userUuidB}",
    "bankAccountId": "{selectedBankAccountId}"
  }
}
```

### Transaction 3: Delivery Partner (Shipping)
```json
{
  "endpoint": "POST /transaction",
  "headers": {
    "authorizationToken": "Bearer {tokenC}",
    "X-API-Version": "1.1",
    "Content-Type": "application/json"
  },
  "body": {
    "amount": "{shipping}",
    "merchantId": "2005",
    "uuid": "{generatedUUID}",
    "userUuid": "{userUuidC}",
    "bankAccountId": "{selectedBankAccountId}"
  }
}
```

---

## Complete Flow Summary

1. **User Action**: Clicks "Place Order"
2. **Payment Selection**: Chooses existing bank or link new bank
3. **Flow Determination**: 
   - Returning User → Direct to split payment
   - New User → Setup all 3 merchants → Link bank → Split payment
   - Network User → MFA → Select account → Split payment
4. **Split Payment**: 3 concurrent transactions to 3 different merchants
5. **Result Processing**: Wait for all, verify success
6. **Order Creation**: Save transaction, create order, update stock
7. **Completion**: Navigate to success screen

---

*Use this document along with FIGMA_FLOWCHART_GUIDE.md to create the complete flowchart in Figma.*

