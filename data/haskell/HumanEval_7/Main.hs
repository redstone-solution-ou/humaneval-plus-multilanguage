module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [String] -> String -> [String] -> IO ()
check c strings substring expected = do
  let result = filterBySubstring strings substring
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] "john" []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ["xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"] "xxx" ["xxx", "xxxAAA", "xxx"]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 ["xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx"] "xx" ["xxx", "aaaxxy", "xxxAAA", "xxx"]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ["grunt", "trumpet", "prune", "gruesome"] "run" ["grunt", "prune"]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ["banana", "apple", "kiwi", "peach"] "a" ["banana", "apple", "peach"]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ["hello", "world", "python", "numpy", "pandas"] "py" ["python", "numpy"]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [] "" []
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ["abc", "bcd", "cbd", "dbc", "cda"] "bc" ["abc", "bcd", "dbc"]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ["a", "ab", "abc", "abcd", "abcde", "bcde", "cde"] "cd" ["abcd", "abcde", "bcde", "cde"]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ["123", "456", "789", "101112"] "12" ["123", "101112"]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ["cat", "dog", "elephant", "rhinoceros", "seagull"] "e" ["elephant", "rhinoceros", "seagull"]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification"]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ["moon", "stars", "sun", "planets"] "s" ["stars", "sun", "planets"]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ["earth", "mars", "jupiter", "saturn", "uranus"] "s" ["mars", "saturn", "uranus"]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ["hello", "world", "python", "numpy", "pandas", "numpy"] "py" ["python", "numpy", "numpy"]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ["hello", "world", "python", "numpy", "pandas"] "antidisestablishmentarianismpy" []
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"] "ili12" []
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ["supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ["supercalifragilisticexpialidocious", "sun", "floccinaucinihilipilificatioearthn"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilificatioearthn"]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 ["123", "456", "789", "101112"] "122" []
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ["supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification"]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda"] "bc" ["abc", "bcd", "dbc"]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ["earth", "mars", "jupiter", "saturn", "uranus"] "numpuranusys" []
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ["supercalifragilisticexpialidocious", "antidisestablishementarianism", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "supercalifragilisticexpialidocious"]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ["hello", "world", "python", "numpy", "pandas"] "antidisestablishmentariasaturnnismpy" []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ["supercalifragilisticexpialidocious", "antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"] "ili" ["supercalifragilisticexpialidocious", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion", "floccinaucinihilipilifi101112cation"]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ["supercalifragilisticexpialidocious", "antidisestablishmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion"] "floccinaucinihilipilificatioearthn" []
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ["hello", "world", "python", "numpy", "s"] "antidisestablishmentariasaturnnismpy" []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ["hello", "world", "python", "numpy"] "antidisestablishmentarianismpy" []
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ["antidisesshmentarianism", "floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"] "ili" ["floccinaucinihilipilification", "floccinaucinihilipilificatnion", "floccinaucinihilipilificatilinion"]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ["hello", "world", "python", "numpy", "pandas", "numpy"] "antidisestablishmentarianismpy" []
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd"] "bbc" []
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ["abc", "bcd", "cbd", "dbc", "cda", "cfloccinaucinihilipilificatilinionda", "dcbd", "cfloaccinaucinihilipilificatilinionda"] "bbc" []
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ["123", "456", "789", "101112", "456"] "12" ["123", "101112"]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "an" ["San Francisco"]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "ox" ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs"]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ["The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"] "fish" ["One fish two fish", "Red fish blue fish"]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"] "he" ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "equal." ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ["abcdefg"] "" ["abcdefg"]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ["abc(d)e", "ba%cd", "cde", "array", "12345"] "(d)" ["abc(d)e"]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ["wsrefgtrh", "zxyvtru", "asxwaqzx", "kjbncxz"] "tr" ["wsrefgtrh", "zxyvtru"]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"] " " ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "] " " ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump", " Inception     "]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "an" ["San Francisco"]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "York" ["New York City"]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstitutionx" []
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "created" []
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ["Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "creeated" []
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ["abcdefg"] "universally" []
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "creataed" []
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""] "equal." ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "ordain" ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ["abcdefg", "abcdefg"] "universally" []
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nan" []
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ["Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nan" []
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ["Washington", "The cat in the hat", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nation," []
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nabc(d)e" []
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ["abcdeits"] "universally" []
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "equ" ["I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ["abcdefg", "abcdefg"] "upromoteniversally" []
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ["The cat in the hat", "Green eggs and ham", "One fish two fish", "Red fish blue fish"] "ffis" []
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ["Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"] "nabc(d)e" []
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ["abcdefg", "abcdefg", "abcdefg"] "universally" []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstituti" []
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ["Washington", "New York Ciity", "The cat in the hat", "New York City", "Boston", "Los Angeles", "Miami", "Washington"] "nation," []
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ["Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "created" []
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "want" []
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "ox" ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ["The q uick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstitutionx" []
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ["The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstitutionx" []
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [] "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife." []
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "forth", "Jackdaws love my big sphinx of quartz"] "ox" ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs"]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ["Washington", "New York City", "Los Angeles", "San Francisco", "zebras", "Washington"] "nabc(d)e" []
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""] "eaqual." []
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [] "universally" []
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"] "want" []
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "New York Citywant" []
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [] "Star" []
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "Inception", "universally"] "he" ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ["Washington", "cRedemptionread", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nation," []
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ["abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"] "universally" []
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "New York Citywan" []
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ["Washington", "New York City", "nWashington", "Los Angeles", "San Francisco", "zebras", "Washington"] "nabc(d)e" []
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ["abcdeits"] "fortune," []
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ["B\"Weoston", "Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "York" ["New York City"]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ["abcgdefg", "aasxwaqzxbcdefg", "want", "abcdefg", "abcdefg", "abcdefg"] "box" []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ["peoplbige", "abcdefg", "abcdefg"] "universally" []
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "for" ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ["Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Jackdaws love my big sphinx of quartz"] "createdd" []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "Citywan" []
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"] "nation" []
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ["Washington", "DC", "New York City", "ton", "Boston", "Los Angeles", "San Francisco", "Miami"] "York" ["New York City"]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "tthese" []
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ["The quick brown fox jumps over the lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstitStar Warsutionx" []
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 ["Washington", "New York City", "Los Angeles", "San Francisco", "Miami", "Washington"] "nab(((The Dark Knightdthese)cc(d)e" []
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 ["Washington", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"] "nabc(d)e" []
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ["Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"] "nabc(d)e" []
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ["an", "abcdeits"] "universally" []
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"] " l." []
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "City" []
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ["th"] "(((The Dark Knightdtmeaninghese)" []
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ["abcdefg", "abcdefg", "abcdefg"] "univerhavely" []
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\""] "Star Wars" []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ["daft", "UEZ", "(((The Dark Knightdthese)", "of", "New York Ciitypcerfefct"] "RRed fish blue fish" []
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ["Pack my box with five dozen liqugor jugs", "The quick brown fkjbncxzox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "The quick b over the lazy dog" []
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ["The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"] "oxx" []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.", "To be or not to be, that is the question."] "ordain" ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America."]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ["Washington", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington", "Miami"] "daft" []
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ["Pack my box with five dozen liqugor jugs", "The quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Redemption"] "created" []
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ["Washington", "Boston", "Los Angeles", "San Francisco", "Miami", "Washington"] "nann" []
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "Pack my box with five dozen liquor jugs"] "createt" []
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ["Washington", "MMiami", "New York City", "San Francisco", "Miami", "New York Cicreateddty", "Washington", "New York Cicreateddty"] "nabc)e" []
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ["The Shawshank Redemption", "The Godfather", "The Lord of the Rings", "Star Wars", "Inception", "Forrest Gump"] "he" ["The Shawshank Redemption", "The Godfather", "The Lord of the Rings"]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Pack my box with five dozen lisevenquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "quiickox" []
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz"] "propmtr" []
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 ["The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog", "San Francisco", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "oConstittutionx" []
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ["Thee quick brown fox jumps ove  zy dog", "The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "Jackdaws love my big sphinx of quartz", "The quick brown fox jumps ove  zy dog"] "oxxNew York Citywan" []
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [] "abc" []
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [] "substring" []
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ["", "", ""] "substring" []
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ["substring", "substring", "substring"] "substring" ["substring", "substring", "substring"]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ["string", "bingo", "frost", "parka"] "substring" []
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ["", "", ""] "" ["", "", ""]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ["", "a", "", "b"] "" ["", "a", "", "b"]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [""] "" [""]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ["abc", "bcd", "cde", "def"] "a" ["abc"]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ["The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"] "he" ["The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ["abcdefg"] "form" []
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [] "Green" []
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ["The quick brown fox jumps over the lazy dog", "Pack my box with five dozen liquor jugs", "How vexingly quick daft zebras jump", "Jackdaws love my big sphinx of quartz"] "tranquility,ox" []
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ["abcdefg"] "fom" []
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "liberty" []
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ["The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"] "h" ["The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ["abcdefg", "abcdefg"] "m" []
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ["fom", "abcdefg"] "fom" ["fom"]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "eqal." []
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ["abcdbefg"] "form" []
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 ["abbcdefg", "fom", "abcdefg"] "fom" ["fom"]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"] "he" ["The Shawshank Redemption", "The Godfather", "The Dark Knight"]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "libertequal.y" []
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ["The Shawshank Redemption", " The Godfather ", "The Dark Knight", "  The Lord of the Rings   ", "   Star Wars", " Inception     ", "Forrest Gump"] "Angeles" []
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"] "an" ["San Francisco"]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ["The Godfather", "The Dark Knight", "The Lord of the Rings", "Star Wars", "posterity,", "Forrest Gump"] "h" ["The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ["Washington", "DC", "New York City", "Boston", "San Francisco", "Miami"] "libertequal.y" []
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ["abcdefg"] "fofm" []
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"] "aan" []
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 ["The Shawshank Redemption", "The Godfather", "The Dark Knight", "Star Wars", "Inception", "Forrest Gump"] "hhe" []
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ["abbcdefg", "fom", "abcdefg", "abbcdefg"] "fom" ["fom"]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ["abcdefg", "abcdefg"] "To be or not to be, that is the question." []
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"] "h" ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ["osafortune,cknowlledged,p", "abcdefg", "abcdefg"] "fom" []
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"] "he" ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ["abc(d)e", "ba%cd", "cde", "array", "12345"] "dozen" []
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 ["The Godfather", "The Dark Knight", "DCt", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"] "h" ["The Godfather", "The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ["osafortune,cknowlledged,p", "abcdefg"] "fom" []
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ["wsrefgtrh", "zxyvtru", "asxwaqzx", "zxyvtConstitutionru", "kjbncxz"] "tr" ["wsrefgtrh", "zxyvtru"]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ["kQEHdzw", "for", "asxwaqzx", "  The Lord of the Rings   ", "Mi", "its", "kZWuN"] "Green" []
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ["abc(d)e", "ba%cd", "cde", "array", "12345", "12345"] "Saabc(d)en" []
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ["abc(d)e", "ba%cd", "cde", "array", "dog"] "doquartuzzen" []
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"] "hhate" []
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"] "an" ["San Francisco"]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ["abcdefg"] "rtr" []
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ["The Dark Knight", "The Lord of the Rings", "union,", "posterity,", "Forrest Gump", "union,"] "h" ["The Dark Knight", "The Lord of the Rings"]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ["The Godfatosacknowlledged,phinxxher", "The Dark Knight", "The Lord of the Rings", "union,", "tranquility,oxunion,", "posterity,", "Forrest Gump", "union,"] "ourselvesh" []
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "New York City"] "aan" []
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "eqal.osacknsowlledged,phinxx" []
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"] "an" ["San Francisco"]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ["fI have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"om", "abcdefg"] "fom" []
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 ["We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.", "To be or not to be, that is the question.", "I have a dream that one day this nation will rise up and live out the true meaning of its creed: \"We hold these truths to be self-evident, that all men are created equal.\"", "Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal."] "eqal." []
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "nan" []
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ["Washinestablishon", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami", "DCC", "New York City"] "Guoxxplibertequal.yan" []
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [] "form" []
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "tranquility,oxunion,doquartuzzen" []
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ["Washington", "DC", "New York CitYy", "Boston", "Los Angeles", "San Francisco", "Miami"] "liberty" []
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ["abcdefg", "abcdefg"] "To be or not to be,  that is the question." []
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ["The Godfather", "The Dark Knight", "The Lord of the Rings", "union,", "pyeathesersrity,", "Forrest Gump", "union,"] "h" ["The Godfather", "The Dark Knight", "The Lord of the Rings", "pyeathesersrity,"]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 ["The Shawshank Redemption", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"] "hhatethThe" []
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ["The Shawshank Redemption", "To be or not to be, that is the quesetion. Godfather", "The Godfather", "justice,The Dark Knight", "The Lord of the Rings", "and", "Inception", "Forrest Gump"] "hhatetmyhThe" []
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ["osafortune,cknowlledged,p", "abcdefg", "orm", "abcdefg"] "fom" []
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ["Washington", "DC", "New York City", "Boston", "Los Angeles", "San Francisco", "Miami"] "tranquility,oxunion,doquartuzLoszen" []
  putStrLn "ok 181 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  putStrLn "OK"
