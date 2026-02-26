# Apply to Main Site Checklist

This document provides a checklist for applying configurations and features to the main production site.

## Social Media Integration

- [ ] Configure social media meta tags (Open Graph, Twitter Cards)
- [ ] Set up social sharing buttons
- [ ] Verify social media preview images
- [ ] Test social media links

## Google Merchant Center

- [ ] Set up Google Merchant Center account
- [ ] Configure product feed
- [ ] Verify product data structure
- [ ] Test product listings
- [ ] Enable merchant reviews

## All Pages Checklist

### SEO & Meta
- [ ] Page titles optimized
- [ ] Meta descriptions present
- [ ] Canonical URLs configured
- [ ] Structured data (Schema.org) implemented
- [ ] XML sitemap updated

### Performance
- [ ] Images optimized
- [ ] CSS/JS minified
- [ ] Caching configured
- [ ] CDN enabled
- [ ] Mobile responsiveness verified

### Analytics & Tracking
- [ ] Google Analytics configured
- [ ] Google Tag Manager installed
- [ ] Conversion tracking set up
- [ ] Event tracking implemented

### Security
- [ ] SSL/HTTPS enabled
- [ ] Security headers configured
- [ ] Form validation implemented
- [ ] CSRF protection enabled

### Accessibility
- [ ] WCAG 2.1 compliance checked
- [ ] Keyboard navigation tested
- [ ] Screen reader compatibility verified
- [ ] Alt text for all images

### Legal & Compliance
- [ ] Privacy policy updated
- [ ] Cookie consent banner
- [ ] Terms of service current
- [ ] GDPR compliance verified

## Deployment Steps

1. Backup current production environment
2. Deploy to staging environment first
3. Run full test suite
4. Perform manual QA testing
5. Deploy to production during low-traffic period
6. Monitor logs and metrics
7. Verify all functionality post-deployment

## Rollback Plan

If issues are detected:
1. Immediately revert to previous stable version
2. Document the issue
3. Fix in development environment
4. Re-test before redeployment

## Notes

- Always test in staging before production
- Keep environment variables secure
- Never commit sensitive data to version control
- Document any configuration changes
