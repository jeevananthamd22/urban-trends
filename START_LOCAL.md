# 🚀 Start Local Development Server

## Quick Start

### Option 1: Run Both Servers (Recommended)

Open **two terminal windows**:

**Terminal 1 - Backend:**
```bash
cd "C:\Users\jeeva\OneDrive\Desktop\moxie website\urban-trends\backend"
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd "C:\Users\jeeva\OneDrive\Desktop\moxie website\urban-trends\frontend"
npm run dev
```

### Option 2: Use the Start Script

I'll create a script to run both servers for you.

---

## Prerequisites

### 1. Create Backend `.env` file

Create `backend/.env`:
```env
MONGODB_URI=mongodb://localhost:27017/urban-trends
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY=your-firebase-private-key
FIREBASE_CLIENT_EMAIL=your-firebase-client-email
RAZORPAY_KEY_ID=your-razorpay-key-id
RAZORPAY_KEY_SECRET=your-razorpay-key-secret
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
```

### 2. Create Frontend `.env.local` file

Create `frontend/.env.local`:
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

### 3. Start MongoDB

**Option A: Local MongoDB**
```bash
# If you have MongoDB installed locally, start it:
mongod
```

**Option B: MongoDB Atlas (Cloud - Recommended)**
- Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
- Create free cluster
- Get connection string
- Use it in `MONGODB_URI`

---

## URLs After Starting

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **API Health Check**: http://localhost:5000/health

---

## Troubleshooting

### Port Already in Use
```bash
# Kill process on port 5000 (backend)
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Kill process on port 3000 (frontend)
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### MongoDB Connection Error
- Make sure MongoDB is running
- Or use MongoDB Atlas connection string
- Check `MONGODB_URI` in `.env`

### Firebase Errors
- Make sure Firebase project is set up
- Enable Phone Authentication in Firebase Console
- Check all Firebase env variables

---

## Development Tips

1. **Backend logs** will show in Terminal 1
2. **Frontend logs** will show in Terminal 2
3. **Hot reload** is enabled - changes auto-refresh
4. **API calls** go to `http://localhost:5000/api/*`
5. **Check browser console** for frontend errors

---

## Next Steps After Starting

1. Visit http://localhost:3000
2. Test user registration/login
3. Browse products
4. Add items to cart
5. Test checkout flow

Happy coding! 🎉

