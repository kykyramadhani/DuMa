# DuMa

A simple personal budget tracker for iPhone, built with SwiftUI. DuMa shows your
balance, how much you've spent, and how much of the monthly budget is left, and
lets you log income and expenses in a few taps. Amounts are in Rupiah.

## Features

- **Dashboard** with total balance, total expenses and a ring chart of the
  remaining monthly budget
- **Latest transactions** list with category icon, description, amount
  (green for income, red for expense) and date/time
- **Add transaction** screen:
  - type: Expense or Income
  - category: Food, Transport, Shopping, Bills, or Others (with a custom name)
  - amount, description, date and time
- Category icons from SF Symbols and a custom `DumaGreen` accent color

## Tech stack

| | |
|---|---|
| Language | Swift |
| UI | SwiftUI (`NavigationStack`, `Picker`, `DatePicker`) |
| State | Observation framework (`@Observable`) |
| Target | iOS 26.2+ |
| Tooling | Xcode 26+ |

No third-party dependencies.

## Getting started

1. Clone the repo:
   ```bash
   git clone https://github.com/kykyramadhani/DuMa.git
   ```
2. Open `DuMa.xcodeproj` in Xcode.
3. Pick an iPhone simulator (or your device) and press **Run** (⌘R).

To run on a real device, set your own team under
**Signing & Capabilities**.

## Project structure

```
DuMa/
  DuMaApp.swift            app entry point, opens HomeView
  Assets.xcassets/         app icon, accent color, DumaGreen color
Models/
  Transaction.swift        TransactionItem and TransactionType (income/expense)
ViewModels/
  BudgetManager.swift      transaction list, totals, budget math, addTransaction()
Views/
  HomeView.swift           dashboard: balance, expenses, budget ring, latest transactions
  AddTransactionView.swift form for a new transaction
```

## How it works

`BudgetManager` is an `@Observable` class that owns the list of transactions.
`HomeView` creates it and passes it to `AddTransactionView`, so a saved
transaction shows up on the dashboard immediately.

- **Total balance** = starting balance (Rp 1.500.000) + income − expenses
- **Remaining budget** = monthly budget (Rp 1.500.000) − expenses
- The budget ring is trimmed to `remainingBudget / monthlyBudget`

## Limitations

- Data lives in memory only, so transactions reset when the app is closed.
- The starting balance and monthly budget are fixed in `BudgetManager.swift`.
- The app starts with three sample transactions.

## Roadmap ideas

- Persist transactions with SwiftData
- Let the user set the monthly budget and starting balance
- Edit and delete transactions
- Monthly history and per-category charts

## Author

Rizky Insania Ramadhani ([@kykyramadhani](https://github.com/kykyramadhani))
