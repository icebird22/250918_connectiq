# ConnectIQ Production Deployment Checklist

## 🚀 Pre-Deployment Verification

### ✅ Code Quality
- [ ] All TypeScript files compile without errors
- [ ] No console.log statements in production code
- [ ] Error handling implemented for all API endpoints
- [ ] Input validation on all user inputs

### ✅ Database Setup
- [ ] Migrations applied to production database
- [ ] Initial setup data loaded (categories, email types)
- [ ] FTS triggers created for search functionality
- [ ] Database connection tested

### ✅ Configuration
- [ ] Cloudflare project name set correctly
- [ ] D1 database binding configured
- [ ] Environment variables set in Cloudflare dashboard
- [ ] CORS settings appropriate for production

### ✅ Security
- [ ] No hardcoded credentials in code
- [ ] API endpoints properly secured
- [ ] Sensitive data not logged
- [ ] Token validation implemented

## 📦 Deployment Steps

### 1. **Prepare Environment**
```bash
# Clean install dependencies
rm -rf node_modules package-lock.json
npm install

# Verify build
npm run build
```

### 2. **Database Setup**
```bash
# Apply migrations to production
npx wrangler d1 migrations apply connectiq-production

# Apply setup data
npx wrangler d1 execute connectiq-production --file=sql/setup.sql
npx wrangler d1 execute connectiq-production --file=sql/create-fts-triggers.sql
```

### 3. **Deploy to Cloudflare**
```bash
# Deploy to production
npm run deploy

# Verify deployment
curl https://connectiq.pages.dev/api/health
```

### 4. **Post-Deployment Testing**
- [ ] Health endpoint responds correctly
- [ ] Database connection works
- [ ] Static assets load properly
- [ ] API endpoints accessible
- [ ] CORS headers present

## 🔍 Verification Commands

### Test Health Endpoint
```bash
curl -X GET https://connectiq.pages.dev/api/health
```

### Test Stats Endpoint
```bash
curl -X GET https://connectiq.pages.dev/api/stats
```

### Test Search Endpoint
```bash
curl -X POST https://connectiq.pages.dev/api/emails/search \
  -H "Content-Type: application/json" \
  -d '{"limit": 10}'
```

## 📊 Production Monitoring

### Key Metrics to Watch
1. **Response Times**: < 100ms for API calls
2. **Error Rate**: < 1% of requests
3. **Database Performance**: Query times < 50ms
4. **Memory Usage**: Within Cloudflare limits

### Logging
- Check Cloudflare dashboard for errors
- Monitor wrangler tail for real-time logs
- Review analytics for usage patterns

## 🚨 Rollback Plan

If deployment issues occur:

1. **Immediate Rollback**
```bash
# Revert to previous deployment
wrangler rollback
```

2. **Database Rollback**
```bash
# If database changes cause issues
# Restore from backup or previous schema
```

3. **Communication**
- Notify team of rollback
- Document issues encountered
- Plan fixes before next deployment

## 📝 Post-Deployment Tasks

- [ ] Update documentation with new endpoints
- [ ] Test CustomGPT integration
- [ ] Monitor error logs for 24 hours
- [ ] Verify email import functionality
- [ ] Check search performance
- [ ] Review analytics data

## 🔐 Environment Variables Required

Configure in Cloudflare Dashboard:
- `MICROSOFT_TOKEN` - Microsoft Graph API token (if using server-side auth)
- Any other API keys or secrets

## 📌 Important URLs

- **Production**: https://connectiq.pages.dev
- **Health Check**: https://connectiq.pages.dev/api/health
- **Cloudflare Dashboard**: https://dash.cloudflare.com
- **D1 Database**: bcfc2bb5-4e32-454a-a656-d3bae14c71b6

## ⚠️ Common Issues & Solutions

### Issue: Database not found
**Solution**: Ensure D1 binding is correct in wrangler.jsonc

### Issue: CORS errors
**Solution**: Check CORS middleware configuration in src/index.tsx

### Issue: Build fails
**Solution**: Clear node_modules and reinstall dependencies

### Issue: Migrations fail
**Solution**: Check migration syntax and database permissions

## ✅ Final Checklist

Before marking deployment complete:
- [ ] All API endpoints tested
- [ ] Database queries working
- [ ] No errors in logs
- [ ] Performance acceptable
- [ ] Documentation updated
- [ ] Team notified

---

**Last Updated**: 2025-09-13
**Version**: 1.0.0
**Status**: Production Ready