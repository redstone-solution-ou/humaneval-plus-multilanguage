module Solution (bf) where

-- | There are eight planets in our solar system: the closest to the Sun is
-- Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
-- Neptune.
--
-- @bf planet1 planet2@ takes two planet names and returns the list of all
-- planets whose orbits are located between the orbit of @planet1@ and the
-- orbit of @planet2@ (both excluded), sorted by proximity to the Sun.
--
-- The result is the empty list if @planet1@ or @planet2@ is not a correct
-- planet name.
--
-- Examples:
--
-- >>> bf "Jupiter" "Neptune"
-- ["Saturn","Uranus"]
--
-- >>> bf "Earth" "Mercury"
-- ["Venus"]
--
-- >>> bf "Mercury" "Uranus"
-- ["Venus","Earth","Mars","Jupiter","Saturn"]
bf :: String -> String -> [String]
bf planet1 planet2 = error "not implemented"
