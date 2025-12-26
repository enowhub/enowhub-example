--[[
    Game1 Functions Index
    
    This file exports all available functions.
    Each function is organized by category.
]]

local Functions = {}

-- Import individual function modules
Functions.Farm = require(script.Parent.farm)
Functions.Combat = require(script.Parent.combat)
Functions.Teleport = require(script.Parent.teleport)
Functions.Collect = require(script.Parent.collect)

-- Export all functions
return Functions
