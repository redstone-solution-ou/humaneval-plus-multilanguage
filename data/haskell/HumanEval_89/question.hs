module Solution (encrypt) where

-- | Encrypt a string by rotating the alphabet.
--
-- The alphabet is rotated so that each lowercase letter shifts down by two
-- multiplied by two places (four places in total), wrapping around from
-- @\'z\'@ to @\'a\'@. All other characters are left unchanged.
--
-- For example:
--
-- >>> encrypt "hi"
-- "lm"
-- >>> encrypt "asdfghjkl"
-- "ewhjklnop"
-- >>> encrypt "gf"
-- "kj"
-- >>> encrypt "et"
-- "ix"
encrypt :: String -> String
encrypt s = error "not implemented"
