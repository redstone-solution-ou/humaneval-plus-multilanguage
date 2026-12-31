module Solution (parseMusic) where

-- | The input to this function is a string representing musical notes in a
-- special ASCII format. Your task is to parse this string and return the list
-- of integers corresponding to how many beats each note lasts.
--
-- Notes are separated by spaces. Here is a legend:
--
-- * @"o"@  - whole note, lasts four beats
-- * @"o|"@ - half note, lasts two beats
-- * @".|"@ - quarter note, lasts one beat
--
-- >>> parseMusic "o o| .| o| o| .| .| .| .| o o"
-- [4,2,1,2,2,1,1,1,1,4,4]
parseMusic :: String -> [Int]
parseMusic musicString = map beats (words musicString)

-- | The number of beats of a single note.
beats :: String -> Int
beats "o"  = 4
beats "o|" = 2
beats ".|" = 1
beats note = error ("parseMusic: unknown note " ++ show note)
