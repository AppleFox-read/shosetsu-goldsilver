# Personal Shosetsu extensions

This repository contains extensions for:

- **Gold Silver Translation:** *Douluo Dalu 4: Ultimate Fighting* (DD4)
- **Fan translations:** *Fate/strange Fake*

## Fate/strange Fake

The *Fate/strange Fake* extension presents Volumes 1–9 as separate Shosetsu
books with their own official covers. It also provides a separate Anime Extras
book containing *Unfaked Respite* and all eleven *Midnight Whispers* stories.
Each book has separated, reflowable chapters and retains the available front
matter, inline light-novel illustrations, and translated profile pages.

The original TRI-HERMES pages link their artwork directly from Imgur, which is
blocked in the UK. The extension therefore reads TRI-HERMES' rendered GitHub
source, where GitHub's image mirror serves the same full-resolution artwork.

Volumes 1–6 continue to use the same complete TRI-HERMES/GitHub-rendered source
and extraction path as extension version 1.0.0. Complete translations of
Volumes 7–9 and the anime extras come from Comun's maintained Beast's Lair
translation posts. The matching artwork for Volumes 7–9 is stored in this
repository so Shosetsu is not dependent on image hosts.

Beast's Lair uses Cloudflare. If a Volume 7–9 or Extras chapter is blocked,
open the novel in Shosetsu's WebView once, complete the browser check, and then
retry the chapter.

## Why DD4 uses the WordPress API

Gold Silver Translation's visible `Douluo Dalu 4 – Chapter List` page is stale and stops in the 300s. The extension therefore reads the site's public WordPress.com posts API, requests only posts in the site's `Douluo Dalu 4` category, and builds the chapter list dynamically. New chapters should appear when Shosetsu refreshes the novel.

Chapter bodies are also loaded from the WordPress API. This avoids depending on theme-specific page markup that may differ between browsers and Shosetsu.

The extension is self-contained and does **not** require a separate Lua library repository.

## Easiest installation: host this folder on GitHub

Shosetsu repositories need to be reachable over HTTP; it cannot use this ZIP directly as a permanent repository URL.

1. Create a new **public** GitHub repository, for example `shosetsu-goldsilver`.
2. Upload the contents of this folder to the repository root, preserving this layout:

   ```text
   index.json
   README.md
   res/
     dd4-cover.jpg
     fate-strange-fake-vol-1.jpg
     ...
     fate-strange-fake-vol-7.jpg
     fate-strange-fake-vol-8.jpg
     fate-strange-fake-vol-9.jpg
     fsf-vol-7-*.jpg
     fsf-vol-8-*.jpg
     fsf-vol-9-*.jpg
   src/
     en/
       FateStrangeFake.lua
       GoldSilverTranslation.lua
   ```

3. In Shosetsu, go to **More → Repositories → +**.
4. Give it a name such as `GoldSilver`.
5. Use this repository URL, replacing `YOUR_USERNAME`:

   ```text
   https://raw.githubusercontent.com/YOUR_USERNAME/shosetsu-goldsilver/main/
   ```

6. Refresh Shosetsu's repositories/extensions list.
7. Install **Gold Silver Translation** and/or **Fate/strange Fake (Fan Translations)**.
8. Open the relevant extension and select its novel.

## Updating

You should not need to edit the extension as new DD4 chapters are posted. The chapter list is generated from the live WordPress.com API each time Shosetsu refreshes the novel.

When replacing an older version of an extension, update both `index.json` and its corresponding file in `src/en/`, then refresh the repository and update/reinstall the extension in Shosetsu.

## Notes

- Gold Silver's translation begins at chapter **269**, so earlier chapters are intentionally excluded.
- The site currently contains well over 900 translated chapter posts. The extension paginates the API in batches of 100 and stops when WordPress returns the final short page.
- Version 1.1.0 fixes chapter-body loading in Shosetsu.
- Version 1.2.1 adds a second, local category check to exclude *Realms in the Firmament* completely.
- Version 1.3.0 reads WordPress's JSON response as raw data so its embedded HTML survives, then converts Goldsilver's double line breaks into proper reader paragraphs.
- Version 1.4.0 adds a locally hosted DD4 cover to the novel listing and details page.
- Fate/strange Fake version 1.1.0 adds complete Volumes 7–9, their artwork and profiles, and the translated anime extras without changing the Volume 1–6 parser.
- If Gold Silver changes its site platform or chapter-title format, the parser may need an update.
