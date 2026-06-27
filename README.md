# NovaCal AI: Business Scheduler 📅

A native iOS SwiftUI app for AI-powered business scheduling with RevenueCat subscription management.

---

## Features

- 📅 **Calendar View** — Month grid with event indicators
- 🕐 **Schedule View** — Chronological event list
- 🤖 **AI Assistant** — AI-powered scheduling suggestions (Pro)
- 💳 **RevenueCat Paywall** — In-app subscriptions with restore support
- 💾 **Persistent Storage** — Events saved via `@AppStorage`

---

## Setup

### 1. Clone & Open in Xcode

```bash
git clone https://github.com/tinglott/novacal-ai-ios.git
cd novacal-ai-ios
open NovaCal.xcodeproj
```

### 2. Add RevenueCat via Swift Package Manager

In Xcode: **File → Add Packages…**

URL:
```
https://github.com/RevenueCat/purchases-ios-spm.git
```

Select both **RevenueCat** and **RevenueCatUI** packages.

### 3. Configure RevenueCat

Open `NovaCal/Managers/SubscriptionManager.swift` and replace:

```swift
private let apiKey = "your_revenuecat_public_key_here"
```

With your actual public SDK key from the [RevenueCat Dashboard](https://app.revenuecat.com/) (starts with `rc_...`).

### 4. Configure App Store Subscription

In RevenueCat Dashboard:
- Create product: `novacal_pro_monthly`
- Create entitlement: `pro`
- Attach the product to the entitlement

### 5. Add Info.plist Keys (if using EventKit later)

```xml
<key>NSCalendarsUsageDescription</key>
<string>NovaCal needs calendar access to sync your events.</string>
```

### 6. Build & Test

- Run on Simulator or real device
- Use [Sandbox testing](https://developer.apple.com/documentation/storekit/in-app_purchase/testing_in-app_purchases_with_sandbox) for subscription flows

---

## Project Structure

```
NovaCal/
├── NovaCalAIApp.swift          # App entry point (@main)
├── Models/
│   └── Event.swift             # Event & SubscriptionStatus models
├── Managers/
│   ├── SubscriptionManager.swift   # RevenueCat subscription logic
│   └── EventManager.swift          # Event CRUD + @AppStorage persistence
├── Views/
│   ├── ContentView.swift       # TabView root
│   ├── CalendarView.swift      # Month grid + event list
│   ├── ScheduleView.swift      # Sorted schedule list
│   ├── AIAssistantView.swift   # AI prompt interface (Pro gate)
│   ├── MoreView.swift          # Account + paywall
│   ├── EventRow.swift          # Reusable event list row
│   └── AddEventView.swift      # New event form sheet
└── Extensions/
    └── DateExtensions.swift    # Date helpers + Calendar.generateDates
```

---

## Expanding This App

| Feature | How |
|---|---|
| Real AI scheduling | Wire `AIAssistantView` to xAI Grok or OpenAI API |
| EventKit sync | Import `EventKit`, request calendar access in `EventManager` |
| Notifications | Add `UserNotifications` framework for event reminders |
| Widgets | Add a WidgetKit extension for home screen events |
| Apple Watch | Add a watchOS target for wrist reminders |

---

## Requirements

- Xcode 15+
- iOS 17+
- RevenueCat account (free tier works for dev)
- Apple Developer account (for real device + App Store)

---

## License

MIT — free to use, fork, and build upon.
