# Mimumeoo1 Portfolio

A static, single-page portfolio. Everything (CSS, JS, images, video) is embedded in `index.html`, so there is **no build step** and all paths are relative.

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole site (~20 MB) |
| `404.html` | Fallback page for unknown URLs (redirects home) |
| `.nojekyll` | Tells GitHub Pages to serve files as-is |
| `.github/workflows/pages.yml` | Deploys to Pages on push to `main` |
| `scripts/check-size.sh` | Enforces the 23 MB per-file limit (hard cap 25 MB) |

The site has no client-side routing (only in-page `#anchors`), so no SPA rewrite is needed; `404.html` is just a friendly fallback.

## Deploy

1. Create a new GitHub repo and push these files to the `main` branch (or use **Add file → Upload files**).
2. In the repo go to **Settings → Pages**.
3. Under **Build and deployment → Source**, choose **GitHub Actions** (uses the included workflow).
   - Alternative with no Actions: choose **Deploy from a branch**, branch `main`, folder `/ (root)`.
4. Your site appears at `https://<user>.github.io/<repo>/` after the first run.

## Size limits

Each file must stay under 23 MB. Check locally with:

```bash
bash scripts/check-size.sh
```

GitHub itself rejects files over 100 MB and warns above 50 MB, and Pages sites should stay under 1 GB, so this site is well within limits.

## Notes

- Fonts load from Google Fonts, so the page needs an internet connection to show the intended typefaces.
- To change the contact email, search `index.html` for `mailto:` (it appears in the link and the visible text).
