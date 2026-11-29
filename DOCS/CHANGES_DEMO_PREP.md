# Demo-prep changes

- hospital-signup.html: fixed crash (`tr is not defined`) when adding departments with a default wait time
- responsive-fix.css (new, linked on all pages): fixes sideways scrolling on phones (about, contact, how-it-works, London/Birmingham/Manchester, privacy, terms)
- dashboard.html: logged-out visitors now see "Log in" instead of "Log out"
- auth-nav.js: role cache keyed per user and cleared on logout (no stale dashboard link when switching accounts)
- Removed unwired stub pages provider-add-service.html and provider-manage-queue.html
- Blog: 3 real articles replace links to the placeholder template; added to sitemap
- Moved SQL, patches, SEO/AI docs and templates out of public/ (they were downloadable from the live site) into DB/ and DOCS/
- Added missing favicon, apple-touch-icon, icon-192/512 (manifest) and og-image; moved images/ into public/images/
- Stale duplicate root pages moved to _archive_unused/
- sw.js cache bumped to v3
