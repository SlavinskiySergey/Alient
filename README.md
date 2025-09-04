# Test Assignment

![Preview](./test_assigment_figma.png)

👉 [Figma Design File](https://www.figma.com/design/axHsrXDAPv8PeGq0RGTfzq/Alien-iOS-Test-Case?node-id=2-3881&t=Cgwcw6211yehlcwK-1)

---

## 📋 What is given

Design for QR code scanner screen and wallet address preview screen.

---

## ✅ What you need to do

1. Implement a screen with two states:
   - QR code scanning screen
   - Wallet QR code preview screen

2. Implement a stub QR code scanner:
   - Simulate scanning by triggering a fake scan (e.g., on device shake)
   - After "scanning", show a fake address and an alert (as shown in the design)
   
3. QR code generation.

4. For the camera screen:
   - Use a mock image as background
   - Bonus: use a real camera with scanning logic (optional)

---

## 🛠 Requirements

- Use **SwiftUI**, **The Composable Architecture (TCA)**, and **Dependencies**
- Target **iOS 16+**
- UIKit-based app (`AppDelegate`)
  - Show SwiftUI views via `UIHostingController`

---

## 🧐 Evaluation Criteria

- Attention to **UI/UX details**, **animations**, **state transitions**, and **haptics**
- Module architecture:
  - How easy it is to reuse in various contexts (e.g., only scanner, only preview, or both)
