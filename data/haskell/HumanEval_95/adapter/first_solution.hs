module Solution (checkDictCase) where

import Data.Char (isLower, isUpper)
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map

-- | Given a map, return 'True' if all keys are strings in lower case or all
-- keys are strings in upper case, else return 'False'.
-- The function should return 'False' if the given map is empty.
--
-- A key is in lower (upper) case if it has at least one letter and all of its
-- letters are lower (upper) case. Characters that are not letters, such as
-- digits, spaces and underscores, are allowed next to the letters.
--
-- Examples:
--
-- >>> checkDictCase (Map.fromList [("a", "apple"), ("b", "banana")])
-- True
-- >>> checkDictCase (Map.fromList [("a", "apple"), ("A", "banana"), ("B", "banana")])
-- False
-- >>> checkDictCase (Map.fromList [("a", "apple"), ("8", "banana")])
-- False
-- >>> checkDictCase (Map.fromList [("Name", "John"), ("Age", "36"), ("City", "Houston")])
-- False
-- >>> checkDictCase (Map.fromList [("STATE", "NC"), ("ZIP", "12345")])
-- True
checkDictCase :: Map String a -> Bool
checkDictCase m = not (null keys) && (all lowerKey keys || all upperKey keys)
  where
    keys = Map.keys m

-- | At least one lower case letter, and no upper case letter.
lowerKey :: String -> Bool
lowerKey s = any isLower s && not (any isUpper s)

-- | At least one upper case letter, and no lower case letter.
upperKey :: String -> Bool
upperKey s = any isUpper s && not (any isLower s)
