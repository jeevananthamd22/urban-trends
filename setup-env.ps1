# Urban Trends - Environment Setup Script
Write-Host "`n=== Urban Trends - Environment Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if .env files exist
$backendEnv = "backend\.env"
$frontendEnv = "frontend\.env.local"

if (Test-Path $backendEnv) {
    Write-Host "✅ Backend .env file exists" -ForegroundColor Green
} else {
    Write-Host "⚠️  Backend .env file not found" -ForegroundColor Yellow
    Write-Host "Creating template..." -ForegroundColor Yellow
    
    $backendTemplate = @"
# MongoDB Connection
MONGODB_URI=mongodb://localhost:27017/urban-trends
# Or use MongoDB Atlas: mongodb+srv://username:password@cluster.mongodb.net/urban-trends

# JWT Secret
JWT_SECRET=change-this-to-a-random-32-character-string-in-production

# Firebase Admin SDK
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY=your-firebase-private-key
FIREBASE_CLIENT_EMAIL=your-firebase-client-email

# Razorpay
RAZORPAY_KEY_ID=your-razorpay-key-id
RAZORPAY_KEY_SECRET=your-razorpay-key-secret

# Server
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
"@
    
    $backendTemplate | Out-File -FilePath $backendEnv -Encoding UTF8
    Write-Host "✅ Created backend/.env - Please update with your values!" -ForegroundColor Green
}

if (Test-Path $frontendEnv) {
    Write-Host "✅ Frontend .env.local file exists" -ForegroundColor Green
} else {
    Write-Host "⚠️  Frontend .env.local file not found" -ForegroundColor Yellow
    Write-Host "Creating template..." -ForegroundColor Yellow
    
    $frontendTemplate = @"
# Backend API URL
NEXT_PUBLIC_API_URL=http://localhost:5000

# Firebase Config
NEXT_PUBLIC_FIREBASE_API_KEY=your-firebase-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-firebase-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=your-messaging-sender-id
NEXT_PUBLIC_FIREBASE_APP_ID=your-firebase-app-id

# Razorpay
NEXT_PUBLIC_RAZORPAY_KEY_ID=your-razorpay-key-id
"@
    
    $frontendTemplate | Out-File -FilePath $frontendEnv -Encoding UTF8
    Write-Host "✅ Created frontend/.env.local - Please update with your values!" -ForegroundColor Green
}

Write-Host "`n=== Next Steps ===" -ForegroundColor Cyan
Write-Host "1. Edit backend/.env with your MongoDB, Firebase, and Razorpay credentials"
Write-Host "2. Edit frontend/.env.local with your Firebase and Razorpay credentials"
Write-Host "3. For quick testing, you can use:"
Write-Host "   - MongoDB Atlas (free cloud database)"
Write-Host "   - Firebase test mode"
Write-Host "   - Razorpay test keys"
Write-Host "`n4. Then run: npm run dev (in both backend and frontend folders)"
Write-Host ""

