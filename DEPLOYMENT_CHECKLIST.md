# ✅ Deployment Checklist

Use this checklist to ensure everything is ready for deployment.

## Pre-Deployment

### Code Ready
- [ ] All files committed to Git
- [ ] Code pushed to GitHub
- [ ] No TypeScript errors
- [ ] No console errors in development

### Accounts Created
- [ ] GitHub account
- [ ] Vercel account
- [ ] Railway or Render account
- [ ] MongoDB Atlas account
- [ ] Firebase account
- [ ] Razorpay account

### Services Configured

#### MongoDB Atlas
- [ ] Cluster created
- [ ] Database user created
- [ ] Network access configured (0.0.0.0/0)
- [ ] Connection string copied

#### Firebase
- [ ] Project created
- [ ] Phone authentication enabled
- [ ] Frontend config copied
- [ ] Service account key downloaded
- [ ] Authorized domains updated

#### Razorpay
- [ ] Account created
- [ ] KYC completed (if required)
- [ ] API keys generated
- [ ] Test mode verified

## Deployment

### Backend (Railway/Render)
- [ ] Repository connected
- [ ] Root directory set to `backend`
- [ ] All environment variables added:
  - [ ] MONGODB_URI
  - [ ] JWT_SECRET
  - [ ] FIREBASE_PROJECT_ID
  - [ ] FIREBASE_PRIVATE_KEY
  - [ ] FIREBASE_CLIENT_EMAIL
  - [ ] RAZORPAY_KEY_ID
  - [ ] RAZORPAY_KEY_SECRET
  - [ ] NODE_ENV=production
  - [ ] FRONTEND_URL
- [ ] Deployment successful
- [ ] Backend URL copied

### Frontend (Vercel)
- [ ] Repository connected
- [ ] Root directory set to `frontend`
- [ ] Framework detected as Next.js
- [ ] All environment variables added:
  - [ ] NEXT_PUBLIC_API_URL
  - [ ] NEXT_PUBLIC_FIREBASE_API_KEY
  - [ ] NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN
  - [ ] NEXT_PUBLIC_FIREBASE_PROJECT_ID
  - [ ] NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET
  - [ ] NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID
  - [ ] NEXT_PUBLIC_FIREBASE_APP_ID
  - [ ] NEXT_PUBLIC_RAZORPAY_KEY_ID
- [ ] Deployment successful
- [ ] Frontend URL copied

### Post-Deployment
- [ ] Backend CORS updated with frontend URL
- [ ] Backend redeployed
- [ ] Database seeded (optional)
- [ ] Admin user created

## Testing

### Frontend Tests
- [ ] Home page loads
- [ ] Products display
- [ ] Navigation works
- [ ] Mobile responsive
- [ ] Images load correctly

### Authentication Tests
- [ ] User can register
- [ ] OTP sent successfully
- [ ] OTP verification works
- [ ] User can login
- [ ] Session persists

### Shopping Tests
- [ ] Products can be viewed
- [ ] Add to cart works
- [ ] Cart updates correctly
- [ ] Checkout page loads
- [ ] Address form works

### Payment Tests
- [ ] Payment gateway loads
- [ ] Google Pay option visible
- [ ] Test payment successful
- [ ] Order created
- [ ] Order confirmation shown

### Admin Tests
- [ ] Admin can login
- [ ] Admin panel accessible
- [ ] Products can be added
- [ ] Products can be edited
- [ ] Products can be deleted

### 3D Viewer Tests
- [ ] 3D models load (if available)
- [ ] Viewer controls work
- [ ] Fullscreen mode works

## Security

- [ ] Environment variables not exposed
- [ ] JWT secret is strong
- [ ] MongoDB access restricted
- [ ] CORS properly configured
- [ ] HTTPS enabled (automatic)

## Performance

- [ ] Page load time < 3 seconds
- [ ] Images optimized
- [ ] API responses fast
- [ ] No console errors
- [ ] Mobile performance good

## Final Steps

- [ ] Custom domain configured (optional)
- [ ] Analytics set up (optional)
- [ ] Error monitoring set up (optional)
- [ ] Backup strategy in place
- [ ] Documentation updated

---

## 🎉 Deployment Complete!

Your e-commerce site is now live!

**Frontend URL:** _______________________
**Backend URL:** _______________________

