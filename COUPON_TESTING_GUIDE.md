# 🎟️ Coupon Testing Guide - TreeBlazz

## Issues Fixed

### 1. **Collection Name Mismatch** ✅
- **Problem**: `CouponService` was querying `'Coupons'` (capital C) but database has `'coupons'` (lowercase)
- **Fix**: Updated to consistently use `'coupons'` collection

### 2. **Duplicate Services** ✅
- **Problem**: Two different `CouponService` files with conflicting logic
- **Fix**: Updated primary service with better logging and correct collection name

### 3. **Insufficient Validation Logging** ✅
- **Problem**: No visibility into which validation step was failing
- **Fix**: Added detailed step-by-step logging at each validation point

---

## Console Output Format

When you apply a coupon, you'll now see detailed logging like this:

```
🎟️ === COUPON APPLICATION STARTED ===
Code: SAVE20
Cart Amount: 1000.0
Store ID: store_123
Product IDs: [product_1, product_2]

📦 STEP 1: Fetching coupon from Firestore...
🔎 Searching for coupon code: SAVE20
✅ Coupon found: SAVE20
   Active: true
   Start Date: 2026-04-20 10:00:00.000
   End Date: 2026-04-30 23:59:59.000
   Min Order: 500
   Discount: 20%
   Used: 0/100

✅ Coupon found successfully

🔍 STEP 2: Validating coupon...

📋 === COUPON VALIDATION DETAILS ===
   Code: SAVE20
   Current Time: 2026-04-21 14:30:00.000
   Is Active: true
   Start Date: 2026-04-20 10:00:00.000 (is after current time: true)
   End Date: 2026-04-30 23:59:59.000 (is before current time: true)
   Order Amount: 1000.0 (minimum: 500)
   Usage: 0 / 100
   ✅ VALIDATION PASSED
=================================

✅ Coupon validation passed

📍 STEP 3: Checking store/product applicability...
✅ Coupon is applicable

💰 STEP 4: Calculating discount...
Discount Type: percentage
Discount Value: 20
Calculated Discount: 200.0
Max Discount: 500.0
Final Discount: 200.0

✨ STEP 5: Updating UI state...
Message: ✅ Coupon applied successfully! Save ₹200.00

🛒 STEP 6: Updating cart totals...
✅ Cart updated with discount

🎉 === COUPON APPLICATION COMPLETE ===
```

---

## Creating Test Coupons in Firestore

### Method 1: Firestore Console (Quick)

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your TreeBlazz project
3. Navigate to **Firestore Database**
4. Create new collection: `coupons`
5. Add these sample documents:

#### Coupon 1: SAVE20 (20% Off)
```json
{
  "code": "SAVE20",
  "title": "20% OFF",
  "description": "Get 20% off on your order",
  "discountType": "percentage",
  "discountValue": 20,
  "minOrderAmount": 500,
  "maxDiscountAmount": 500,
  "startDate": <TODAY>,
  "endDate": <30 days from today>,
  "usageLimit": 100,
  "usagePerUser": 1,
  "usedCount": 0,
  "applicableType": "global",
  "vendorId": null,
  "productIds": [],
  "isActive": true,
  "createdBy": "admin",
  "createdById": "admin_1",
  "createdAt": <TODAY>
}
```

#### Coupon 2: FLAT100 (₹100 Off)
```json
{
  "code": "FLAT100",
  "title": "Flat ₹100 OFF",
  "description": "Flat discount of ₹100",
  "discountType": "fixed",
  "discountValue": 100,
  "minOrderAmount": 800,
  "maxDiscountAmount": 100,
  "startDate": <TODAY>,
  "endDate": <7 days from today>,
  "usageLimit": 50,
  "usagePerUser": 1,
  "usedCount": 0,
  "applicableType": "global",
  "vendorId": null,
  "productIds": [],
  "isActive": true,
  "createdBy": "admin",
  "createdById": "admin_1",
  "createdAt": <TODAY>
}
```

#### Coupon 3: NEW50 (New Users)
```json
{
  "code": "NEW50",
  "title": "₹50 OFF - New Users",
  "description": "Special offer for new users",
  "discountType": "fixed",
  "discountValue": 50,
  "minOrderAmount": 300,
  "maxDiscountAmount": 50,
  "startDate": <TODAY>,
  "endDate": <14 days from today>,
  "usageLimit": 200,
  "usagePerUser": 1,
  "usedCount": 0,
  "applicableType": "global",
  "vendorId": null,
  "productIds": [],
  "isActive": true,
  "createdBy": "admin",
  "createdById": "admin_1",
  "createdAt": <TODAY>
}
```

---

## Testing Checklist

### ✅ Basic Functionality
- [ ] Add items to cart (minimum ₹500 for SAVE20, ₹800 for FLAT100, ₹300 for NEW50)
- [ ] Navigate to checkout
- [ ] Enter coupon code **SAVE20** in the promo code field
- [ ] Click **Apply** button
- [ ] Check Console logs for detailed output
- [ ] Verify discount appears in Price Details

### ✅ Validation Tests

| Test Case | Setup | Expected Result |
|-----------|-------|-----------------|
| Valid coupon | Cart ₹1000, Code: SAVE20 | ✅ Discount applied |
| Expired coupon | `endDate` in past | ❌ "Coupon has expired" |
| Inactive coupon | `isActive: false` | ❌ "Coupon is invalid" |
| Min order not met | Cart ₹200, Code: SAVE20 | ❌ "Order amount is less than minimum" |
| Code not found | Code: INVALID123 | ❌ "Coupon code not found" |
| Exceeded limit | `usedCount >= usageLimit` | ❌ "Usage limit exceeded" |

### ✅ Edge Cases
- [ ] Apply coupon, then increase cart items → should recalculate
- [ ] Apply coupon, then decrease cart items → should recalculate
- [ ] Remove coupon → discount should be cleared
- [ ] Test with percentage vs fixed discount types

---

## Common Issues & Solutions

### Issue: "Coupon code not found"
**Check:**
- Collection name is lowercase `'coupons'` ✓
- Coupon `code` field matches exactly (case-sensitive)
- Coupon document exists in Firestore

### Issue: "Coupon has expired or is invalid"
**Check console output for:**
- Is Active: true
- Current Time is AFTER startDate ✓
- Current Time is BEFORE endDate ✓
- Order Amount >= minOrderAmount ✓
- usedCount < usageLimit ✓

### Issue: "This coupon is not applicable for your cart"
**Check:**
- `applicableType` is `"global"` for testing
- If vendor-specific: `vendorId` matches your store ID
- If product-specific: `productIds` array contains your product IDs

---

## Location of Updated Files

| File | Changes |
|------|---------|
| `lib/features/coupons/coupon_service.dart` | ✅ Fixed collection name, added logging |
| `lib/data/models/couponModel.dart` | ✅ Enhanced isValid() with detailed validation logs |
| `lib/features/shop/checkout/controller/checkout_controller.dart` | ✅ Added 6-step process logging with detailed info |

---

## Debugging Tips

### 1. **Check Firestore Data**
```bash
# View all coupons in Firebase Console
Go to: Firestore > coupons collection
```

### 2. **Monitor Console Logs**
```
flutter logs | grep "COUPON\|🎯\|❌\|✅"
```

### 3. **Test with Known Good Data**
Start with a global coupon that has:
- `isActive: true`
- `startDate`: Today or earlier
- `endDate`: 30 days from today
- `minOrderAmount`: 100 (easy to meet)
- `usageLimit`: 1000 (won't exceed)

---

## Next Steps

Once testing is working:
1. ✅ Verify all console logs are clear and helpful
2. ✅ Test with your actual store data
3. ✅ Update usage counts when coupons are applied
4. ✅ Add coupon management UI for admins
5. ✅ Implement one-time use coupons

Happy testing! 🎉

