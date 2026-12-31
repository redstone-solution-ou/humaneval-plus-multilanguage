module Solution (stringToMd5) where

-- | Return the MD5 hash of the given string (encoded as UTF-8), written as
-- 32 lowercase hexadecimal digits.
-- If the string is empty, return 'Nothing'.
--
-- >>> stringToMd5 "Hello world"
-- Just "3e25960a79dbc69b674cd4ec67a72c62"
stringToMd5 :: String -> Maybe String
stringToMd5 text = error "not implemented"
