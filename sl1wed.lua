-- 🛑 ANTI LOOP (loader)
if shared.SL1WED_LOADER then return end
shared.SL1WED_LOADER = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- 🔑 KEY
local key = (getgenv and getgenv().script_key) or nil
if not key then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

-- 📥 KEYS (repo 1)
local okKeys, rawKeys = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/keyslua/main/keys.lua")
end)
if not okKeys then
    LocalPlayer:Kick("Key system error.")
    return
end

local f = loadstring(rawKeys)
if not f then
    LocalPlayer:Kick("Key load error.")
    return
end

local okTbl, keys = pcall(f)
if not okTbl or type(keys) ~= "table" then
    LocalPlayer:Kick("Invalid key data.")
    return
end

-- ✅ CHECK
if not keys[key] then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

print("KEY OK ✅")

-- 📥 SCRIPT (repo 2)
local okScript, rawScript = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/fullsl1wedlua/main/sl1wed.lua")
end)
if not okScript then
    LocalPlayer:Kick("Script load error.")
    return
end

local scriptFunc = loadstring(rawScript)
if not scriptFunc then
    LocalPlayer:Kick("Script compile error.")
    return
end

local okRun, err = pcall(scriptFunc)
if not okRun then
    warn(err)
    LocalPlayer:Kick("Script runtime error.")
end
