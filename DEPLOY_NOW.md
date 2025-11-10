# 🚀 Quick Deployment Guide - Go Live Now!

This guide will help you deploy your Urban Trends e-commerce website in under 30 minutes.

## Prerequisites Checklist

Before deploying, make sure you have:
- [ ] GitHub account
- [ ] Vercel account (free) - [Sign up here](https://vercel.com)
- [ ] Railway account (free) OR Render account (free)
- [ ] MongoDB Atlas account (free) - [Sign up here](https://www.mongodb.com/cloud/atlas)
- [ ] Firebase project - [Console](https://console.firebase.google.com)
- [ ] Razorpay account - [Sign up here](https://razorpay.com)

---

## Step 1: Push Code to GitHub

1. **Initialize Git** (if not already done):
```bash
cd "C:\Users\jeeva\OneDrive\Desktop\moxie website\urban-trends"
git init
git add .
git commit -m "Initial commit - Urban Trends e-commerce"
```

2. **Create a new repository on GitHub**:
   - Go to [GitHub](https://github.com/new)
   - Name it `urban-trends` (or any name you prefer)
   - Don't initialize with README
   - Click "Create repository"

3. **Push your code**:
```bash
git remote add origin https://github.com/YOUR_USERNAME/urban-trends.git
git branch -M main
git push -u origin main
```

---

## Step 2: Setup MongoDB Atlas (5 minutes)

1. **Create a free cluster**:
   - Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
   - Click "Create" → "Free" cluster
   - Choose a cloud provider and region (closest to you)
   - Click "Create Cluster"

2. **Create Database User**:
   - Go to "Database Access" → "Add New Database User"
   - Username: `urbantrends` (or any)
   - Password: Generate a strong password (SAVE IT!)
   - Database User Privileges: "Read and write to any database"
   - Click "Add User"

3. **Configure Network Access**:
   - Go to "Network Access" → "Add IP Address"
   - Click "Allow Access from Anywhere" (0.0.0.0/0)
   - Click "Confirm"

4. **Get Connection String**:
   - Go to "Clusters" → Click "Connect"
   - Choose "Connect your application"
   - Copy the connection string
   - Replace `<password>` with your database password
   - Example: `mongodb+srv://urbantrends:YOUR_PASSWORD@cluster0.xxxxx.mongodb.net/urban-trends?retryWrites=true&w=majority`

---

## Step 3: Setup Firebase (5 minutes)

1. **Create Firebase Project**:
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Click "Add project"
   - Name: `urban-trends` (or any)
   - Enable Google Analytics (optional)
   - Click "Create project"

2. **Enable Phone Authentication**:
   - Go to "Authentication" → "Get started"
   - Click "Sign-in method" tab
   - Enable "Phone"
   - Save

3. **Get Frontend Config**:
   - Go to Project Settings (gear icon)
   - Scroll to "Your apps"
   - Click Web icon (</>)
   - Register app name: `urban-trends-web`
   - Copy the config values

4. **Get Backend Service Account**:
   - Go to Project Settings → "Service accounts"
   - Click "Generate new private key"
   - Download the JSON file
   - Extract: `project_id`, `private_key`, `client_email`

---

## Step 4: Setup Razorpay (3 minutes)

1. **Create Account**:
   - Go to [Razorpay](https://razorpay.com)
   - Sign up for a free account
   - Complete KYC (if required)

2. **Get API Keys**:
   - Go to Dashboard → Settings → API Keys
   - Generate "Test Keys" (for testing) or "Live Keys" (for production)
   - Copy `Key ID` and `Key Secret`

---

## Step 5: Deploy Backend (Railway - Recommended)

### Option A: Railway (Easier)

1. **Sign up**: Go to [Railway](https://railway.app) → Sign up with GitHub

2. **Create New Project**:
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your `urban-trends` repository
   - Select `backend` folder as root directory

3. **Configure Environment Variables**:
   - Go to "Variables" tab
   - Add these variables:
   ```
   MONGODB_URI=mongodb+srv://your-connection-string
   JWT_SECRET=your-super-secret-jwt-key-min-32-chars
   FIREBASE_PROJECT_ID=your-firebase-project-id
   FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
   FIREBASE_CLIENT_EMAIL=your-firebase-client-email
   RAZORPAY_KEY_ID=your-razorpay-key-id
   RAZORPAY_KEY_SECRET=your-razorpay-key-secret
   NODE_ENV=production
   FRONTEND_URL=https://your-frontend-url.vercel.app
   ```
   - **Important**: For `FIREBASE_PRIVATE_KEY`, replace `\n` with actual newlines or use the full key with escaped newlines

4. **Deploy**:
   - Railway will auto-detect Node.js and deploy
   - Wait for deployment to complete
   - Copy the generated URL (e.g., `https://urban-trends-backend.railway.app`)

### Option B: Render (Alternative)

1. **Sign up**: Go to [Render](https://render.com) → Sign up with GitHub

2. **Create New Web Service**:
   - Click "New" → "Web Service"
   - Connect your GitHub repository
   - Settings:
     - Name: `urban-trends-backend`
     - Root Directory: `backend`
     - Environment: `Node`
     - Build Command: `npm install && npm run build`
     - Start Command: `npm start`

3. **Add Environment Variables** (same as Railway above)

4. **Deploy**: Click "Create Web Service"

---

## Step 6: Deploy Frontend (Vercel - 5 minutes)

1. **Sign up**: Go to [Vercel](https://vercel.com) → Sign up with GitHub

2. **Import Project**:
   - Click "Add New" → "Project"
   - Import your GitHub repository
   - Framework Preset: **Next.js** (auto-detected)
   - Root Directory: `frontend`
   - Build Command: `npm run build` (auto)
   - Output Directory: `.next` (auto)

3. **Configure Environment Variables**:
   - Go to "Environment Variables"
   - Add these:
   ```
   NEXT_PUBLIC_API_URL=https://your-backend-url.railway.app
   NEXT_PUBLIC_FIREBASE_API_KEY=your-firebase-api-key
   NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
   NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-firebase-project-id
   NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
   NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=your-messaging-sender-id
   NEXT_PUBLIC_FIREBASE_APP_ID=your-firebase-app-id
   NEXT_PUBLIC_RAZORPAY_KEY_ID=your-razorpay-key-id
   ```
   - **Important**: Replace `your-backend-url.railway.app` with your actual Railway/Render URL

4. **Deploy**:
   - Click "Deploy"
   - Wait 2-3 minutes
   - Your site will be live at `https://your-project.vercel.app`

---

## Step 7: Update Backend CORS

1. **Go back to Railway/Render**
2. **Update `FRONTEND_URL`** environment variable:
   ```
   FRONTEND_URL=https://your-project.vercel.app
   ```
3. **Redeploy** the backend

---

## Step 8: Seed Database (Optional)

1. **SSH into your backend** (Railway: Deployments → View Logs, or use Railway CLI)
2. **Or run locally** with production MongoDB URI:
```bash
cd backend
# Update .env with production MongoDB URI
npm run seed
```

---

## Step 9: Create Admin User

1. **Register a user** through your deployed site
2. **Connect to MongoDB Atlas**:
   - Use MongoDB Compass or Atlas UI
   - Find your user in the `users` collection
   - Update the user document:
   ```json
   {
     "role": "admin"
   }
   ```

---

## Step 10: Test Your Deployment

✅ **Test Checklist**:
- [ ] Visit your Vercel URL
- [ ] Test user registration/login
- [ ] Browse products
- [ ] Add items to cart
- [ ] Test checkout flow
- [ ] Test admin panel (after creating admin user)
- [ ] Test 3D product viewer
- [ ] Test payment (use Razorpay test mode first)

---

## Troubleshooting

### Backend Issues:
- **Build fails**: Check Node.js version (should be 20.9.0+)
- **Database connection fails**: Verify MongoDB URI and network access
- **CORS errors**: Update `FRONTEND_URL` in backend env vars

### Frontend Issues:
- **API calls fail**: Check `NEXT_PUBLIC_API_URL` is correct
- **Firebase errors**: Verify all Firebase env vars are set
- **Build fails**: Check for TypeScript errors

### Common Fixes:
```bash
# Clear cache and rebuild
npm run build

# Check logs
# Railway: View Logs in dashboard
# Vercel: Deployments → View Function Logs
```

---

## Your Live URLs

After deployment, you'll have:
- **Frontend**: `https://your-project.vercel.app`
- **Backend**: `https://your-backend.railway.app` or `https://your-backend.onrender.com`

---

## Next Steps

1. **Custom Domain** (Optional):
   - Vercel: Settings → Domains → Add your domain
   - Railway: Settings → Custom Domain

2. **Enable Live Payments**:
   - Switch from Razorpay test keys to live keys
   - Update environment variables

3. **Monitor**:
   - Vercel Analytics
   - Railway Metrics
   - MongoDB Atlas Monitoring

---

## Support

If you encounter issues:
1. Check deployment logs
2. Verify all environment variables
3. Test API endpoints directly
4. Check MongoDB connection
5. Verify Firebase configuration

**You're now live! 🎉**

