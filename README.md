# The Barry Lab group website 

Source for **https://group.barrylab.ca**, built with [Quarto](https://quarto.org) and published by GitHub Pages on every push to `main`.

## Edit a page

Click a page, change the text, then press **Commit changes** (keep "Commit directly to the main branch"). The live site updates in a minute or two.

- [News and people list (home page)](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/index.qmd)
- [Research](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/research.qmd)
- [Publications](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/publications.qmd)
- [Collaborators](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/collaborators.qmd)
- [Contact](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/contact.qmd)

**People**

- [Derek Reid](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/derek-reid.qmd)
- [Dexter Dimova](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/dexter-dimova.qmd)
- [Eden Goodwin](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/eden-goodwin.qmd)
- [Maram Bakiro](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/maram-bakiro.qmd)
- [Marshall Atherton](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/marshall-atherton.qmd)
- [Molly Alderman](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/molly-alderman.qmd)
- [Peter Gordon](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/peter-gordon.qmd)
- [Sanne Deijkers](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/sanne-deijkers.qmd)
- [Seán Barry](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/sean-barry.qmd)
- [Seungjin Song](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/seungjin-song.qmd)
- [Tanner Federico](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/tanner-federico.qmd)

**Formatting:** `**bold**`, `*italic*`, `[link text](https://address)`, `CO~2~` for a subscript, `10^2^` for a superscript, `##` for a heading. Leave the lines between the `---` marks at the top, and any lines of colons (`:::`), as they are.

**Add a news item:** copy a line under `## News` on the home page and change it.

**Add a photo:** [upload it to `images/`](https://github.com/seanbarry-chem/group.barrylab.ca/upload/main/images), then use its file name in the page.

**Undo:** if a page fails to build, the live site stays as it was. The [build log](https://github.com/seanbarry-chem/group.barrylab.ca/actions) shows what went wrong, and every older version is in the [history](https://github.com/seanbarry-chem/group.barrylab.ca/commits/main).

## Notes

- One `.qmd` file per page; people are in `people/`. To add someone, copy a person's file and add a card to `index.qmd`. News items are a list in `index.qmd` too.
- Preview locally with `quarto preview`. Stage drafts for review in [web-lab](https://github.com/seanbarry-chem/web-lab).

- The logo, wordmark and icon in `assets/brand/` are shared by every barrylab.ca site. Use them unchanged.
- Turn on Enforce HTTPS in Settings → Pages once the certificate is issued.
