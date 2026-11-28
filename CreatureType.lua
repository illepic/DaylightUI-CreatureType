-- Creature Type: an extra text for Daylight UI's unit frames that says what a unit is.
-- A mob shows its creature type (Demon, Undead, Beast...), a player their race.
--
-- Players add it like any other extra text: Unit Frames > Target > Design mode > Add piece,
-- then pick "Creature type or race". The settings (which types to show) sit on the same page.
-- Built only on Daylight UI's public API (DaylightUI/API.md): AddText and AddOptionsGroup.
--
-- Copyright (C) 2026 Garreth Stonecrash
-- Licensed under the GNU General Public License v3.0 or later. See LICENSE.

local NAME = "CreatureType"

-- The creature types with a switch, in the order the settings list them. id: the game's
-- number for the type (UnitCreatureType's second value), which is what the text checks, so
-- it works in every language. key: its saved setting. label: the switch's name.
local TYPES = {
    { id = 1, key = "beast", label = "Beast" },
    { id = 8, key = "critter", label = "Critter" },
    { id = 3, key = "demon", label = "Demon" },
    { id = 2, key = "dragonkin", label = "Dragonkin" },
    { id = 4, key = "elemental", label = "Elemental" },
    { id = 5, key = "giant", label = "Giant" },
    { id = 7, key = "humanoid", label = "Humanoid" },
    { id = 9, key = "mechanical", label = "Mechanical" },
    { id = 6, key = "undead", label = "Undead" },
}
local NOT_SPECIFIED = 10   -- the game's type for a mob with none: no text

-- Each type's setting key, by its id.
local keyOf = {}
for _, t in ipairs(TYPES) do keyOf[t.id] = t.key end

local plugin = DaylightUI:RegisterPlugin(NAME, {
    needs = { 1, 3 },   -- extra texts and settings on Daylight UI's pages
    color = "b388e8",   -- its section's color in the options window
    short = "Type",
    blurb = "A mob's creature type or a player's race, as an extra text.",
})
if plugin.off then return end   -- Daylight UI is too old: it has already said so in chat

-- Every type is shown until the player turns it off.
local defaults = { race = true }
for _, t in ipairs(TYPES) do defaults[t.key] = true end
DaylightUI:RegisterModule(NAME, { plugin = NAME, label = "Creature Type", defaults = defaults })

local API = DaylightUI.API
local me = API.For(NAME)

local function wanted(key)
    return API.GetSetting(NAME, key) ~= false
end

-- Whether a mob's type (by id) should show. A type without a switch (Totem, Non-combat Pet)
-- always shows; a secret id can't be checked, so its type shows as well.
local function typeWanted(id)
    if issecretvalue(id) then return true end
    if id == NOT_SPECIFIED then return false end
    local key = keyOf[id]
    return key == nil or wanted(key)
end

me.AddText("type", {
    label = "Creature type or race",
    on = { "identity" },   -- redrawn whenever the frame shows a new unit
    sample = "Demon",
    text = function(unit)
        local isPlayer = UnitIsPlayer(unit)
        if issecretvalue(isPlayer) then return nil end
        if isPlayer then
            if not wanted("race") then return nil end
            return (UnitRace(unit))
        end
        -- kind: the type's name in the player's language, only ever shown. id: its number.
        local kind, id = UnitCreatureType(unit)
        if (not issecretvalue(kind) and kind == nil) or not typeWanted(id) then return nil end
        return kind
    end,
})

-- The settings, on the Target page's Text tab: one switch per type, and one for players' race.
-- A plugin's group takes the tab of the group it follows, so it goes right after "Text".
local items = {}
for _, t in ipairs(TYPES) do
    items[#items + 1] = { type = "toggle", key = t.key, label = t.label, default = true }
end
items[#items + 1] = { type = "toggle", key = "race", label = "Players' race", default = true,
    desc = "A player's race, like Dwarf or Orc." }

me.AddOptionsGroup("UnitFrames.target", {
    label = "Creature type",
    desc = "Which ones the Creature type or race text shows. Turn off the rest to see only what matters to you, "
        .. "like Demon and Undead for Exorcism. A change shows on your next target.",
    items = items,
}, "Text")
