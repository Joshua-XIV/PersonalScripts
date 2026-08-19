import ("System.Numerics")
local Worlds = require("Worlds")

function BeginTradingQueue()
  IPC.Dropbox.BeginTradingQueue()
end

function CharacterSafeWait()
  Echo("Wait for Char Swap")
  Wait(3)
  Command("waitaddon", "NamePlate<maxwait 600>")
  WaitForLifestream()
  Wait(5)
end

function Command(command, message)
  yield("/" .. command .. " " .. message)
end

function CurrentWorld()
  return Entity.Player.CurrentWorld
end

function DropboxSetItemQuantity(id, hq, quantity)
  IPC.Dropbox.SetItemQuantity(id, hq, quantity)
end

function Echo(message)
  Command("echo", message)
end

function FocusTarget(targetName)
  Target(targetName)
  Wait(1)
  while not Entity.FocusTarget or Entity.FocusTarget.Name ~= targetName do
    Command("focustarget", "<t>")
    Wait(1)
  end
end

function GetCharacterName(world)
  if Entity.Player and Entity.Player.Name then
    if world then
      return Entity.Player.Name .. "@" .. Worlds.worldLookup[Entity.Player.HomeWorld]
    end
    return Entity.Player.Name
  end
  return false
end

function GetGil()
  return GetItemCount(1)
end

function GetItemCount(itemId)
  return Inventory.GetItemCount(itemId)
end

function GetObjectPos(name)
  local entity = Entity.GetEntityByName(name)
  if entity then
    return entity.Position.X, entity.Position.Y, entity.Position.Z
  end
  return nil, nil, nil
end

function GetZoneId()
 return Svc.ClientState.TerritoryType
end

function HomeWorldSelf()
  return Entity.Player.HomeWorld
end

function Lifestream(message)
  Command("li", message)
  Wait(1)
  WaitForLifestream()
end

function MoveToTarget(targetName, dist, fly)
  local dist = dist or 2
  local fly = fly or false

  local xPos, yPos, zPos = GetObjectPos(targetName)
  if xPos and yPos and zPos then
    PathfindAndMoveTo(xPos, yPos, zPos, fly)
  else
    Echo("Unable to pathfind: " .. targetName .. " not loaded.")
  end

  while Player.IsMoving or IPC.vnavmesh.PathfindInProgress() do
    if Entity.Target.DistanceTo < dist then
      Command("vnav", "stop")
    end
    Wait(0.1)
  end
  Echo("Moved To Player")
  Wait(1)
end

function PathfindAndMoveTo(x, y, z, fly)
  IPC.vnavmesh.PathfindAndMoveTo(Vector3(x,y,z), fly)
end

function Target(targetName)
  Command("target", targetName)
  while not Entity.Target or Entity.Target.Name ~= targetName do
    Command("target", targetName)
    Wait(1)
  end
end

function Wait(seconds)
  Command("wait", seconds)
end

function WaitForDropBox()
  Echo("Waiting on Dropbox")
  while IPC.Dropbox.IsBusy() do
    Wait(1)
  end
  Echo("Dropbox completed")
end

function WaitForLifestream()
  Echo("Waiting on lifestream")
  while IPC.Lifestream.IsBusy() do
    Wait(1)
  end
  Echo("Lifestream completed")
end