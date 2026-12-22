-- {"id":94621783,"ver":"1.6.0","libVer":"1.0.0","author":"OpenAI","repo":"","dep":[]}

local id = 94621783
local baseURL = "https://goldsilvertranslation.wordpress.com"
local apiBase = "https://public-api.wordpress.com/rest/v1.1/sites/goldsilvertranslation.wordpress.com/posts/"
local chapterListURL = "/douluo-dalu-4/"
local novelCoverURL = "https://raw.githubusercontent.com/AppleFox-read/shosetsu-goldsilver/main/res/dd4-cover.jpg"
local pageSize = 100

-- Gold Silver Translation picked up DD4 from chapter 269.
local firstGoldSilverChapter = 269

-- Metadata only. Keep the original DD4 novel key and all Gold Silver paths.
local earlyBase = "https://novelphoenix.net/douluo-dalu-4-ultimate-fighting/"
local publisherBase = "https://www.webnovel.com/book/soul-land-iv-(douluo-dalu)-ultimate-fighting_14107168305361805/"
local earlyIndex = [==[
chapter-1-what-is-that.html|what-is-that_38267313136394112|What is that?
chapter-2-cryogenic-awakening.html|cryogenic-awakening_38336158761022276|Cryogenic awakening
chapter-3-a-distressed-star.html|a-distressed-star_38429461842020458|A distressed star?
chapter-4-a-child-born-out-of-an-egg.html|a-child-born-out-of-an-egg_38429485716002212|A child born out of an egg
chapter-5-this-is-just-an-ordinary-child.html|this-is-just-an-ordinary-child_38429574316479486|This is just an ordinary child?
chapter-6-without-a-trace.html|without-a-trace_38429629345748346|Without a trace
chapter-7-lan-xuanyu.html|lan-xuanyu_38475266846159025|Lan Xuanyu
chapter-8-six-years-later.html|six-years-later_38499860097332695|Six years later
chapter-9-spirit-awakening.html|spirit-awakening_38686147341253503|Spirit Awakening
chapter-10-only-wanted-a-son.html|only-wanted-a-son_38686165057978794|Only wanted a son
chapter-11-spirit-power-test.html|spirit-power-test_38686283169584468|Spirit Power Test
chapter-12-mysterious-ring.html|mysterious-ring_38687123624230201|Mysterious Ring
chapter-13-the-sudden-appearance-of-two-spirit-rings.html|the-sudden-appearance-of-two-spirit-rings_38687829357812996|The sudden appearance of two Spirit Rings
chapter-14-lan-xiaos-confusion.html|lan-xiao's-confusion_38688293197500185|Lan Xiao's confusion
chapter-15-ye-lingtong.html|ye-lingtong_38778045397525593|Ye Lingtong
chapter-16-be-gentle.html|be-gentle_38778154650761049|Be gentle
chapter-17-learn.html|learn_39632104207737594|Learn
chapter-18-ye-lingtongs-defeat.html|ye-lingtong's-defeat_39632268775449565|Ye Lingtong's defeat
chapter-19-final-exam.html|final-exam_39632341521460187|Final exam
chapter-20-ineffective-spirit-skill.html|ineffective-spirit-skill_39632520299463603|Ineffective Spirit Skill
chapter-21-ye-fengs-visit.html|ye-feng%E2%80%99s-visit_39861147565872024|Ye Feng’s visit
chapter-22-blue-and-silver-wrap-turning-water-to-ice.html|blue-and-silver-wrap-turning-water-to-ice_39862315276883501|Blue and silver wrap, turning water to ice
chapter-23-explosive-increase-in-appetite.html|explosive-increase-in-appetite_40185217092221258|Explosive increase in appetite
chapter-24-spiritual-power-test.html|spiritual-power-test_40185436118766448|Spiritual power test
chapter-25-spacecraft.html|spacecraft_40185642814073574|Spacecraft
chapter-26-interstellar-flight.html|interstellar-flight_40185848435637671|Interstellar flight
chapter-27-tang-les-debut.html|tang-le%E2%80%99s-debut_40185959299468709|Tang Le’s debut
chapter-28-tang-le-and-xuanyu.html|tang-le-and-xuanyu_40186006544109557|Tang Le and Xuanyu
chapter-29-nana-and-xuanyu.html|nana-and-xuanyu_40186029914769238|Nana and Xuanyu
chapter-30-a-familiar-feeling.html|a-familiar-feeling_40186085212473511|A familiar feeling
chapter-31-battle-armor-garage-kit.html|battle-armor-garage-kit_40186132977212592|Battle Armor garage kit
chapter-32-meeting-nana-again.html|meeting-nana-again_40186179433320491|Meeting Nana again
chapter-33-i-can-be-his-teacher.html|i-can-be-his-teacher_40186206528532846|I can be his teacher
chapter-34-the-nine-dragons.html|the-nine-dragons_40186290548818867|The nine dragons
chapter-35-missing.html|missing_40186353916377756|Missing
chapter-36-a-game.html|a-game_40324693722459087|A game
chapter-37-home-tutor.html|home-tutor_40324764069322576|Home Tutor
chapter-38-teacher-nana.html|teacher-nana_40324791969837184|Teacher Nana
chapter-39-danger.html|danger_40324833325671372|Danger
chapter-40-two-types-of-energy.html|two-types-of-energy_40324874396296902|Two types of energy
chapter-41-from-a-ring-to-a-halberd.html|from-a-ring-to-a-halberd_40324909813003618|From a ring to a halberd
chapter-42-guide.html|guide_40325109260535853|Guide
chapter-43-close-combat-lan-xuanyu.html|close-combat-lan-xuanyu_40325146304629126|Close combat Lan Xuanyu
chapter-44-fighting-against-ye-lingtong-again.html|fighting-against-ye-lingtong-again_40889717088117737|Fighting against Ye Lingtong again
chapter-45-golden-patterned-blue-silver-grass.html|-|Golden-patterned Blue Silver Grass
chapter-46-growth.html|-|Growth
chapter-47-golden-dragon-shocks-the-heavens.html|-|Golden Dragon Shocks the Heavens
chapter-48-noble-les.html|-|Noble Le's “Remembrance”
chapter-49-trampolines-and-invasion.html|-|Trampolines and Invasion
chapter-50-fooled.html|-|Fooled
chapter-51-king-of-eternal-darkness.html|-|King of Eternal Darkness
chapter-52-mommy-im-a-little-scared.html|-|Mommy, I’m a little scared
chapter-53-the-city-of-sin-succeeded.html|-|The City of Sin succeeded
chapter-54-dont-be-afraid.html|-|Don’t be afraid
chapter-55-should-be-the-fireworks.html|-|Should be the fireworks
chapter-56-i-dont-want-to-leave-with-you.html|-|I don't want to leave with you?
chapter-57-nanas-requests.html|-|Nana’s requests
chapter-58-teacher-nana-is-gone.html|-|Teacher Nana is gone
chapter-59-elite-junior-class.html|-|Elite junior class
chapter-60-daddy-is-back.html|-|Daddy is back
chapter-61-two-colonels.html|-|Two colonels
chapter-62-teacher-she-touched-me.html|-|Teacher, she touched me
chapter-63-the-test-begins.html|-|The test begins
chapter-64-dong-qianqiu.html|-|Dong Qianqiu
chapter-65-simulation-pod.html|-|Simulation pod
chapter-66-the-first-battle.html|-|The first battle
chapter-67-outstanding.html|-|Outstanding
chapter-68-three-eyed-witch-ape.html|-|Three-eyed Witch Ape
chapter-69-lan-xuanyu-in-peril.html|-|Lan Xuanyu in peril
chapter-70-deep-coma.html|-|Deep coma
chapter-71-sudden-departure-of-master-le.html|-|Sudden departure of Master Le
chapter-72-tang-le-and-lan-xuanyu.html|-|Tang Le and Lan Xuanyu
chapter-73-new-song.html|-|New song “Protect time, protect you”
chapter-74-regain-consciousness.html|-|Regain consciousness
chapter-75-concert-tickets.html|-|Concert tickets
chapter-76-where-is-she-now.html|-|Where is she now
chapter-77-perform-with-me.html|-|Perform with me
chapter-78-sir-i-like-you.html|-|Sir, I like you
chapter-79-dormitory-333.html|-|Dormitory 333
chapter-80-enrollment.html|-|Enrollment
chapter-81-liu-feng.html|-|Liu Feng
chapter-82-flaming-bird.html|-|Flaming Bird
chapter-83-gate-of-summoning.html|-|Gate of Summoning
chapter-84-secondary-profession.html|-|Secondary profession
chapter-85-top-in-spiritual-power-qian-lei.html|-|Top in Spiritual Power, Qian Lei
chapter-86-soul-world.html|-|Soul World
chapter-87-soul-world-training-grounds.html|-|Soul World Training grounds
chapter-88-unreliable-teammates.html|-|Unreliable teammates
chapter-89-silver-patterned-blue-silver-grass-assist-summoning.html|-|Silver-patterned Blue Silver Grass’ assist summoning
chapter-90-the-summoned-beauty.html|-|The summoned beauty
chapter-91-golden-dragon-soar.html|-|Golden Dragon Soar
chapter-92-nanas-guess.html|-|Nana's guess
chapter-93-nanas-voice.html|-|Nana’s voice
chapter-94-testing-the-gate-of-summoning.html|-|Testing the Gate of summoning
chapter-95-enhancement.html|-|Enhancement
chapter-96-the-demons-lesson.html|-|The demon’s lesson
chapter-97-early-class-dismissal.html|-|Early class dismissal
chapter-98-combat-power-test.html|-|Combat power test
chapter-99-rainbow.html|-|Rainbow
chapter-100-the-possibility-of-the-self-spirit-fusion-technique.html|-|The possibility of the Self Spirit Fusion technique
chapter-101-first-test.html|-|First test
chapter-102-the-team-with-the-most-plus-signs.html|-|The team with the most plus signs
chapter-103-the-maze.html|-|The Maze
chapter-104-skiving.html|-|Skiving
chapter-105-vice-president.html|-|Vice President
chapter-106-golden-lion-roar.html|-|Golden Lion Roar
chapter-107-dragon-roar.html|-|Dragon Roar
chapter-108-a-sense-of-familiarity.html|-|A sense of familiarity
chapter-109-accept-a-disciple.html|-|Accept a disciple
chapter-110-space-warship.html|-|Space Warship
chapter-111-finished-all-the-food.html|-|Finished all the food...
chapter-112-ji-hongbins-worries.html|-|Ji Hongbin's worries
chapter-113-improvement.html|-|Improvement
chapter-114-the-second-test.html|-|The second test
chapter-115-middle-phase-of-the-spirit-connection-realm.html|-|Middle phase of the Spirit Connection realm
chapter-116-arena.html|-|Arena
chapter-117-crocodile-dragon.html|-|Crocodile Dragon
chapter-118-battling-once-again.html|-|Battling Once Again
chapter-119-terrifying-emerald-demon-bird.html|-|Terrifying Emerald Demon Bird
chapter-120-successive-victories.html|-|Successive Victories
chapter-121-admitting-defeat.html|-|Admitting Defeat
chapter-122-try-putting-some-pressure.html|-|Try Putting Some Pressure
chapter-123-self-martial-soul-fusion-technique.html|-|Self Martial Soul Fusion technique?
chapter-124-the-problem-of-soul-power.html|-|The Problem of Soul Power
chapter-125-ji-hongbins-worry.html|-|Ji Hongbin’s worry
chapter-126-young-noble-le-wishes-to-head-to-heaven-dou-planet.html|-|Young Noble Le wishes to head to Heaven Dou Planet
chapter-127-on-the-same-boat.html|-|On The Same Boat
chapter-128-space-pirates.html|-|Space pirates?
chapter-129-newborn-calves-are-not-afraid-of-tigers.html|-|Newborn calves are not afraid of tigers
chapter-130-the-beginning-of-the-space-battle.html|-|The beginning of the space battle
chapter-131-space-hunting-net.html|-|Space hunting net
chapter-132-destroyed-a-spaceship-with-bare-hands.html|-|Destroyed a spaceship with bare hands
chapter-133-lan-xuanyus-turmoil.html|-|Lan Xuanyu's Turmoil
chapter-134-crossed-paths.html|-|Crossed paths
chapter-135-lips-brushed-against-each-other.html|-|Lips brushed against each other
chapter-136-how-sweet.html|-|How sweet!
chapter-137-chasing-to-kill.html|-|Chasing to kill
chapter-138-i-wont-hit-your-face.html|-|I won't hit your face
chapter-139-dong-qianqiu-enrolling-into-shrek-academy.html|-|Dong Qianqiu enrolling into Shrek Academy
chapter-140-nanas-suggestion.html|-|Nana's suggestion
chapter-141-breakthrough.html|-|Breakthrough
chapter-142-second-soul-ring-evolve.html|-|Second Soul Ring! Evolve!
chapter-143-fire-element.html|-|Fire element?
chapter-144-the-dao-of-water-and-fire.html|-|The Dao of Water and Fire
chapter-145-returning-back-to-heaven-luo.html|-|Returning back to Heaven Luo
chapter-146-nanas-gift.html|-|Nana’s gift
chapter-147-ji-hongbins-excitement.html|-|Ji Hongbin’s excitement
chapter-148-the-teachers-dispute.html|-|The teachers’ dispute
chapter-149-change-of-attitude.html|-|Change of attitude
chapter-150-preliminary-test.html|-|Preliminary test
chapter-151-chen-yileis-curiosity.html|-|Chen Yilei's curiosity
chapter-152-encouragement-before-the-qualifier.html|-|Encouragement before the qualifier
chapter-153-ling-yiyis-words.html|-|Ling Yiyi’s words
chapter-154-start-of-the-qualifiers.html|-|Start of the qualifiers
chapter-155-ground-fire-scarlet-dragon.html|-|Ground Fire Scarlet Dragon
chapter-156-immensely-pressurizing-qualifier.html|-|Immensely pressurizing qualifier
chapter-157-pincered.html|-|Pincered
chapter-158-white-dragon-return.html|-|White Dragon Return
chapter-159-second-phase-of-qualifiers.html|-|Second phase of qualifiers
chapter-160-opportunity.html|-|Opportunity!
chapter-161-counter-killing.html|-|Counter killing!
chapter-162-summon-in-advance.html|-|Summon in advance?
chapter-163-this-is-a-test-as-well.html|-|This is a test as well!
chapter-164-qian-leis-choice.html|-|Qian Lei's choice
chapter-165-lu-qianxuns-act-of-goodwill.html|-|Lu Qianxun's act of goodwill
chapter-166-unity-of-heaven-and-man-deep-meditation.html|-|Unity of Heaven and Man, deep meditation
chapter-167-champion.html|-|Champion!
chapter-168-breakthrough-to-the-spirit-sea-realm.html|-|Breakthrough to the Spirit Sea realm?
chapter-169-yin-tianfans-story.html|-|Yin Tianfan’s story
chapter-170-just-a-routine.html|-|Just a routine
chapter-171-drawing-the-reward-from-the-lucky-wheel.html|-|Drawing the reward from the lucky wheel
chapter-172-prize.html|-|Prize
chapter-173-soul-bone-fusion.html|-|Soul Bone Fusion
chapter-174-start-of-the-next-round.html|-|Start of the next round
chapter-175-go-deeper.html|-|Go deeper
chapter-176-be-harder-on-yourself.html|-|Be harder on yourself
chapter-177-1000-year-purple-zoysia.html|-|1,000-year Purple Zoysia
chapter-178-collaborate.html|-|Collaborate
chapter-179-initial-alliance.html|-|Initial alliance
chapter-180-golden-silk-apes-enemies.html|-|Golden Silk Ape’s enemies
chapter-181-gold-eyed-leopard-skull-soul-bone.html|-|Gold-eyed Leopard Skull Soul Bone
chapter-182-what-if-i-feel-like-crying.html|-|What if I feel like crying?
chapter-183-ling-tian-academys-group-of-three.html|-|Ling Tian Academy’s group of three
chapter-184-fight.html|-|Fight
chapter-185-holy-god-possession.html|-|Holy God Possession
chapter-186-betrayed.html|-|Betrayed
chapter-187-lan-xuanyus-choice.html|-|Lan Xuanyu’s choice!
chapter-188-plan.html|-|Plan
chapter-189-bing-tianliang.html|-|Bing Tianliang
chapter-190-four-rings.html|-|Four rings
chapter-191-button-bomb.html|-|Button Bomb
chapter-192-absolute-strength.html|-|Absolute strength
chapter-193-that-great-blue-halberd.html|-|That great blue halberd
chapter-194-three-conditions.html|-|Three conditions
chapter-195-lightning-god-puppet.html|-|Lightning God Puppet
chapter-196-mo-sword.html|-|Mo Sword
chapter-197-direct-confrontation.html|-|Direct confrontation
chapter-198-curtain-call.html|-|Curtain call
chapter-199-unreasonable.html|-|Unreasonable
chapter-200-first-place.html|-|First place
chapter-201-survive-for-24-hours.html|-|Survive for 24 hours?
chapter-202-rescue.html|-|Rescue
chapter-203-deep-blue-gaze.html|-|Deep Blue Gaze
chapter-204-good-and-evil-centaur.html|-|Good and Evil Centaur
chapter-205-to-meet-at-shrek-academy.html|-|To meet at Shrek Academy
chapter-206-teacher-jis-strength.html|-|Teacher Ji’s strength
chapter-207-growth-from-pressure.html|-|Growth from pressure
chapter-208-spirit-ascension-platform.html|-|Spirit Ascension Platform
chapter-209-cooperate.html|-|Cooperate
chapter-210-stupid-big-knife.html|-|Stupid Big Knife
chapter-211-obey-his-commands.html|-|Obey his commands
chapter-212-powerful-amplification.html|-|Powerful amplification
chapter-213-a-complete-team.html|-|A complete team
chapter-214-constantly-thinking-of-you-as-long-as-there-are-good-things.html|-|Constantly thinking of you as long as there are good things
chapter-215-somethings-wrong.html|-|Something's wrong
chapter-216-10000-year.html|-|10,000-year?
chapter-217-a-bitter-struggle.html|-|A bitter struggle
chapter-218-killing-the-10000-year-tree-demon.html|-|Killing the 10,000-year Tree Demon
chapter-219-enough.html|-|Enough
chapter-220-little-gold-monkey.html|-|Little gold monkey
chapter-221-spirit-soul.html|-|Spirit Soul
chapter-222.html|-|Mother Planet, here I come
chapter-223-child-of-a-great-beast.html|-|Child of a great beast
chapter-224-strange-changes-of-the-large-tree.html|-|Strange Changes of the large tree
chapter-225-work-hard-together.html|-|Work hard together
chapter-226-shrek-city.html|-|Shrek City
chapter-227-passing-tang-sect.html|-|Passing Tang Sect
chapter-228-cultivate-young-man.html|-|Cultivate, young man
chapter-229-reappearance-of-the-rainbow-evolution-of-bloodline.html|-|Reappearance of the rainbow, evolution of bloodline
chapter-230-scales.html|-|Scales
chapter-231-good-mutation.html|-|Good mutation
chapter-232-rank-23.html|-|Rank 23
chapter-233-what-on-earth.html|-|What on earth
chapter-234-eternal-trees-evolution.html|-|Eternal Tree's evolution
chapter-235-unusual-blood.html|-|Unusual blood
chapter-236-completion-of-the-physical-examination.html|-|Completion of the physical examination
chapter-237-lan-mengqin.html|-|Lan Mengqin
chapter-238-team-of-two.html|-|Team of two
chapter-239-half-of-you-will-be-eliminated-today.html|-|Half of you will be eliminated today
chapter-240-encountering-powerful-enemies.html|-|Encountering powerful enemies
chapter-241-goodbye-youre-not-working-properly.html|-|Goodbye, you’re not working properly
chapter-242-i-didnt-do-anything.html|-|I didn’t do anything
chapter-243-the-strong-lan-mengqin.html|-|The strong Lan Mengqin
chapter-244-a-candidate-with-five-rings.html|-|A candidate with five rings
chapter-245-spirit-attention.html|-|Spirit Attention
chapter-246-focus-your-attention-lan-xuanyu.html|-|Focus your attention, Lan Xuanyu
chapter-247-shreks-emblem.html|-|Shrek's Emblem
chapter-248-test.html|-|Test
chapter-249-creating-the-martial-soul-fusion-technique.html|-|Creating the Martial Soul Fusion technique
chapter-250-choosing-a-module.html|-|Choosing a module
chapter-251-space-center.html|-|Space Center
chapter-252-lan-xuanyus-test.html|-|Lan Xuanyu's test
chapter-253-irresponsible-wingman.html|-|Irresponsible wingman
chapter-254-strong-kill.html|-|Strong kill
chapter-255-i-am-the-wingman.html|-|I am the "wingman"
chapter-256-blood-soaked-liu-feng.html|-|Blood-soaked Liu Feng
chapter-257-petal.html|-|Petal
chapter-258-i-like-this-kid.html|-|I like this kid
chapter-259-the-comprehensive-exam-is-testing-what.html|-|The comprehensive exam is testing what?
chapter-260-greenish-gold-color.html|-|Greenish-gold color
chapter-261-dont-let-me-see-you-again.html|-|Don't let me see you again
chapter-262-move-out.html|-|Move out
chapter-263-takeoff.html|-|Takeoff
chapter-264-battlefield.html|-|Battlefield
chapter-265-the-test-begins.html|-|The test begins
chapter-266-moving-in-the-opposite-direction.html|-|Moving in the opposite direction
chapter-267-follow.html|-|Follow
chapter-268-the-valiant-yuenen-huihui.html|-|The valiant Yuenen Huihui
]==]
local earlyByLink, earlyRows = {}, {}
for filename, official, title in earlyIndex:gmatch("([^|\r\n]+)|([^|\r\n]+)|([^\r\n]+)") do
    local n = tonumber(filename:match("^chapter%-(%d+)"))
    local alternate = earlyBase .. filename
    local link = official == "-" and alternate or publisherBase .. official
    local row = { number=n, link=link, alternate=alternate, title=tostring(n) .. " – " .. title }
    earlyRows[n] = row
    earlyByLink[link] = row
end

local function shrinkURL(url)
    if not url then return "" end
    return url:gsub("^https?://goldsilvertranslation%.wordpress%.com", "")
end

local function expandURL(url)
    if not url then return baseURL end
    if url:match("^https?://") then return url end
    if url:sub(1, 1) ~= "/" then
        url = "/" .. url
    end
    return baseURL .. url
end

-- Small self-contained JSON decoder so this extension does not depend on a
-- second custom repository/library. It supports the JSON types used by the
-- public WordPress.com API: objects, arrays, strings, numbers, booleans/null.
local function decodeJSON(text)
    local pos = 1
    local len = #text

    local function skipWhitespace()
        while pos <= len do
            local c = text:sub(pos, pos)
            if c == " " or c == "\t" or c == "\r" or c == "\n" then
                pos = pos + 1
            else
                break
            end
        end
    end

    local function utf8char(code)
        if code <= 0x7F then
            return string.char(code)
        elseif code <= 0x7FF then
            return string.char(
                0xC0 + math.floor(code / 0x40),
                0x80 + (code % 0x40)
            )
        elseif code <= 0xFFFF then
            return string.char(
                0xE0 + math.floor(code / 0x1000),
                0x80 + (math.floor(code / 0x40) % 0x40),
                0x80 + (code % 0x40)
            )
        else
            return string.char(
                0xF0 + math.floor(code / 0x40000),
                0x80 + (math.floor(code / 0x1000) % 0x40),
                0x80 + (math.floor(code / 0x40) % 0x40),
                0x80 + (code % 0x40)
            )
        end
    end

    local parseValue

    local function parseString()
        pos = pos + 1 -- opening quote
        local out = {}

        while pos <= len do
            local c = text:sub(pos, pos)
            if c == '"' then
                pos = pos + 1
                return table.concat(out)
            elseif c == "\\" then
                pos = pos + 1
                local esc = text:sub(pos, pos)
                if esc == '"' or esc == "\\" or esc == "/" then
                    out[#out + 1] = esc
                    pos = pos + 1
                elseif esc == "b" then
                    out[#out + 1] = "\b"
                    pos = pos + 1
                elseif esc == "f" then
                    out[#out + 1] = "\f"
                    pos = pos + 1
                elseif esc == "n" then
                    out[#out + 1] = "\n"
                    pos = pos + 1
                elseif esc == "r" then
                    out[#out + 1] = "\r"
                    pos = pos + 1
                elseif esc == "t" then
                    out[#out + 1] = "\t"
                    pos = pos + 1
                elseif esc == "u" then
                    local hex = text:sub(pos + 1, pos + 4)
                    local code = tonumber(hex, 16)
                    if not code then error("Invalid JSON unicode escape") end
                    pos = pos + 5

                    -- Handle UTF-16 surrogate pairs if present.
                    if code >= 0xD800 and code <= 0xDBFF and text:sub(pos, pos + 1) == "\\u" then
                        local lowHex = text:sub(pos + 2, pos + 5)
                        local low = tonumber(lowHex, 16)
                        if low and low >= 0xDC00 and low <= 0xDFFF then
                            code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
                            pos = pos + 6
                        end
                    end
                    out[#out + 1] = utf8char(code)
                else
                    error("Invalid JSON escape: " .. esc)
                end
            else
                out[#out + 1] = c
                pos = pos + 1
            end
        end

        error("Unterminated JSON string")
    end

    local function parseNumber()
        local startPos = pos
        while pos <= len and text:sub(pos, pos):match("[%d%+%-%.eE]") do
            pos = pos + 1
        end
        local value = tonumber(text:sub(startPos, pos - 1))
        if value == nil then error("Invalid JSON number") end
        return value
    end

    local function parseArray()
        pos = pos + 1 -- [
        local result = {}
        skipWhitespace()

        if text:sub(pos, pos) == "]" then
            pos = pos + 1
            return result
        end

        while true do
            result[#result + 1] = parseValue()
            skipWhitespace()
            local c = text:sub(pos, pos)
            if c == "]" then
                pos = pos + 1
                return result
            elseif c ~= "," then
                error("Expected ',' or ']' in JSON array")
            end
            pos = pos + 1
            skipWhitespace()
        end
    end

    local function parseObject()
        pos = pos + 1 -- {
        local result = {}
        skipWhitespace()

        if text:sub(pos, pos) == "}" then
            pos = pos + 1
            return result
        end

        while true do
            if text:sub(pos, pos) ~= '"' then
                error("Expected JSON object key")
            end
            local key = parseString()
            skipWhitespace()
            if text:sub(pos, pos) ~= ":" then
                error("Expected ':' after JSON object key")
            end
            pos = pos + 1
            skipWhitespace()
            result[key] = parseValue()
            skipWhitespace()
            local c = text:sub(pos, pos)
            if c == "}" then
                pos = pos + 1
                return result
            elseif c ~= "," then
                error("Expected ',' or '}' in JSON object")
            end
            pos = pos + 1
            skipWhitespace()
        end
    end

    parseValue = function()
        skipWhitespace()
        local c = text:sub(pos, pos)
        if c == '"' then
            return parseString()
        elseif c == "{" then
            return parseObject()
        elseif c == "[" then
            return parseArray()
        elseif c == "-" or c:match("%d") then
            return parseNumber()
        elseif text:sub(pos, pos + 3) == "true" then
            pos = pos + 4
            return true
        elseif text:sub(pos, pos + 4) == "false" then
            pos = pos + 5
            return false
        elseif text:sub(pos, pos + 3) == "null" then
            pos = pos + 4
            return nil
        end
        error("Unexpected JSON token at position " .. tostring(pos))
    end

    local value = parseValue()
    skipWhitespace()
    return value
end

local function fetch(url, label)
    -- Identify the reader explicitly. Browser requests may receive a JS challenge.
    local ok, request = pcall(function()
        local h = HeadersBuilder()
        h:add("User-Agent", "Shosetsu/GoldSilver-1.6.0")
        return GET(url, h:build())
    end)
    local response = Request(ok and request or GET(url))
    local status = response:code()
    local body = response:body()
    -- Reading the body also releases the connection on error responses.
    local raw = body and body:string()
    if status < 200 or status >= 300 then
        error(label .. " HTTP " .. tostring(status), 0)
    end
    if not raw or raw == "" then error(label .. " empty", 0) end
    return raw
end

local function either(primary, backup)
    local ok, result = pcall(primary)
    if ok then return result end
    local worked, fallback = pcall(backup)
    if worked then return fallback end
    error("Gold Silver Translation: " .. tostring(result) .. " / " .. tostring(fallback), 0)
end

local function htmlToText(value)
    if not value or value == "" then return "" end
    local doc = Document("<span>" .. value .. "</span>")
    local node = doc:selectFirst("span")
    if node then return node:text() end
    return value
end

local function apiURL(page)
    return apiBase
        .. "?number=" .. tostring(pageSize)
        .. "&page=" .. tostring(page)
        .. "&order=DESC"
        .. "&order_by=date"
        .. "&category=douluo-dalu-4"
        .. "&fields=ID,title,URL,date,slug,categories"
end

local function isDD4Post(post)
    -- Keep a local category check as well as the API filter. This prevents
    -- unrelated numbered posts from ever entering DD4 if WordPress ignores
    -- or changes its category query behaviour.
    for _, category in pairs(post.categories or {}) do
        if type(category) == "table" and category.slug == "douluo-dalu-4" then
            return true
        end
    end
    return false
end

local function chapterNumberFor(post, title)
    -- Most posts begin with the number, but Goldsilver's chapters 573, 874,
    -- and 908 use inconsistent titles. Their slugs still contain the number.
    return tonumber(title:match("^%s*(%d+)"))
        or tonumber(title:match("^%s*[Cc]hapter%s+(%d+)"))
        or tonumber((post.slug or ""):match("^(%d+)%-"))
end

local function normaliseChapterTitle(title, chapterNumber)
    title = title:gsub("^%s*[Cc]hapter%s+", "")
    if tonumber(title:match("^%s*(%d+)")) ~= chapterNumber then
        return tostring(chapterNumber) .. " – " .. title
    end
    return title
end

-- Verified DD4 paths and titles through 1213. Only metadata is included.
-- Preserve the original paths because Shosetsu uses them for saved chapters.
local history = [==[
/2020/12/31/support-from-the-blue-sun/ 269 – Support from the blue sun ?
/2020/12/31/triangular-formation/ 270 – Triangular formation
/2020/12/31/intervention/ 271 – Intervention
/2021/01/01/272-spoiler-title-at-the-end-of-the-chapter/ 272 – Spoiler (title at the end of the chapter)
/2021/01/02/273-reinforcement/ 273 – Reinforcement
/2021/01/03/274-yuan-en-huihui-the-new-member/ 274 – Yuanen Huihui the new member
/2021/01/04/275-im-in-sourced/ 275 – I’m “in-sourced”
/2021/01/05/276-delving-further/ 276 – Delving further
/2021/01/06/277-an-astonishing-sight/ 277 – An astonishing sight
/2021/01/07/278-six-boss/ 278 – Six boss ?
/2021/01/08/279-the-emerald-demon-birds-might/ 279 – The Emerald Demon Bird’s might
/2021/01/09/280-an-even-more-terrifying-enemy/ 280 – An even more terrifying enemy
/2021/01/10/281-two-headed-ape-king/ 281 – Two-headed Ape King
/2021/01/11/282-successive-eruptions/ 282 – Successive Eruptions
/2021/01/12/283-a-powerful-foe/ 283 – A powerful foe
/2021/01/13/284-ice-phoenix-dance/ 284 – Ice Phoenix Dance
/2021/01/14/285-spoiler/ 285 – Spoiler
/2021/01/15/286-new-martial-soul-fusion-technique/ 286 – New Martial Soul Fusion technique
/2021/01/16/287-yuan-en-huihuis-secret/ 287 – Yuanen Huihui’s secret
/2021/01/17/288-end-of-the-assessment/ 288 – End of the assessment
/2021/01/18/289-klaklakla/ 289 – Klaklakla
/2021/01/19/290-exchanging-shrek-badges/ 290 – Exchanging Shrek Emblems
/2021/01/20/291-return/ 291 – Return
/2021/01/20/292-proud-of-you/ 292 – Proud of You
/2021/01/20/293-enrollment/ 293 – Enrollment
/2021/01/20/294-ying-luohong/ 294 – Ying Luohong
/2021/01/20/295-checking-in/ 295 – Checking in
/2021/01/20/296-tang-zhenhua/ 296 – Tang Zhenhua
/2021/01/20/297-detailed-realization/ 297 – More detailed understanding
/2021/01/20/298-having-the-benefit-of-a-teacher/ 298 – The Benefits of Having a Teacher
/2021/01/20/299-liu-feng-acknowledges-a-teacher/ 299 – Liu Feng Acknowledges a Teacher
/2021/01/20/300-to-each-their-opportunity/ 300 – To each, their opportunity
/2021/01/21/301-crisis/ 301 – Crisis
/2021/01/22/302-self-created-cultivation-method/ 302 – Self-created cultivation method
/2021/01/23/303-this-is-shrek/ 303 – This is Shrek
/2021/01/24/304-eternal-sky-city/ 304 – Eternal Sky City
/2021/01/25/305-class-leader/ 305 – Class leader
/2021/01/26/306-from-the-acting-department/ 306 – From the acting department ?
/2021/01/27/307-issuing-an-item/ 307 – Issuing an item
/2021/01/28/308-exchanging/ 308 – Exchanging
/2021/01/29/309-cultivating-in-the-sea-god-lake/ 309 – Cultivating in the Sea God Lake
/2021/01/30/310-willingly-throwing-himself-into-the-net/ 310 – Willingly Throwing Himself into the Net ?
/2021/01/31/311-wang-tianyu/ 311 – Wang Tianyu
/2021/02/01/312-a-ghost/ 312 – A ghost !
/2021/02/02/313-fatty-asking-once-again-for-a-leave/ 313 – Fatty Asking Once Again For a Leave
/2021/02/03/314-students-benefits/ 314 – Students Benefits
/2021/02/04/315-exchange-item-accepted/ 315 – Exchange item accepted
/2021/02/05/316-odd-and-fantastic-squadron/ 316 – Odd and Fantastic Squadron
/2021/02/06/317-counting-while-competing/ 317 – Counting while competing
/2021/02/07/318-seven-star-sword/ 318 – Seven-Star Sword
/2021/02/08/319-self-created-skill-ice-and-fire-yin-yang-pearl/ 319 – Self-created skill : Ice and Fire Yin Yang Pearl
/2021/02/09/320-assets-growing-explosively/ 320 – Assets growing explosively
/2021/02/10/321-tang-yuge/ 321 – Tang Yuge
/2021/02/11/322-raising-the-stakes/ 322 – Raising the Stakes
/2021/02/12/323-black-tortoise-shield/ 323 – Black Tortoise Shield
/2021/02/13/324-angel-of-judgement/ 324 – Angel of Judgement
/2021/02/14/324-angel-of-judgement-2/ 325 – Impenetrable Defense
/2021/02/15/326-victory-within-grasp/ 326 – Victory Within Grasp ?
/2021/02/16/327-a-formidable-tang-yuge/ 327 – A Formidable Tang Yuge
/2021/02/17/328-great-five-elements-divine-light/ 328 – Great Five Elements Divine Light
/2021/02/18/329-huihuis-transformation/ 329 – Huihui’s Transformation
/2021/02/19/330-please-be-safe/ 330 – Please be safe!
/2021/02/20/331-the-video-is-sellable/ 331 – The Video Is Sellable ?
/2021/02/21/332-old-shus-gift/ 332 – Old Shu’s Gift
/2021/02/22/333-ruyis-marvelous-effect/ 333 – Ruyi’s Marvelous Effect
/2021/02/23/334-qian-leis-great-leap-in-spiritual-power/ 334 – Qian Lei’s Great Leap In Spiritual Power
/2021/02/24/335-rank-28/ 335 – Rank 28
/2021/02/25/336-going-out/ 336 – Going Out
/2021/02/26/337-the-auction-house/ 337 – The Auction House
/2021/02/27/338-shreks-exclusive-area/ 338 – Shrek’s Exclusive Area
/2021/02/28/339-multicolored-tear/ 339 – Multicolored Tear
/2021/03/01/340-the-shivering-dong-qianqiu/ 340 – The Shivering Dong Qianqiu
/2021/03/02/341-spoilers/ 341 – Spoilers
/2021/03/03/342-liu-fengs-perseverance/ 342 – Liu Feng’s Perseverance
/2021/03/04/343-i-want-to-become-stronger/ 343 – I WANT TO BECOME STRONGER !
/2021/03/05/344-white-dragon/ 344 – White Dragon
/2021/03/06/345-the-creature-from-the-antique-gold-coin/ 345 – The Creature From The Antique Gold Coin
/2021/03/07/346-dong-qianqiu-breaks-through/ 346 – Dong Qianqiu Breaks Through
/2021/03/08/347-nine-colored-dragon-scale/ 347 – Nine-Colored Dragon Scale
/2021/03/09/348-heavenly-sacred-splitting-abyss-halberd/ 348 – Heavenly Sacred Splitting Abyss Halberd
/2021/03/10/349-dragon-god-transformation/ 349 – Dragon God Transformation
/2021/03/11/350-five-million/ 350 – Five Million
/2021/03/12/351-priceless-treasure/ 351 – Priceless Treasure
/2021/03/13/352-the-ivy-of-lifes-roots/ 352 – The Ivy of Life’s Roots
/2021/03/14/353-resurrection-or-not-resurrection/ 353 – To Resurrect, Or Not To Resurrect ?
/2021/03/15/354-spoilers/ 354 – Spoilers
/2021/03/16/355-white-dragon-king/ 355 – White Dragon King
/2021/03/17/356-fail/ 356 – Experimentation
/2021/03/18/357-devilish-afternoon/ 357 – Devilish Afternoon
/2021/03/19/358-old-shus-core-essence/ 358 – Old Shu’s Core Essence
/2021/03/20/359-fusion/ 359 – Fusion
/2021/03/21/360-qian-leis-third-soul-skill/ 360 – Qian Lei’s Third Soul Skill
/2021/03/22/361-dong-qianqius-inquiry/ 361 – Dong Qianqiu’s Inquiry
/2021/03/23/362-golden-fatty/ 362 – Fatty Jin
/2021/03/24/363-trying-out-forging/ 363 – Trying Out Forging ?
/2021/03/25/364-mr-le-and-nanas-current-state/ 364 – Mr. Le And Nana’s Current State
/2021/03/27/365-fatty-jin-with-blood-filled-eyes/ 365 – Fatty Jin With Blood-Filled Eyes
/2021/03/27/366-qianqius-change-of-heart/ 366 – Qianqiu’s Change of Heart
/2021/03/28/367-wait-for-me-to-catch-up-to-you/ 367 – Wait For Me To Catch Up To You!
/2021/03/29/368-first-time-forging/ 368 – First Time Forging
/2021/03/30/369-put-in-some-efforts-and-drink/ 369 – Put In Some Efforts And Drink !
/2021/03/31/370-fatty-jin-returning-the-favor/ 370 – Fatty Jin Returning The Favor
/2021/04/01/371-a-sneaky-trespasser/ 371 – A Sneaky Trespasser ?
/2021/04/02/372-mr-le-on-the-mother-planet/ 372 – Mr. Le on the Mother Planet
/2021/04/03/373-he-is-back/ 373 – He Is Back ?
/2021/04/04/374-god-rank-singer/ 374 – God Rank Singer ?
/2021/04/05/375-transforming-ordinary-iron-into-a-divine-tool/ 375 – Transforming Ordinary Iron Into A Divine Tool
/2021/04/06/376-uncle-le-teach-me/ 376 – Uncle Le, Teach Me
/2021/04/07/377-fulfilling-days/ 377 – Fulfilling Days
/2021/04/08/378-im-not-tasty-right/ 378 – I’m Not Tasty, Right ?
/2021/04/09/379-face-change/ 379 – Face Change
/2021/04/10/380-three-ring-xuanyu/ 380 – Three-Ring Xuanyu
/2021/04/11/381-the-marvelous-feeling-of-being-a-soul-elder/ 381 – The Marvelous Feeling of Being A Soul Elder
/2021/04/12/382-without-emblems-even-taking-a-single-step-is-hard/ 382 – Without Emblems, Even Taking A Single Step Is Hard
/2021/04/13/383-penniless/ 383 – Penniless
/2021/04/14/384-once-again-fighting-the-third-years/ 384 – Once Again Fighting The Third Years ?
/2021/04/15/385-the-sixth-third-year/ 385 – The Sixth Third Year
/2021/04/16/386-the-pressure-is-a-bit-huge/ 386 – The Pressure Is A Bit Huge
/2021/04/17/387-go-on-strike/ 387 – Go On Strike?
/2021/04/18/388-golden-king-skeleton/ 388 – Golden King Skeleton
/2021/04/19/389-odds/ 389 – Odds
/2021/04/20/390-a-secret-you-dont-know/ 390 – A Secret You Don’t Know
/2021/04/21/391-the-match-begins/ 391 – The Match Begins
/2021/04/22/392-five-elements-resonance/ 392 – Five Elements Resonance
/2021/04/23/393-mr-les-analysis/ 393 – Mr. Le’s Analysis
/2021/04/24/394-control-type-sima-xian/ 394 – Control Type Sima Xian
/2021/04/25/395-white-dragon-king/ 395 – White Dragon King
/2021/04/25/396-lan-xuanyu-youre-dead-meat/ 396 – Lan Xuanyu, You’re Dead Meat
/2021/04/25/397-heavenly-sacred-splitting-abyss-halberd-turning-the-tables/ 397 – Heavenly Sacred Splitting Abyss Halberd Turning The Tables
/2021/04/26/398-we-won/ 398 – We Won !
/2021/04/27/399-divine-weapon/ 399 – Divine Weapon ?
/2021/04/28/400-heavenly-delicacies/ 400 – Heavenly Delicacies
/2021/04/29/401-dragon-eater-beast/ 401 – Dragon Eater Beast ?
/2021/04/30/402-a-solitary-tang-yuge/ 402 – A Solitary Tang Yuge
/2021/05/01/403-the-ice-gods-twin-lotus-flowers/ 403 – The Ice God’s Twin Lotus Flowers
/2021/05/02/404-fruit-of-life/ 404 – Fruit Of Life
/2021/05/03/405-spoiler/ 405 – Spoiler
/2021/05/04/406-more-and-more-fat/ 406 – More And More Fat
/2021/05/05/407-100-billion/ 407 – 100 Billion
/2021/05/06/408-forging-heavy-silver/ 408 – Forging Heavy Silver
/2021/05/07/409-third-rank-blacksmith-lan-xuanyu/ 409 – Third Rank Blacksmith Lan Xuanyu
/2021/05/08/410-a-thousand-refined-metals-worth/ 410 – A Thousand Refined Metal’s Worth
/2021/05/09/411-fifth-rank-blacksmith-yang-yingming/ 411 – Fifth Rank Blacksmith Yang Yingming
/2021/05/10/412-relaxing-before-the-exam/ 412 – Relaxing Before The Exam
/2021/05/11/413-kitchen-knife-team/ 413 – Kitchen Knife Team
/2021/05/12/414-soul-storage-device-obtained/ 414 – Soul Storage Device Obtained
/2021/05/13/415-i-will-listen-to-your-commands/ 415 – I Will Listen To Your Commands
/2021/05/14/416-arrival/ 416 – Arrival
/2021/05/15/417-resource-planet-number-four/ 417 – Resource Planet Number Four
/2021/05/16/418-bing-tianlings-team-joining/ 418 – Bing Tianling’s Team Joining
/2021/05/17/419-whirlwind/ 419 – Whirlwind
/2021/05/18/420-warm/ 420 – Warm
/2021/05/19/421-ice-house/ 421 – Ice Shelter
/2021/05/20/422-refining/ 422 – Refining
/2021/05/21/423-returning-to-the-base/ 423 – Returning To The Base
/2021/05/22/424-departing-again/ 424 – Departing Again
/2021/05/23/425-spiritual-shield/ 425 – Spiritual Shield
/2021/05/24/426-earth-spirit/ 426 – Earth Spirit
/2021/05/25/427-yuge-breaks-through/ 427 – Yuge Breaks Through
/2021/05/26/428-soul-emperor-tang-yuge/ 428 – Soul Emperor Tang Yuge
/2021/05/27/429-metal-storm/ 429 – Metal Storm
/2021/05/27/430-obey-orders/ 430 – Obey Orders
/2021/05/27/431-together-in-life-and-death/ 431 – Together In Life And Death
/2021/05/28/432-latching-onto-me-now/ 432 – Latching Onto Me?
/2021/05/29/433-duo-mecha-master/ 433 – Duo Mecha Master
/2021/05/30/434-the-missions-gains/ 434 – The Mission’s Gains
/2021/05/31/435-class-leader-for-forever/ 435 – Class Leader For Forever
/2021/06/01/436-returning/ 436 – Returning
/2021/06/02/437-who-made-a-profit/ 437 – Who Made A Profit ?
/2021/06/03/438-dad-mom-and-teacher-nana/ 438 – Dad, Mom And Teacher Nana
/2021/06/04/439-nana-and-shrek-academy/ 439 – Nana And Shrek Academy
/2021/06/05/440-the-dragon-god-really-exists/ 440 – The Dragon God really exists
/2021/06/06/441-nanas-suggestion/ 441 – Nana’s Suggestion
/2021/06/07/442-compromise/ 442 – Compromise
/2021/06/08/443-taking-nana-to-the-auction/ 443 – Taking Nana To The Auction
/2021/06/09/444-old-shu-wielding-a-divine-weapon/ 444 – Old Shu Wielding A Divine Weapon
/2021/06/10/445-the-silver-dragon-spear-robbed/ 445 – The Silver Dragon Spear Robbed!
/2021/06/11/446-devil-war-god-an-peijiu/ 446 – Devil War God An Peijiu
/2021/06/13/447-sea-god-pavilion-master/ 447 – Sea God Pavilion Master
/2021/06/13/448-bi-id-rather-you-vanished-long-ago/ 448 – I’d Rather You Vanished Long Ago
/2021/06/14/449-killing-the-chicken-to-warn-the-monkey/ 449 – Killing The Chicken To Warn The Monkey ?
/2021/06/15/450-red-beard-pirates/ 450 – Red Skull Pirates
/2021/06/16/451-a-single-person-challenging-a-space-fleet/ 451 – A Single Person Challenging A Space Fleet
/2021/06/17/452-shreks-might/ 452 – Shrek’s Might
/2021/06/18/453-explanation/ 453 – Explanation
/2021/06/19/454-attending-a-ceremony/ 454 – Attending A Ceremony ?
/2021/06/20/455-spots/ 455 – Spots
/2021/06/22/456-fight-it-out/ 456 – Fight It Out
/2021/06/22/457-either-we-go-together-either-we-dont/ 457 – Either We Go Together, Or We Don’t
/2021/06/23/458-dares-to-think-and-act/ 458 – Dares To Think And Act
/2021/06/24/459-first-grade-thousand-refinements/ 459 – First Grade Thousand Refinements
/2021/06/26/460-we-must-win/ 460 – We Must Win !
/2021/06/26/461-controlling-the-battlefield/ 461 – Controlling The Battlefield
/2021/06/27/462-counter-tactics/ 462 – Counter Tactics
/2021/06/28/463-spoilers/ 463 – Spoilers
/2021/06/29/464-all-in/ 464 – All-In
/2021/06/30/465-the-one-undergoing-the-tribulation/ 465 – The One Undergoing the Tribulation
/2021/07/01/466-the-red-haired-youth-and-the-honest-youth/ 466 – The Red Haired Youth And The Honest Youth
/2021/07/02/467-fighting-once-again-against-the-skeleton-king/ 467 – Fighting Once Again Against The Skeleton King
/2021/07/03/468-a-powerful-sima-xian/ 468 – A Powerful Sima Xian
/2021/07/04/469-heavenly-sacred-splitting-abyss-halberd/ 469 – Heavenly Sacred Splitting Abyss Halberd ?
/2021/07/05/470-one-for-each-in-the-future/ 470 – One For Each In The Future
/2021/07/06/471-the-all-wish-granting-tang-zhenhua/ 471 – The All Wish Granting Tang Zhenhua
/2021/07/07/472-the-special-exchange-center/ 472 – The Special Exchange Center
/2021/07/08/473-only-good-stuff-here/ 473 – Only Good Stuff Here !
/2021/07/09/474-one-hundred-thousand-year-purple-immortal-ganoderma/ 474 – One Hundred Thousand Year Purple Immortal Ganoderma
/2021/07/10/475-15-percent-discount/ 475 – 15 Percent Discount
/2021/07/12/476-we-must-win-no-matter-the-cost/ 476 – We Must Win No Matter The Cost
/2021/07/12/477-ten-thousand-year-lava-fruit/ 477 – Ten Thousand Year Lava Fruit
/2021/07/13/478-ten-thousand-year-mysterious-ice-essence/ 478 – Ten Thousand Year Mysterious Ice Essence
/2021/07/14/479-the-honest-youth-and-the-pretty-senior-sister/ 479 – The Honest Youth And The Pretty Senior Sister
/2021/07/16/480-seven-spirit-sword-liu-baochuan/ 480 – Seven Spirit Sword Liu Baochuan
/2021/07/16/481-spoiler/ 481 – Spoiler
/2021/07/17/482-vermillion-fruit/ 482 – Vermillion Fruit
/2021/07/18/483-stay/ 483 – Stay
/2021/07/20/484-i-choose-to-leave/ 484 – I Choose To Leave
/2021/07/20/485-mastery-over-oneself/ 485 – Mastery Over Oneself
/2021/07/21/1341/ 486 – Battle
/2021/07/23/487-first-year-tang-yuge/ 487 – First Year, Tang Yuge
/2021/07/23/488-battling-a-seven-ring/ 488 – Battling A Seven-Ring
/2021/07/24/489-exploding-fruit/ 489 – Exploding Fruit
/2021/07/24/490-two-word-battle-armor/ 490 – Two Word Battle Armor
/2021/07/24/491-great-five-elements-spirit-arrow/ 491 – Great Five Elements Spirit Arrow
/2021/07/25/492-actually-won/ 492 – Actually Won
/2021/07/26/493-the-one-minute-promise/ 493 – The One Minute Promise
/2021/07/27/494-tactics-arrangement-nana/ 494 – Tactics Arrangement : Nana
/2021/07/28/495-a-strict-teacher-produces-outstanding-disciples/ 495 – A Strict Teacher Produces Outstanding Disciples
/2021/07/29/496-hello-junior/ 496 – Hello, Junior !
/2021/07/30/497-my-name-is-zheng-longjiang/ 497 – My Name Is Zheng Longjiang
/2021/08/01/498-three-word-battle-armor-love-shanyu/ 498 – Three-Word Battle Armor Love Shanyu
/2021/08/01/499-domain-boundless-great-sea/ 499 – Domain ! Boundless Great Sea
/2021/08/01/500-the-golden-behemoth-and-the-silver-staff/ 500 – The Golden Behemoth And The Silver Staff
/2021/08/01/501-over-100-control/ 501 – Over 100% Control
/2021/08/01/502-spoilers/ 502 – Spoilers
/2021/08/02/503-qian-leis-lottery-ticket/ 503 – Qian Lei’s Lottery Ticket
/2021/08/03/504-seven-holy-abyss/ 504 – Seven Holy Abyss ?
/2021/08/04/505-mecha-piloting/ 505 – Mecha Piloting
/2021/08/05/506-wang-tianyus-narration-i/ 506 – Wang Tianyu’s Narration (I)
/2021/08/06/507-wang-tianyus-narration-ii/ 507 – Wang Tianyu’s Narration (II)
/2021/08/08/508-arriving-at-the-elven-planet/ 508 – Arriving At The Elven Planet
/2021/08/08/509-elven-queen/ 509 – Elven Queen
/2021/08/09/510-the-world-of-soul-beasts/ 510 – The World of Soul Beasts
/2021/08/23/511-white-tiger/ 511 – White Tiger
/2021/08/24/512-emperor-fruit/ 512 – Emperor Fruit
/2021/08/25/513-trading/ 513 – Trading
/2021/08/26/514-emerald-swan/ 514 – Emerald Swan
/2021/08/27/515-god-rank-powerhouses/ 515 – God Rank Powerhouses
/2021/08/29/516-the-beginning-of-opportunities/ 516 – The Beginning Of Opportunities
/2021/08/29/517-yu-tians-choice/ 517 – Yu Tian’s Choice
/2021/08/30/518-ten-thousand-year-thorn-dragon/ 518 – Ten Thousand Year Thorn Dragon
/2021/09/01/1477/ 519 – Fawning
/2021/09/01/520-the-thorn-dragons-approval/ 520 – The Thorn Dragon’s Approval
/2021/09/02/521-the-surprise-brought-by-the-thorn-dragon/ 521 – The Surprise Brought By The Thorn Dragon
/2021/09/04/522-spoilers/ 522 – Spoilers
/2021/09/05/523-ten-thousand-year-purple-lightning-bear/ 523 – Ten Thousand-Year Purple Lightning Bear
/2021/09/06/524-yin-yang-chaos-bird/ 524 – Yin Yang Chaos Bird
/2021/09/07/525-vajra-baboon/ 525 – Vajra Baboon
/2021/09/08/526-vajra-strength/ 526 – Vajra Strength
/2021/09/09/527-what-the-heck/ 527 – What The Heck ?
/2021/09/10/528-spoilers/ 528 – Spoilers
/2021/09/11/529-envy/ 529 – Envy
/2021/09/12/530-perfect-acting/ 530 – Perfect Acting
/2021/09/13/531-tiger-kings-invitation/ 531 – Tiger King’s Invitation
/2021/09/14/532-daddy-i-have-brought-him-over/ 532 – Daddy, I Have Brought Him Over
/2021/09/15/533-the-golden-eyed-black-haired-man/ 533 – The Golden-Eyed Black Haired Man
/2021/09/16/534-lan-hudies-home/ 534 – Lan Hudie’s Home
/2021/09/17/535-consuming-an-emperor-fruit/ 535 – Consuming An Emperor Fruit
/2021/09/18/536-ignite-improve/ 536 – Ignite, Improve
/2021/09/19/537-the-next-beast-god/ 537 – The Next Beast God
/2021/09/20/538-three-dragon-god-scales/ 538 – Three Dragon God Scales
/2021/09/21/539-huge-harvest/ 539 – Huge Harvest
/2021/09/22/540-the-tribulation-ceremony/ 540 – The Tribulation Ceremony
/2021/09/23/541-golden-eyed-black-dragon-king/ 541 – Golden-Eyed Black Dragon King
/2021/09/23/542-my-name-is-bai-xiuxiu/ 542 – My Name Is Bai Xiuxiu
/2021/09/23/543-beast-gods-ascension-to-heaven/ 543 – Beast God’s Ascension To Heaven
/2021/09/24/544-the-two-great-beasts-visit/ 544 – The Two Great Beasts’ Visit
/2021/09/25/545-spoilers/ 545 – Spoilers
/2021/09/25/546-spoiler/ 546 – Spoiler
/2021/09/26/547-spoiler/ 547 – Spoiler
/2021/09/27/548-spoiler/ 548 – Spoiler
/2021/09/28/549-imaginary-faerie-dragon/ 549 – Imaginary Faerie Dragon
/2021/09/29/550-star-war-experimental-class/ 550 – Star War Experimental Class
/2021/09/30/551-their-own-warship/ 551 – Their Own Warship ?
/2021/10/01/552-very-satisfying-very-exciting/ 552 – Very Satisfying ? Very Exciting ?
/2021/10/03/553-battle-net/ 553 – Battle Net
/2021/10/03/554-battling-a-phantom-space-fighter/ 554 – Battling A Phantom Space Fighter
/2021/10/04/555-heart-to-heart-with-xiuxiu/ 555 – Heart To Heart With Xiuxiu
/2021/10/05/556-lan-xuanyus-plan/ 556 – Lan Xuanyu’s Plan
/2021/10/06/557-long-live-the-class-leader/ 557 – Long Live The Class Leader
/2021/10/07/558-the-thousand-year-limit/ 558 – The Thousand Year Limit
/2021/10/09/559-joining-the-school-of-life/ 559 – Joining The School Of Life
/2021/10/09/560-who-are-they-bi-ji-and-demon-queen/ 560 – Who Are They ? Bi Ji And Demon Queen ?
/2021/10/11/561-elder-shus-shock/ 561 – Elder Shu’s Shock
/2021/10/11/562-improvement/ 562 – Improvement
/2021/10/12/563-training/ 563 – Training
/2021/10/13/564-behemoth-summoning/ 564 – Behemoth Summoning
/2021/10/14/565-the-faerie-dragons-might/ 565 – The Faerie Dragon’s Might
/2021/10/18/566-support-soul-master-lan-mengqin/ 566 – Support Soul Master Lan Mengqin
/2021/10/18/567-different-final-exams/ 567 – Different Final Exams
/2021/10/18/568-tang-sects-warship/ 568 – Tang Sect’s Warship
/2021/10/18/569-departure/ 569 – Departure
/2021/10/19/570-piloting-a-warship/ 570 – Piloting A Warship
/2021/10/20/571-destination/ 571 – Destination
/2021/10/21/572-sin-city/ 572 – Sin City
/2021/10/22/573-arriving-at-sin-city/ 573 – Arriving At Sin City
/2021/10/23/574-a-spiritual-power-nearing-the-spirit-abyss-realm/ 574 – A Spiritual Power Nearing The Spirit Abyss Realm
/2021/10/24/575-bai-xiuxius-craftmanship/ 575 – Bai Xiuxiu’s Craftmanship
/2021/10/25/576-planetary-orbit-cannon/ 576 – Planetary Orbit Cannon
/2021/10/26/577-black-horn-city/ 577 – Black Horn City
/2021/10/27/578-do-you-still-want-to-be-my-daddy/ 578 – Do You Still Want To Be My Daddy ?
/2021/11/02/579-heading-towards-the-spirit-pagoda/ 579 – Heading Towards The Spirit Pagoda
/2021/11/03/580-not-enough-time/ 580 – Not Enough Time
/2021/11/04/581-black-fang-implant-store/ 581 – Black Fang Implant Store
/2021/11/05/582-good-stuff/ 582 – Good Stuff
/2021/11/06/583-battle-soul-device/ 583 – Battle Soul Device
/2021/11/07/584-here-to-cause-trouble/ 584 – Here To Cause Trouble
/2021/11/08/585-take-away-the-good-stuff/ 585 – Take Away The Good Stuff
/2021/11/09/586-destroying-a-mecha/ 586 – Destroying A Mecha
/2021/11/10/587-escape/ 587 – Escape
/2021/11/12/588-everything-under-control/ 588 – Everything Under Control
/2021/11/12/589-captive-team-leader/ 589 – Captive Team Leader
/2021/11/13/590-deng-bos-resistance/ 590 – Deng Bo’s Resistance
/2021/11/15/591-captain-lan-xuanyu/ 591 – Captain Lan Xuanyu
/2021/11/15/592-attack-antimatter-missile/ 592 – Attack ! Antimatter Missile
/2021/12/01/593-sleeping-consumes-less-energy/ 593 – Sleeping Consumes Less Energy
/2021/12/02/594-storing-the-warship-away/ 594 – Storing The Warship Away
/2021/12/03/595-splitting-up-and-running-away/ 595 – Splitting Up And Running Away
/2021/12/04/596-a-pitiful-deng-bo/ 596 – A Pitiful Deng Bo
/2021/12/05/597-even-the-dean-cant-take-responsibility/ 597 – Even The Dean Can’t Take Responsibility !
/2021/12/06/598-imperial-sun-moon-soul-engineer-academy/ 598 – Imperial Sun Moon Soul Engineer Academy
/2021/12/07/599-the-10-matches-promise/ 599 – The 10 Matches Promise
/2021/12/08/600-everyone-back-to-their-home/ 600 – Everyone Back To Their Home
/2021/12/09/601-nanas-pursuer/ 601 – Nana’s Pursuer
/2021/12/12/602-paying-respects-to-the-lord/ 602 – Paying Respects To The Lord
/2021/12/12/603-work-and-rest-balance/ 603 – Work And Rest Balance
/2021/12/12/604-shopping/ 604 – Shopping
/2021/12/13/605-sudden-breakthrough/ 605 – Sudden Breakthrough
/2021/12/14/606-gold-and-silver-twin-dragons/ 606 – Gold And Silver Twin Dragons
/2021/12/15/607-as-deep-as-an-abyss/ 607 – As Deep As An Abyss
/2021/12/16/608-reluctantly-leaving-the-family-life-behind/ 608 – Reluctantly Leaving The Family Life Behind
/2021/12/18/609-the-sparring-begins/ 609 – The Sparring Begins
/2021/12/19/610-nine-division-cauldron/ 610 – Nine Division Cauldron
/2021/12/19/611-purple-demon-eyes-breaking-the-nine-division-cauldron/ 611 – Purple Demon Eyes Breaking The Nine Division Cauldron
/2021/12/20/612-ice-crystals-dragon-and-phoenix-bing-mengxue/ 612 – Ice Crystals Dragon And Phoenix, Bing Mengxue
/2021/12/21/613-ice-tides-application/ 613 – Ice Tide’s Application
/2021/12/22/614-nangong-brothers/ 614 – Nangong Brothers
/2021/12/23/615-devouring-domain/ 615 – Devouring Domain
/2021/12/24/616-conductor/ 616 – Conductor
/2021/12/26/617-the-sparring-ends-here/ 617 – The Sparring Ends Here
/2021/12/26/618-return/ 618 – Return
/2021/12/27/619-three-party-trial/ 619 – Three-Party Trial
/2021/12/29/620-theyre-all-here/ 620 – They’re All Here
/2021/12/29/621-lan-xuanyus-line-of-thought/ 621 – Lan Xuanyu’s Line Of Thought
/2022/01/01/622-successor-of-the-life-school/ 622 – Successor of the Life School
/2022/01/01/623-an-old-ginger-is-always-spicier/ 623 – An Old Ginger Is Always Spicier
/2022/01/01/624-shapeshifting-mecha/ 624 – Shapeshifting Mecha
/2022/01/05/625-the-33-wings-plan/ 625 – The 33 Wings Plan
/2022/01/05/626-rank-39/ 626 – Rank 39
/2022/01/05/627-boring-holidays/ 627 – Boring Holidays
/2022/01/05/628-lan-bing-ruo-ye/ 628 – Lan Bing, Ruo Ye
/2022/01/23/629-tang-zhenhuas-spring/ 629 – Tang Zhenhua’s Spring
/2022/01/24/630-mr-le-is-coming-to-shrek-to-hold-a-concert/ 630 – Mr Le Is Coming To Shrek To Hold A Concert
/2022/01/25/631-vip-number-one-guest/ 631 – VIP Number One Guest
/2022/01/26/632-teacher-nana-are-you-staying-for-the-concert/ 632 – Teacher Nana, Are You Staying For The Concert?
/2022/01/27/633-abyss-ice-demon-dragon-and-emerald-phoenix/ 633 – Abyss Ice Demon Dragon And Emerald Phoenix
/2022/01/28/634-four-ring-lan-xuanyu-breaks-through/ 634 – Four-Ring ! Lan Xuanyu Breaks Through
/2022/01/30/635-purple-immortal-ganoderma/ 635 – Purple Immortal Ganoderma
/2022/01/30/636-second-confirmation/ 636 – Second Confirmation
/2022/01/31/637-compulsory-mission/ 637 – Compulsory Mission
/2022/02/02/638-mission-center/ 638 – Mission Center
/2022/02/02/639-a-difficult-mission/ 639 – A Difficult Mission
/2022/02/04/640-seniors-suggestion/ 640 – Senior’s Suggestion
/2022/02/04/641-leading-the-whole-class/ 641 – Leading The Whole Class
/2022/02/08/642-long-live-the-class-leader/ 642 – Long Live The Class Leader
/2022/02/08/643-mission-introduction/ 643 – Mission Introduction
/2022/02/08/644-dragon-king-square/ 644 – Dragon King Square
/2022/02/08/645-mr-le-at-dragon-king-square/ 645 – Mr Le at Dragon King Square
/2022/02/09/646-mr-les-dizziness/ 646 – Mr Le’s Dizziness
/2022/02/10/647-sea-gods-tears/ 647 – Sea God’s Tears
/2022/02/12/648-i-dont-remember/ 648 – I Don’t Remember
/2022/02/12/649-spirit-forging/ 649 – Spirit Forging
/2022/02/14/650-fuse-forging/ 650 – Fuse Forging
/2022/02/14/651-soul-forged-hammers/ 651 – Soul Forged Hammers
/2022/02/18/652-sky-fighters-rules/ 652 – Sky Fighters’ Rules
/2022/02/18/653-source-dragon/ 653 – Source Dragon
/2022/02/18/654-arriving-at-dragon-source-planet/ 654 – Arriving At Dragon Source Planet
/2022/02/18/655-splitting-up/ 655 – Splitting Up
/2022/02/22/656-provocation/ 656 – Provocation
/2022/02/22/657-collecting-corpses/ 657 – Collecting Corpses
/2022/02/22/658-star-tyrant-proto-dragon/ 658 – Star Tyrant Proto Dragon
/2022/02/22/659-reinforcements-from-shrek/ 659 – Reinforcements From Shrek
/2022/02/26/660-elemental-stripping/ 660 – Elemental Stripping
/2022/02/26/661-the-exploration-continues/ 661 – The Exploration Continues
/2022/02/26/662-the-sky-wings-soar/ 662 – The Sky Wings Soar
/2022/02/26/663-proto-dragon-tide/ 663 – Proto Dragon Tide
/2022/03/02/664-dividing/ 664 – Dividing
/2022/03/02/665-go-out-and-kill-the-enemy/ 665 – Go Out And Kill The Enemy
/2022/03/02/666-death-wither-and-emerald-phoenix-dance/ 666 – Death Wither And Emerald Phoenix Dance
/2022/03/02/667-honing-themselves-through-battle/ 667 – Honing Themselves Through Battle
/2022/03/03/668-we-want-to-break-through/ 668 – We Want To Break Through
/2022/03/07/669-four-person-break-through/ 669 – Four-Person Break Through !
/2022/03/07/670-they-are-the-federations-future/ 670 – They Are The Federation’s Future
/2022/03/07/671-decapitation-operation/ 671 – Decapitation Operation
/2022/03/07/672-you-dare/ 672 – You Dare !
/2022/03/10/673-ten-great-qilins/ 673 – Ten Great Qilins
/2022/03/10/674-chaos/ 674 – Chaos
/2022/03/10/675-chaos-divine-light/ 675 – Chaos Divine Light
/2022/03/15/676-rank-8-proto-dragon/ 676 – Rank 8 Proto Dragon
/2022/03/15/677-spoilers/ 677 – Spoilers
/2022/03/15/678-bai-xiuxius-fist/ 678 – Bai Xiuxiu’s Fist
/2022/03/15/679-coaxing-xiuxiu/ 679 – Coaxing Xiuxiu
/2022/03/15/680-xiuxiu-lets-date/ 680 – Xiuxiu, Let’s Date
/2022/04/11/681-continue-the-mission/ 681 – Continue The Mission
/2022/04/12/682-lei-junzes-guidance/ 682 – Lei Junze’s Guidance
/2022/04/13/683-the-difficulty-of-ranking-up-as-a-sky-fighter/ 683 – The Difficulty Of Ranking Up As A Sky Fighter
/2022/04/14/684-463-points/ 684 – 463 Points
/2022/04/15/685-the-preferential-treatment-of-the-experimental-class/ 685 – The Preferential Treatment Of The Experimental Class
/2022/04/18/686-33-sky-wings/ 686 – 33 Sky Wings
/2022/04/18/687-the-problem-about-team-mission/ 687 – The Problem About Team Missions
/2022/04/18/688-tang-sects-headquarters/ 688 – Tang Sect’s Headquarters
/2022/04/21/689-joining-the-tang-sect/ 689 – Joining The Tang Sect ?
/2022/04/21/690-joining-confirmed/ 690 – Joining Confirmed
/2022/04/21/691-douluo-hall-master/ 691 – Douluo Hall Master
/2022/04/23/692-legend-of-gods/ 692 – Legend Of Gods
/2022/04/23/693-tang-sect-disciple/ 693 – Tang Sect Disciple
/2022/04/25/694-mom-is-fine/ 694 – Mom Is Fine
/2022/04/25/695-33-sky-wing-warship/ 695 – 33 Sky Wing Warship
/2022/04/27/696-robbing-robbers/ 696 – Robbing Robbers
/2022/04/27/697-sky-wing-ranking/ 697 – Sky Wing Ranking
/2022/04/29/698-assaulting-a-pirate-crew/ 698 – Assaulting A Pirate Crew
/2022/04/29/699-capture/ 699 – Capture
/2022/05/07/700-antimatter-missile/ 700 – Antimatter Missile
/2022/05/07/701-purple-fire-surrenders/ 701 – Purple Fire Surrenders
/2022/05/07/702-prisoners/ 702 – Prisoners
/2022/05/07/709-selling-warships/ 703 – Selling Warships ?
/2022/05/07/704-arriving-at-the-destination/ 704 – Arriving At The Destination
/2022/05/07/705-exchange-center/ 705 – Exchange Center
/2022/05/07/706-dark-elves/ 706 – Dark Elves
/2022/05/07/707-appraisal-results/ 707 – Appraisal Results
/2022/05/09/708-not-selling-slaves/ 708 – Not Selling Slaves
/2022/05/09/709-elven-arrow/ 709 – Elven Arrow
/2022/05/11/710-gains/ 710 – Gains
/2022/05/11/711-an-unexpected-academy-mission/ 711 – An Unexpected Academy Mission
/2022/05/12/712-shrek-academy-branch/ 712 – Shrek Academy Branch ?
/2022/06/13/713-the-branch-competition-will-be-even-harder/ 713 – The Branch Competition Will Be Even Harder
/2022/06/17/714-this-is-our-last-chance/ 714 – This Is Our Last Chance
/2022/06/19/715-splitting-up-the-team/ 715 – Splitting Up The Team
/2022/06/20/716-why-they-are-valued/ 716 – Why They Are Valued
/2022/06/25/717-battle-formation/ 717 – Battle Formation
/2022/06/28/718-fighting-the-sixth-years/ 718 – Fighting The Sixth Years
/2022/07/02/719-zhou-pengzhan/ 719 – Zhou Pengzhan
/2022/07/02/720-reflection/ 720 – Reflection
/2022/07/02/721-rong-yuxuan/ 721 – Rong Yuxuan
/2022/07/09/722-jade-dragon/ 722 – Jade Dragon
/2022/07/09/723-domain/ 723 – Domain
/2022/07/09/724-rong-yuxuan-admits-defeat/ 724 – Rong Yuxuan Admits Defeat ?
/2022/07/17/725-blink/ 725 – Blink
/2022/07/17/726-the-aggrieved-sima-xian/ 726 – The Aggrieved Sima Xian
/2022/07/17/727-two-versus-two/ 727 – Two Versus Two
/2022/07/24/728-dual-swords-of-joy-and-sorrow/ 728 – Dual Swords Of Joy And Sorrow
/2022/07/24/729-soul-skill-fusion-joyful-sadness/ 729 – Soul Skill Fusion, Joyful Sadness
/2022/07/24/730-control-of-emotions/ 730 – Control Of Emotions
/2022/07/24/731-nanas-call/ 731 – Nana’s Call
/2022/07/31/732-battle-tactics/ 732 – Battle Tactics
/2022/07/31/733-the-team-battle-begins/ 733 – The Team Battle Begins
/2022/07/31/734-eruption/ 734 – Eruption
/2022/07/31/735-an-overwhelming-victory/ 735 – An Overwhelming Victory !
/2022/08/07/736-lan-xuanyus-unfettered-imagination/ 736 – Lan Xuanyu’s Unfettered Imagination
/2022/08/07/737-shrek-seven-monster-candidates/ 737 – Shrek Seven Monster Candidates
/2022/08/11/738-sen-luo-planet/ 738 – Sen Luo Planet
/2022/08/15/739-soul-beast-sparring/ 739 – Soul Beast Sparring ?
/2022/08/15/740-soul-beast-faction/ 740 – Soul Beast Faction
/2022/08/21/741-lin-mohua/ 741 – Lin Mohua
/2022/09/01/742-senior-brother-2/ 742 – Senior Brother
/2022/09/01/743-di-tian-is-so-unreliable-2/ 743 – Di Tian Is So Unreliable !
/2022/09/01/744-one-of-the-shrek-seven-monsters-2/ 744 – One Of The Shrek Seven Monsters
/2022/09/04/745-ice-and-fire-yin-yang-well/ 745 – Ice And Fire Yin Yang Well
/2022/09/04/746-er-ming/ 746 – Er Ming
/2022/09/04/747-ice-fire-golden-body-tempering/ 747 – Ice Fire Golden Body Tempering
/2022/09/19/748-battle-tactics/ 748 – Battle Tactics
/2022/09/19/749-opponent/ 749 – Opponent
/2022/09/27/750-opponents-on-stage/ 750 – Opponents On Stage
/2022/09/27/751-the-first-battle-begins/ 751 – The First Battle Begins
/2022/09/27/752-yan-kailun/ 752 – Yan Kailun
/2022/09/27/753-four-elements-combination-skill/ 753 – Four Elements Combination Skill
/2022/09/27/754-elemental-affinity-physique/ 754 – Elemental Affinity Physique
/2022/09/27/755-end-of-the-first-fight/ 755 – End of the first fight
/2022/10/07/756-eight-ring-soul-douluo/ 756 – Eight-Ring Soul Douluo
/2022/10/07/757-xiuxiu-versus-qing-luo/ 757 – Xiuxiu Versus Qing Luo
/2022/10/07/758-another-self/ 758 – Another Self
/2022/10/07/759-sky-demon-reversal/ 759 – Sky Demon Reversal
/2022/10/14/760-shadow-demon-bird/ 760 – Shadow Demon Bird
/2022/10/14/761-heavenly-snow-woman-jade-phoenix-zither/ 761 – Heavenly Snow Woman, Jade Phoenix Zither
/2022/10/14/762-jade-heal/ 762 – Jade Heal
/2022/10/22/763-because-i-like-you/ 763 – Because I Like You
/2022/10/22/764-end-of-the-2v2-match/ 764 – End of the 2v2 match
/2023/01/02/765-the-beast-battles-begins/ 765 – The Beast Battles Begins
/2023/01/02/766-blood-eyed-golden-leopard/ 766 – Blood-Eyed Golden Leopard
/2023/01/02/767-great-earth-bear/ 767 – Great Earth Bear
/2023/01/06/768-godly-skill-clone/ 768 – Godly Skill Clone
/2023/01/11/790-spare-me/ 769 – Spare Me !
/2023/01/14/770-he-is-frenzie-liu-feng/ 770 – He Is Frenzie, Liu Feng
/2023/01/14/771-golden-behemoths-controlling-crane-capturing-dragon/ 771 – Golden Behemoth’s Controlling Crane Capturing Dragon
/2023/01/19/772-dragon-eating-beast/ 772 – Dragon Eating Beast ?
/2023/01/19/773-huihui-in-the-field/ 773 – Huihui On The Field
/2023/01/22/774-demon-sealing-force/ 774 – Demon Sealing Force
/2023/01/22/775-bi-jis-influence/ 775 – Bi Ji’s Influence
/2023/01/28/776-the-dragon-gods-might/ 776 – The Dragon God’s Might
/2023/01/28/777-breaking-the-record/ 777 – Breaking The Record
/2023/02/01/778-er-mings-doubt/ 778 – Er Ming’s Doubt
/2023/02/01/779-er-ming-and-di-tian/ 779 – Er Ming And Di Tian
/2023/02/07/780-thorn-dragons-left-leg-bone/ 780 – Thorn Dragon’s Left Leg Bone
/2023/02/07/781-ice-dragon-skull-bone/ 781 – Ice Dragon Skull Bone
/2023/02/13/782-hell-demon-dragon-torso-bone/ 782 – Hell Demon Dragon Torso Bone
/2023/02/13/783-golden-holy-dragon-king-of-beast-kings/ 783 – Golden Holy Dragon? King Of Beast Kings?
/2023/02/21/784-the-soul-beast-worlds-number-one-swindler/ 784 – The Soul Beast World’s Number One Swindler
/2023/02/21/785-treasure-seeking-beast/ 785 – Treasure Seeking Beast
/2023/03/03/786-i-was-your-parasite/ 786 – I Was Your Parasite
/2023/03/03/787-slave-contract/ 787 – Slave Contract
/2023/03/11/788-enlisted-as-seven-shrek-monsters-applicants/ 788 – Enlisted As Seven Shrek Monsters Nominees
/2023/03/11/789-seven-monsters/ 789 – Seven Monsters
/2023/03/20/790-do-your-best/ 790 – Do Your Best
/2023/03/20/791-the-eternal-trees-essence/ 791 – The Eternal Tree’s Essence
/2023/03/27/792-the-treasure-seeking-beasts-excitement/ 792 – The Treasure Seeking Beast’s Excitement
/2023/03/27/793-swiftly-growing-a-gold-thread-fruit/ 793 – Swiftly Growing A Gold Thread Fruit
/2023/04/06/794-ice-fire-golden-body-tempering/ 794 – Ice Fire Golden Body Tempering
/2023/04/06/795-chaos-water-body-tempering/ 795 – Chaos Water Body Tempering
/2023/04/13/796-evolution-of-the-dragon-god-scales/ 796 – Evolution Of The Dragon God Scales
/2023/04/13/797-treasure-masters-might/ 797 – Treasure Master’s Might
/2023/04/25/798-titan-divine-fist/ 798 – Titan Divine Fist
/2023/04/25/799-time-to-leave/ 799 – Time To Leave
/2023/05/08/800-tang-zhenhuas-advice/ 800 – Tang Zhenhua’s Advice
/2023/05/08/801-yuanen-huihuis-worries/ 801 – Yuanen Huihui’s Worries
/2023/05/08/802-i-will-take-this-responsibility/ 802 – I Will Take This Responsibility
/2023/05/08/803-transformation-yuanen-huihui/ 803 – Transformation ! Yuanen Huihui
/2023/05/21/804-my-clothes-are-too-small/ 804 – My Clothes Are Too Small
/2023/05/21/805-his-classmates-present/ 805 – His Classmates’ Present
/2023/05/25/806-the-provocation-of-a-junior-brother/ 806 – The Provocation of a Junior Brother
/2023/05/25/807-suspicions-towards-dragon-source-planet/ 807 – Suspicions Towards Dragon Source Planet
/2023/06/02/808-tallying-savings/ 808 – Tallying Savings
/2023/06/02/809-preparations-before-leaving/ 809 – Preparations Before Leaving
/2023/06/14/810-the-3-great-immortal-herbs-expectations/ 810 – The 3 Great Immortal Herbs’ Expectations
/2023/06/14/811-special-approval-of-the-sea-god-pavilion-council/ 811 – Special Approval Of The Sea God Pavilion Council
/2023/06/26/812-the-school-of-lifes-secret-first-part/ 812 – The School Of Life’s Secret (First Part)
/2023/06/26/813-the-school-of-lifes-secret-second-part/ 813 – The School Of Life’s Secret (Second Part)
/2023/06/26/814-tai-emperor-teddy/ 814 – Tai Emperor, Teddy ?
/2023/06/26/815-the-great-breakthrough/ 815 – The Great Breakthrough
/2023/06/26/816-the-dragon-gods-projection/ 816 – The Dragon God’s Projection
/2023/06/26/2615/ 817 – Five Soul Rings
/2023/08/21/818-for-the-dragon-god/ 818 – For The Dragon God !
/2023/08/21/819-breakthrough-completed/ 819 – Breakthrough Completed
/2023/08/21/820-mysterious-cave/ 820 – Mysterious Cave
/2023/08/24/chapter-821-the-origin-of-the-biological-warship/ 821 – The Origin of The Biological Warship
/2023/08/27/822-emerald-demon-warship/ 822 – Emerald Demon Warship
/2023/08/30/chapter-823/ 823 – First Attempt At The Biological Warship
/2023/09/02/chapter-824/ 824 – Evolutionary Warships
/2023/09/04/825-sea-god-pavilions-decision/ 825 – Sea God Pavilion’s Decision
/2023/09/07/826-qian-lei-im-feeling-very-desperate-too/ 826 – Qian Lei: I’m feeling very desperate too!
/2023/09/10/827-biological-warship-energy-source/ 827 – Biological Warship Energy Source
/2023/09/13/828-nana-and-mister-le-coming-at-the-same-time/ 828 – Nana and Mister Le coming at the same time?
/2023/09/16/829-illegitimate-child/ 829 – Illegitimate Child?
/2023/09/19/830-lan-xuanyus-two-word-battle-armor/ 830 – Lan Xuanyu’s Two-Word Battle Armor
/2023/09/22/831-dragon-demon-dragon-universe/ 831 – Dragon Demon, Dragon Universe
/2023/09/25/832-suddenly-collapsed-lan-mengqin/ 832 – Suddenly Collapsed Lan Mengqin
/2023/09/27/833-still-not-coming-in/ 833 – Still not coming in?
/2023/09/30/834-are-you-angry-with-me/ 834 – Are you angry with me?
/2023/10/03/835-three-promises/ 835 – Three Promises
/2023/10/06/836-the-way-to-cure-mengqins-mother/ 836 – The Way to Cure Mengqin’s Mother
/2023/10/09/837-tang-le-came/ 837 – Tang Le Came
/2023/10/12/838-nana-also-came/ 838 – Nana also came
/2023/10/15/839-tang-le-and-nana-first-meeting/ 839 – Tang Le and Nana First Meeting
/2023/10/18/840-your-family-of-three-looks-so-alike/ 840 – Your family of three looks so alike
/2023/10/21/841-mr-le-intentionally-showing-off/ 841 – Mr. Le Intentionally Showing Off ?
/2023/10/25/842-attempting-soul-refinement/ 842 – Attempting Soul Refinement
/2023/10/28/843-nana-argues-with-mister-le/ 843 – Nana Argues with Mister Le
/2023/11/01/844-uncle-le-what-do-you-think-of-teacher-nana/ 844 – Uncle Le, What Do You Think of Teacher Nana?
/2023/11/03/845-lost-in-thought-by-the-window-the-two-of-them/ 845 – Lost In Thought By The Window, The Two Of Them
/2023/11/06/846-mister-le-and-nana-alone-time-together/ 846 – Mister Le and Nana Alone Time Together
/2023/11/09/847-tang-le-writes-a-song/ 847 – Tang Le Writes a Song
/2023/11/12/848-dragon-soaring-to-the-sky/ 848 – Dragon Soaring to the Sky
/2023/11/15/849-contents-of-the-graduation-exam/ 849 – Contents Of The Graduation Exam
/2023/11/18/850-tang-zhenhua-wants-to-enter-the-seven-saint-abyss/ 850 – Tang Zhenhua Wants to Enter the Seven Saint Abyss
/2023/11/21/851-chaos-star-field/ 851 – Chaos Star Field
/2023/11/24/852-powerful-opponent/ 852 – Powerful Opponent
/2023/11/27/853-the-plan-that-destroyed-the-enemy-ship/ 853 – The Plan that Destroyed the Enemy Ship
/2023/12/01/854-i-dont-approve-your-request-for-the-soul-separation-fruit/ 854 – I Don’t Approve Your Request For The Soul Separation Fruit
/2023/12/04/855-let-him-go-to-the-seven-holy-abyss/ 855 – Let Him Go to the Seven Holy Abyss
/2023/12/06/856-soul-god-singer/ 856 – Soul God Singer
/2023/12/10/857-if-life-were-just-like-when-we-first-met/ 857 – If Life Were Just Like When We First Met
/2023/12/13/858-you-only-have-me/ 858 – You Only Have Me
/2023/12/17/859-spirit-ascension-platform/ 859 – Spirit Ascension Platform
/2023/12/20/860-spirit-pagoda-headquarters/ 860 – Spirit Pagoda Headquarters
/2023/12/23/861-stepping-inside-the-advanced-spirit-platform/ 861 – Stepping Inside The Advanced Spirit Ascension Platform
/2023/12/26/862-guesses-about-the-ascension-platform/ 862 – Guesses About The Ascension Platform
/2023/12/29/863-crimson-tail-scorpion/ 863 – Crimson Tail Scorpion
/2024/01/01/864-the-battle-armor-master-with-a-light-belt/ 864 – The Battle Armor Master With A Light Belt
/2024/01/03/865-elemental-storm/ 865 – Elemental Storm
/2024/01/05/866-hehehe/ 866 – Hehehe!
/2024/01/08/867-the-one-hundred-thousand-year-blue-demon-bird/ 867 – The One Hundred Thousand Year Blue Demon Bird
/2024/01/11/868-ancestor-of-the-phoenix/ 868 – Ancestor of the Phoenix?
/2024/01/14/869-terrifying-explosion/ 869 – Terrifying Explosion
/2024/01/17/870-doctor/ 870 – Doctor
/2024/01/19/chapter-871-successful-escape/ 871 – Successful Escape
/2024/01/23/chapter-872-graduation-exam/ 872 – Graduation Exam
/2024/01/25/873-charge-charge-charge/ 873 – Charge! Charge! Charge!
/2024/01/27/chapter-874-assessment-requirements/ 874 – Assessment Requirements
/2024/01/30/875-start/ 875 – Start!
/2024/02/01/876-mimicry-warship/ 876 – Mimicry Warship
/2024/02/04/877-inside-enemy-territory/ 877 – Inside Enemy Territory
/2024/02/07/878-rich-second-generations/ 878 – Rich Second Generations
/2024/02/09/879-lure-the-enemy-wait-for-the-prey-to-fall-in/ 879 – Lure The Enemy, Wait For The Prey To Fall In
/2024/02/12/880-is-it-okay-like-this/ 880 – Is It Okay Like This?
/2024/02/15/881-next-stage/ 881 – Next Stage
/2024/02/18/882-12-sky-wings/ 882 – 12 Sky Wings
/2024/02/20/883-invincible-fighter-jets/ 883 – Invincible Fighter Jets
/2024/02/23/884-super-god-58/ 884 – Super God 58
/2024/02/26/885-meteroid-transformation/ 885 – Meteroid Transformation
/2024/02/29/886-super-god-58/ 886 – Super God 58
/2024/03/03/887-formidable/ 887 – Formidable
/2024/03/06/888-tang-zhenhuas-reminder/ 888 – Tang Zhenhua’s Reminder
/2024/03/09/889-seven-saints-abyss/ 889 – Seven Saints Abyss
/2024/03/12/890-come-back/ 890 – Come Back!
/2024/03/14/891-ying-luohongs-secret/ 891 – Ying Luohong’s Secret
/2024/03/17/892-tang-zhenhuas-son/ 892 – Tang Zhenhua’s Son
/2024/03/19/893-the-assessment-begins/ 893 – The Assessment Begins
/2024/03/21/894-so-simple/ 894 – So Simple?
/2024/03/23/895-everyone-passes/ 895 – Everyone Passes
/2024/03/26/896-im-not-your-older-sister/ 896 – I’m Not Your Older Sister
/2024/03/29/897-once-you-have-seen-the-boundless-ocean-other-bodies-of-water-seem-insignificant/ 897 – Once You Have Seen The Boundless Ocean, Other Bodies Of Water Seem Insignificant
/2024/03/31/898-tang-yuges-father/ 898 – Tang Yuge’s Father
/2024/04/02/899-is-it-not-just-foolish/ 899 – Is It Not Just Foolish?
/2024/04/05/900-fortunately-you-were-with-me/ 900 – Fortunately You Were With Me
/2024/04/08/901-choosing-the-mission/ 901 – Choosing The Mission
/2024/04/11/902-ready-to-depart/ 902 – Ready To Depart
/2024/04/14/903-vice-pavilion-master-led-the-team/ 903 – Vice Pavilion Master Led the Team
/2024/04/17/904-meeting-lei-junze-again/ 904 – Meeting Lei Junze Again
/2024/04/20/905-exploration-objective/ 905 – Exploration Objective
/2024/04/23/906-clearing-begins/ 906 – Clearing Begins
/2024/04/26/907-huge-harvest/ 907 – Huge Harvest
/2024/04/29/chapter-908-stealth-mode/ 908 – Stealth Mode
/2024/05/02/909-from-heaven-to-earth/ 909 – From Heaven To Earth
/2024/05/04/910-deep-underground/ 910 – Deep Underground
/2024/05/07/911-staggering-conspiracy/ 911 – Staggering Conspiracy
/2024/05/10/912-terrifying-entity/ 912 – Terrifying Entity
/2024/05/13/913-spoilers/ 913 – Spoilers
/2024/05/16/914-one-punch/ 914 – One Punch
/2024/05/19/915-god-kings-core/ 915 – God King’s Core
/2024/05/22/916-i-might-be-your-mother/ 916 – I Might Be Your Mother
/2024/05/25/917-for-my-son/ 917 – For My Son
/2024/05/28/918-teacher-nana-will-not-die/ 918 – Teacher Nana Will Not Die
/2024/05/31/919-report-to-the-academy/ 919 – Report To The Academy
/2024/06/03/920-uncle-le-teacher-nana-she/ 920 – Uncle Le, Teacher Nana She…….
/2024/06/06/921-vip-reception/ 921 – VIP Reception
/2024/06/09/922-you-think-you-can-stop-me/ 922 – You Think You Can Stop Me?
/2024/06/12/923-stellar-probe/ 923 – Stellar Probe
/2024/06/15/924-tang-sects-recommendation/ 924 – Tang Sect’s Recommendation
/2024/06/18/925-lan-xuanyus-idea/ 925 – Lan Xuanyu’s Idea
/2024/06/21/926-investigating-nana/ 926 – Investigating Nana
/2024/06/24/927-remarkable-lan-xuanyu/ 927 – Remarkable Lan Xuanyu
/2024/06/27/928-persuasion/ 928 – Persuasion
/2024/06/30/929-mysterious-woman/ 929 – Mysterious Woman
/2024/07/03/930-loved-you-for-10000-years/ 930 – Loved you for 10,000 Years
/2024/07/06/931-arrival-at-the-star/ 931 – Arrival At The Star
/2024/07/09/932-federations-7th-fleet/ 932 – Federation’s 7th Fleet
/2024/07/12/933-general-bai-ling/ 933 – General Bai Ling
/2024/07/15/934-who-is-tang-le-in-the-end/ 934 – Who is Tang Le in the end?
/2024/07/18/935-agreement/ 935 – Agreement
/2024/07/21/936-deadly-scorching-heat/ 936 – Deadly Scorching Heat
/2024/07/24/937-nowhere-to-be-found/ 937 – Nowhere To Be Found
/2024/07/27/938-humanitys-limits/ 938 – Humanity’s Limits
/2024/07/30/939-she-is-the-silver-dragon-dance-qilin-gu-yuena/ 939 – She Is The Silver Dragon Dance Qilin Gu Yuena.
/2024/08/02/940-breakthrough-super-god/ 940 – Breakthrough, Super God
/2024/08/05/941-he-is-tang-wulin-the-golden-dragon-moon-song/ 941 – He is Tang Wulin, the Golden Dragon Moon Song
/2024/08/08/942-nana-was-really-alive/ 942 – Nana was really alive!
/2024/08/11/943-breaking-through-the-17th-seal/ 943 – Breaking Through The 17th Seal
/2024/08/14/944-return/ 944 – Return
/2024/08/17/945-happiest-thing/ 945 – Happiest Thing
/2024/08/20/946-origins/ 946 – Origins
/2024/08/23/947-lan-xuanyu-is-not-human/ 947 – Lan Xuanyu Is Not Human
/2024/08/26/948-moving-to-shrek/ 948 – Moving to Shrek
/2024/08/30/949-the-entire-class-enters-the-inner-court/ 949 – The Entire Class Enters the Inner Court
/2024/09/02/950-tang-wulin-and-lan-xuanyu/ 950 – Tang Wulin and Lan Xuanyu
/2024/09/05/951-gossip/ 951 – Gossip
/2024/09/08/952-the-terrifying-tang-sect-warehouse/ 952 – The Terrifying Tang Sect Warehouse
/2024/09/11/953-forbidden-arsenal/ 953 – Forbidden Arsenal
/2024/09/13/954-gods-wrath/ 954 – God’s Wrath
/2024/09/16/955-get-out/ 955 – Get Out!
/2024/09/19/956-gods-protection/ 956 – God’s Protection
/2024/09/24/957-blood-colored-gate-terrifying-trial/ 957 – Blood-colored Gate, Terrifying Trial
/2024/09/27/958-bloodsong-blade/ 958 – Bloodsong Blade
/2024/09/30/959-devils-zither/ 959 – Devil’s Zither
/2024/10/03/960-first-stage-cleared/ 960 – First Stage Cleared
/2024/10/06/961-is-he-really-five-ring/ 961 – Is He Really Five-Ring?
/2024/10/10/962-everyones-response/ 962 – Everyone’s Response
/2024/10/13/963-jiayu/ 963 – Jiayu
/2024/10/16/964-blood-sacrifice-bloodthirsty-sea-spirits/ 964 – Blood Sacrifice, Bloodthirsty Sea Spirits
/2024/10/19/965-lan-xuanyus-battle/ 965 – Lan Xuanyu’s Battle
/2024/10/22/966-battling-a-titled-douluo/ 966 – Battling A Titled Douluo
/2024/10/25/967-gods-wrath-erupts/ 967 – God’s Wrath Erupts
/2024/10/28/968-a-fair-battle/ 968 – A Fair Battle?
/2024/10/31/969-passing-on-the-spear/ 969 – Passing On The Spear
/2024/11/03/970-divine-realm-xiao-wu/ 970 – Divine Realm, Xiao Wu
/2024/11/07/971-tang-san-how-dare-you-cheat-on-me/ 971 – Tang San, How Dare You Cheat On Me
/2024/11/10/972-awards-ceremony/ 972 – Awards Ceremony
/2024/11/14/973-hello-general-lan/ 973 – Hello General Lan
/2024/11/17/974-arrival-at-the-7th-fleet/ 974 – Arrival At The 7th Fleet
/2024/11/20/975-dragon-three/ 975 – Dragon Three
/2024/11/24/976-meeting-with-an-acquaintance/ 976 – Meeting With An Acquaintance
/2024/11/27/977-it-hurts/ 977 – It Hurts…
/2024/11/30/978-a-bit-easy/ 978 – A Bit Easy
/2024/12/03/979-we-could-do-it-without-them/ 979 – We Could Do It Without Them
/2024/12/06/980-check-in-at-dragon-3/ 980 – Check-in at Dragon 3
/2024/12/09/981-war-is-imminent/ 981 – War Is Imminent
/2024/12/12/982-reconnaissance-blockade-network/ 982 – Reconnaissance Blockade Network
/2024/12/15/983-preparations-before-war/ 983 – Preparations Before War
/2024/12/18/984-grand-battlefield/ 984 – Grand Battlefield
/2024/12/21/985-enemy-fleet/ 985 – Enemy Fleet
/2024/12/24/986-war-begins/ 986 – War Begins
/2024/12/27/987-the-dragon-crystal-plan-unveils/ 987 – The Dragon Crystal Plan Unveils
/2024/12/30/988-tian-long-tian-ma/ 988 – Tian Long, Tian Ma
/2025/01/02/2997/ 989 – Landing Operation
/2025/01/05/990-lan-xuanyus-future/ 990 – Lan Xuanyu’s Future
/2025/01/08/991-joining-the-battlefield/ 991 – Joining The Battlefield
/2025/01/11/992-warship-clone/ 992 – Warship Clone
/2025/01/14/993-striking-from-the-shadows/ 993 – Striking From The Shadows
/2025/01/17/994-planet-dragon-horse-seventy-six/ 994 – Planet Dragon Horse Seventy-Six
/2025/01/21/995-scorched-earth-tactics/ 995 – Scorched Earth Tactics
/2025/01/24/996-raise-hands-and-vote/ 996 – Raise Hands And Vote
/2025/01/27/997-infiltrating-planet-seventy-six/ 997 – Infiltrating Planet Seventy-Six
/2025/01/30/998-inside-the-base/ 998 – Inside The Base
/2025/02/02/999-drill-truck/ 999 – Drill Truck
/2025/02/05/1000-space-origin-crystals-at-last/ 1000 – Space Origin Crystals At Last
/2025/02/09/1001-space-worm/ 1001 – Space Worm
/2025/02/12/1002-jackpot/ 1002 – Jackpot
/2025/02/15/1003-hasty-escape/ 1003 – Hasty Escape
/2025/02/18/1004-misunderstanding/ 1004 – Misunderstanding
/2025/02/22/1005-the-generals-turning-pale/ 1005 – The Generals Turning Pale
/2025/02/26/1006-celestial-dragon-planet/ 1006 – Playing Dirty
/2025/03/01/1007-celestial-dragon-planet/ 1007 – Celestial Dragon Planet
/2025/03/04/1008-divine-gate/ 1008 – Divine Gate
/2025/03/07/1009-legendary-dragon-knights/ 1009 – Legendary Dragon Knights
/2025/03/10/1010-trading-center/ 1010 – Trading Center
/2025/03/14/1011-liang-pu/ 1011 – Liang Pu
/2025/03/17/1012-lan-xuanyus-plan/ 1012 – Lan Xuanyu’s Plan
/2025/03/21/1013-small-profits/ 1013 – Small Profits
/2025/03/24/1014-abyssal-frost-demon-dragon/ 1014 – Abyssal Frost Demon Dragon
/2025/03/28/1015-higher-dragon/ 1015 – Higher Dragon
/2025/03/31/1016-auction/ 1016 – Auction
/2025/04/04/1017-huang-yuanlang/ 1017 – Huang Yuanlang
/2025/04/07/1018-i-am-just-me/ 1018 – I Am Just Me
/2025/04/10/1019-rainbow-gold/ 1019 – Rainbow Gold
/2025/04/13/1020-a-blank-sheet/ 1020 – A Blank Sheet
/2025/04/16/1021-two-hundred-millions/ 1021 – Two Hundred Millions
/2025/04/19/1022-meticulous-planning/ 1022 – Meticulous Planning
/2025/04/22/1023-striving-to-become-one-of-the-seven-shrek-monsters/ 1023 – Striving To Become One Of The Seven Shrek Monsters
/2025/04/25/1024-identity-secured/ 1024 – Identity Secured
/2025/04/27/1025-emerald-demon-warship-deployment/ 1025 – Emerald Demon Warship Deployment
/2025/04/30/1026-a-silent-beckoning/ 1026 – A Silent Beckoning
/2025/05/04/1027-scapegoat/ 1027 – Scapegoat
/2025/05/07/1028-return-to-the-fleet/ 1028 – Return To The Fleet
/2025/05/10/1029-report/ 1029 – Report
/2025/05/13/1030-explanation/ 1030 – Explanation
/2025/05/16/1031-excitation/ 1031 – Excitation
/2025/05/19/1032-returning-to-the-mother-planet/ 1032 – Returning To The Mother Planet
/2025/05/23/1033-eternal-sky-city/ 1033 – Eternal Sky City
/2025/05/26/1034-golden-ancient-tree-and-sea-god-pavilion/ 1034 – Golden Ancient Tree and Sea God Pavilion
/2025/05/29/1035-sea-god-pavilion-meeting/ 1035 – Sea God Pavilion Meeting
/2025/06/02/1036-a-streak-of-silver-light/ 1036 – A Streak Of Silver Light
/2025/06/06/1037-a-family-of-three/ 1037 – A Family Of Three
/2025/06/09/1038-enhancing-his-life-essence/ 1038 – Enhancing His Life Essence
/2025/06/12/1039-well-wait-for-him/ 1039 – We’ll Wait For Him
/2025/06/16/1040-pushing-to-breakthrough/ 1040 – Pushing To Breakthrough
/2025/06/19/1041-advancement-of-the-eternal-trees-life-essence/ 1041 – Advancement of The Eternal Tree’s Life Essence
/2025/06/22/1042-six-rings-mastery-of-space/ 1042 – Six Rings, Mastery of Space
/2025/06/25/1043-bloodline-furnace/ 1043 – Bloodline Furnace
/2025/06/29/1044-immortal-spirit-land/ 1044 – Immortal Spirit Land
/2025/07/02/1045-adults-dont-pick-sides-they-go-for-everything/ 1045 – Adults Don’t Pick Sides — They Go For Everything
/2025/07/05/1046-an-opportunity-for-the-plant-elders/ 1046 – An Opportunity For The Plant Elders
/2025/07/08/1047-tang-wulin-master-of-the-sea-god-pavilion/ 1047 – Tang Wulin, Master of the Sea God Pavilion
/2025/07/11/1048-not-the-leader/ 1048 – Not The Leader
/2025/07/14/1049-back-in-the-day-your-grandfather-taught-me-right-there/ 1049 – Back In The Day, Your Grandfather Taught Me Right There
/2025/07/17/1050-quadra-elemental-lightning/ 1050 – Quadra-Elemental Lightning
/2025/07/20/1051-nirvanic-divine-lightning/ 1051 – Nirvanic Divine Lightning
/2025/07/24/1053-creation-and-destruction/ 1052 – Creation And Destruction
/2025/07/27/1053-return-to-the-fleet/ 1053 – Return To The Fleet
/2025/07/30/1054-eighth-rank-skyfighter/ 1054 – Eighth Rank Skyfighter
/2025/08/02/1055-three-requests/ 1055 – Three Requests
/2025/08/05/1056-i-will-be-your-mount/ 1056 – I Will Be Your Mount
/2025/08/08/1057-decoration/ 1057 – Decoration
/2025/08/11/1058-wherever-you-are-well-be-there/ 1058 – Wherever You Are, We’ll Be There
/2025/08/15/1059-spring-has-come-for-the-plant-type-elder/ 1059 – Spring Has Come For The Plant-Type Elder
/2025/08/18/1060-back-to-fenglong-city/ 1060 – Back To Fenglong City
/2025/08/22/1061-space-origin-crystal-at-ten-times-the-price/ 1061 – Space Origin Crystal at Ten Times the Price
/2025/08/25/1062-meeting-the-city-lord/ 1062 – Meeting The City Lord
/2025/08/28/1063-huang-daoqi/ 1063 – Huang Daoqi
/2025/09/01/1064-the-dragons-secrets/ 1064 – The Dragons’ Secrets
/2025/09/04/1065-absorbing-dragon-force/ 1065 – Absorbing Dragon Force
/2025/09/07/1066-adoptive-daughter/ 1066 – Adoptive Daughter
/2025/09/10/1067-dragon-force-shackles/ 1067 – Dragon Force Shackles
/2025/09/13/1068-bai-xiuxius-suggestion/ 1068 – Bai Xiuxiu’s Suggestion
/2025/09/16/1069-you-must-go-into-that-realm/ 1069 – You Must Go Into That Realm
/2025/09/19/1070-eight-ring/ 1070 – Eight-Ring
/2025/09/23/1071-bai-xiuxius-origins/ 1071 – Bai Xiuxiu’s Origins
/2025/09/26/1072-huang-yuanlangs-intentions/ 1072 – Huang Yuanlang’s Intentions
/2025/09/29/1073-my-big-sister-is-even-stronger-than-me/ 1073 – My Big Sister Is Even Stronger Than Me
/2025/10/02/1074-peerless-beauty-lan/ 1074 – Peerless Beauty, Lan
/2025/10/06/1075-golden-dragon-king-avatar/ 1075 – Golden Dragon King Avatar
/2025/10/09/1076-hello-miss-lan/ 1076 – Hello, Miss Lan
/2025/10/12/1077-lan-xuanyu-absorbs-dragon-force/ 1077 – Lan Xuanyu Absorbs Dragon Force
/2025/10/15/1078-the-judgment-of-the-ink-tyrant-dragon-knight/ 1078 – The Judgment of the Ink Tyrant Dragon Knight
/2025/10/18/1079-crisis/ 1079 – Crisis
/2025/10/21/1080-only-the-two-of-us/ 1080 – Only The Two Of Us
/2025/10/25/1081-ink-tyrant-dragon-knight-luo-lan/ 1081 – Ink Tyrant Dragon Knight Luo Lan
/2025/10/28/1082-a-place-among-dragons/ 1082 – A Place Among Dragons
/2025/10/31/1083-dragon-force-tempering/ 1083 – Dragon Force Tempering
/2025/11/04/1084-bloodline-ignition/ 1084 – Bloodline Ignition
/2025/11/07/1085-the-effects-of-the-dragon-soul-fruit/ 1085 – The Effects of the Dragon Soul Fruit
/2025/11/10/1086-a-broader-application-of-the-body-tempering-method/ 1086 – A Broader Application of the Body-Tempering Method
/2025/11/13/1087-failed-attempt/ 1087 – Failed Attempt
/2025/11/16/1088-the-method-of-adaptation/ 1088 – A Way To Adapt The Method
/2025/11/19/1089-hunting-dragons/ 1089 – Hunting Dragons
/2025/11/22/1090-hunt-and-devour/ 1090 – Hunt and Devour
/2025/11/25/1091-successful-tempering/ 1091 – Successful Tempering
/2025/11/29/1092-tang-wulins-visit/ 1092 – Tang Wulin’s Visit
/2025/12/02/1093-gathering-of-the-sky-wings/ 1093 – Gathering of the Sky Wings
/2025/12/05/1094-second-dragon-hunt/ 1094 – Second Dragon Hunt
/2025/12/08/1095-daddy-dragon-is-here/ 1095 — Daddy Dragon Is Here
/2025/12/12/1096-crisis-and-opportunity/ 1096 – Crisis And Opportunity
/2025/12/15/1097-xuanyus-body-tempering/ 1097 – Xuanyu’s Body Tempering
/2025/12/18/1098-good-stuff/ 1098 – Good Stuff?
/2025/12/22/1099-divine-dragon-armor-dragon-spear/ 1099 – Divine Dragon Armor, Dragon Spear
/2025/12/25/1100-the-rising-dragon-competition-begins/ 1100 – The Rising Dragon Competition Begins
/2025/12/28/1101-dragon-god-rib-bone/ 1101 – Dragon God Rib Bone
/2025/12/31/1102-night-banquet/ 1102 – Night Banquet
/2026/01/03/1103-the-flying-dragon-chariot/ 1103 – The Flying Dragon Chariot
/2026/01/06/1104-rising-dragon-city/ 1104 – Rising Dragon City
/2026/01/09/1105-entering-the-city/ 1105 – Entering the City
/2026/01/12/1106-the-emerald-dragon/ 1106 – The Emerald Dragon
/2026/01/15/1107-a-grand-spectacle/ 1107 – A Grand Spectacle
/2026/01/19/1108-zhang-liang-ruixiao/ 1108 – Zhang Liang Ruixiao
/2026/01/22/1109-the-ascending-dragon-begins/ 1109 – The Ascending Dragon Begins
/2026/01/25/1110-thousand-dragon-flight/ 1110 – Thousand Dragon Flight
/2026/01/28/1111-the-dragon-gods-super-god-artifact/ 1111 – The Dragon God’s Super God Artifact
/2026/01/31/1112-the-top-rising-dragon/ 1112 – The Top Rising Dragon
/2026/02/03/1113-the-dragon-gods-glance/ 1113 – The Dragon God’s Glance
/2026/02/06/1114-body-transformation/ 1114 – Body Transformation
/2026/02/06/1115-the-ascension-concludes/ 1115 – The Ascension Concludes
/2026/02/09/1116-bai-xiuxius-tears/ 1116 – Bai Xiuxiu’s Tears
/2026/02/12/1117-im-your-mount-dragon-you-know/ 1117 – I’m Your Mount Dragon, You Know
/2026/02/15/1118-her-highness-the-honored-golden-dragon-princess/ 1118 – Her Highness, the Honored Golden Dragon Princess
/2026/02/18/1119-signing-the-master-servant-contract/ 1119 – Signing the Master–Servant Contract
/2026/02/21/1120-the-lizard-dragon/ 1120 – The Lizard Dragon
/2026/02/24/1121-mastery-of-technique/ 1121 – Mastery Of Technique
/2026/02/27/1122-the-golden-dragon-princess-whose-fame-shook-the-world/ 1122 – The Golden Dragon Princess Whose Fame Shook the World
/2026/03/02/1123-the-azure-blue-elephant-dragon-yu-jiu/ 1123 – The Azure-Blue Elephant Dragon Yu Jiu
/2026/03/05/1124-one-punch/ 1124 – One Punch
/2026/03/08/1125-shock/ 1125 – Shock
/2026/03/12/1126-consecutive-victories/ 1126 – Consecutive Victories
/2026/03/15/1127-entering-the-round-robin-stage/ 1127 – Entering the Round-Robin Stage
/2026/03/18/1128-the-thousand-year-contract/ 1128 – The Thousand-Year Contract
/2026/03/21/1129-dragon-marrow-and-dragon-crystal/ 1129 – Dragon Marrow And Dragon Crystal
/2026/03/24/1130-dont-come-in/ 1130 – Don’t Come In!
/2026/03/27/1131-the-power-of-the-dragon-crystal/ 1131 – The Power of the Dragon Crystal
/2026/03/30/1132-xiuxiu-refines-her-marrow/ 1132 – Xiuxiu Refines Her Marrow
/2026/04/02/1133-xuanyus-marrow-tempering/ 1133 – Xuanyu’s Marrow Tempering
/2026/04/06/1134-the-huangs-arrangements/ 1134 – The Huang’s Arrangements
/2026/04/09/1135-the-round-robin-begins/ 1135 – The Round Robin Begins!
/2026/04/12/1136-dragon-force-pillars/ 1136 – Dragon Force Pillars
/2026/04/15/1137-holy-light-dragon-knight/ 1137 – Holy Light Dragon Knight
/2026/04/18/1138-shadow-dragon/ 1138 – Shadow Dragon?
/2026/04/21/1139-terrifying-shockwaves/ 1139 – Terrifying Shockwaves
/2026/04/24/1140-god-exterminating-lightning-dragon-god-shock/ 1140 – God-Exterminating Lightning, Dragon God Shock
/2026/04/27/1141-i-surrender/ 1141 – I Surrender
/2026/04/30/1142-liquid-condensation/ 1142 – Liquid Condensation
/2026/05/03/1143-immortal-essence/ 1143 – Immortal Essence
/2026/05/06/1144-elder-shu-reborn/ 1144 – Elder Shu Reborn!
/2026/05/09/1145-round-two/ 1145 – Round Two
/2026/05/12/1146-corrosive-quirong/ 1146 – Corrosive Quirong
/2026/05/15/1147-the-ferocious-golden-dragon-princess/ 1147 – The Ferocious Golden Dragon Princess
/2026/05/18/1148-mediation/ 1148 – Mediation
/2026/05/21/1149-heaven-defying-dragon-knight/ 1149 – Heaven-Defying Dragon Knight
/2026/05/24/1150-coward/ 1150 – Coward
/2026/05/27/1151-lucky-goddess-bai-xiuxiu/ 1151 – Lucky Goddess Bai Xiuxiu
/2026/05/30/1152-fighting-the-earth-dragon/ 1152 – Fighting the Earth Dragon
/2026/06/02/1153-four-fights-four-wins/ 1153 – Four Fights, Four Wins
/2026/06/05/1154-the-anti-dragon-alliance/ 1154 – The Anti-Dragon Alliance
/2026/06/08/1155-lan-xuanyus-dream/ 1155 – Lan Xuanyu’s Dream
/2026/06/11/1156-prismatic-five-element-dragon/ 1156 – Prismatic Five-Element Dragon
/2026/06/14/1157-aerial-maneuvers/ 1157 – Aerial Maneuvers
/2026/06/17/1158-neither-side-wins/ 1158 – Neither Side Wins?
/2026/06/20/1159-the-furious-bai-xiuxiu/ 1159 – The Furious Bai Xiuxiu
/2026/06/23/1160-ironback-berserker-dragon/ 1160 – Ironback Berserker Dragon
/2026/06/26/1161-xiuxius-eighth-soul-skill/ 1161 – Xiuxiu‘s Eighth Soul Skill
/2026/06/29/1162-spiritual-manifestation/ 1162 – Spiritual Manifestation
/2026/07/02/1163-reaction-from-the-rising-dragon-platform/ 1163 – Reaction From the Rising Dragon Platform
/2026/07/05/1164-four-dragon-knights/ 1164 – Four Dragon Knights
/2026/07/08/1165-fearless/ 1165 – Fearless
/2026/07/11/1166-the-powerful-xu-yanmo/ 1166 – The Powerful Xu Yanmo!
/2026/07/14/1167-six-winged-radiant-dragon/ 1167 – Six-Winged Radiant Dragon!
/2026/07/17/1168-never-yield/ 1168 – Never Yield
/2026/07/20/1169-golden-dragon-prison-slaying-execution/ 1169 – Golden Dragon, Prison-Slaying Execution!
/2026/07/23/1170-he-did-it-on-purpose/ 1170 – He Did It on Purpose!
/2026/07/26/1171-four-dragon-knights-as-guardians/ 1171 – Four Dragon Knights as Guardians
/2026/07/29/tl-goldenlung/ 1172 – A Multicolored World!
/2026/08/01/1173-blessed-by-the-heavens/ 1173 – Blessed By The Heavens
/2026/08/04/1174-advancing-to-the-finals/ 1174 – Advancing to the Finals!
/2026/08/07/1175-preparations/ 1175 – Preparations
/2026/08/10/1176-qi-tianlongs-resolve/ 1176 – Qi Tianlong’s Resolve!
/2026/08/13/1177-the-seven-dragon-knights/ 1177 – The Seven Dragon Knights!
/2026/08/16/1178-the-knockout-tournament-begins/ 1178 – The Knockout Tournament Begins
/2026/08/19/1179-the-phoenix-perching-on-the-parasol-tree-guiding-technique/ 1179 – The Phoenix Perching on the Parasol Tree Guiding Technique
/2026/08/22/1180-the-mighty-power-of-the-fire-dragon-king/ 1180 – The Mighty Power of the Fire Dragon King
/2026/08/25/1181-cloudwater-city-the-water-dragon-clan/ 1181 – Cloudwater City, the Water Dragon Clan
/2026/08/28/1182-thunder-and-lightning-interweave/ 1182 – Thunder and Lightning Interweave
/2026/08/31/1183-martial-soul-fusion-skill-deep-blue-gaze/ 1183 – Martial Soul Fusion Skill, Deep Blue Gaze
/2026/09/03/1184-spaceborne-clan-dragonification/ 1184 – Spaceborne Clan Dragonification
/2026/09/06/1185-heavenly-demon-dance-heavenly-mystery/ 1185 – Heavenly Demon Dance, Heavenly Mystery
/2026/09/09/1186-top-eight-prize/ 1186 – Top Eight Prize
/2026/09/12/1187-anticipating-the-sea-gods-fate-matchmaking-event/ 1187 – Anticipating the Sea God’s Fate Matchmaking Event
/2026/09/15/1188-battling-tang-lengxuan/ 1188 – Battling Tang Lengxuan
/2026/09/18/1189-turnaround/ 1189 – Turnaround
/2026/09/21/1190-enhanced-elemental-stripping/ 1190 – Enhanced Elemental Stripping
/2026/09/24/1191-top-four/ 1191 – Top Four
/2026/09/27/1192-the-seventh-fleet-is-observing/ 1192 – The Seventh Fleet Is Observing?
/2026/09/30/1193-the-finals-reward/ 1193 – The Final’s Reward
/2026/10/03/1194-if-i-win-you-marry-me-if-i-lose-i-marry-you/ 1194 – If I Win, You Marry Me; If I Lose, I Marry You
/2026/10/06/1195-eighteen-dragon-knights-arrive-together/ 1195 – Eighteen Dragon Knights Arrive Together
/2026/10/09/1196-the-final-begins/ 1196 – The Final Begins
/2026/10/12/1197-the-mighty-qi-tianlong/ 1197 – The Mighty Qi Tianlong
/2026/10/15/1198-reversing-heaven-and-earth-inverting-yin-and-yang/ 1198 – Reversing Heaven and Earth, Inverting Yin and Yang
/2026/10/18/1199-blood-dragon-body-detonation-art/ 1199 – Blood Dragon Body Detonation Art
/2026/10/21/1200-we-won/ 1200 – We Won
/2026/10/24/1201-dragon-chief/ 1201 – Dragon Champion
/2026/10/27/1202-evading-the-sharp-edge/ 1202 – Evading the Sharp Edge
/2026/10/30/1203-preparing-to-go-home/ 1203 – Preparing to Go Home
/2026/11/02/1204-the-dragon-knights-success/ 1204 – The Dragon Knights’ Success?
/2026/11/05/1205-leaving-celestial-dragon-planet/ 1205 – Leaving Celestial Dragon Planet
/2026/11/08/1206-distribution/ 1206 – Distribution
/2026/11/11/1207-a-substantive-post/ 1207 – A Substantive Post?
/2026/11/14/1208-return/ 1208 – Return
/2026/11/17/1209-back-to-sky-city/ 1209 – Back to Sky City
/2026/11/20/1210-the-sea-god-pavilion-meeting-convenes-again/ 1210 – The Sea God Pavilion Meeting Convenes Again
/2026/11/23/1211-recounting/ 1211: Recounting
/2026/11/26/1212-not-letting-him-go-back/ 1212 – Not Letting Him Go Back?
/2026/11/29/1213-dad/ 1213 – Dad
]==]
local categoryPath = "/category/douluo-dalu-4/"
local function addChapter(rows, link, title)
    link = shrinkURL(link):gsub("[?#].*$", "")
    local date, slug = link:match("^/(%d%d%d%d/%d%d/%d%d)/([^/]+)/?$")
    if not date then return end
    local number = chapterNumberFor({ slug = slug }, title)
    if not number or number < firstGoldSilverChapter then return end
    if not rows[number] then
        rows[number] = {
            number = number, title = normaliseChapterTitle(title, number),
            link = "/" .. date .. "/" .. slug .. "/", release = date:gsub("/", "-")
        }
    end
    return rows[number].link
end

local function loadArchive(known)
    local rows = {}
    for page = 1, 100 do
        local path = categoryPath
        if page > 1 then path = path .. "page/" .. page .. "/" end
        local doc = Document(fetch(baseURL .. path, "DD4 archive p" .. page))
        local links = doc:select("article.category-douluo-dalu-4 .post-title a, article.category-douluo-dalu-4 .entry-title a")
        local overlap = false
        for i = 0, links:size() - 1 do
            local anchor = links:get(i)
            local link = addChapter(rows, anchor:attr("href"), anchor:text())
            if link and known[link] then overlap = true end
        end
        if overlap then return rows end
        if links:size() == 0 or not doc:selectFirst(".nav-previous a, a.next") then break end
    end
    error("DD4 archive did not reach known chapters", 0)
end

local function loadAPI(known)
    local rows = {}
    for page = 1, 50 do
        local data = decodeJSON(fetch(apiURL(page), "DD4 API p" .. page))
        local posts = data.posts or {}
        local overlap = false
        for _, post in ipairs(posts) do
            if isDD4Post(post) and post.URL then
                local link = addChapter(rows, post.URL, htmlToText(post.title))
                if link and known[link] then overlap = true end
            end
        end
        if overlap then return rows end
        if #posts < pageSize then break end
    end
    error("DD4 API did not reach known chapters", 0)
end

local function fetchChapterData()
    local rows, known = {}, {}
    for link, title in history:gmatch("(%S+) ([^\r\n]+)") do
        known[link] = true
        addChapter(rows, link, title)
    end
    -- Both paths start with the newest posts. Never merge a partial request.
    local ok, fresh = pcall(either, function() return loadArchive(known) end,
                         function() return loadAPI(known) end)
    if not ok then
        -- Keep the snapshot separate so that live corrections take priority.
        local recent = [==[
/2026/12/02/1214-space-energy-collection-system/ 1214 – Space Energy Collection System
/2026/12/05/1215-the-shrek-seven-monsters-leader/ 1215 – The Shrek Seven Monsters’ Leader
/2026/12/08/1216-mother-wake-up/ 1216 – Mother, Wake Up
/2026/12/10/1217-tang-wulins-analysis/ 1217 – Tang Wulin’s Analysis
/2026/12/13/1218-bracelet/ 1218 – Bracelet
/2026/12/16/1220-be-mentally-prepared/ 1220 – Be Mentally Prepared
/2026/12/19/1221-pressure-makes-diamonds/ 1221 – Pressure Makes Diamonds
/2026/12/22/1222-sea-gods-fate-on-sea-god-lake/ 1222 – Sea God’s Fate on Sea God Lake
]==]
        fresh = {}
        for path, title in recent:gmatch("(%S+) ([^\r\n]+)") do
            addChapter(fresh, path, title)
        end
    end
    for number, row in pairs(fresh) do rows[number] = row end
    for n, row in ipairs(earlyRows) do rows[n] = row end
    local ordered, chapters = {}, {}
    for _, row in pairs(rows) do ordered[#ordered + 1] = row end
    table.sort(ordered, function(a, b) return a.number < b.number end)
    for _, row in ipairs(ordered) do
        local item = NovelChapter { order = row.number, title = row.title, link = row.link }
        if row.release then item:setRelease(row.release) end
        chapters[#chapters + 1] = item
    end
    return AsList(chapters)
end

local function normaliseChapterHTML(html)
    -- Some Goldsilver posts put the entire chapter in one paragraph and use
    -- pairs of <br> tags for paragraph breaks. Shosetsu may flatten those
    -- breaks, so turn them into real paragraph elements before rendering.
    return (html or ""):gsub("<br%s*/?>%s*<br%s*/?>", "</p><p>")
end

local function renderChapter(html)
    local doc = Document('<div id="shosetsu-passage">' .. normaliseChapterHTML(html) .. "</div>")
    local content = doc:selectFirst("#shosetsu-passage")
    local junk = content:select("script, style, .sharedaddy, #jp-post-flair, .wp-block-buttons, .jp-relatedposts, .wpa, .wpcnt, .wordads-ad-wrapper, .post-navigation")
    for i = 0, junk:size() - 1 do junk:get(i):remove() end
    if #content:text() < 200 then error("chapter missing or incomplete", 0) end
    return pageOfElem(content)
end

local function readOpening(row)
    local function alternate()
        local doc = Document(fetch(row.alternate, "NovelPhoenix " .. row.number))
        local heading = doc:selectFirst("h1.chapter")
        local body = doc:selectFirst("#chapter-content")
        if not body or not heading or tonumber(heading:text():match("^Chapter%s+(%d+)")) ~= row.number then
            error("NovelPhoenix: wrong or missing chapter " .. row.number, 0)
        end
        local raw = body:html()
        -- Two pages append the next instalment after the voting/comments widget.
        if row.number == 19 then
            raw = raw:gsub("COMMENT FIRST%s*Rate this chapter.*$", "")
            raw = raw:gsub("<p>%s*Qiu Yuxin shifted in slight discomfort.*$", "")
        elseif row.number == 223 then
            raw = raw:gsub("<ul>.*$", ""):gsub("<i>1</i>", "")
            raw = raw:gsub("<p>%s*Instead of disturbing Lan Xuanyu.*$", "")
        elseif row.number == 122 then
            raw = raw:gsub("Yun Tianfan", "Yin Tianfan")
        end
        raw = raw:gsub("Please visit on our ReadNovelFull%.com", "")
                 :gsub("Read more new novels on ReadNovelFull%.com", "")
        -- The site sometimes leaves a paragraph as a bare text node after an ad.
        raw = raw:gsub("</p>(.-)<p>", function(mid)
            if mid:find("%S") then return "</p><p>" .. mid .. "</p><p>" end
            return "</p><p>"
        end)
        if #raw < 3000 or raw:find("Vote with Power Stone", 1, true) then
            error("NovelPhoenix: incomplete chapter " .. row.number, 0)
        end
        return renderChapter(raw)
    end
    if row.link == row.alternate then return alternate() end
    return either(function()
        local id = row.link:match("_(%d+)$")
        local doc = Document(fetch(row.link, "WebNovel " .. row.number))
        local block = doc:selectFirst("div#content-" .. id .. ", div.cha-words._font_" .. id)
        if not block or #block:text() < 3000 or doc:selectFirst(".cha-content._lock, div[class*=styles_locked_content]") then
            error("WebNovel: full chapter unavailable", 0)
        end
        local parts = {}
        local paragraphs = block:select("p")
        for i = 0, paragraphs:size() - 1 do
            parts[#parts + 1] = paragraphs:get(i):outerHtml()
        end
        return renderChapter(table.concat(parts))
    end, alternate)
end

local function parsePassage(chapterURL)
    local early = earlyByLink[((chapterURL or ""):gsub("[?#].*$", ""):gsub("/+$", ""))]
    if early then return readOpening(early) end
    local path = shrinkURL(chapterURL):gsub("[?#].*$", ""):gsub("/+$", "")
    if path:sub(1, 1) ~= "/" then path = "/" .. path end
    local slug = path:match("^/%d%d%d%d/%d%d/%d%d/([^/]+)$")
    if not slug then error("Gold Silver Translation: invalid chapter link") end
    return either(function()
        local doc = Document(fetch(baseURL .. path .. "/", "chapter page"))
        local content = doc:selectFirst("article .post-content, article .entry-content, article .wp-block-post-content")
        if not content then error("chapter page layout changed", 0) end
        return renderChapter(content:html())
    end, function()
        local data = decodeJSON(fetch(apiBase .. "slug:" .. slug .. "?fields=content", "chapter API"))
        return renderChapter(data.content)
    end)
end

local function parseNovel(_, loadChapters)
    local info = NovelInfo {
        title = "Douluo Dalu 4: Ultimate Fighting",
        imageURL = novelCoverURL,
        status = NovelStatus.PUBLISHING,
        description = "Chapters 1–44 use WebNovel with a NovelPhoenix backup. Chapters 45–268 use NovelPhoenix. Gold Silver Translation continues from 269. If WordPress is unavailable, the saved list runs through 1222 (22 Dec 2026), excluding 1219. Chapter text requires a connection unless downloaded."
    }

    if loadChapters then
        info:setChapters(fetchChapterData())
    end

    return info
end

local function listing()
    return {
        Novel {
            title = "Douluo Dalu 4: Ultimate Fighting",
            link = chapterListURL,
            imageURL = novelCoverURL
        }
    }
end

return {
    id = id,
    name = "Gold Silver Translation",
    baseURL = baseURL,
    imageURL = "https://goldsilvertranslation.wordpress.com/favicon.ico",
    hasCloudFlare = false,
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
