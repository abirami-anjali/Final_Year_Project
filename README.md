# 🌿 Sahaya — Voice-Enabled Grocery Assistant

**Sahaya** (Sanskrit: सहाय — "helper/companion") is a fully accessible, voice-first grocery ordering application designed for disabled and differently-abled users. All primary interactions are driven by voice commands.

---

## ✨ Key Features

| Feature | Description |
|---|---|
| 🎙️ Wake Word | Say **"Hey Sahaya"** to activate the assistant |
| 🛒 Voice Shopping | Add, remove, and browse products entirely by voice |
| ♿ Accessibility | High contrast, large touch targets, ARIA labels throughout |
| 💵 Cash on Delivery | Only payment option — simple, no digital payment barriers |
| 📦 Order Tracking | Track orders by phone number |
| 🔍 Smart Search | Natural language NLP processing on the backend |

---

## 🗣️ Voice Commands Reference

| Say this... | What happens |
|---|---|
| `Hey Sahaya` | Wake up the assistant |
| `Show vegetables` | Browse the vegetables category |
| `Show dairy` | Browse dairy products |
| `Search for milk` | Search across all products |
| `Add tomatoes to cart` | Add 1 tomato to cart |
| `Add 3 rice to cart` | Add 3 bags of rice |
| `Show my cart` | Open the cart drawer |
| `Remove tomatoes from cart` | Remove item by name |
| `Clear cart` | Empty the cart |
| `Checkout` / `Place my order` | Go to checkout page |
| `My orders` | View order history |
| `Help` | List available commands |
| `Hello` / `Namaste` | Greeting |

---

## 🛠️ Tech Stack

### Backend — Spring Boot
- **Java 17** + **Spring Boot 3.2**
- **Spring Data JPA** + **Hibernate**
- **SQLite** via `sqlite-jdbc` + `hibernate-community-dialects`
- **REST API** with full CORS support
- NLP voice command processing (`VoiceCommandService`)

### Frontend — React
- **React 18** with functional components + hooks
- **Web Speech API** — `SpeechRecognition` + `SpeechSynthesis`
- **Context API** for cart state management
- **Axios** for API calls
- Custom `useVoiceAssistant` hook
- Google Fonts: Playfair Display + DM Sans

### Database — SQLite
- Single-file database: `backend/sahaya.db`
- Auto-created on first run with 30 seed products
- Tables: `products`, `orders`, `order_items`

---

## 🚀 Getting Started

### Prerequisites
- **Java 17+** — [Download](https://adoptium.net/)
- **Maven 3.8+** — [Download](https://maven.apache.org/)
- **Node.js 18+** — [Download](https://nodejs.org/)
- **Chrome/Edge browser** — required for Web Speech API

### Option 1: Use the startup script (Linux/Mac)
```bash
chmod +x start.sh
./start.sh
```

### Option 2: Manual startup

**Backend:**
```bash
cd backend
mvn spring-boot:run
# Starts on http://localhost:8080
```

**Frontend** (in a new terminal):
```bash
cd frontend
npm install --legacy-peer-deps
npm start
# Opens http://localhost:3000
```

---

## 📁 Project Structure

```
sahaya/
├── start.sh                    # One-click startup script
├── backend/
│   ├── pom.xml
│   └── src/main/java/com/sahaya/
│       ├── SahayaGroceryApplication.java
│       ├── config/
│       │   ├── CorsConfig.java
│       │   └── DataInitializer.java   ← Seeds 30 products
│       ├── model/
│       │   ├── Product.java
│       │   ├── Order.java
│       │   └── OrderItem.java
│       ├── repository/
│       │   ├── ProductRepository.java
│       │   └── OrderRepository.java
│       ├── service/
│       │   ├── ProductService.java
│       │   ├── OrderService.java
│       │   └── VoiceCommandService.java  ← NLP engine
│       ├── controller/
│       │   ├── ProductController.java
│       │   ├── OrderController.java
│       │   └── VoiceController.java
│       └── dto/
│           └── Dtos.java
└── frontend/
    ├── package.json
    ├── public/index.html
    └── src/
        ├── App.js               ← Main orchestrator
        ├── index.js
        ├── index.css
        ├── context/
        │   └── CartContext.js   ← Global cart state
        ├── hooks/
        │   └── useVoiceAssistant.js  ← STT + TTS + wake word
        ├── services/
        │   └── api.js           ← Axios API layer
        └── components/
            ├── Header.js
            ├── VoiceWidget.js   ← Floating mic button + bubbles
            ├── ProductCard.js
            ├── CartDrawer.js
            ├── CheckoutPage.js
            ├── OrderConfirmation.js
            └── OrdersPage.js
```

---

## 🌐 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/products` | All available products |
| GET | `/api/products/categories` | List of categories |
| GET | `/api/products/category/{name}` | Products by category |
| GET | `/api/products/search?q={keyword}` | Search products |
| POST | `/api/orders` | Place a new order |
| GET | `/api/orders/{id}` | Get order by ID |
| GET | `/api/orders/customer/{phone}` | Orders by phone |
| POST | `/api/voice/command` | Process voice command (NLP) |

---

## ♿ Accessibility Features

- All interactive elements have `aria-label` attributes
- Focus ring visible for keyboard navigation (`:focus-visible`)
- Voice widget always visible and reachable
- Screen-reader friendly status announcements
- `.sr-only` class for assistive text
- High contrast color system (WCAG AA compliant)
- Large touch targets (minimum 44×44px)
- Font sizes use `clamp()` for responsive scaling

---

## 🧠 Voice NLP Engine

The `VoiceCommandService` processes natural language commands by:

1. Converting to lowercase
2. Intent detection (ADD, SEARCH, REMOVE, CHECKOUT, etc.)
3. Keyword extraction (product names, quantities)
4. Number-word to digit conversion ("two" → 2)
5. Category recognition
6. Fuzzy product matching via DB `LIKE` query

---

## 📦 Seed Products (30 items across 7 categories)

- **Fruits & Vegetables**: Tomatoes, Onions, Potatoes, Spinach, Bananas, Apples, Carrots, Garlic
- **Dairy**: Milk, Butter, Paneer, Curd, Cheese
- **Grains & Pulses**: Basmati Rice, Wheat Flour, Toor Dal, Chana Dal, Moong Dal
- **Spices**: Turmeric, Red Chilli, Garam Masala, Cumin
- **Snacks**: Chips, Biscuits, Poha
- **Beverages**: Tea, Coffee, Juice
- **Oils**: Sunflower Oil, Mustard Oil

---

## 🔒 Browser Compatibility

The Web Speech API is supported in:
- ✅ Google Chrome (recommended)
- ✅ Microsoft Edge
- ⚠️ Firefox (partial support, may require flag)
- ❌ Safari (limited support)

> **Note:** The app requires HTTPS or `localhost` for microphone access.

---

*Built with ❤️ for accessibility and inclusion.*
