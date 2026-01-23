# Contributing to AuraX City Wifi

Thank you for your interest in contributing to AuraX City Wifi!

## Development Setup

1. Fork the repository
2. Clone your fork: `git clone https://github.com/yourusername/AuraXcitywifi.git`
3. Install dependencies: `npm install`
4. Set up environment variables (copy `.env.example` to `.env`)
5. Start services: `docker-compose up -d`
6. Run migrations: `npm run migrate`
7. Start development: `npm run dev`

## Code Style

- Follow the existing code style
- Use TypeScript for all new code
- Write meaningful commit messages
- Add tests for new features
- Update documentation as needed

## Pull Request Process

1. Create a feature branch from `main`
2. Make your changes
3. Write/update tests
4. Ensure all tests pass
5. Update documentation
6. Submit a pull request with a clear description

## Commit Message Format

```
type(scope): subject

body (optional)

footer (optional)
```

Types: feat, fix, docs, style, refactor, test, chore