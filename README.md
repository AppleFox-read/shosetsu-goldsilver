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

## Douluo Dalu 4

Version 1.6.0 adds the opening chapters to the existing novel. Refresh it after
updating the extension. Previously read chapters keep their URLs and numbers.

| Chapters | Reading source |
| --- | --- |
| 1–44 | [WebNovel](https://www.webnovel.com/book/14107168305361805/catalog) with a NovelPhoenix fallback |
| 45–268 | [NovelPhoenix](https://novelphoenix.net/douluo-dalu-4-ultimate-fighting.html) |
| 269 onwards | [Gold Silver Translation](https://goldsilvertranslation.wordpress.com/category/douluo-dalu-4/) with the WordPress API as backup |

The early chapter titles follow WebNovel. The spelling of some names changes at
269, including Yuenen Huihui becoming Yuanen Huihui. The reader trims overlapping
text at 19 and 223 and removes two embedded site notices. Only links and titles
are bundled. Chapters load from the listed sites when opened.

If both WordPress requests fail, the saved list goes up to 1222 as of 22 December
2026. Gold Silver skips 1219 in its public index. The extension keeps that gap
and checks for a later correction on refresh. For WordPress 403 errors try
**Settings → Advanced → Enable shosetsu user agent**, then restart Shosetsu.
This setting affects all extensions.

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

You should not need to edit the extension as new DD4 chapters are posted. Shosetsu checks the DD4 category archive for new posts each time the novel refreshes.

When replacing an older version of an extension, update both `index.json` and its corresponding file in `src/en/`, then refresh the repository and update/reinstall the extension in Shosetsu.

## Notes

- Version 1.1.0 fixes chapter-body loading in Shosetsu.
- Version 1.2.1 adds a second, local category check to exclude *Realms in the Firmament* completely.
- Version 1.3.0 reads WordPress's JSON response as raw data so its embedded HTML survives, then converts Goldsilver's double line breaks into proper reader paragraphs.
- Version 1.4.0 adds a locally hosted DD4 cover to the novel listing and details page.
- Fate/strange Fake version 1.1.0 adds complete Volumes 7–9, their artwork and profiles, and the translated anime extras without changing the Volume 1–6 parser.
- If Gold Silver changes its site platform or chapter-title format, the parser may need an update.
