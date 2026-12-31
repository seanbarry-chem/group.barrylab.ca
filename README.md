# The Barry Lab group website 

Source for **https://group.barrylab.ca**, built with [Quarto](https://quarto.org) and published by GitHub Pages on every push to `main`.

- One `.qmd` file per page; people are in `people/`. To add someone, copy a person's file and add a card to `index.qmd`. News items are a list in `index.qmd` too.
- Preview locally with `quarto preview`. Stage drafts for review in [web-lab](https://github.com/seanbarry-chem/web-lab).

- The logo, wordmark and icon in `assets/brand/` are shared by every barrylab.ca site. Use them unchanged.

## Before launch

- [ ] Settings → Pages: source "GitHub Actions", custom domain `group.barrylab.ca`.
- [ ] Then, at the registrar, add `CNAME` record `group` → `seanbarry-chem.github.io`.
- [ ] Turn on Enforce HTTPS once the certificate is issued.
