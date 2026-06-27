# Contributing Guide — Inovine Procurement System

## Branch Strategy

```
main          — production-ready code only
develop       — integration branch
feature/*     — new features (e.g. feature/quotation-pdf-export)
fix/*         — bug fixes (e.g. fix/inventory-negative-stock)
docs/*        — documentation updates
```

## Commit Convention

Format: `type(scope): short description`

| Type | When to use |
|------|-------------|
| feat | New feature |
| fix | Bug fix |
| docs | Documentation |
| refactor | Code restructure, no behavior change |
| chore | Build config, deps update |
| security | Security-related change |
| test | Adding or updating tests |

Examples:
```
feat(quotations): add PDF export for approved quotations
fix(inventory): prevent negative stock on stock-out transaction
docs(setup): update MySQL setup instructions for Windows
```

## Pull Request Checklist
- [ ] Code tested locally
- [ ] No console.log left in production code
- [ ] .env values never hardcoded
- [ ] Follows existing folder structure
