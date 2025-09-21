# Homly - Real Estate Management & Rental Platform

A comprehensive real estate management and house rental web application built with modern technologies.

## 🏗️ Architecture

- **Backend**: Node.js + Express + PostgreSQL + Prisma ORM
- **Frontend**: React + TailwindCSS + TypeScript
- **Authentication**: JWT + Role-based access control
- **Real-time**: Socket.IO for messaging & notifications
- **Payments**: Stripe integration
- **AI**: ML-powered rent estimation & recommendations
- **Deployment**: Docker ready

## 🚀 Features

### Core Functionality
- **Role-based Authentication**: Admin, Owner/Agent, Tenant
- **Property Management**: CRUD operations with rich metadata
- **Advanced Search & Filters**: Location, price, amenities, availability
- **Booking System**: Request, approve, reject with calendar tracking
- **Payment Integration**: Stripe with recurring plans
- **Real-time Communication**: Chat and notifications via Socket.IO
- **Maintenance Tracking**: Request submission and resolution
- **Review System**: Bidirectional ratings
- **Fraud Protection**: KYC verification and admin approval
- **AI Features**: Rent prediction and recommendations

### User Dashboards
- **Admin**: User management, fraud checks, analytics
- **Owner/Agent**: Property management, bookings, income tracking
- **Tenant**: Booking history, payments, maintenance requests

## 📁 Project Structure

```
homly/
├── backend/                 # Node.js + Express backend
│   ├── src/
│   │   ├── controllers/    # API controllers
│   │   ├── middleware/     # Auth & validation middleware
│   │   ├── models/         # Prisma models
│   │   ├── routes/         # API routes
│   │   ├── services/       # Business logic
│   │   └── utils/          # Helper functions
│   ├── prisma/             # Database schema & migrations
│   └── tests/              # Backend tests
├── frontend/               # React frontend
│   ├── src/
│   │   ├── components/     # Reusable UI components
│   │   ├── pages/          # Page components
│   │   ├── hooks/          # Custom React hooks
│   │   ├── services/       # API services
│   │   ├── store/          # State management
│   │   └── utils/          # Helper functions
│   └── public/             # Static assets
├── docker-compose.yml      # Docker setup
└── README.md              # This file
```

## 🛠️ Setup Instructions

### Prerequisites
- Node.js 18+ 
- PostgreSQL 14+
- npm or yarn

### Quick Start

1. **Clone and install dependencies**
   ```bash
   git clone <repository-url>
   cd homly
   npm run install:all
   ```

2. **Environment Setup**
   ```bash
   cp backend/.env.example backend/.env
   cp frontend/.env.example frontend/.env
   # Edit .env files with your configuration
   ```

3. **Database Setup**
   ```bash
   cd backend
   npx prisma migrate dev
   npx prisma generate
   ```

4. **Start Development Servers**
   ```bash
   npm run dev
   ```

### Environment Variables

#### Backend (.env)
```env
DATABASE_URL="postgresql://user:password@localhost:5432/homly"
JWT_SECRET="your-jwt-secret"
STRIPE_SECRET_KEY="sk_test_..."
STRIPE_WEBHOOK_SECRET="whsec_..."
SMTP_HOST="smtp.gmail.com"
SMTP_PORT=587
SMTP_USER="your-email@gmail.com"
SMTP_PASS="your-app-password"
```

#### Frontend (.env)
```env
VITE_API_URL="http://localhost:5000/api"
VITE_STRIPE_PUBLISHABLE_KEY="pk_test_..."
VITE_SOCKET_URL="http://localhost:5000"
```

## 🧪 Testing

```bash
# Run all tests
npm test

# Backend tests only
npm run test:backend

# Frontend tests only
npm run test:frontend
```

## 🐳 Docker Deployment

```bash
# Build and run with Docker Compose
docker-compose up --build

# Run in background
docker-compose up -d
```

## 📚 API Documentation

The API documentation is available at `/api/docs` when running the backend server.

### Key Endpoints

- **Authentication**: `/api/auth/*`
- **Properties**: `/api/properties/*`
- **Bookings**: `/api/bookings/*`
- **Payments**: `/api/payments/*`
- **Users**: `/api/users/*`
- **Maintenance**: `/api/maintenance/*`
- **Reviews**: `/api/reviews/*`

## 🤖 AI-Powered Features

### Rent Price Prediction
- Advanced machine learning algorithms for accurate rent estimation
- Location-based market analysis and trends
- Property feature analysis (amenities, size, type)
- Confidence scoring and factor breakdown
- Market trend analysis (increasing/decreasing/stable)

### Personalized Recommendations
- AI-driven property matching based on user preferences
- Behavioral analysis and booking history
- Smart filtering and ranking algorithms
- Match percentage scoring with reasoning

### Market Insights
- Real-time market data analysis
- Location-based property distribution
- Price trends and market dynamics
- Comparative analysis across locations

## 📊 Analytics Dashboards

### Admin Dashboard
- Platform-wide metrics and KPIs
- User growth and revenue analytics
- Property and booking statistics
- Top performers and market insights
- Export capabilities for data analysis

### Owner Dashboard
- Property performance metrics
- Revenue tracking and occupancy rates
- Booking analytics and trends
- Popular properties and revenue breakdown

### Tenant Dashboard
- Booking history and spending patterns
- Favorite locations and preferences
- Payment history and ratings
- Personalized insights and recommendations

## 🔒 Security Features

- JWT-based authentication
- Role-based access control
- Input validation and sanitization
- Rate limiting
- CORS protection
- KYC verification for landlords
- Admin approval for property listings

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 🎯 Demo & Testing

### Live Demo
Once the application is running, visit the demo page to see all features in action:

- **Main Demo**: http://localhost:3000/demo
- **Home Page**: http://localhost:3000
- **API Docs**: http://localhost:5000/api/docs

### Demo Features
The demo page showcases:
- 🤖 **AI Rent Prediction**: Interactive form with real-time predictions
- 📊 **Analytics Dashboard**: Comprehensive admin analytics with charts
- 🏠 **Property Management**: Full CRUD operations
- 💰 **Payment Integration**: Stripe payment processing
- 💬 **Real-time Chat**: Socket.IO powered messaging
- 📱 **Responsive Design**: Mobile-first UI with TailwindCSS

### Sample Data
The application includes sample data for testing:
- Demo properties with images
- Sample users (Admin, Owner, Tenant)
- Mock bookings and payments
- Test reviews and ratings

## 🆘 Support

For support and questions, please open an issue in the repository.
