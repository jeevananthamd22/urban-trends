# 🚀 How to Run the Project Locally

## Quick Start (3 Steps)

### Step 1: Setup Environment Files

Run the setup script:
```powershell
cd "C:\Users\jeeva\OneDrive\Desktop\moxie website\urban-trends"
powershell -ExecutionPolicy Bypass -File setup-env.ps1
```

Or manually create:
- `backend/.env` - Copy from template and fill in values
- `frontend/.env.local` - Copy from template and fill in values

### Step 2: Install Dependencies (if not done)

```bash
# Backend
cd backend
npm install

# Frontend  
cd ../frontend
npm install
```

### Step 3: Start Servers

**Open TWO terminal windows:**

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

---

## Access Your App

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Health Check**: http://localhost:5000/health

---

## Minimum Setup for Testing

You can test the app with minimal setup:

### 1. MongoDB (Choose one)

**Option A: MongoDB Atlas (Free Cloud - Recommended)**
- Sign up at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
- Create free cluster
- Get connection string
- Add to `backend/.env` as `MONGODB_URI`

**Option B: Local MongoDB**
- Install MongoDB locally
- Start with `mongod`
- Use `mongodb://localhost:27017/urban-trends`

### 2. Firebase (Required for Auth)

- Go to [Firebase Console](https://console.firebase.google.com)
- Create project
- Enable Phone Authentication
- Get config from Project Settings
- Add to both `.env` files

### 3. Razorpay (For Payments)

- Sign up at [Razorpay](https://razorpay.com)
- Get test API keys from Dashboard
- Add to both `.env` files

---

## Troubleshooting

### Servers Won't Start

**Backend Issues:**
- Check `backend/.env` exists and has correct values
- Verify MongoDB connection string
- Check port 5000 is not in use

**Frontend Issues:**
- Check `frontend/.env.local` exists
- Verify `NEXT_PUBLIC_API_URL` points to backend
- Check port 3000 is not in use

### Port Already in Use

```powershell
# Find and kill process on port 5000
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Find and kill process on port 3000
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### MongoDB Connection Error

- Verify MongoDB is running (if local)
- Check connection string format
- Ensure network access is allowed (if Atlas)

### Firebase Errors

- Verify all Firebase env variables are set
- Check Firebase project has Phone Auth enabled
- Ensure authorized domains include localhost

---

## Development Tips

1. **Hot Reload**: Both servers support hot reload
2. **Logs**: Check terminal output for errors
3. **API Testing**: Use http://localhost:5000/health to test backend
4. **Browser Console**: Check for frontend errors

---

## What to Test

Once servers are running:

1. ✅ Visit http://localhost:3000
2. ✅ Browse products
3. ✅ Register/Login (requires Firebase setup)
4. ✅ Add to cart
5. ✅ Checkout (requires Razorpay setup)
6. ✅ Admin panel (create admin user in MongoDB)

---

## Need Help?

- See `START_LOCAL.md` for detailed setup
- See `README.md` for full documentation
- Check server logs in terminal windows

Happy coding! 🎉

