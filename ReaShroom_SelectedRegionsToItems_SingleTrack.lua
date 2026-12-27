-- Bootstrap
local sep = package.config:sub(1, 1)
local script_path = ({reaper.get_action_context()})[2]:match("(.*" .. sep .. ")")
package.path = script_path .. "Lib" .. sep .. "?.lua;" .. package.path

-- Dependency
package.loaded["ReaShroom_RegionsToItems_Module"] = nil
local RtI = require("ReaShroom_RegionsToItems_Module")

RtI.RegionsToItems({ selectedOnly = true, singleTrack = true })
