# Deployment Guide

## Production Deployment

### Prerequisites

- Docker and Docker Compose installed
- Domain name configured
- SSL certificates (Let's Encrypt recommended)
- Production database (managed PostgreSQL recommended)
- Redis instance (managed Redis recommended)
- CDN for static assets

### Environment Setup

1. **Set Production Environment Variables**

   Create `.env.production` with production values:
   - Strong JWT secrets
   - Production database URLs
   - Payment gateway production keys
   - Email service credentials
   - AWS S3 credentials (if using)

2. **Configure Domain**

   - Point domain DNS to your server
   - Set up SSL certificates
   - Configure reverse proxy (Nginx/Traefik)

### Docker Production Deployment

```bash
# Build production images
docker-compose -f docker-compose.prod.yml build

# Start services
docker-compose -f docker-compose.prod.yml up -d

# Run migrations
docker-compose -f docker-compose.prod.yml exec backend npm run migrate
```

### Kubernetes Deployment

See `infrastructure/kubernetes/` for Kubernetes manifests.

### Database Migrations

Always run migrations before deploying:

```bash
npm run migrate
```

### Monitoring

Set up monitoring with:
- Prometheus for metrics
- Grafana for dashboards
- Sentry for error tracking
- ELK stack for logging

### Backup Strategy

- Database backups: Daily automated backups
- File storage: S3 versioning enabled
- Configuration: Version controlled in Git

## Scaling

### Horizontal Scaling

- Use load balancer (Nginx/HAProxy)
- Scale backend services: `docker-compose scale backend=3`
- Use managed database with read replicas
- Redis cluster for high availability

### Vertical Scaling

- Increase container resources
- Optimize database queries
- Add caching layers
- Use CDN for static assets