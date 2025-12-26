--[[
    Game1 Tabs Index
    
    This file exports all UI tabs.
]]

local Tabs = {}

-- Import individual tab modules
Tabs.Main = require(script.Parent.main)
Tabs.Farm = require(script.Parent.farm)
Tabs.Combat = require(script.Parent.combat)
Tabs.Teleport = require(script.Parent.teleport)
Tabs.Settings = require(script.Parent.settings)

-- Export all tabs
return Tabs
