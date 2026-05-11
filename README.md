# 📱 Transaction App – SwiftData Storage Guide

## 🧾 What is this?

This app uses a simple model called `TransactionModel` to store information like:
- Title (e.g., “Coffee” ☕)
- Type (income or expense)
- Amount (how much money)
- Date (when it happened)

Think of it like a digital notebook where each transaction is a row.

---

## 💾 What is SwiftData?

**SwiftData** is Apple’s built-in way to save information on your device.

👉 In simple terms:
- It **remembers your data** even after you close the app
- It works like a **secure local storage box**
- You don’t need internet for it

---

## 🧱 Data Model (Important Syntax)

```swift
@Model
class TransactionModel {
  var id: UUID
  var title: String
  var type: TransactionType
  var amount: Double
  var date: Date
  
  init(id: UUID, title: String, type: TransactionType, amount: Double, date: Date) {
    self.id = id
    self.title = title
    self.type = type
    self.amount = amount
    self.date = date
  }
}
```

### 🔑 Key Points:
- `@Model` → **REQUIRED**
  - This tells SwiftData: “Store this object”
  - Must be added to your class (or struct, but class is most common)
- Each property becomes a **stored field** automatically

---

## ⚙️ Step 1: Enable SwiftData

In your app entry point:

```swift
.modelContainer(for: TransactionModel.self)
```

### 🔑 Key Point:
- This creates a **storage container**
- Without this → nothing will be saved

---

## ➕ Step 2: Saving Data

```swift
@Environment(\.modelContext) private var context

let newTransaction = TransactionModel(
  id: UUID(),
  title: "Lunch",
  type: .expense,
  amount: 15.99,
  date: Date()
)

context.insert(newTransaction)
```

### 🔑 Key Points:
- `modelContext` = access to storage
- `insert()` = adds data to storage

👉 **No manual save needed!**
- SwiftData automatically saves changes in the background

---

## 📖 Step 3: Reading Data (Query)

```swift
@Query var transactions: [TransactionModel]
```

### 🔑 Key Points:
- `@Query` automatically fetches stored data
- It **updates the UI automatically** when data changes
- No manual refresh needed

---

## ✏️ Step 4: Updating Data

```swift
transaction.title = "Dinner"
```

### 🔑 Key Point:
- Just change the value
- ✅ SwiftData **auto-saves** — no extra code needed

---

## ❌ Step 5: Deleting Data

```swift
context.delete(transaction)
```

### 🔑 Key Point:
- Removes the item permanently from storage

---

## 🧠 Simple Analogy

| Action        | Real Life Example        |
|--------------|------------------------|
| Insert       | Writing a new entry    |
| Query        | Reading your notes     |
| Update       | Editing a sentence     |
| Delete       | Erasing a line         |

---

## ⚠️ Crucial Things to Remember

- ✅ Always use `@Model` for data you want to store
- ✅ Always add `.modelContainer(...)` in your app
- ✅ Use `@Query` to read data easily
- ✅ Use `modelContext.insert()` to add data
- ❌ Do NOT try to manually save — SwiftData handles it automatically

---

## ✅ Summary

SwiftData makes data storage simple:

- Insert → `context.insert(...)`
- Read → `@Query`
- Update → just change values
- Delete → `context.delete(...)`
- Save → ✅ automatic (no code needed)

---

## 🚀 Done!

You now have a clean and simple local database for your transactions using SwiftData
