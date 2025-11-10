# Deployment Guide

This guide will help you deploy the Urban Trends e-commerce website to production.

## Frontend Deployment (Vercel)

### Step 1: Prepare Your Repository
1. Push your code to GitHub
2. Ensure all environment variables are documented

### Step 2: Deploy to Vercel
1. Go to [Vercel](https://vercel.com) and sign in
2. Click "New Project"
3. Import your GitHub repository
4. Set the root directory to `frontend`
5. Configure build settings:
   - Framework Preset: Next.js
   - Build Command: `npm run build`
   - Output Directory: `.next`

### Step 3: Add Environment Variables
Add the following in Vercel project settings:
- `NEXT_PUBLIC_API_URL` - Your backend API URL
- `NEXT_PUBLIC_FIREBASE_API_KEY`
- `NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN`
- `NEXT_PUBLIC_FIREBASE_PROJECT_ID`
- `NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET`
- `NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID`
- `NEXT_PUBLIC_FIREBASE_APP_ID`
- `NEXT_PUBLIC_RAZORPAY_KEY_ID`

### Step 4: Deploy
Click "Deploy" and wait for the build to complete.

## Backend Deployment (Railway)

### Step 1: Prepare Backend
1. Ensure `package.json` has build and start scripts
2. Test the build locally: `npm run build`

### Step 2: Deploy to Railway
1. Go to [Railway](https://railway.app) and sign in
2. Click "New Project"
3. Select "Deploy from GitHub repo"
4. Choose your repository
5. Set root directory to `backend`

### Step 3: Configure Environment Variables
Add all variables from `.env.example`:
- `MONGODB_URI` - MongoDB Atlas connection string
- `JWT_SECRET`
- `FIREBASE_PROJECT_ID`
- `FIREBASE_PRIVATE_KEY`
- `FIREBASE_CLIENT_EMAIL`
- `RAZORPAY_KEY_ID`
- `RAZORPAY_KEY_SECRET`
- `PORT` (Railway will set this automatically)
- `FRONTEND_URL` - Your Vercel frontend URL

### Step 4: Deploy
Railway will automatically detect and deploy your Node.js app.

## MongoDB Atlas Setup

### Step 1: Create Cluster
1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a free cluster
3. Choose your region (preferably close to your backend)

### Step 2: Configure Database Access
1. Go to Database Access
2. Create a database user
3. Set a strong password

### Step 3: Configure Network Access
1. Go to Network Access
2. Add IP address (0.0.0.0/0 for Railway/Render, or specific IPs)

### Step 4: Get Connection String
1. Go to Clusters
2. Click "Connect"
3. Choose "Connect your application"
4. Copy the connection string
5. Replace `<password>` with your database password
6. Add this to backend environment variables as `MONGODB_URI`

## Firebase Configuration

### Step 1: Enable Phone Authentication
1. Go to Firebase Console
2. Navigate to Authentication
3. Enable "Phone" sign-in method
4. Add your domain to authorized domains

### Step 2: Get Service Account Key
1. Go to Project Settings → Service Accounts
2. Click "Generate New Private Key"
3. Download the JSON file
4. Extract values for backend environment variables

## Razorpay Configuration

### Step 1: Get API Keys
1. Log in to Razorpay Dashboard
2. Go to Settings → API Keys
3. Generate Key ID and Key Secret
4. Add to both frontend and backend environment variables

### Step 2: Configure Webhooks (Optional)
1. Go to Settings → Webhooks
2. Add webhook URL: `https://your-backend-url.com/api/payment/webhook`
3. Select events: `payment.captured`, `payment.failed`

## Post-Deployment Checklist

- [ ] Test user registration/login
- [ ] Test product browsing
- [ ] Test cart functionality
- [ ] Test checkout flow
- [ ] Test payment integration
- [ ] Test admin panel
- [ ] Verify 3D model loading
- [ ] Check mobile responsiveness
- [ ] Test Google Maps embed
- [ ] Verify SEO meta tags
- [ ] Set up error monitoring (Sentry, etc.)
- [ ] Configure custom domain (optional)
- [ ] Set up SSL certificates (automatic with Vercel/Railway)

## Troubleshooting

### Frontend Issues
- **Build fails**: Check Node.js version (should be 20.9.0+)
- **API calls fail**: Verify `NEXT_PUBLIC_API_URL` is correct
- **Firebase errors**: Check all Firebase environment variables

### Backend Issues
- **Database connection fails**: Verify MongoDB URI and network access
- **Payment fails**: Check Razorpay keys and webhook configuration
- **Auth fails**: Verify Firebase Admin SDK credentials

### Common Errors
- **CORS errors**: Update `FRONTEND_URL` in backend
- **JWT errors**: Verify `JWT_SECRET` is set
- **3D models not loading**: Check file paths and CORS settings

## Performance Optimization

1. Enable Next.js Image Optimization
2. Use CDN for static assets
3. Implement caching strategies
4. Optimize 3D model file sizes
5. Use lazy loading for images
6. Enable compression on server

## Security Checklist

- [ ] All environment variables are set
- [ ] JWT secret is strong and unique
- [ ] Firebase rules are configured
- [ ] MongoDB access is restricted
- [ ] CORS is properly configured
- [ ] HTTPS is enabled
- [ ] API rate limiting is implemented
- [ ] Input validation is in place

