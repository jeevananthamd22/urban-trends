# ⚡ Quick Start - Deploy in 15 Minutes

## Fast Track Deployment

### 1. Push to GitHub (2 min)
```bash
cd "C:\Users\jeeva\OneDrive\Desktop\moxie website\urban-trends"
git add .
git commit -m "Ready for deployment"
git remote add origin https://github.com/YOUR_USERNAME/urban-trends.git
git push -u origin main
```

### 2. Deploy Backend to Railway (5 min)

1. Go to [railway.app](https://railway.app) → Sign in with GitHub
2. New Project → Deploy from GitHub → Select your repo
3. Set Root Directory: `backend`
4. Add Environment Variables (see below)
5. Deploy → Copy the URL

**Backend Environment Variables:**
```
MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/urban-trends
JWT_SECRET=your-32-char-secret-key-here
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk@project.iam.gserviceaccount.com
RAZORPAY_KEY_ID=rzp_test_xxxxx
RAZORPAY_KEY_SECRET=your-secret
NODE_ENV=production
FRONTEND_URL=https://your-app.vercel.app
```

### 3. Deploy Frontend to Vercel (5 min)

1. Go to [vercel.com](https://vercel.com) → Sign in with GitHub
2. Add New Project → Import your repo
3. Set Root Directory: `frontend`
4. Add Environment Variables (see below)
5. Deploy

**Frontend Environment Variables:**
```
NEXT_PUBLIC_API_URL=https://your-backend.railway.app
NEXT_PUBLIC_FIREBASE_API_KEY=AIza...
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=project.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=project.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789:web:abc123
NEXT_PUBLIC_RAZORPAY_KEY_ID=rzp_test_xxxxx
```

### 4. Update Backend CORS (1 min)

Go back to Railway → Update `FRONTEND_URL` with your Vercel URL → Redeploy

### 5. Setup MongoDB Atlas (2 min)

1. [MongoDB Atlas](https://www.mongodb.com/cloud/atlas) → Create Free Cluster
2. Database Access → Add User
3. Network Access → Allow 0.0.0.0/0
4. Get Connection String → Update `MONGODB_URI` in Railway

### 6. Setup Firebase (2 min)

1. [Firebase Console](https://console.firebase.google.com) → Create Project
2. Authentication → Enable Phone
3. Project Settings → Copy config → Add to Vercel
4. Service Accounts → Generate Key → Add to Railway

### 7. Setup Razorpay (1 min)

1. [Razorpay](https://razorpay.com) → Sign up
2. Dashboard → API Keys → Copy Test Keys
3. Add to both Railway and Vercel

---

## 🎉 You're Live!

Your site: `https://your-project.vercel.app`

---

## Need Help?

See `DEPLOY_NOW.md` for detailed instructions.

