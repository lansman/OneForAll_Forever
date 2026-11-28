-- Run from the repository root: lua tests/ru_locale.lua
local function check(client, saved, expected)
  GetLocale = function() return client end
  OneForAllDB = saved and {language = saved} or {}
  local event, frame
  CreateFrame = function()
    frame = {RegisterEvent = function() end, UnregisterEvent = function() end}
    function frame:SetScript(_, callback) event = callback end
    return frame
  end
  local ofa = {}
  for _, file in ipairs({"Locale.lua", "ruRU.lua", "Names_ruRU.lua"}) do
    assert(loadfile("OneForAll/Locales/" .. file))("OneForAll", ofa)
  end
  event(frame, "ADDON_LOADED", "OneForAll")
  assert(ofa.Language() == expected)
  assert(ofa.L["Hunter Pets"] == (expected == "ruRU" and "Питомцы охотника" or "Hunter Pets"))
  assert(ofa.L["Unknown text"] == "Unknown text")
  assert(ofa.ClientTexts() == (client == "ruRU" and expected == "ruRU"))
  assert(OneForAllDB.language == saved)
end
check("ruRU", nil, "ruRU")
check("ruRU", "enUS", "enUS")
check("enUS", nil, "enUS")
check("enUS", "ruRU", "ruRU")
print("ruRU defaults and manual language choices pass")
