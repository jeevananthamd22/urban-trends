# Urban Trends E-commerce Website

A modern, full-stack e-commerce platform for fashion and lifestyle products with 3D product visualization, OTP authentication, and Razorpay payment integration.

## Features

- 🛍️ **Product Catalog**: Browse products with categories, search, and filters
- 🎨 **3D Product Viewer**: Interactive 3D product preview using React Three Fiber
- 📱 **OTP Authentication**: Phone number-based login with Firebase Auth
- 🛒 **Shopping Cart**: Add, update, and remove items from cart
- 💳 **Payment Integration**: Razorpay with Google Pay support
- 👨‍💼 **Admin Panel**: Product management (CRUD operations)
- 📍 **Google Maps**: Store location on contact page
- 🎭 **Modern UI**: Tailwind CSS with Framer Motion animations
- 📱 **Responsive Design**: Mobile-first approach

## Tech Stack

### Frontend
- Next.js 14 (App Router)
- TypeScript
- Tailwind CSS
- Framer Motion
- React Three Fiber
- Firebase Auth
- Axios
- React Hot Toast

### Backend
- Node.js
- Express
- TypeScript
- MongoDB (Mongoose)
- Firebase Admin SDK
- Razorpay
- JWT Authentication

## Project Structure

```
urban-trends/
├── frontend/          # Next.js application
│   ├── app/          # Pages and routes
│   ├── components/   # React components
│   ├── lib/          # Utilities and configs
│   └── public/       # Static assets and 3D models
├── backend/          # Express API
│   ├── routes/       # API routes
│   ├── models/       # Mongoose models
│   ├── middleware/   # Auth middleware
│   └── config/       # Database and service configs
└── README.md
```

## Setup Instructions

### Prerequisites

- Node.js 20.9.0 or higher
- MongoDB (local or MongoDB Atlas)
- Firebase project with Authentication enabled
- Razorpay account

### Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```env
MONGODB_URI=mongodb://localhost:27017/urban-trends
JWT_SECRET=your-super-secret-jwt-key
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY=your-firebase-private-key
FIREBASE_CLIENT_EMAIL=your-firebase-client-email
RAZORPAY_KEY_ID=your-razorpay-key-id
RAZORPAY_KEY_SECRET=your-razorpay-key-secret
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
```

4. Start the server:
```bash
npm run dev
```

The backend will run on `http://localhost:5000`

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env.local` file:
```env
NEXT_PUBLIC_API_URL=http://localhost:5000
NEXT_PUBLIC_FIREBASE_API_KEY=your-firebase-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-firebase-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=your-messaging-sender-id
NEXT_PUBLIC_FIREBASE_APP_ID=your-firebase-app-id
NEXT_PUBLIC_RAZORPAY_KEY_ID=your-razorpay-key-id
```

4. Start the development server:
```bash
npm run dev
```

The frontend will run on `http://localhost:3000`

### Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Phone Authentication
3. Get your Firebase config from Project Settings
4. For backend, download service account key and use the credentials in `.env`

### Razorpay Setup

1. Create a Razorpay account at [Razorpay](https://razorpay.com/)
2. Get your Key ID and Key Secret from Dashboard → Settings → API Keys
3. Add them to both frontend and backend `.env` files

### Database Seeding (Optional)

To add sample products, you can use the seed script:

```bash
cd backend
npm run seed
```

Or manually add products through the admin panel after creating an admin user.

## Creating an Admin User

To create an admin user, you need to manually update the user role in MongoDB:

```javascript
// Connect to MongoDB and run:
db.users.updateOne(
  { phone: "your-phone-number" },
  { $set: { role: "admin" } }
)
```

## Deployment

### Frontend (Vercel)

1. Push your code to GitHub
2. Import project in Vercel
3. Add environment variables
4. Deploy

### Backend (Railway/Render)

1. Push your code to GitHub
2. Create a new project on Railway or Render
3. Connect your GitHub repository
4. Add environment variables
5. Deploy

### MongoDB Atlas

1. Create a cluster on [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Get connection string
3. Update `MONGODB_URI` in backend `.env`

## API Endpoints

### Public Routes
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get single product

### Auth Routes
- `POST /api/auth/otp-request` - Request OTP
- `POST /api/auth/otp-verify` - Verify OTP
- `POST /api/auth/logout` - Logout

### Protected Routes (Require Authentication)
- `GET /api/cart` - Get user's cart
- `POST /api/cart` - Add item to cart
- `PUT /api/cart/:productId` - Update cart item
- `DELETE /api/cart/:productId` - Remove from cart
- `GET /api/orders` - Get user's orders
- `POST /api/orders` - Create order
- `POST /api/payment/create-order` - Create payment order
- `POST /api/payment/verify` - Verify payment

### Admin Routes (Require Admin Role)
- `GET /api/admin/products` - Get all products
- `POST /api/admin/products` - Create product
- `PUT /api/admin/products/:id` - Update product
- `DELETE /api/admin/products/:id` - Delete product

## 3D Models

Place your `.glb` or `.gltf` files in `frontend/public/models/` directory. Reference them in product data using the `model3DUrl` field.

## Notes

- Make sure to update the Google Maps embed URL in the Contact page with your actual store location
- Update social media links in the Footer component
- Configure CORS settings for production deployment
- Use environment variables for all sensitive data
- Enable HTTPS in production

## License

This project is created for Urban Trends retail shop.

