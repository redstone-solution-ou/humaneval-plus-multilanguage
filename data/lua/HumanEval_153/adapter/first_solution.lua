local M = {}

-- Returns the number of uppercase letters minus the number of lowercase letters.
local function strength(name)
  local _, upper = name:gsub("%u", "")
  local _, lower = name:gsub("%l", "")
  return upper - lower
end

--- Finds the strongest extension of a class.
--
-- You are given the name of a class (a string) and a list of extensions.
-- The extensions are to be used to load additional classes to the class.
-- The strength of an extension is CAP - SM, where CAP is the number of
-- uppercase letters in the extension's name, and SM is the number of
-- lowercase letters in the extension's name.
--
-- Find the strongest extension and return a string in this format:
-- ClassName.StrongestExtensionName.
-- If two or more extensions have the same strength, choose the one that
-- comes first in the list.
--
-- For example, given "Slices" as the class and the extensions
-- {"SErviNGSliCes", "Cheese", "StuFfed"}, return "Slices.SErviNGSliCes",
-- since "SErviNGSliCes" is the strongest extension (its strength is -1).
--
-- Example:
--   M.strongest_extension("my_class", {"AA", "Be", "CC"}) --> "my_class.AA"
--
-- @param class_name string: the name of the class
-- @param extensions string[]: the names of the extensions (not empty)
-- @return string: the class name and the strongest extension, joined by "."
function M.strongest_extension(class_name, extensions)
  local best = extensions[1]
  local best_strength = strength(best)
  for i = 2, #extensions do
    local current = strength(extensions[i])
    if current > best_strength then
      best = extensions[i]
      best_strength = current
    end
  end
  return class_name .. "." .. best
end

return M
