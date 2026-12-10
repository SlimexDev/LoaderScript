-- [GameId] = { Name, KeyFiles = extra saved-key files }. The loader core (served by the key server)
-- gets every game script from /api/load and reads only KeyFiles here: never drop an entry.
local Games = {
    [10769787444] = { Name = "ABOVE" },
    [10769552054] = { Name = "Urban Reload", KeyFiles = { "SlimeHub/UrbanReload/key.txt" } },
    [10767494536] = { Name = "Hike For Eggs" },
    [10766972131] = { Name = "Throw Food For Animals" },
    [10772281976] = { Name = "Unstable SMP FFA" },
    [7174773198] = { Name = "Vox Seas" },
    [10775182046] = { Name = "Throw a seed" },
    [10774784939] = { Name = "Shoot Arrows For Animals" },
    [10778033190] = { Name = "Anime Champions X" },
    [10774046818] = { Name = "Operation Z-Day Missions" },
    [10776692342] = { Name = "Snipe For Animals" },
    [10761799890] = { Name = "Anime Zombie Arena" },
    [10774948213] = { Name = "Zombie Castle Defense" },
    [7671049560] = { Name = "The Forge" },
    [10774649708] = { Name = "Chop a Tree and Grow an Egg" },
}

local ok, core = pcall(function()
    return loadstring(game:HttpGet("https://slimehub-key.slimehub-keysystem.workers.dev/hub/loader.lua"))()
end)
if ok and type(core) == "function" then
    core(Games)
else
    warn("[Slime Hub] Could not load the loader core: " .. tostring(core))
end
