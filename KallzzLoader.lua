
--[[
    KALLZZ MULTI GAME LOADER
    Version: 1.0
    Key System: None
]]

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")

local ROUTES = {
    [6739698191] = "Distrik Kekerasan",
    [93978595733734] = "Distrik Kekerasan",
    [9245727061] = "Distrik Kekerasan",

    [3541611379] = "TowerDefenseX",
    [9503261072] = "TowerDefenseX",
    [11739766412] = "TowerDefenseX",

    [1451439645] = "King Legacy",
    [4520749081] = "King Legacy",
    [6381829480] = "King Legacy",
    [15759515082] = "King Legacy",

    [66654135] = "Murder Mystery 2",
    [142823291] = "Murder Mystery 2",

    [10775400864] = "South Native",
    [129481103505596] = "South Native",

    [9926275858] = "Grimwilds",
    [131265944306448] = "Grimwilds",
    [80862109700822] = "Grimwilds",
}

local function log(message)
    print("[Kallzz] " .. tostring(message))
end

local gameName = ROUTES[game.PlaceId]
    or ROUTES[game.GameId]

if not gameName then
    log("Game tidak didukung.")
    return
end

_G.KallzzLoaderState =
    _G.KallzzLoaderState or {}

if _G.KallzzLoaderState[gameName] then
    log("Loader sudah berjalan.")
    return
end

_G.KallzzLoaderState[gameName] = true

log("Game terdeteksi: " .. gameName)
log("Kallzz Loader berhasil dijalankan.")
log("Tidak ada pemeriksaan key.")
