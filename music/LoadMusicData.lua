local _, ns = ...

local musicLibrary = {
    {
        name = "Classic",
        categories = {
            { name = "Zones & Regions",     songs = ns.classicZoneSongs },
            { name = "Cities & Hubs",       songs = ns.classicCitySongs },
            { name = "Dungeons & Raids",    songs = ns.classicDungeonSongs },
            { name = "Taverns & Inns",      songs = ns.classicTavernSongs },
            { name = "Cinematics",          songs = ns.classicCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.classicPvpSongs },
            { name = "Musical Moments",     songs = ns.classicMomentSongs },
            { name = "World Events",        songs = ns.classicEventSongs },
        }
    },
    {
        name = "The Burning Crusade",
        categories = {
            { name = "Zones & Regions",  songs = ns.tbcZoneSongs },
            { name = "Cities & Hubs",    songs = ns.tbcCitySongs },
            { name = "Dungeons & Raids", songs = ns.tbcDungeonSongs },
            { name = "Cinematics",       songs = ns.tbcCinematicSongs },
            { name = "World Events",     songs = ns.tbcEventSongs },
        }
    },
    {
        name = "Wrath of the Lich King",
        categories = {
            { name = "Zones & Regions",     songs = ns.wrathZoneSongs },
            { name = "Cities & Hubs",       songs = ns.wrathCitySongs },
            { name = "Dungeons & Raids",    songs = ns.wrathDungeonSongs },
            { name = "Cinematics",          songs = ns.wrathCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.wrathPvpSongs },
            { name = "Musical Moments",     songs = ns.wrathMomentSongs },
        }
    },
    {
        name = "Cataclysm",
        categories = {
            { name = "Zones & Regions",  songs = ns.cataZoneSongs },
            { name = "Cities & Hubs",    songs = ns.cataCitySongs },
            { name = "Dungeons & Raids", songs = ns.cataDungeonSongs },
            { name = "Cinematics",       songs = ns.cataCinematicSongs },
            { name = "Musical Moments",  songs = ns.cataMomentSongs },
            { name = "World Events",     songs = ns.cataEventSongs },
            { name = "Other",            songs = ns.cataOtherSongs },
        }
    },
    {
        name = "Mists of Pandaria",
        categories = {
            { name = "Zones & Regions",     songs = ns.mopZoneSongs },
            { name = "Dungeons & Raids",    songs = ns.mopDungeonSongs },
            { name = "Taverns & Inns",      songs = ns.mopTavernSongs },
            { name = "Cinematics",          songs = ns.mopCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.mopPvpSongs },
            { name = "Musical Moments",     songs = ns.mopMomentSongs },
            { name = "World Events",        songs = ns.mopEventSongs },
            { name = "Other",               songs = ns.mopOtherSongs },
        }
    },
    {
        name = "Warlords of Draenor",
        categories = {
            { name = "Zones & Regions",  songs = ns.wodZoneSongs },
            { name = "Cities & Hubs",    songs = ns.wodCitySongs },
            { name = "Dungeons & Raids", songs = ns.wodDungeonSongs },
            { name = "Cinematics",       songs = ns.wodCinematicSongs },
            { name = "Musical Moments",  songs = ns.wodMomentSongs },
            { name = "Other",            songs = ns.wodOtherSongs },
        }
    },
    {
        name = "Legion",
        categories = {
            { name = "Zones & Regions",  songs = ns.legionZoneSongs },
            { name = "Cities & Hubs",    songs = ns.legionCitySongs },
            { name = "Dungeons & Raids", songs = ns.legionDungeonSongs },
            { name = "Cinematics",       songs = ns.legionCinematicSongs },
            { name = "Musical Moments",  songs = ns.legionMomentSongs },
            { name = "World Events",     songs = ns.legionEventSongs },
            { name = "Other",            songs = ns.legionOtherSongs },
        }
    },
    {
        name = "Battle for Azeroth",
        categories = {
            { name = "Zones & Regions",     songs = ns.bfaZoneSongs },
            { name = "Cities & Hubs",       songs = ns.bfaCitySongs },
            { name = "Dungeons & Raids",    songs = ns.bfaDungeonSongs },
            { name = "Taverns & Inns",      songs = ns.bfaTavernSongs },
            { name = "Cinematics",          songs = ns.bfaCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.bfaPvpSongs },
            { name = "Musical Moments",     songs = ns.bfaMomentSongs },
            { name = "Other",               songs = ns.bfaOtherSongs },
        }
    },
    {
        name = "Shadowlands",
        categories = {
            { name = "Zones & Regions",     songs = ns.slZoneSongs },
            { name = "Cities & Hubs",       songs = ns.slCitySongs },
            { name = "Dungeons & Raids",    songs = ns.slDungeonSongs },
            { name = "Cinematics",          songs = ns.slCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.slPvpSongs },
            { name = "Musical Moments",     songs = ns.slMomentSongs },
            { name = "World Events",        songs = ns.slEventSongs },
            { name = "Other",               songs = ns.slOtherSongs },
        }
    },
    {
        name = "Dragonflight",
        categories = {
            { name = "Zones & Regions",  songs = ns.dfZoneSongs },
            { name = "Cities & Hubs",    songs = ns.dfCitySongs },
            { name = "Dungeons & Raids", songs = ns.dfDungeonSongs },
            { name = "Taverns & Inns",   songs = ns.dfTavernSongs },
            { name = "Cinematics",       songs = ns.dfCinematicSongs },
            { name = "World Events",     songs = ns.dfEventSongs },
            { name = "Other",            songs = ns.dfOtherSongs },
        }
    },
    {
        name = "The War Within",
        categories = {
            { name = "Zones & Regions",  songs = ns.twwZoneSongs },
            { name = "Cities & Hubs",    songs = ns.twwCitySongs },
            { name = "Dungeons & Raids", songs = ns.twwDungeonSongs },
            { name = "Taverns & Inns",   songs = ns.twwTavernSongs },
            { name = "Cinematics",       songs = ns.twwCinematicSongs },
            { name = "Musical Moments",  songs = ns.twwMomentSongs },
            { name = "World Events",     songs = ns.twwEventSongs },
            { name = "Other",            songs = ns.twwOtherSongs },
        }
    },
    {
        name = "Midnight",
        categories = {
            { name = "Zones & Regions",  songs = ns.midnightZoneSongs },
            { name = "Cities & Hubs",    songs = ns.midnightCitySongs },
            { name = "Dungeons & Raids", songs = ns.midnightDungeonSongs },
            { name = "Taverns & Inns",   songs = ns.midnightTavernSongs },
            { name = "Cinematics",       songs = ns.midnightCinematicSongs },
            { name = "Musical Moments",  songs = ns.midnightMomentSongs },
            { name = "World Events",     songs = ns.midnightEventSongs },
            { name = "Other",            songs = ns.midnightOtherSongs },
        }
    },
    {
        name = "Classic (Other Versions)",
        categories = {
            { name = "Zones & Regions",     songs = ns.extraZoneSongs },
            { name = "Cities & Hubs",       songs = ns.extraCitySongs },
            { name = "Dungeons & Raids",    songs = ns.extraDungeonSongs },
            { name = "Taverns & Inns",      songs = ns.extraTavernSongs },
            { name = "Cinematics",          songs = ns.extraCinematicSongs },
            { name = "PvP & Battlegrounds", songs = ns.extraPvpSongs },
            { name = "Musical Moments",     songs = ns.extraMomentSongs },
            { name = "World Events",        songs = ns.extraEventSongs },
            { name = "Other",               songs = ns.extraOtherSongs },
        }
    },
}

ns.expansionSubCategoryNodes = {}

local function hasSongs(category)
    return category.songs and #category.songs > 0
end

local function addCategory(expNode, expansionName, category)
    local catNode = expNode:Insert({ ButtonText = category.name })
    catNode:SetCollapsed(true)
    ns.expansionSubCategoryNodes[expansionName][category.name] = catNode

    for _, songData in ipairs(category.songs) do
        catNode:Insert(songData)
    end
end

local function addExpansion(expansion)
    local expNode
    for _, category in ipairs(expansion.categories) do
        if hasSongs(category) then
            if not expNode then
                expNode = ns.musicDataProvider:Insert({ ButtonText = expansion.name })
                expNode:SetCollapsed(true)
                ns.expansionSubCategoryNodes[expansion.name] = {}
            end
            addCategory(expNode, expansion.name, category)
        end
    end
end

for _, expansion in ipairs(musicLibrary) do
    addExpansion(expansion)
end
