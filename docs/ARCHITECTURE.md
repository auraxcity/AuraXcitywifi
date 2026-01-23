# Architecture Overview

## System Architecture

AuraX City Wifi follows a microservices architecture with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────────┐
│                        Frontend Layer                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐ │
│  │   Web    │  │  Portal  │  │  Admin   │  │  Mobile  │ │
│  │  App     │  │  Pages   │  │ Dashboard│  │   App    │ │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘ │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                      API Gateway Layer                       │
│              (Authentication, Rate Limiting, Routing)        │
└─────────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        ▼                   ▼                   ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│   Backend    │  │   Payment    │  │  MikroTik    │
│     API      │  │   Gateway    │  │ Integration  │
└──────────────┘  └──────────────┘  └──────────────┘
        │                   │                   │
        └───────────────────┼───────────────────┘
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                      Data Layer                              │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │  PostgreSQL  │  │    Redis     │  │  Message     │     │
│  │  (Multi-     │  │   (Cache)    │  │  Queue       │     │
│  │   Tenant)    │  │              │  │              │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                   External Services                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   MikroTik   │  │   Stripe/    │  │   Email      │     │
│  │   Routers    │  │   PayPal     │  │   Service    │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└─────────────────────────────────────────────────────────────┘
```

## Multi-Tenancy Strategy

### Schema-Based Isolation
- Each tenant has a dedicated PostgreSQL schema
- Complete data isolation between tenants
- Shared infrastructure with isolated data

### Tenant Identification
- Header-based: `X-Tenant-ID` or subdomain
- JWT token includes tenant context
- Database connection routing per tenant

## Core Services

### 1. Backend API
- RESTful API with GraphQL support (optional)
- Authentication & Authorization
- User management
- Session management
- Analytics & Reporting

### 2. Payment Gateway Service
- Payment processing
- Subscription management
- Invoice generation
- Payment webhooks

### 3. MikroTik Integration Service
- RADIUS authentication
- API integration
- Hotspot management
- Bandwidth control

### 4. Advertising Platform
- Ad campaign management
- Targeting & analytics
- Revenue tracking
- Ad serving

## Database Schema

### Core Tables
- `tenants` - Tenant information
- `users` - User accounts
- `sessions` - Active sessions
- `payments` - Payment transactions
- `subscriptions` - User subscriptions
- `hotspots` - MikroTik hotspot configurations
- `ad_campaigns` - Advertising campaigns
- `ad_impressions` - Ad analytics

## Security

- JWT-based authentication
- Role-based access control (RBAC)
- Rate limiting
- Input validation
- SQL injection prevention
- XSS protection
- CORS configuration
- HTTPS enforcement

## Scalability

- Horizontal scaling with load balancers
- Database connection pooling
- Redis caching layer
- Message queue for async processing
- CDN for static assets
- Auto-scaling based on load