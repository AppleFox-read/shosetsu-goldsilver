-- {"id":94621784,"ver":"1.1.0","libVer":"1.0.0","author":"OpenAI","repo":"","dep":[]}

local id = 94621784
local baseURL = "https://forums.nrvnqsr.com"
local forumThread = baseURL .. "/showthread.php/378-Fate-strange-fake-(Free-Range-Spoilers)"

-- TRI-HERMES hosts the translated source on GitHub. Reading GitHub's rendered
-- Markdown is intentional: its Camo image mirror keeps the original cover and
-- inline illustrations available in the UK, where direct Imgur links are
-- currently replaced with a regional-block placeholder.
local githubVolumeBase = "https://github.com/r-grandorder/tri-hermes/blob/main/src/Novels/StrangeFake/Vol-"
local assetBase = "https://raw.githubusercontent.com/AppleFox-read/shosetsu-goldsilver/main/res/"
local coverBase = assetBase .. "fate-strange-fake-vol-"
local volumeCovers = {
    coverBase .. "1.jpg",
    coverBase .. "2.jpg",
    coverBase .. "3.jpg",
    coverBase .. "4.jpg",
    coverBase .. "5.jpg",
    coverBase .. "6.jpg",
    coverBase .. "7.jpg",
    coverBase .. "8.jpg",
    coverBase .. "9.jpg",
    coverBase .. "1.jpg"
}

local translators = {
    "Mew, Food, Reiu, and OtherSideOfSky",
    "Mew, Arai, and OtherSideOfSky",
    "OtherSideOfSky",
    "OtherSideOfSky",
    "OtherSideOfSky",
    "OtherSideOfSky",
    "Comun",
    "Comun",
    "Comun"
}

local readerCSS = [[
    body { overflow-wrap: break-word; }
    img {
        display: block;
        max-width: 100%;
        height: auto;
        margin: 1.25em auto;
        object-fit: contain;
    }
    .markdown-heading .anchor { display: none; }
    hr { margin: 1.5em 0; }
]]

-- The chapter divisions follow the headings in TRI-HERMES' source files.
-- Keeping the list here makes a Shosetsu refresh fast and avoids downloading
-- all seven very large volume pages just to rebuild unchanged metadata.
local volumes = {
    {
        "Extra: Betrayer",
        "Prologue I: Archer",
        "Prologue II: Berserker",
        "Prologue III: Assassin",
        "Prologue IV: Caster",
        "Prologue V: Rider",
        "Prologue VI: Lancer",
        "Extra: “Observer. Or, Character Creation”",
        "Chapter 1: The War Begins",
        "Prologue VII: Visitor & ●●●●",
        "Afterword",
        "Commentary"
    },
    {
        "Interlude: The Red Riding Hood of Semina Apartments",
        "Chapter 2: Day 0, Midnight",
        "Chapter 3: Day 1, Early Dawn",
        "Chapter 4: Day 1, Before Dawn",
        "Chapter 5: Day 1, Dawn",
        "Chapter 6: Day 1, Noon",
        "Bridging Chapter",
        "Afterword"
    },
    {
        "Extra: “—”",
        "Interlude: The End of Escape",
        "Interlude: The Passion of the Nameless Soldier",
        "Chapter 7: Day 1, Afternoon",
        "Interlude: Watcher",
        "Chapter 8: Day 1, Afternoon",
        "Chapter 9: Day 1, Evening",
        "Interlude",
        "Bridge",
        "Afterword"
    },
    {
        "Interlude: The Membrane of the Commonplace",
        "Chapter 10: Day 2",
        "Interlude: The Boy Does Not Believe in God",
        "Chapter 11: Day 2, Morning",
        "Interlude: Backstage at a Third-Rate Comedy",
        "Chapter 12: Day 2, Daytime",
        "Interlude: The Parade of Treachery",
        "Chapter 13: Day 2, Night",
        "Bridge: One Day, Above the Sky",
        "Afterword"
    },
    {
        "Intro: “—”",
        "Bridge: Rondo of the Outsiders",
        "Chapter 14: Gold and Lions I",
        "Interlude: Mercenary, Assassin, Vampire I",
        "Chapter 15: Gold and Lions II",
        "Interlude: Mercenary, Assassin, Vampire II",
        "Chapter 16: Day 3 — Breaking Dawn and Wakeless Dreams I",
        "Interlude: Mercenary, Assassin, ________",
        "Bridge: One Day, Atop a Building",
        "Afterword"
    },
    {
        "Intro: “—”",
        "Bridge: The Canon of the Demigods, Act 2",
        "Chapter 17: Day 3",
        "Interlude: Mercenary, Assassin, Pale Rider",
        "Chapter 18: As Dream and Reality Are Both Illusion I",
        "Interlude: A Mercenary Is a Free Man I",
        "Chapter 19: As Dream and Reality Are Both Illusion II",
        "Interlude: A Beauty and the Sea; A Girl and a Mercenary",
        "Chapter 20: Fantasy Becomes Reality",
        "Interlude: A Mercenary Is a Free Man II",
        "Bridge: Clink Clank",
        "Afterword"
    },
    {
        "Intro / Bridge: Messara Escardos",
        "Chapter 21: Beings Shaped in Man's Image",
        "Interlude: Audition",
        "Chapter 22: The First and Last Breather Day",
        "Interlude: The Warrior's Respite and the Assassin's Dash",
        "Chapter 23: The Age of Gods and the Modern Age — Daybreak",
        "Bridge: Beginning of the End",
        "Afterword",
        "Servant Profile: Thia Escardos",
        "Servant Profile: Huwawa / Humbaba"
    },
    {
        "Intro / Bridge: Puddle",
        "Chapter 24: Be Silent, ***",
        "Interlude: Backroom Rhapsody",
        "Chapter 25: The Shadow Brings an End to a Journey Out of the Ravine",
        "Interlude: Do You Have Enough Actors in Stock?",
        "Chapter 26: The Age of Gods and the Modern Age — Maturation",
        "Not an Interlude: A Toast to the Azure Sky's Image Reflected on a Puddle",
        "Bridge: One Day, Amidst the Thunders"
    },
    {
        "Extra: From the Fertile Lands of the Thermae",
        "Prelude: One Roaming the Netherworld and One Returned from the Netherworld",
        "Chapter 27: The Little Red Riding Hood of the Semina Apartments, Unraveled",
        "Chapter 28: This World's Madness Knows No Bounds",
        "Chapter 29: Rhapsody of the Demigods I",
        "Chapter 30: The Little Red Riding Hood of the Semina Apartments, Sorted",
        "Chapter 31: Rhapsody of the Demigods II",
        "Chapter 32: Fake Journey, Unreal Gold",
        "Bridge: Snowfield Has Vanished"
    },
    {
        "Unfaked Respite",
        "Midnight Whispers: Ayaka Sajou",
        "Midnight Whispers: Tiné Chelc",
        "Midnight Whispers: Jester Karture",
        "Midnight Whispers: Orlando Reeve",
        "Midnight Whispers: Sigma",
        "Midnight Whispers: Halluri Vorzak",
        "Midnight Whispers: Flat Escardos",
        "Midnight Whispers: Silver Wolf Chimera",
        "Midnight Whispers: Bazdilot Cordelion",
        "Midnight Whispers: Hansa Cervantes",
        "Midnight Whispers: Richard I"
    }
}

-- Volumes 7–9 and the anime extras were translated by Comun in the maintained
-- Beast's Lair thread. The two profile pages are supplied as local scans from
-- the completed Volume 7 release because their original links are off-site.
local forumPosts = {
    [7] = {
        "3222241", "3227074", "3230280", "3233915", "3234546",
        "3241086", "3242087", "3182798", "profile-thia", "profile-huwawa"
    },
    [8] = {
        "3245076", "3260606", "3261271", "3277152",
        "3278562", "3302696", "3304278", "3304689"
    },
    [9] = {
        "3315454", "3315555", "3315836", "3323707", "3333411",
        "3353239", "3362518", "3376450", "3376494"
    },
    [10] = {
        "3423012", "3434977", "3444924", "3445112", "3445127", "3445258",
        "3445277", "3445339", "3445362", "3445415", "3445507", "3445579"
    }
}

local chapterArt = {
    ["3222241"] = { before = { "fsf-vol-7-front-1.jpg", "fsf-vol-7-front-2.jpg" } },
    ["3227074"] = { after = { "fsf-vol-7-illus-1.jpg", "fsf-vol-7-illus-2.jpg" } },
    ["3241086"] = { after = { "fsf-vol-7-illus-3.jpg", "fsf-vol-7-illus-4.jpg" } },
    ["3242087"] = { after = { "fsf-vol-7-illus-5.jpg" } },
    ["3245076"] = {
        before = { "fsf-vol-8-front-1.jpg", "fsf-vol-8-front-2.jpg" },
        after = { "fsf-vol-8-illus-1.jpg" }
    },
    ["3277152"] = { after = { "fsf-vol-8-illus-2.jpg", "fsf-vol-8-illus-3.jpg" } },
    ["3302696"] = {
        after = { "fsf-vol-8-illus-4.jpg", "fsf-vol-8-illus-5.jpg", "fsf-vol-8-illus-6.jpg" }
    },
    ["3304278"] = { after = { "fsf-vol-8-illus-7.jpg" } },
    ["3304689"] = { after = { "fsf-vol-8-illus-8.jpg", "fsf-vol-8-illus-9.jpg" } },
    ["3315454"] = { before = { "fsf-vol-9-front-1.jpg", "fsf-vol-9-front-2.jpg" } },
    ["3323707"] = { after = { "fsf-vol-9-illus-1.jpg", "fsf-vol-9-illus-2.jpg" } },
    ["3353239"] = { after = { "fsf-vol-9-illus-3.jpg" } },
    ["3376450"] = { after = { "fsf-vol-9-illus-4.jpg", "fsf-vol-9-illus-5.jpg" } }
}

local localPassages = {
    ["profile-thia"] = { "Servant Profile: Thia Escardos", "fsf-vol-7-profile-thia.jpg" },
    ["profile-huwawa"] = { "Servant Profile: Huwawa / Humbaba", "fsf-vol-7-profile-huwawa.jpg" }
}

local function shrinkURL(url)
    if not url then return "" end
    return url
        :gsub("^https?://tri%-hermes%.org", "")
        :gsub("^https?://forums%.nrvnqsr%.com", "")
end

local function expandURL(url)
    if not url then return baseURL end
    if url:match("^https?://") then return url end
    if url:sub(1, 1) ~= "/" then
        url = "/" .. url
    end
    return baseURL .. url
end

local function volumeLink(volumeNumber)
    return "/Novels/StrangeFake/Vol-" .. tostring(volumeNumber) .. ".html"
end


local function bookTitle(volumeNumber)
    if volumeNumber == 10 then
        return "Fate/strange Fake: Anime Extras"
    end

    local title = "Fate/strange Fake, Vol. " .. tostring(volumeNumber)
    return title
end


local function forumPostLink(postID)
    return forumThread .. "?p=" .. postID .. "&viewfull=1"
end


local function chapterList(volumeNumber)
    local chapters = {}
    local titles = volumes[volumeNumber]

    for segmentNumber, title in ipairs(titles) do
        local link

        if volumeNumber <= 6 then
            link = volumeLink(volumeNumber)
                .. "?segment=" .. tostring(segmentNumber)

            -- The material before the first heading contains each volume's
            -- cover/frontispiece images and belongs with its opening section.
            if segmentNumber == 1 then
                link = link .. "&front=1"
            end
        else
            local source = forumPosts[volumeNumber][segmentNumber]
            if source:match("^%d+$") then
                link = forumPostLink(source)
            else
                link = "/FateStrangeFake/local/" .. source
            end
        end

        chapters[#chapters + 1] = NovelChapter {
            order = segmentNumber,
            title = title,
            link = link
        }
    end

    return AsList(chapters)
end


local function volumeNumberFromURL(url)
    local volumeNumber = tonumber((url or ""):match("Vol%-(%d+)%.html"))
    if not volumeNumber or not volumes[volumeNumber] then
        error("Fate/strange Fake: invalid volume address")
    end
    return volumeNumber
end

local function parseChapterAddress(chapterURL)
    local volumeNumber = tonumber((chapterURL or ""):match("Vol%-(%d+)%.html"))
    local segmentNumber = tonumber((chapterURL or ""):match("[?&]segment=(%d+)"))
    local includeFront = (chapterURL or ""):match("[?&]front=1") ~= nil

    if not volumeNumber or not segmentNumber or not volumes[volumeNumber]
        or not volumes[volumeNumber][segmentNumber] then
        error("Fate/strange Fake: invalid chapter address")
    end

    return volumeNumber, segmentNumber, includeFront
end


local function fetchRenderedVolume(volumeNumber)
    local url = githubVolumeBase .. tostring(volumeNumber) .. ".md"
    local doc = GETDocument(url)
    local article = doc:selectFirst("article.markdown-body")

    if not article then
        error("Fate/strange Fake: GitHub did not return the rendered volume")
    end

    return article
end


local function normaliseHeading(title)
    return (title or "")
        :lower()
        :gsub("\194\160", " ")
        :gsub("[^%w]+", "")
end


local function headingKey(element)
    local heading = element:selectFirst("h2, h3")
    if not heading then return nil end
    return normaliseHeading(heading:text())
end


local function extractSegment(article, volumeNumber, segmentNumber, includeFront)
    local children = article:children()
    local targetKey = normaliseHeading(volumes[volumeNumber][segmentNumber])
    local nextTitle = volumes[volumeNumber][segmentNumber + 1]
    local nextKey = nextTitle and normaliseHeading(nextTitle) or nil
    local collecting = includeFront
    local foundTarget = false
    local parts = {}

    for index = 0, children:size() - 1 do
        local child = children:get(index)
        local key = headingKey(child)

        -- Match named headings rather than counting every h2/h3. A few source
        -- files contain empty headings (and one bold subtitle rendered as an
        -- h2 by GitHub), neither of which is a real Shosetsu chapter boundary.
        if foundTarget and nextKey and key == nextKey then
            break
        elseif key == targetKey then
            foundTarget = true
            collecting = true
        end

        if collecting then
            parts[#parts + 1] = child:outerHtml()
        end
    end

    if #parts == 0 or not foundTarget then
        error("Fate/strange Fake: could not find this section in the volume")
    end

    local doc = Document('<div id="shosetsu-passage">' .. table.concat(parts) .. "</div>")
    local passage = doc:selectFirst("#shosetsu-passage")

    -- GitHub adds permalink controls beside every heading. They are useful on
    -- the website but visual noise in a book reader.
    map(passage:select("a.anchor"), function(anchor)
        anchor:remove()
    end)

    -- Remove malformed empty headings present in a handful of the upstream
    -- Markdown files without affecting meaningful in-story subheadings.
    map(passage:select("div.markdown-heading"), function(block)
        if headingKey(block) == "" then
            block:remove()
        end
    end)

    return passage
end


local function imageHTML(fileNames)
    local parts = {}
    for _, fileName in ipairs(fileNames or {}) do
        parts[#parts + 1] = '<img src="' .. assetBase .. fileName .. '" />'
    end
    return table.concat(parts)
end


local function parseForumPassage(postID)
    local doc = GETDocument(forumPostLink(postID))
    local post = doc:selectFirst("#post_message_" .. postID)

    if not post then
        error("Fate/strange Fake: the forum post could not be opened. Open this novel in Shosetsu's WebView once and complete the Cloudflare check, then retry.")
    end

    local headings = post:select("div.smallfont i")
    local bodies = post:select("div.alt2 > div")
    local parts = {}
    local art = chapterArt[postID] or {}

    parts[#parts + 1] = imageHTML(art.before)

    for index = 0, bodies:size() - 1 do
        if index < headings:size() then
            parts[#parts + 1] = "<h2>" .. headings:get(index):outerHtml() .. "</h2>"
        end

        local bodyHTML = bodies:get(index):outerHtml()
            :gsub('style%s*=%s*"display%s*:%s*none;?"', "")
            :gsub("style%s*=%s*'display%s*:%s*none;?'", "")
        parts[#parts + 1] = bodyHTML
    end

    -- Some side stories are posted directly rather than inside a spoiler box.
    if bodies:size() == 0 then
        local content = post:selectFirst("blockquote.postcontent.restore") or post
        parts[#parts + 1] = content:outerHtml()
    end

    parts[#parts + 1] = imageHTML(art.after)

    local passageDoc = Document('<div id="shosetsu-passage">' .. table.concat(parts) .. "</div>")
    return passageDoc:selectFirst("#shosetsu-passage")
end


local function parseLocalPassage(key)
    local entry = localPassages[key]
    if not entry then
        error("Fate/strange Fake: invalid local extra")
    end

    local html = '<div id="shosetsu-passage"><h2>' .. entry[1] .. "</h2>"
        .. imageHTML({ entry[2] }) .. "</div>"
    return Document(html):selectFirst("#shosetsu-passage")
end


local function parsePassage(chapterURL)
    local postID = (chapterURL or ""):match("[?&]p=(%d+)")
    if postID then
        return pageOfElem(parseForumPassage(postID), true, readerCSS)
    end

    local localKey = (chapterURL or ""):match("/FateStrangeFake/local/([%w%-]+)")
    if localKey then
        return pageOfElem(parseLocalPassage(localKey), true, readerCSS)
    end

    local volumeNumber, segmentNumber, includeFront = parseChapterAddress(chapterURL)
    local article = fetchRenderedVolume(volumeNumber)
    local passage = extractSegment(article, volumeNumber, segmentNumber, includeFront)

    return pageOfElem(passage, true, readerCSS)
end


local function parseNovel(novelAddress, loadChapters)
    local volumeNumber = volumeNumberFromURL(novelAddress)
    local description

    if volumeNumber <= 6 then
        description = "Complete English fan translation of Volume "
            .. tostring(volumeNumber)
            .. " hosted by TRI-HERMES and translated by "
            .. translators[volumeNumber]
            .. ". Available cover/frontispiece and inline illustrations are retained in their original reading positions."
    elseif volumeNumber <= 9 then
        description = "Complete English fan translation of Volume "
            .. tostring(volumeNumber)
            .. " by " .. translators[volumeNumber]
            .. ", sourced from the maintained Beast's Lair translation index. The official cover, front matter, inline illustrations, and available profiles are retained from the completed fan release."
    else
        description = "English fan translations of the Fate/strange Fake anime extras: Unfaked Respite and all eleven Midnight Whispers stories, translated by Comun."
    end

    local info = NovelInfo {
        title = bookTitle(volumeNumber),
        alternativeTitles = volumeNumber == 10
            and { "Fate/strange Fake Anime Side Stories" }
            or { "Fate/Strange Fake, Volume " .. tostring(volumeNumber) },
        link = volumeLink(volumeNumber),
        imageURL = volumeCovers[volumeNumber],
        language = "English",
        status = NovelStatus.COMPLETED,
        authors = { "Ryohgo Narita" },
        artists = { "Shizuki Morii" },
        genres = { "Action", "Fantasy", "Supernatural" },
        description = description,
        chapterCount = #volumes[volumeNumber]
    }

    if loadChapters then
        info:setChapters(chapterList(volumeNumber))
    end

    return info
end


local function listing()
    local books = {}

    for volumeNumber = 1, #volumes do
        books[#books + 1] = Novel {
            title = bookTitle(volumeNumber),
            link = volumeLink(volumeNumber),
            imageURL = volumeCovers[volumeNumber]
        }
    end

    return books
end


return {
    id = id,
    name = "Fate/strange Fake (Fan Translations)",
    baseURL = baseURL,
    imageURL = volumeCovers[1],
    hasCloudFlare = true,
    hasSearch = false,
    chapterType = ChapterType.HTML,

    listings = {
        Listing("Novels", false, listing)
    },

    getPassage = parsePassage,
    parseNovel = parseNovel,
    shrinkURL = shrinkURL,
    expandURL = expandURL
}
