local M = {}

local PLANETS = {
  "Mercury", "Venus", "Earth", "Mars",
  "Jupiter", "Saturn", "Uranus", "Neptune",
}

local POSITION = {}
for i, name in ipairs(PLANETS) do
  POSITION[name] = i
end

--- There are eight planets in our solar system: the closest to the Sun is
--- Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
--- Neptune.
---
--- Write a function that takes two planet names as strings, `planet1` and
--- `planet2`. The function should return an array (a table indexed from 1) of
--- all planets whose orbits are located between the orbit of `planet1` and the
--- orbit of `planet2`, sorted by the proximity to the Sun.
---
--- The function should return an empty table if `planet1` or `planet2` is not a
--- correct planet name. Names are case-sensitive.
---
--- Examples:
---   M.bf("Jupiter", "Neptune") --> { "Saturn", "Uranus" }
---   M.bf("Earth", "Mercury")   --> { "Venus" }
---   M.bf("Mercury", "Uranus")  --> { "Venus", "Earth", "Mars", "Jupiter", "Saturn" }
---
---@param planet1 string
---@param planet2 string
---@return string[]
function M.bf(planet1, planet2)
  local first, last = POSITION[planet1], POSITION[planet2]
  if not first or not last then
    return {}
  end
  if first > last then
    first, last = last, first
  end
  return table.move(PLANETS, first + 1, last - 1, 1, {})
end

return M
