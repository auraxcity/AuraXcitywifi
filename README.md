# AuraX City Wifi

A production-ready, scalable multi-tenant captive portal platform for MikroTik hotspots.

## Overview

AuraX City Wifi is a comprehensive SaaS platform that provides:

- **External Login Page** for MikroTik hotspots with seamless integration
- **Payment Gateway** for purchasing internet access with multiple payment methods
- **Advertising Platform** for businesses to reach captive portal users
- **Multi-Tenant SaaS** architecture allowing other hotspot owners to rent the platform

## Features

### Core Functionality
- Multi-tenant architecture with complete tenant isolation
- MikroTik hotspot integration via RADIUS and API
- Secure authentication and authorization
- Session management and bandwidth control
- Real-time usage monitoring and analytics

### Payment Gateway
- Multiple payment methods (Credit Card, Mobile Money, Bank Transfer)
- Flexible pricing plans (time-based, data-based, subscription)
- Automated billing and invoicing
- Payment gateway integrations (Stripe, PayPal, etc.)

### Advertising Platform
- Ad campaign management for businesses
- Targeted advertising based on location and demographics
- Analytics and reporting for advertisers
- Revenue sharing with hotspot owners

### SaaS Features
- White-label solution for hotspot owners
- Tenant management and onboarding
- Customizable branding per tenant
- Usage-based billing for tenants

## Architecture

```
AuraXcitywifi/
├── backend/          # API server (Node.js/Express or Python/FastAPI)
├── frontend/         # React/Next.js frontend
├── admin/            # Admin dashboard
├── portal/           # Captive portal pages
├── gateway/          # Payment gateway service
├── advertising/      # Advertising platform service
├── integration/      # MikroTik integration service
├── shared/           # Shared utilities and types
├── infrastructure/   # Docker, Kubernetes, Terraform configs
└── docs/             # Documentation
```

## Tech Stack

### Backend
- **API**: Node.js with Express/TypeScript or Python with FastAPI
- **Database**: PostgreSQL (multi-tenant with schema isolation)
- **Cache**: Redis for sessions and rate limiting
- **Message Queue**: RabbitMQ or Apache Kafka
- **Authentication**: JWT with refresh tokens

### Frontend
- **Framework**: Next.js 14+ with TypeScript
- **UI Library**: Tailwind CSS + shadcn/ui
- **State Management**: Zustand or Redux Toolkit
- **Forms**: React Hook Form + Zod

### Infrastructure
- **Containerization**: Docker & Docker Compose
- **Orchestration**: Kubernetes (for production)
- **CI/CD**: GitHub Actions
- **Monitoring**: Prometheus + Grafana
- **Logging**: ELK Stack or Loki

## Getting Started

### Prerequisites
- Node.js 18+ or Python 3.11+
- PostgreSQL 14+
- Redis 7+
- Docker & Docker Compose

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/AuraXcitywifi.git
cd AuraXcitywifi

# Install dependencies
npm install  # or pip install -r requirements.txt

# Set up environment variables
cp .env.example .env
# Edit .env with your configuration

# Start services with Docker Compose
docker-compose up -d

# Run database migrations
npm run migrate  # or python manage.py migrate

# Start development server
npm run dev  # or python manage.py runserver
```

## Environment Variables

See `.env.example` for required environment variables.

## Development

```bash
# Run tests
npm test

# Run linter
npm run lint

# Build for production
npm run build
```

## Deployment

See `docs/deployment.md` for detailed deployment instructions.

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

Proprietary - All Rights Reserved

## Contact

AuraX Technologies