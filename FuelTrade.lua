require("Helpers")

--------------- CONFIG ---------------
-- Set these values for your setup.
--
-- character:
--   The character group to process.
--
-- world:
--   The world containing that character group.
--
-- characterOffset:
--   0 = start from the first character
--   1 = skip the first character
--   etc.
--
-- Add your character names and housing locations
-- to the character sets below.

local config = {
  character = "character name",
  world = "world name",

  characterOffset = 0,

  fuelId = 10155,
  fuelQuantity = 0,

  -- Examples: "fc", "home", or "" (any lifestream commands)
  lifestreamCommand = ""
}

--------------- Id to World ---------------
-- Add additional worlds here.

local worldLookup = {
  [407] = "Maduin",
  [408] = "Cuchulainn",
  [409] = "Kraken",
  [410] = "Rafflesia",
  [411] = "Golem"
}

--------------- World to Id ---------------
-- Add additional worlds here.

local idLookup = {
  ["Maduin"] = 407,
  ["Cuchulainn"] = 408,
  ["Kraken"] = 409,
  ["Rafflesia"] = 410,
  ["Golem"] = 411
}

--------------- Character Sets ---------------

-- Replace these example characters with your own.
--
-- name = the character's exact name
-- world = the character's world
-- district = the housing district
-- ward = the housing ward
-- plot = the housing plot

local cuchulainnExampleCharacters = {
  { name = "Example One",   world = "Cuchulainn", district = "Goblet", ward = 1, plot = 1 },
  { name = "Example Two",   world = "Cuchulainn", district = "Goblet", ward = 1, plot = 2 },
  { name = "Example Three", world = "Cuchulainn", district = "Goblet", ward = 1, plot = 3 },
}

-- You can add more character groups to the same world.
--
-- local cuchulainnAltCharacters = {
--   { name = "Example Four", world = "Cuchulainn", district = "Lavender Beds", ward = 2, plot = 1 },
-- }

-- You can also add additional worlds.
--
-- local golemExampleCharacters = {
--   { name = "Example Four", world = "Golem", district = "Empyreum", ward = 1, plot = 1 },
-- }

--------------- Character Sets by World ---------------

local characterSets = {
  Cuchulainn = {
    example = cuchulainnExampleCharacters,

    -- alt = cuchulainnAltCharacters,
  },

  -- Golem = {
  --   example = golemExampleCharacters,
  -- },
}

--------------- MAIN ---------------
local worldCharacters = characterSets[config.world]

if not worldCharacters then
  Echo("Unknown world: " .. tostring(config.world))
  return
end

local characters = worldCharacters[config.character]

if not characters then
  Echo("Unknown character set: " .. tostring(config.character))
  return
end

for i = 1 + config.characterOffset, #characters do
  local char = characters[i]
  local charName = char.name
  local charWorld = char.world
  local charDistrict = char.district
  local charWard = "w" .. char.ward
  local charPlot = "p" .. char.plot

  if CurrentWorld() ~= idLookup[charWorld] then
    Lifestream(charWorld)
  end

  Lifestream(charDistrict .. " " .. charWard .. " " .. charPlot)
  DropboxSetItemQuantity(config.fuelId, false, config.fuelQuantity)
  FocusTarget(charName)
  MoveToTarget(charName)
  BeginTradingQueue()
  WaitForDropBox()
end

Lifestream(config.lifestreamCommand)