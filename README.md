# The Barry Lab group website 

Source for **https://group.barrylab.ca**, built with [Quarto](https://quarto.org) and published by GitHub Pages on every push to `main`.

## Edit a page

Click a page, change the text, then press **Commit changes** (keep "Commit directly to the main branch"). The live site updates in a minute or two.

- [News (home page)](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/index.qmd)
- [People list](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people.qmd)
- [Research](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/research.qmd)
- [Publications](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/publications.qmd)
- [Collaborators](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/collaborators.qmd)
- [Contact](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/contact.qmd)

**People**

- [Derek Reid](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/derek-reid.qmd)
- [Dexter Dimova](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/dexter-dimova.qmd)
- [Maram Bakiro](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/maram-bakiro.qmd)
- [Marshall Atherton](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/marshall-atherton.qmd)
- [Molly Alderman](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/molly-alderman.qmd)
- [Peter Gordon](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/peter-gordon.qmd)
- [Sanne Deijkers](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/sanne-deijkers.qmd)
- [Seán Barry](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/sean-barry.qmd)
- [Seungjin Song](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/seungjin-song.qmd)
- [Tanner Federico](https://github.com/seanbarry-chem/group.barrylab.ca/edit/main/people/tanner-federico.qmd)

**Formatting:** `**bold**`, `*italic*`, `[link text](https://address)`, `CO~2~` for a subscript, `10^2^` for a superscript, `##` for a heading. Leave the lines between the `---` marks at the top, and any lines of colons (`:::`), as they are, except when you add a news post.

**Add a news post:** on the home page, copy a whole post (from `::: {.post ...}` to its closing `:::`), paste it above the newest one and change it. Put the person's `name`, `photo` and `page` in the first line, or leave those out to post as Barry Lab with the icon. Lines starting with `>` make the link preview. Only the five newest posts show; older ones drop off the page by themselves but stay in the file. A post marked `.pinned` stays at the top.

**Add a photo:** [upload it to `images/`](https://github.com/seanbarry-chem/group.barrylab.ca/upload/main/images), then use its file name in the page.

**Undo:** if a page fails to build, the live site stays as it was. The [build log](https://github.com/seanbarry-chem/group.barrylab.ca/actions) shows what went wrong, and every older version is in the [history](https://github.com/seanbarry-chem/group.barrylab.ca/commits/main).

## Notes

- One `.qmd` file per page; people are in `people/`. To add someone, copy a person's file and add a card to `people.qmd`. News posts are in `index.qmd`, and `assets/feed.lua` lays them out.
- Preview locally with `quarto preview`. Stage drafts for review in [web-lab](https://github.com/seanbarry-chem/web-lab).

- The logo, wordmark and icon in `assets/brand/` are shared by every barrylab.ca site. Use them unchanged.
