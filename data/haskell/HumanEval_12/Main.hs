module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [String] -> Maybe String -> IO ()
check c strings expected = do
  let result = longest strings
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] Nothing
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ["x", "y", "z"] ((Just "x"))
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 ["x", "yyy", "zzzz", "www", "kkkk", "abc"] ((Just "zzzz"))
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ["", "a", "aa", "aaa"] ((Just "aaa"))
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ["123456789", "1234", "12345", "123"] ((Just "123456789"))
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ["a", "b", "aa", "bb"] ((Just "aa"))
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 ["dog", "cat", "horse", "cow"] ((Just "horse"))
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ["apple", "banana", "pear"] ((Just "banana"))
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ["123", "12", "1234", "1", "12345"] ((Just "12345"))
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ["aa", "bb", "cc", "aaa", "bb", "cccc"] ((Just "cccc"))
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ["aaa", "aa", "a", "aaaa"] ((Just "aaaa"))
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ["a"] ((Just "a"))
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ["aa", "z", "p", "q"] ((Just "aa"))
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc"] ((Just "cccc"))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ["dog", "cat", "horse", "cow", "q"] ((Just "horse"))
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 ["", "a", "aa", "aaa", "aa"] ((Just "aaa"))
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ["apple", "banana", "banna", "banana"] ((Just "banana"))
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ["aa", "bb", "cc", "aaa", "123", "cccc", "cccc", "ccaaa"] ((Just "ccaaa"))
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ["", "a", "cow", "aaa", "aa"] ((Just "cow"))
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ["aa", "z", "p", "qq"] ((Just "aa"))
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 ["aa", "apple", "p", "qq", "apple"] ((Just "apple"))
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ["dog", "cat", "horse"] ((Just "horse"))
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ["apple", "banana", "pear", "horse", "pear"] ((Just "banana"))
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ["aa", "bb", "cc", "aaa", "1233", "cccc", "cccc", "ccaaa"] ((Just "ccaaa"))
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc", "123"] ((Just "cccc"))
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ["", "a", "1234", "dog", "aa"] ((Just "1234"))
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ["aa", "apple", "p", "qq", "apple", "p"] ((Just "apple"))
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ["cat", "horse"] ((Just "horse"))
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ["dog", "cat", "horse", "cow", "hore", "horse"] ((Just "horse"))
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ["aa", "apple", "p", "qq", "apple", "p", "p", "aa"] ((Just "apple"))
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ["apple", "banana", "banna", "banana", "banana"] ((Just "banana"))
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ["apple", "banana", "pear", "horse", "pear", "apple"] ((Just "banana"))
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ["aa", "z", "p", "qq", "aa", ""] ((Just "aa"))
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ["aa", "cc", "aaa", "123", "cccc", "cc", "cccc", "123", "aa"] ((Just "cccc"))
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ["aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa"] ((Just "cccc"))
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 ["dog", "cat"] ((Just "dog"))
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ["apple", "p", "qq", "apple", "p", "pear"] ((Just "apple"))
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ["aaa", "z", "p", "qq", "qqq"] ((Just "aaa"))
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ["", "a", "aa", "aaa", "aa", "a"] ((Just "aaa"))
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ["", "hore", "", "nWa", "aaa", "pear", "wRQ", "qq"] ((Just "hore"))
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ["", "a", "aaa", "aa", "a"] ((Just "aaa"))
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ["aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa"] ((Just "ccaaa"))
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123"] ((Just "cccc"))
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ["odog", "catt"] ((Just "odog"))
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ["aa", "bb", "cc", "aaa", "bb", "cccc", "cccc"] ((Just "cccc"))
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ["aa", "bb", "cc", "aaa", "bb", "cccc", "qaa", "aa"] ((Just "cccc"))
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ["dog", "a", "aa", "aaa", "aa", "a", "a"] ((Just "dog"))
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ["apple", "banaana", "pear", "horse", "pear", "apple"] ((Just "banaana"))
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ["", "a", "aaaa", "a"] ((Just "aaaa"))
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ["dopearg", "a", "aa", "aaa", "aa", "a", "a"] ((Just "dopearg"))
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ["", "a", "aaa"] ((Just "aaa"))
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ["dog", "cat", "horse", "cow", "cat"] ((Just "horse"))
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 ["aaa", "aa", "a", "aaaa", "aa", "qq"] ((Just "aaaa"))
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ["aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa", "aaa"] ((Just "cccc"))
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ["apple", "banana", "banna", "banana", "z"] ((Just "banana"))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ["odog", "ctatt"] ((Just "ctatt"))
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ["apple", "banana", "pear", "horse", "pear", "odogpear", "pear"] ((Just "odogpear"))
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ["", "a", "aa", "aaa", ""] ((Just "aaa"))
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ["", "a", "aaa", "aa", "a", "bba"] ((Just "aaa"))
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ["cat", "horse", "horcate"] ((Just "horcate"))
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ["aa", "p", "qq", "apple", "p"] ((Just "apple"))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ["aa", "apple", "p", "qq", "apple", "pbanaana"] ((Just "pbanaana"))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ["apple", "banana", "banna", "banana", "z", "babbnna"] ((Just "babbnna"))
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ["horse"] ((Just "horse"))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ["dog", "a", "aaa", "aa", "a", "a"] ((Just "dog"))
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ["aa", "apple", "p", "qq", "apple", "p", "aa", "alpple"] ((Just "alpple"))
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ["apple", "banaa", "pear"] ((Just "apple"))
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ["apple", "banana", "pear", "pear", "apple"] ((Just "banana"))
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ["aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa", "ccaabanaanaa"] ((Just "ccaabanaanaa"))
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ["1", "a", "cow", "aaa", "aa", "a"] ((Just "cow"))
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ["apple", "banana", "horse", "pear"] ((Just "banana"))
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ["p", "cat", "horse", "cow"] ((Just "horse"))
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ["dog", "cat", "horse", "cow", "cat", "cat"] ((Just "horse"))
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ["dog", "cat", "hrorse", "cow", "q"] ((Just "hrorse"))
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ["odog", "catt", "catt"] ((Just "odog"))
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ["apple", "banaa", "pear", "abanaa"] ((Just "abanaa"))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 ["dog", "cat", "horse", "w", "q"] ((Just "horse"))
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ["apple", "pear", "horse", "pear", "apple"] ((Just "apple"))
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ["aa", "apple", "p", "qq", "apple", "aa"] ((Just "apple"))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ["apple", "banana", "banna", "zbanna"] ((Just "banana"))
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ["a", "a"] ((Just "a"))
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ["1", "a", "cow", "aaa", "aa", "a", "11234564789", "babbnnaa"] ((Just "11234564789"))
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ["apple", "banana", "pear", "banaana", "apple"] ((Just "banaana"))
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ["123", "12", "1234", "1", "12345", "123"] ((Just "12345"))
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ["aa", "apple", "p", "qq", "apple", "p", "ppp"] ((Just "apple"))
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345"] ((Just "12345"))
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ["apple", "banana", "pear", "ppphorse", "pear", "odogpear", "pear"] ((Just "ppphorse"))
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ["1", "a", "bannacow", "aaa", "aa", "a"] ((Just "bannacow"))
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ["1", "a", "bannaccow", "aaa", "aa", "a"] ((Just "bannaccow"))
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ["aa", "apple", "p", "qq", "apple", "p", "apple"] ((Just "apple"))
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ["apple", "banana", "zbanna"] ((Just "banana"))
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ["apple", "banana"] ((Just "banana"))
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345", "cccc", "3123"] ((Just "12345"))
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ["banana", "pear", "banaana", "apple"] ((Just "banaana"))
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 ["odog", "ctatat"] ((Just "ctatat"))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ["apple", "banaa", "pear", "apple"] ((Just "apple"))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 ["", "        ", "   ", "     ", "\t", "   \t"] ((Just "        "))
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ["", "\246\228\252", "\223", "\216", "\230", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ["abc", "defghijklmnop", "", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ["  a  ", "bb", "ccc"] ((Just "  a  "))
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512"] ((Just "bun\259 ziua"))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ["abc", "defghijklmnop", "eeeeeeeeee", "", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ["", "\9711\9711\9711", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "         "] ((Just "          "))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ["abc", "defghijklmnop", "", "qr", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 ["abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ["abc", "defghijklmnop", "eeeeeeeeee", ""] ((Just "defghijklmnop"))
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\1087\1088\1080\1074\1077\1090,", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ["bc", "defghijklmnop", "eeeeeeeeee", ""] ((Just "defghijklmnop"))
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 ["", "        ", "   ", "     ", "\t", "   "] ((Just "        "))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ["abc", "defghijklmnop", "eeeeeeeeee", "\339"] ((Just "defghijklmnop"))
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ["hello", "HOW", "aare", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "\339"] ((Just "eeeeeeeeeeabc"))
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ["1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"] ((Just "10000000000"))
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ["\339defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\339"] ((Just "\339defghijklmnop"))
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ["", "        ", "   ", "  Grrape   ", "\t", "   \t"] ((Just "  Grrape   "))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 ["\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ["1", "22", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"] ((Just "10000000000"))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ["bc", "defghijklmnop", " ", "Fig", "defghip", ""] ((Just "defghijklmnop"))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ["666666abc", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ["  a  ", "bb"] ((Just "  a  "))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"] ((Just "tODAY?"))
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ["\1087\1088\1080\1074\1077\1090,", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 ["1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "999999999", "22"] ((Just "9999999999"))
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ["defghijklmnop", "", "qr", "defghijklmnop", "yOu"] ((Just "defghijklmnop"))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ["abc", "eeeeeeeeee", "", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ["", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ["", "bun\259 ziua", "          ", " ", "55555\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ["", "\9711\9711\9711", "          ", " ", "\128512", "         "] ((Just "          "))
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ["", "        ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Grrape   ", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ["defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 ["eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", ""] ((Just "defghijklmnop"))
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange", "Apple"] ((Just "Blueberry"))
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ["abc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090,", "qr", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ["", "\9711\9711\9711", "bun\259 ziua", " ", ""] ((Just "bun\259 ziua"))
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ["HOW", "are", "yOu", "DOiNG", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ["defghijkllmnop", "abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"] ((Just "defghijkllmnop"))
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [" ", "", "        ", "  Grrape   ", "\t", "   \t"] ((Just "  Grrape   "))
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\339", "eeeeeeeeeee", "defghijklmnop"] ((Just "defghijklminop"))
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"] ((Just "10000000000"))
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "Helbblo", "uyOu", "DOiNG", "tODAY?", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ["hello", "areHOW", "are", "yOu", "DOiNG", "tODAY?"] ((Just "areHOW"))
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ["", "        ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ["", "\9711\9711\9711", "bun\259 ziua", " ", "Durian"] ((Just "bun\259 ziua"))
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ["", "\9711\9711\9711", " ", "", "         "] ((Just "         "))
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ["Apple", "Cherrry", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "defghijklminop"))
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ["Apple", "Banana", "Blueberry", "Cherry", "Dur", "Fig", "Grape", "Lemon", "Mango", "Orange", "Grape"] ((Just "Blueberry"))
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ["   ", "", "        ", "   ", "\t", "   "] ((Just "        "))
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 ["defghijklmnop", "", "hhhhhhhhhhhhhhhhhello", "r", "defghijklmnop", "defghijklmnop"] ((Just "hhhhhhhhhhhhhhhhhello"))
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ["aaaa", "bbbbbb", "cccccccc", "ffffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ["22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 ["", "        ", "   ", "     ", "   \t"] ((Just "        "))
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ["\339defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\339", "eeeeeeeeee"] ((Just "\339defghijklmnop"))
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\1087\1088cccccccc\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "hhhhhhhhhhhhhhh"))
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 ["bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOW", ""] ((Just "defghijklmnop"))
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 ["cccc\1087\1088\1080\1074\1077\1090,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 ["defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 ["d\339defghijklmnopep", "\339defghijklmnop", "abc", "dep", "defghijklmnop", "eeeeeeeeee", "\339"] ((Just "d\339defghijklmnopep"))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 ["HOW", "are", "yOu", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 ["\9711\223\9711\9711", "", "\9711\9711\9711", "Hola,Mango", " "] ((Just "Hola,Mango"))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ["", "        ", "\9711\9711\9711", "   ", "     ", "\t", "   \t"] ((Just "        "))
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 ["bc", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ["aaaa", "bbbbbb", "cccccccc", "aaaaa", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 ["cccc\1087\1088\1080\1074\1077\1090,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "\339", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"] ((Just "MangoCherrry"))
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 ["Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 ["defop\223", "", "\246\228\252", "\223", "\216", "\230", "\339", "\63743"] ((Just "defop\223"))
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 ["\230", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ["", "\9711\9711\9711", "bun\259 ziua", "bun\259 ziuddddddddda", " ", "  ", "Durian"] ((Just "bun\259 ziuddddddddda"))
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "22"] ((Just "10000000000"))
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 ["abc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090,999999999", "qr", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090,999999999"))
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 ["   ", "", "        ", "   ", "88888888\t", "   ", "   "] ((Just "88888888\t"))
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 ["Apple", "Banana", "lo,", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "defghijklminop"))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 ["   ", "", "        ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "   ", "88888888\t", "   ", "   "] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Banana"] ((Just "hhhhhhhhhhhhhhh"))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 ["defghijklmnop", "eeeeeeeeee", "qr", "defghkijklmnop", "yOu"] ((Just "defghkijklmnop"))
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 ["hello", "HOW", "tODAY\1087\1088\1080\1074\1077\1090,D?", "aare", "tODAY?"] ((Just "tODAY\1087\1088\1080\1074\1077\1090,D?"))
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 ["  ", "\9711\223\9711\9711", "", "\9711\9711\9711", " "] ((Just "\9711\223\9711\9711"))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Graape", "Kiwii", "Lemon", "Mango", "Orange"] ((Just "hhhhhhhhhhhhhhh"))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 ["abc", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 ["areHOW  a  ", "bb", "ccc"] ((Just "areHOW  a  "))
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 ["eeeeeeeeeeabc", "abc", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnpop", "eeeeeeeeee", "defop", "\339"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 ["bc", "defghijmklmnop", "eeeeeeeeee", ""] ((Just "defghijmklmnop"))
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 ["  a  ", "hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 ["666666abc", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 ["abc", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\9711\9711", "defghijklmnop", "defghijklmnop"] ((Just "defghijkilmnop"))
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 ["", "\9711\9711\9711", "bun\259 ziua", "\128512\128512\128512", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 ["666666", "\230", "ccc"] ((Just "666666"))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 ["d\339defghijklmnopep", "abc", "dep", "bun\259 ziua", "eeeeeeeeee", "\339"] ((Just "d\339defghijklmnopep"))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 ["abc", "defghijklmnop", "", "\12371\12435\12395\12385\12399,", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 ["\9711\9711\9711", "bun\259 ziua", "defghijkllmnop", " ", "\128512\128512\128512", "         "] ((Just "defghijkllmnop"))
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 ["areHOW  a  ", "MangoCherrry", "ccc"] ((Just "MangoCherrry"))
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 ["fghijklmnop", "defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 ["abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\339", "eeeeeeeeeee", "defghijklmnop"] ((Just "defghijklminop"))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 ["1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22"] ((Just "9999999999"))
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 ["666666", "\230", "666666"] ((Just "666666"))
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 ["  a  ", "bb", "ccc", "bb", "bb"] ((Just "  a  "))
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 ["HOW", "yOu", "DOiNG", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 ["\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "bun\259 ziua"))
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 ["", "\246\228\252", "\223", "\216", "", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 ["defghijmklmnop", "", "bun\259 ziua", "          ", " ", "55555\128512\128512\128512", "         ", "bun\259 ziua", "55555\128512\128512\128512"] ((Just "defghijmklmnop"))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 ["abc", "defghijklmnop", "hello", "", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 ["HOW", " ", "DOiNG"] ((Just "DOiNG"))
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 ["abc", "\1087\1088\1080\1074\1077\1090,999999999", "qr", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090,999999999"))
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 ["abc", "Blueberry", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\9711\9711", "defghijklmnop", "defghijklmnop"] ((Just "defghijkilmnop"))
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 ["666666abc", "defghijklmnop", "", "666666bc", "defghijklmnop", "66666abc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 ["\9711\223\9711\9711", "", "\9711\9711\9711", "\339", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", " "] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"))
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "dep", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 ["666666", "\230", "ccc", "666666"] ((Just "666666"))
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 ["defop\223", "\9711\9711\9711", "bun\259 ziua", " ", "Durian"] ((Just "bun\259 ziua"))
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 ["defghijklmnop", "", "hello", "r", "defghijklmnop", "Helolo,", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 ["eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\339"] ((Just "eeeeeeeeeeabc"))
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"] ((Just "10000000000"))
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 ["defg  klmnop", "defghijklmnop", "fghijklmnopyOu", "", "a", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 ["666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 ["defghijklmnop", "", "r", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 ["", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\223", "\216", "", "\339", "\63743"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"))
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 ["abc", "defghijklmnop", "abcHelolo,", "qr", "abbc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 ["Apple", "Banana", "Blueberry", "Cherry", "Dur", "Grape", "Lemon", "Mango", "Orange", "Grape"] ((Just "Blueberry"))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 ["", "\9711\9711\9711", "bun\259 ziua", "          ", "7777777", " ", "\128512\128512\128512", "         ", "          "] ((Just "          "))
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 ["\9711\9711\9711", "defghijkilmnopbun\259 ziua", "defghijkllmnop", " ", "\128512\128512\128512", "         "] ((Just "defghijkilmnopbun\259 ziua"))
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 ["hello", "tODAY\1087\1088\1080\1074\1077\1090,D?", "aare", "tODAY\t?"] ((Just "tODAY\1087\1088\1080\1074\1077\1090,D?"))
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mangodefghijkilmnopbun\259 ziua \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mangodefghijkilmnopbun\259 ziua \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mangodefghijkilmnopbun\259 ziua \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 ["aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 ["cccc\1087\1088\1080\1074\1077\1090,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 ["HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 ["abc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090,999999999", "abcc", "qr", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090,999999999"))
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 ["d\339defghijklmnopep", "abc", "bun\259 ziua", "eeeeeeeeee", "\339"] ((Just "d\339defghijklmnopep"))
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "abc"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 ["abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "", "eeeeeeeeeHello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090ee", "defghijklmnop"] ((Just "eeeeeeeeeHello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090ee"))
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 ["", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 ["HOW", "", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 ["", "        ", "\9711\9711\9711", "   ", "     ", "\t"] ((Just "        "))
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 ["Banana", "Blueberry", "Cherry", "Dun", "Fig", "Grape", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 ["  a  ", "bb", "defop", "ccc", "bb", "bb", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "bb"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 ["", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, aaaaelbblo", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "\1087\1088defkghijklmnop\1080\1074\1077\1090, aaaaelbblo", "yOu", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 ["  a  ", "bb", "Lemon"] ((Just "  a  "))
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 ["", "\9711\9711\9711", "bun\259 ziua", " ", "", "bun\259 ziua"] ((Just "bun\259 ziua"))
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [" ", "", "        ", "\9711\9711\9711", "  Grrape   ", "\t", "   \t", "  Grrape   "] ((Just "  Grrape   "))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffffffffff", "ggggggggggggg", "ggggggggManggoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "ggggggggManggoggggg"))
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 ["abc", "Blueberry", "defghijklmnop", "Helbblo", "hhhhhhhhhhhhhhh", "hello", "r", "defghijkilmnop", "\9711\9711", "defghijklmnop", "defghijklmnop"] ((Just "hhhhhhhhhhhhhhh"))
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 ["abc", "defgdefghijkilmnopbun\259 ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "defghijklmino", "\339", "eeeeeeeeeee", "defghijklmnop"] ((Just "defgdefghijkilmnopbun\259 ziuahijklmnop"))
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 ["abc", "bun\259 ziua", "eeeeeeeeee", "\339"] ((Just "eeeeeeeeee"))
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "tODAY", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 ["\9711\223\9711\9711", "", "\9711\9711\9711", "\339ggggggggggggg", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"))
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 ["\9711\9711\9711", "bun\259 ziua", " ", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 ["Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "defghijklminop"))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 ["abc", "", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 ["abc", "defghijklmnop", "\t", "eeeeeeeeee", "\339"] ((Just "defghijklmnop"))
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 ["\339defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\339", "eeeeeeeeee", "defghijklmnop"] ((Just "\339defghijklmnop"))
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 ["666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 ["eeeeeeeeeee", "bc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello", ""] ((Just "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello"))
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "qr"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 ["defop\223", "", "", "\246\228\252", "\223", "\216", "\230", "\339", "\63743"] ((Just "defop\223"))
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 ["abc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeee"] ((Just "defghijklmnop"))
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 ["bc", "defghijklmnop", "eeeeeeeeee", "eeeeeeee", ""] ((Just "defghijklmnop"))
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\339", "eeeeeeeeeee", "defghijklmnop", "defghijklmnop"] ((Just "defghijklminop"))
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 ["22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "defghip", "999999999", "22"] ((Just "9999999999"))
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "rape"] ((Just "bun\259 ziua"))
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 ["\t", "eeeeeeeeeee", "bbbc", "defghijklmnop", ""] ((Just "defghijklmnop"))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 ["HOW", "are", "yOu", "tODAY?", "yOu"] ((Just "tODAY?"))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 ["1", "22", "4444", "55  a  555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"] ((Just "10000000000"))
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 ["\9711\9711\9711Apple", "bun\259 ziua", "\128512\128512\128512", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 ["defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "abc", "defghijklAvocadomnop"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 ["hello", "uyOuggggggggMangoggggg", "DiOiNG", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 ["\339defghijklmnop", "abc", "defghijklmnop", "          ", "\339"] ((Just "\339defghijklmnop"))
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 ["", "hello", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 ["", "\9711\9711\9711", "", "         ", "         "] ((Just "         "))
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 ["abc", "bun\259 zd\339defghijklmnopepiua", "eeeeeeeeee", "\339"] ((Just "bun\259 zd\339defghijklmnopepiua"))
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 ["HOW", "are", "yOu", "ziua", "tODAY?", "yOu", "are"] ((Just "tODAY?"))
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 ["abc", "defghijklmnop", "eeeeeeeeee", "aaaaa", ""] ((Just "defghijklmnop"))
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 ["1", "22", "4444", "55555", "666666", "7777777", "77777777", "88888888", "999999999", "10000000000", "22", "22"] ((Just "10000000000"))
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 ["1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 ["\9711\9711\9711\9711", "", "\9711\9711\9711", "bun\259 ziua", "", " ", ""] ((Just "bun\259 ziua"))
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 ["aaaa", "bbbbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 ["abc", "defghijklmnop", "Hel", "eeeeeeeeee", "\339"] ((Just "defghijklmnop"))
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 ["eeeeeeeeeee", "bc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello", "", ""] ((Just "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello"))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 ["", "\9711\9711\9711", "bun\259 ziua          ", "bun\259 ziua", ""] ((Just "bun\259 ziua          "))
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 ["HW", "HOW", " ", "DOiNG"] ((Just "DOiNG"))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\1087\1088\1080\1074\1077\1090,", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 ["  a  ", "bb", "defop", "ccc", "bbb", "bb", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "bb"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 ["", "\9711\9711\9711", "bun\259 ziua", " ", "", "bun\259 ziua", "bun\259 ziua"] ((Just "bun\259 ziua"))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 ["areHOW  a  ", "MangoCherrry", "ccddddddddd", "ccc"] ((Just "MangoCherrry"))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 ["", "\9711\9711\9711", "bun\259 ziua", "\128512\128512\128512", "         ", ""] ((Just "bun\259 ziua"))
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 ["defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop"] ((Just "dHelloBonjour,efghijklmnop"))
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 ["defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "defghijklomnop", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [" ", "", "        ", "  Grrape   ", "\223", "   \t", " ", " "] ((Just "  Grrape   "))
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 ["Banana", "Blueberry", "Chrerry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 ["uyOu", "bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOWW", "HOW", ""] ((Just "defghijklmnop"))
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 ["\9711\9711\9711\9711", "", "\9711\9711\9711", "bun\259 ziua", "", " ", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 ["", "Hola,", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "rape"] ((Just "bun\259 ziua"))
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 ["  a  ", "bb", "HW", "ccc"] ((Just "  a  "))
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 ["", "\9711\9711\9711", "", "         ", "         ", "         "] ((Just "         "))
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 ["   \t", "  ", "\128512", "", "\9711\9711\9711", " "] ((Just "   \t"))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 ["HOW", "\12371\12435\12395\12385\12399,", "yOu", "tODAY?"] ((Just "\12371\12435\12395\12385\12399,"))
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "aaaa"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 ["", "\9711\9711\9711", "bun\259 ziua", " "] ((Just "bun\259 ziua"))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 ["\9711\223\9711\9711", "\9711\9711\9711", "\339", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", " "] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"))
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 ["1", "4444", "55555", "7777777", "999999999", "10000000000", "22"] ((Just "10000000000"))
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 ["1", "4444", "55555", "666666", "77777777", "999cccccccc999999", "10000000000", "22"] ((Just "999cccccccc999999"))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 ["", "\9711\9711\9711", "\9711\9711\9711\9711", "", "         ", "         ", "         "] ((Just "         "))
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 ["bc", "defghijklmnop", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""] ((Just "hhhhhhhhhhhhhhhhhello"))
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 ["abc", "bbbc", "", "\12371\12435\12395\12385\12399,", "Hola,Mango", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 ["", "\9711\9711\9711", "", "         ", "         ", "         ", "         "] ((Just "         "))
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 ["Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola\246\228\252, \1087\1088\1080\1074\1077\1090", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Helloa, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola\246\228\252, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 ["Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\223", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"] ((Just "MangoCherrry"))
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ["aaaa", "bggggggggManggogggggbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "cccccccc"] ((Just "bggggggggManggogggggbbb"))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"] ((Just "10000000000"))
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 ["\12371\12435\12395\12385\12399,", "yOu", "aaaa", "aaaa ", "yOu"] ((Just "\12371\12435\12395\12385\12399,"))
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\1087\1088\1080\1074\1077\1090,", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 ["defop\223", "\246\228\252", "\223", "\216", "\230", "\339", "\63743"] ((Just "defop\223"))
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 ["d\339defghijklmnopep", "Dun", "abc", "dep", "bun\259 ziua", "eeeeeeeeee", "\339"] ((Just "d\339defghijklmnopep"))
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "999999999", "", "qr", "abc"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 ["1", "4444", "55555", "666666", "7777777", "Hello", "999999999", "10000000000", "22", "9999999999", "22"] ((Just "10000000000"))
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 ["abc", "defghijklmnop", "\1087\1088\1080\1074\1077\1090,999999999", "abcc", "qr", "defghijklmnop", "qr"] ((Just "\1087\1088\1080\1074\1077\1090,999999999"))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 ["abc", "\t", "eeeeeeeeee", "\339"] ((Just "eeeeeeeeee"))
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         "] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 ["abc", "1", "defghijklmnop", "\1087\1088\1080\1074\1077\1090,999999999", "abcc", "qr", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090,999999999"))
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 ["\1087\1088\1080\1074\1077\1090", "  a  ", "bb"] ((Just "\1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "66666abc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnbun\259 zd\339defghijklmnopepiuaop"] ((Just "defghijklmnbun\259 zd\339defghijklmnopepiuaop"))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 ["10000000000", " ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 ["", "\246\228\252", "\223", "\216", "\230", "\339", "\63743", ""] ((Just "\246\228\252"))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 ["22", "333", "4444", "55555", "666666", "777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 ["\9711\223\9711\9711", "", "\9711\9711\9711", "\339ggggggggggggg"] ((Just "\339ggggggggggggg"))
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "eeeeeeeeeee", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "defgdefghijkilmnopbun\259 ziuahijklmnop", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "eeeeeeeeee"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 ["defghijklmnop", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop", "defkghijklmnop"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 ["666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 ["aabc", "defghijklmnop", "abcHelolo,", "ziuddddddddda", "qr", "abbc", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 ["Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola\246\228\252, \1087\1088\1080\1074\1077\1090", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola\246\228r\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Helloa, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola\246\228\252, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 ["", "Hola,", "\9711\9711\9711", "bun\259 ziua", " \1087\1088\1080\1074\1077\1090,", " ", "\128512\128512\128512", "         ", "rape"] ((Just "bun\259 ziua"))
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 ["hello", "HOW", "bun\259 ziuaaare", "tODAY?"] ((Just "bun\259 ziuaaare"))
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 ["abc", "defghijklmnop", "eeeeee\1087\1088defkghijklmnop\1080\1074\1077\1090,eeee", "", "qr"] ((Just "eeeeee\1087\1088defkghijklmnop\1080\1074\1077\1090,eeee"))
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 ["defop\223", "\252\246\228\252", "\223", "\230", "\339", "\63743"] ((Just "defop\223"))
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 ["\339defghijklmnop", "abc", "          ", "\339"] ((Just "\339defghijklmnop"))
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 ["abc", "Blueberry", "fffffffffff", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\9711\9711", "defghijklmnop", "defghijklmnop"] ((Just "defghijkilmnop"))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 ["Hello, Hlola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "dep", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 ["aaaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "bun\259 ziua", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 ["eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeeee"] ((Just "defghijklmnop"))
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 ["acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr"] ((Just "eeeeeeeeee"))
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 ["bbbc", "", "\12371\12435\12395\12385\12399,", "Hola,Mango", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 ["abc", "\t", "defghijklAvocadomnop", "eeeeeeeeee", "eeeeeeeee", "", "adefghijklmino", "qr"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 ["eeeeeeeeeee", "bc", "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello", ""] ((Just "\1087\1088\1080\1074\1077\1090, Hola, \12385\12399, Hello"))
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 ["bb", "HW", "ccc"] ((Just "ccc"))
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 ["aaaa", "bbbbbb", "Cherry", "aaa", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "aaaa"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 ["abc", "defgdefghijkilmnopbun\259 ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "eeeeeeeee", "defghijklmino", "\339", "eeeeeeeeeee", "defghiljklmnop"] ((Just "defgdefghijkilmnopbun\259 ziuahijklmnop"))
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 ["bc", "\9711\9711\9711", "ziuahijklmnop", "bun\259 ziua", " ", "         "] ((Just "ziuahijklmnop"))
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "a  ziuahijklmnop \tbc", "", "qr", "abc"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 ["\339defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee"] ((Just "\339defghijklmnop"))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 ["", "DiOiNG", "        ", "\9711\9711\9711", "   ", "     ", "     ", "\t", "   \t", "        "] ((Just "        "))
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "eeeeeeeeee", "Orange"] ((Just "defghijklminop"))
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 ["Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\223", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "eqqre", "MangoCherrry", "Orange"] ((Just "MangoCherrry"))
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 ["bc", "eeeeeeeeee", ""] ((Just "eeeeeeeeee"))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 ["Cherrry", "666666abc", "defghijklmnop", "", "ggggggggggggg", "defghijklmnop", "66666abc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 ["eeeeeeeeeeabc", "abc", "999999999", "defop", "\339", "eeeeeeeeee"] ((Just "eeeeeeeeeeabc"))
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 ["aaaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggM\223angoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "ggggggggM\223angoggggg"))
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 ["urian", "Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "defghijklminop"))
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 ["defghijkllmnop", "abc", "defghijklmnop", "", "hello", "Orange", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"] ((Just "defghijkllmnop"))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 ["\9711\223\9711\9711", "\9711\9711\9711", "aaaaelbblo", " "] ((Just "aaaaelbblo"))
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 ["abc", "eeeeeeeedefgdefghijkilmnopbun\259ee", "", "qr"] ((Just "eeeeeeeedefgdefghijkilmnopbun\259ee"))
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 ["defghijdefghijklmnpopklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "tODAY\1087\1088\1080\1074\1077\1090,D?", "Mango", "Orange", "Apple"] ((Just "tODAY\1087\1088\1080\1074\1077\1090,D?"))
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 ["22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22", "666666"] ((Just "9999999999"))
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 ["aaaaa", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "  ", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 ["", "\9711\9711\9711", "", "         ", "         ", "\9711\9711\9711\9711", "         ", "         "] ((Just "         "))
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 ["\9711\223\9711\9711", "bbbc", "\9711\9711\9711", "aaaaelbblo", " "] ((Just "aaaaelbblo"))
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 ["hello", "HOW", "are", "yOu", "DOiNG", "tO?", "HOW"] ((Just "hello"))
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 ["acbc", "eeeeeeeeee", "", "OranUNQHge", "qr", "qr", "eeeeeeeeee"] ((Just "eeeeeeeeee"))
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 ["", "        ", "\9711\9711\9711", "   ", "     ", "\t", ""] ((Just "        "))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 ["bc", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "Hlola,", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 ["abc", "defghijklmnop", "abcc", "qr", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 ["666666abc", "defkghijklmnop", "", "defghijklmnop", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 ["666666abc", "", "defghijklmnop", "66666abc", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 ["1", "22", "4444", "9999999999", "55555", "6999cccccccc99999966666", "7777777", "88888888", "999999999", "222", "22"] ((Just "6999cccccccc99999966666"))
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 ["", "\9711\9711\9711", "bun\259 ziua          ", "bun\259 ziua", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 ["abc", "defghijklmnop", "", "qr", "defghijklmndop"] ((Just "defghijklmndop"))
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 ["666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop", "", ""] ((Just "defkghijklmnop"))
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 ["cccc", "areHOW  a  ", "bb", "ccc"] ((Just "areHOW  a  "))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 ["defghijklmnop", "", "y", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 ["", "        ", "\9711\9711\9711", "   ", "     ", "\t", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "", "\9711\9711\9711"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 ["666666", "666666", "666666"] ((Just "666666"))
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "rape", "bun\259 ziua"] ((Just "bun\259 ziua"))
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 ["666666abc", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 ["", "\9711\9711\9711", "bun\259 ziua", " ", "         ", "\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 ["HOW", "bun\259 zd\339defghijklmnopepiua", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "bun\259 ziua"] ((Just "bun\259 zd\339defghijklmnopepiua"))
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "55  a  555", "", "qr", "abc"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 ["Blueberryy", "\9711\223\9711\9711", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         ", "4444"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "gggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "Chrerry", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"] ((Just "ggggggggMangoggggg"))
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 ["\9711\9711\9711aabc", "\9711\9711\9711", "bun\259 ziua", "defghijkllmnop", " ", "\128512\128512\128512\128512", "         "] ((Just "defghijkllmnop"))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 ["", "dep", "", "         ", "         ", "         ", "         ", "         "] ((Just "         "))
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 ["hello", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 ["", "Kiwi", "\9711\9711\9711", "", "          ", "         ", "         "] ((Just "          "))
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 ["eeeeeeeee", "defghijklmnop", "eeeeeeeeee", "", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 ["defghijmklmnop", "", "bun\259 ziua", "          ", " ", "88888888", "         ", "bun\259 ziua", "55555\128512\128512\128512"] ((Just "defghijmklmnop"))
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhbun\259 ziuaaareh", "hhhhhhhhhhhhhhhhh"] ((Just "hhhhhhhhhhhhhhhbun\259 ziuaaareh"))
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 ["defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 ["acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr", "acbc"] ((Just "eeeeeeeeee"))
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 ["bc", "hhhhhhhhhhhhhhhhhhello", "eeeeeeee", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""] ((Just "hhhhhhhhhhhhhhhhhhello"))
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 ["        ", "   ", "     ", "\t", "   "] ((Just "        "))
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Ho1la, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 ["\9711\223\9711\9711", "\9711\9711\9711", "aaaaelbblo"] ((Just "aaaaelbblo"))
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 ["  a  ", "bb", "  a  ", "  a  "] ((Just "  a  "))
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 ["   ", "", "        ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "   ", "88888888\t", "   ", "   ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "        "] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 ["\339defghijklmnbun\259 zd\339defghijklmnopepiuaopdefghijklmnop", "abc", "defghijklmnop"] ((Just "\339defghijklmnbun\259 zd\339defghijklmnopepiuaopdefghijklmnop"))
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 ["Apple", "Banana", "Blueberry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 ["hello", "HOW", "tziuahijklmnopODAY?", "yOu", "DOiNG", "tO?", "HOW"] ((Just "tziuahijklmnopODAY?"))
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 ["defghijklmnop", "", "hello", "r", "hhello", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399,e Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 ["Orange       ", "", "bun\259 ziua", "          ", " ", "\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "Orange       "))
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghlijklmnop", "defghijklmnop", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 ["defghijklmnop", "", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "yOu", "defghijklmnop"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 ["HOdefgW", "are", "yOu", "DOiNG", "tODAY?"] ((Just "HOdefgW"))
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1080\1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 ["abc", "bbbc", "", "\12371\12435\12395\12385\12399,", "Hola,Mango", "defghijklmnop", "defghijklmnop", "defghijklmnop", ""] ((Just "defghijklmnop"))
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 ["bc", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "Hlola,", "         ", "\128512\128512\128512"] ((Just "bun\259 ziua"))
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 ["\339defghijklmnop", "abc", "\339"] ((Just "\339defghijklmnop"))
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 ["", "\9711\9711\9711", "bun\259 ziua", "\128512\128512\128512"] ((Just "bun\259 ziua"))
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 ["", "\9711\9711\9711", "", "         ", "\9711\9711\9711\9711", "         ", "         "] ((Just "         "))
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "deeeeeeeeeeabcdddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"] ((Just "deeeeeeeeeeabcdddddddd"))
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 ["adefghijklm\1087\1088\1080\1074\1077\1090eeino", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"] ((Just "adefghijklm\1087\1088\1080\1074\1077\1090eeino"))
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 ["defop\223", "\252\246\228\252", "\223", "gggggggggggggg", "defghijkilmnopbun\259 ziua", "\339", "\63743"] ((Just "defghijkilmnopbun\259 ziua"))
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 ["", "\9711\9711\9711", "bun\259 ziua", "          ", "7777777", " ", "         ", "          "] ((Just "          "))
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 ["\9711\9711\9711", "bun\259 ziua", " ", "         ", "bun\259 ziua", "         "] ((Just "bun\259 ziua"))
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 ["  a  ", "bb", "defop", "ccc", "bb", "bb", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "bb", "defop"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 ["1", "22", "4444", "9999999999", "55555", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "7777777", "88888888", "22"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 ["  a  ", "qr  a  ", "bb"] ((Just "qr  a  "))
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 ["abc", "eeeeeeeeee", "defghijklminop", "eeeeeeeee", "defghijklmino", "\339", "eeeeeeeeeee", "defghiljklmnop", "defghiljklmnop"] ((Just "defghijklminop"))
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 ["", "\9711\9711Blueberry\9711", "\9711\9711\9711", "", "         ", "\9711\9711\9711\9711", "         ", "         ", "         "] ((Just "\9711\9711Blueberry\9711"))
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [" ", "Hola,Mango", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr", "defghijklAvocadomnop"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 ["\9711\9711\9711", "bun\259 ziua", " ", "    \339defghijklmnop", "bun\259 ziua", "         "] ((Just "    \339defghijklmnop"))
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [" ", "Hola,Mango", "r", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 ["", "\9711\9711\9711", "\128512\128512\128512", "         ", ""] ((Just "         "))
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 ["\9711\223\9711\9711", "bbbc", "\9711\9711\9711", "aaaaaelbblo", " "] ((Just "aaaaaelbblo"))
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 ["defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defghijklmnop", "yOu", "yOu"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 ["666666abc", "defghijklmnbun\259", "defkghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnbun\259"))
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 ["areHOW  a  ", "qRqCuk", "tODAY", "ccc", "bb"] ((Just "areHOW  a  "))
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 ["", "\9711\9711\9711", "", "         ", "\9711\9711\9711\9711", "       ", "         ", "         "] ((Just "         "))
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee", "eeeeeeeeee"] ((Just "defghijklAvocadomnop"))
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "\t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 ["", "\9711\9711defghijklmnbun\259 zd\339defghijklmnopepiuaop", "bun\259 ziua", " ", "Durian"] ((Just "\9711\9711defghijklmnbun\259 zd\339defghijklmnopepiuaop"))
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395IAtbeuO\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395IAtbeuO\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 ["hhhhhhhhhhhhh\1087\1088cccccccc\1080\1074\1077\1090hhh", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"] ((Just "hhhhhhhhhhhhh\1087\1088cccccccc\1080\1074\1077\1090hhh"))
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 ["", "\9711\9711\9711", " ", "\12371\12435\12395IAtbeuO\12385\12399,", "", "         "] ((Just "\12371\12435\12395IAtbeuO\12385\12399,"))
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 ["defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399,\12385 Helbblo", "defghijklmnop", "yOu", "yOu", "y"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399,\12385 Helbblo"))
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 ["defghijklmnop", "Blueberry", "\1087\1088\1080\1074\1077\1090, aaaaelbblo", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "qRqCuk", "\1087\1088defkghijklmnop\1080\1074\1077\1090, aaaaelbblo", "yOu", "yOu", "qRqCuk"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 ["eeeeeeeeeeabc", "abc", "999999999", "\339", "eeeeeeeeee"] ((Just "eeeeeeeeeeabc"))
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 ["\9711\9711\9711", "bun\259 ziua", "bun\259 ggggggggManggoggggg", " ", "         "] ((Just "bun\259 ggggggggManggoggggg"))
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Helolo, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 ["666666abc", "defghijklmnop", "", "6c6666abc", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"] ((Just "defkghijklmnop"))
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 ["defghijklmnop", "", "hello", "r", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 ["eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\339", "\339", "\339"] ((Just "eeeeeeeeeeabc"))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "q", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "tODAY", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090", "fghijklmnopyOu", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hel        lo, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 ["defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "dHelloBonjour,efghijklmnop"))
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 ["\9711\223\9711\9711", "\9711\9711\9711", "\339gggggggggggagg", "\9711\9711\9711"] ((Just "\339gggggggggggagg"))
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 ["\230", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\230"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 ["HOW", "\12371\12435\12395\12385\12399,", "tODAY?"] ((Just "\12371\12435\12395\12385\12399,"))
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 ["", "Hola,", "hhhhhhhhhhhhhhh", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "rape"] ((Just "hhhhhhhhhhhhhhh"))
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 ["acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"] ((Just "ggggggggManggoggggg"))
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 ["HOW", "are", "yOu", "DOiNG"] ((Just "DOiNG"))
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 ["hello", "HOW", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"] ((Just "tODAY?"))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 ["\1087\1088defkghijklmnop\1080\1074\1077\1090,", "", "\9711\9711\9711", "bun\259 ziua", "\128512\128512\128512"] ((Just "\1087\1088defkghijklmnop\1080\1074\1077\1090,"))
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 ["", "bun\259 ziua", "          ", " Orange", "\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Durianddddddddd", "Avocado", "Grape"] ((Just "Durianddddddddd"))
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 ["        ", "   ", "     ", "\t\t", "   "] ((Just "        "))
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 ["", "bun\259 ziua", "          ", " ", "55555\128512\128512\128512", "         ", "bun\259 ziua", "bun\259 ziua"] ((Just "          "))
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "HelloBonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 ["9999999999", "areHOW  a  ", "bb", "ccc"] ((Just "areHOW  a  "))
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 ["d\339defghijklmnopep", "abc", "dep", "bun\259 ziua", "eeeeeeeeee", "eeeeeeeeeHello,", "\339"] ((Just "d\339defghijklmnopep"))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 ["defghijmklmnop", "", "bun\259 ziua", "        \1087\1088\1080\1074\1077\1090, ", "          ", " ", "55555\128512\128512\128512", "         ", "bun\259 ziua", " "] ((Just "        \1087\1088\1080\1074\1077\1090, "))
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola,Mango \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 ["", "\9711\9711\9711", "          ", " ", "\128512\128512\128512", "         ", "", "          "] ((Just "          "))
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 ["aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 ["Apple", "Banana", "Blueberry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 ["fIdBykS", "MangoCherrry", "ccddddddddd", "ccc", "ccc"] ((Just "MangoCherrry"))
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 ["aaaa", "bbbbbb", "Cherry", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 ["acbc", "6c6666abc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"] ((Just "ggggggggManggoggggg"))
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 ["666666abc", "ndefghijklmnop", "defghijklmnbun\259", "defkghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklmnbun\259"))
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 ["hello", "HOW", "uyOuggggggggMangoggggg", "defghijklmnbun\259", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"] ((Just "uyOuggggggggMangoggggg"))
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 ["eeeeeeeeeeabc", " \1087\1088\1080\1074\1077\1090,abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\339", "eeeeeeeeeee", "defghijklmnop"] ((Just "defghijklminop"))
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 ["", "         ", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"] ((Just "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Helbblo"))
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "222", "22"] ((Just "10000000000"))
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 ["defghijklomnop", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 ["acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "zd\339defghijklmnopepiuaopdefghijklmnopqr", "qr", "eeeeeeeeee"] ((Just "zd\339defghijklmnopepiuaopdefghijklmnopqr"))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "9999999999", "222", "22"] ((Just "10000000000"))
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 ["\12371\12435\12395\12385\12399\12399,", "\12371\12435\12395\12385\12399,", "tODAY?", "\12371\12435\12395\12385\12399\12399,"] ((Just "\12371\12435\12395\12385\12399\12399,"))
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 ["", "        ", "   ", "  Grrape   ", "\t", "            ", "   \t", "   "] ((Just "            "))
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 ["defghijklmnop", "defghijklHola\246\228r\1080\1074\1077\1090mnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"] ((Just "defghijklHola\246\228r\1080\1074\1077\1090mnop"))
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 ["a", "bb", "ccc", "ddd"] ((Just "ccc"))
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 ["abc"] ((Just "abc"))
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 ["x", "y", "z", ""] ((Just "x"))
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 ["  a  ", "  a  "] ((Just "  a  "))
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 ["ccc"] ((Just "ccc"))
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 ["", "        ", "    \t", "   ", "     ", "\t", "   \t"] ((Just "        "))
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 ["", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 ["1", "\1087\1088\1080\1074\1077\1090,", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 ["abc", "defghijklmnop", "Apple", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 ["iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 ["", "\9711\9711\9711", " ", "\128512\128512\128512", "         "] ((Just "         "))
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 ["   ", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 ["", "   ", "   ", "     ", "\t", "   \t"] ((Just "     "))
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"] ((Just "10000000000"))
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 ["   ", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\9711\9711\9711", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 ["ccc", "ccc"] ((Just "ccc"))
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 ["iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 ["   ", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"] ((Just "10000000000"))
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [" ", "   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 ["1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"] ((Just "10000000000"))
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Duriaccccccccn"))
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 ["qeeeeeeeeee", "a\339bc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 ["   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "Hello, Hola, Beeeeeeeeeeonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"] ((Just "Hello, Hola, Beeeeeeeeeeonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999"] ((Just "999999999"))
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 ["bb", "ccc"] ((Just "ccc"))
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 ["abc", "fffffffffff", "Apple", "\216", "qr", "qr", "fffffffffff"] ((Just "fffffffffff"))
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 ["qeeeeeeeeee", "abc", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 ["Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\339", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 ["aziuabc", "fffffffffff", "Apple", "\216", "qr", "qr", "fffffffffff"] ((Just "fffffffffff"))
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 ["hello", "chellocc", "ccc", "ccc", "ccc"] ((Just "chellocc"))
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "fffffffffff", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "fffffffffff"))
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 ["hello", "HOW", "are", "yOu", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "333"] ((Just "10000000000"))
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 ["", "   ", "   ", "     ", "\t", "   \t", ""] ((Just "     "))
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [" ", "", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 ["", "\246\228\252", "\223", "\216", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 ["", "\9711\9711\9711", " ", "\128512\128512\128512", "         ", " "] ((Just "         "))
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 ["   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711", "\9711\9711\9711", "tODAY?"] ((Just "         "))
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 ["", "bun\259 ziua", "\9711\9711\9711\9711", " ", "\128512\128512\128512", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 ["", "        ", "    \t", "   ", "     "] ((Just "        "))
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "66666\216", "7777777", "88888888", "999999999", "10000000000", "1", "2"] ((Just "10000000000"))
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 ["bbccc"] ((Just "bbccc"))
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "bb", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 ["are", "bb", "ccc"] ((Just "are"))
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Duriaccccccccn"))
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 ["\223", "\246\228\252", "\223", "\216", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 ["Apple", "MMango", "Avocado", "Blueberry", "Cyherry", "\9711\9711\9711\9711", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"] ((Just "Blueberry"))
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"] ((Just "999999999"))
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999"] ((Just "999999999"))
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 ["szgkhWMLx", "zRFADUSNC\9711", "JNGmHOkr", "PxKKem", "\230", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd"] ((Just "zRFADUSNC\9711"))
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 ["", "\9711\9711\9711", "  ", " ", "\128512\128512\128512", "         "] ((Just "         "))
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "ccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 ["szgkhWMLx", "zRFADUSNC\9711", "TSNvGfyOuDd", "JNGmHOkr", "PxKKem", "\230", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd", "szgkhWMLx"] ((Just "TSNvGfyOuDd"))
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 ["", "        ", "     ", "22", "   \t"] ((Just "        "))
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 ["defghijklmnop", "Apple"] ((Just "defghijklmnop"))
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 ["1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 ["1", "", "\1087\1088\1080\1074\1077\1090,", "hhhhhhhhhhhhhhhh122", "4444", "\9711", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""] ((Just "hhhhhhhhhhhhhhhh122"))
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "szgkhWMLx", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Duriaccccccccn"))
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 ["defghijklmnop", "\9711\9711\9711", "  ", " ", "\128512\128512\128512", "         "] ((Just "defghijklmnop"))
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 ["  a   "] ((Just "  a   "))
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 ["", "Bonjour,", "\246\228\252", "\223", "\216", "\339", "\63743"] ((Just "Bonjour,"))
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 ["\1087\1088\1080\1074\1077\1090", "1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "888888888", "55555", "666666", "77777", "88888888", "999999999", "999999999", ""] ((Just "888888888"))
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 ["chellocc", "ccc", "ccc", "ccc", "ccc"] ((Just "chellocc"))
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "55555         ", "\9711\9711\9711"] ((Just "55555         "))
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 ["1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "7777777"] ((Just "10000000000"))
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "7777777", "88888888", "999999999", "10000000000", "1", "2"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 ["1", "\1087\1088\1080\1074\1077\1090,", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 ["1", "", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999"] ((Just "6Aplple66666"))
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 ["Apple", "bbccc"] ((Just "Apple"))
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 ["\223", "\9711", "\223", "\216", "\339", "\63743"] ((Just "\223"))
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 ["\223", "\246\228\252", "\223", "\216", "\339", "szgkhWMLx"] ((Just "szgkhWMLx"))
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Mango", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 ["defghijklmnop", "kdefghijklmnop", "Apple", "kdefghijklmnop"] ((Just "kdefghijklmnop"))
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 ["9999\9711\9711\9711\9711\&99999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"] ((Just "9999\9711\9711\9711\9711\&99999"))
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "tODAY?", "qr", "Bonjour,"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "F", "Grape", "Kiwi", "333", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 ["\223", "\246\228\252chellocc", "\223", "\216", "\339", "\63743"] ((Just "\246\228\252chellocc"))
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 ["  a   ", "  a   "] ((Just "  a   "))
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 ["cccc", "ccc", "ccc"] ((Just "cccc"))
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grap\12371\12435\12395\12385\12399,", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 ["", "\9711\9711\9711", "bun\259 ziua", " ", "qEK", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 ["", "        ", "    \t", "   ", "     ", "    \t"] ((Just "        "))
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 ["\223", "\9711", "\216", "\339", "\63743"] ((Just "\223"))
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 ["1", "22", "333", "4444", "666666", "7777777", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 ["   ", "bun\259 ziua", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "77777", "qr", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 ["   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711", "\9711\9711\9711", "tODAY?", "tODAY?"] ((Just "         "))
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 ["qeeeeeeeeee", "a\339bc", "qeeeeHola,eee", "defghijklmnop", "hello", "Bonjour,", "", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 ["", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""] ((Just "6Aplple66666"))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 ["", "        ", "    \t", "   ", "\t", "   \t"] ((Just "        "))
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 ["1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 ["abc", "dBlueberryefghijklmnop", "", "qr", "Grap\12371\12435\12395\12385\12399,"] ((Just "dBlueberryefghijklmnop"))
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 ["cccc", "ccKiwic", "ccc", "ccc"] ((Just "ccKiwic"))
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 ["1", "\1087\1088\1080\1074\1077\1090,", "333", "4444", "55555", "66666\216", "7777777", "88888888", "999999999", "10000000000", "1", "2"] ((Just "10000000000"))
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 ["bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\12371\12435\12395\12385\12399,", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 ["\63743\&6Aplple66666", "\223", "\246\228\252", "\223", "\216", "\339", "\63743"] ((Just "\63743\&6Aplple66666"))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 ["bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\12371\12435\12395\12385\12399,", "iiiiiiiiiiiiiiiiiiiAvocado", "hhhhhhhhhhhhhhhh", "4444", "hhhhhhhhhhhhhhhh"] ((Just "iiiiiiiiiiiiiiiiiiiAvocado"))
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 ["", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "9999999999", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""] ((Just "6Aplple66666"))
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 ["9999999999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 ["Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 ["abc", "defghijklmnop", "Apple", " ", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 ["Apple", "Avocado", "Hello", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Kiwi"] ((Just "Duriaccccccccn"))
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 ["", "bun\259 ziua", " ", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 ["1", "\1087\1088\1080\1074\1077\1090,", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "\1087\1088\1080\1074\1077\1090,"] ((Just "10000000000"))
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 ["", "MMango", "     ", "22", "   \t"] ((Just "MMango"))
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 ["", "        ", "     ", "22", "   \t", ""] ((Just "        "))
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 ["ccc", "cc"] ((Just "ccc"))
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 ["1", "", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"] ((Just "6Aplple66666"))
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 ["hello", "HOW", "\128512\128512\128512", "are", "yOu", "DOiNG", "tODAY?"] ((Just "tODAY?"))
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 ["defghijklmnop", "  ", " ", "\128512\128512\128512", "         ", " "] ((Just "defghijklmnop"))
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 ["NEs", "iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "bb", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090"))
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "ccc", "ccc"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 ["1", "22", "3333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "666666", "333"] ((Just "10000000000"))
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 ["Avocado", "Banana", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 ["", "\9711\9711\9711", " ", "\128512\128512\128512", "         ", ""] ((Just "         "))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Duriaccccccccn"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 ["aziuabc", "fffffffffff", "Apple", "\216", "qqr", "qr", "fffffffffff", "fffffffffff"] ((Just "fffffffffff"))
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc", "cccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 ["Apple", "Avocado", "Orangne", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 ["1", "\1087\1088\1080\1074\1077\1090,", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000", "88888888"] ((Just "10000000000"))
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999", "\1087\1088\1080\1074\1077\1090,"] ((Just "999999999"))
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088bun\259 ziua\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088bun\259 ziua\1074\1077\1090"))
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 ["abc", "defghijklmnop", "Appple", " ", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "4444"] ((Just "10000000000"))
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 ["iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb", "10000000000"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "AvoJNGmHOkrdo", "Avocado"] ((Just "AvoJNGmHOkrdo"))
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 ["   ", " ", "Appl", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 ["", "Bonjour,", "\246\228\252", "\223", "Bonj", "\216", "\339", "\63743"] ((Just "Bonjour,"))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "77771227", "55555", "666666", "77777", "88888888", "999999999"] ((Just "999999999"))
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 ["", "bun\259 ziua", "\9711\9711\9711\9711", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\128512\128512\128512"] ((Just "bun\259 ziua"))
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 ["a", "        ", "    \t", "   ", "     "] ((Just "        "))
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 ["  a  ", "  a  ", "  a  "] ((Just "  a  "))
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 ["", "bun\259 ziua", "\9711\9711\9711\9711", " ", "\1087\1088\1080NEs\1074\1077\1090", "\128512\128512\128512", "         ", "bun\259 ziua"] ((Just "bun\259 ziua"))
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 ["Apple"] ((Just "Apple"))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 ["55555", "Apple", "bbccc", "bbccc"] ((Just "55555"))
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "Banana"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 ["iiiiiiiiiiiiiiiiiii", "        ", "10000000000", "bb", "\9711", "ccc", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "3333", "4444", "55555", "66666\216", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "999999999"] ((Just "10000000000"))
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 ["defghijklmnop", "  ", " ", "\128512\128512\128512", "         ", " ", "\128512\128512\128512"] ((Just "defghijklmnop"))
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 ["aziuabc", "fffffffffff", "122", "\216", "qqr", "", "qr", "fffffffffff", "fffffffffff", "fffffffffff", "qqr"] ((Just "fffffffffff"))
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeeeeeeee6666", "333"] ((Just "66qeeeeeeeee6666"))
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 ["1", "22", "333", "66666Durian6", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"] ((Just "66666Durian6"))
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"] ((Just "defghijklmnop"))
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 ["ccccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 ["1", "", "\1087\1088\1080\1074\1077\1090,", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"] ((Just "999999999"))
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 ["22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 ["", "\9711\9711\9711", " ", "\128512\128512\128512", "    \t"] ((Just "    \t"))
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [" ", "", " ", "\128512\128512\128512", "\9711\9711\9711", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711", "\9711\9711\9711"] ((Just "\128512\128512\128512"))
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 ["1", "22", "333", "4444", "555555", "666666", "7777777", "iiiiiiiiiiiiiiiiiii", "TyUNzlo", "10000000000", "666666", "7777777"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 ["1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "9999999999", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 ["   ", "bun\259 ziua", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?"] ((Just "bun\259 ziua"))
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 ["defghijklmnop", "  ", " ", "\128512\128512\128512", "         ", "Appple", " "] ((Just "defghijklmnop"))
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 ["c\230ccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 ["\9711\&66666\216\9711\9711", "   ", "bun\259 ziua", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?"] ((Just "\9711\&66666\216\9711\9711"))
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 ["\223", "\9711", "\223", "\223\223", "\216", "\63743"] ((Just "\223\223"))
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"] ((Just "BonAvoJNGmHOkrdojour,"))
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 ["MMango", "Durian", "     ", "22", "   \t", "22"] ((Just "MMango"))
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 ["", "\9711\9711\9711", "\128512\128512\128512", "         ", "", ""] ((Just "         "))
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 ["", "        ", "     ", "22", "9999\9711\9711\9711\9711\&99999"] ((Just "9999\9711\9711\9711\9711\&99999"))
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"] ((Just "66qeeehelloeeeeee6666"))
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola,H \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090"))
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Avocado"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 ["Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"] ((Just "  a  "))
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 ["", "\246\228\252", "\223", "\216", "\230", "\339", "\63743", "\339"] ((Just "\246\228\252"))
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 ["Aplple", "Avocado", "Banana", "Blueberry", "Lemon\339", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"] ((Just "Blueberry"))
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 ["", "bun\259 ziua", "\9711\9711\9711\9711", " ", "\128512\128512\128512", "         ", " "] ((Just "bun\259 ziua"))
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 ["1", "", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"] ((Just "6Aplple66666"))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "Avocado", "666666", "66qeeehelloeeeeee6666", "333"] ((Just "66qeeehelloeeeeee6666"))
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "1"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 ["abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"] ((Just "10000000000"))
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 ["Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "99999abc", "bb", "bb"] ((Just "99999abc"))
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 ["", "\246\228\252", "\223", "\216", "\230", "\339", "\63743", "\339", "\339"] ((Just "\246\228\252"))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 ["", "\246\228\252", "\223", "\216", "\339", "\63743", ""] ((Just "\246\228\252"))
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 ["         ", "", "        ", "    \t", "   ", "     ", "\t", "   \t"] ((Just "         "))
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "7777777", "88888888", "99999999", "10000000000", "\1087\1088qeeeeeeeee\1080\1074\1077\1090,", "1", "2", "2", "4444"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 ["", "\246\228\252", "\223", "\216", "\230\9711", "\339", "\63743", "\216"] ((Just "\246\228\252"))
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "Banan"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "F", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090"))
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 ["9999999999", "1", "22", "333", "4444", "55555", "4", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 ["Appl", "Avocado", "cccccccc", "Banana", "Cyherry", "Blueberr\1087\1088\1080\1074\1077\1090y", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Blueberr\1087\1088\1080\1074\1077\1090y"))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 ["9999999999", "1", "22", "333", "4444", "4", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 ["44", "1", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "55555", "6Aplple66666", "77777", "999999999", "999999999", "6Aplple66666"] ((Just "6Aplple66666"))
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 ["ccccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "888888888", "ccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 ["abc", "defghijklmnop", "Bonjour,", "", "qeeeeHola,eee", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Appple", "Bonjour,", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 ["Hola,H", "1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "\223", "bbccc", "666666", "555555"] ((Just "88888888"))
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "66666\216", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1"] ((Just "10000000000"))
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 ["  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"] ((Just "  a  "))
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Mango"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 ["Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Blueberry"] ((Just "fffffffffff"))
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "DuriaccccccccnHello,", "Duriaccccccccn", "Fig", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "DuriaccccccccnHello,"))
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 ["iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\9711", "ccc", "bb", "bb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 ["tODAY?", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 ["are", "bb", "cccc", "ccc"] ((Just "cccc"))
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 ["are", "", "Bonjour,", "\246\228\252", "\223", "\216", "\339", "Graziuape", "\63743"] ((Just "Graziuape"))
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 ["Apple", "Avocao", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"] ((Just "Blueberry"))
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 ["44", "qeeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "qr", "Bonjour,"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,", "qr"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 ["1", "", "\1087\1088\1080\1074\1077\1090,", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\9711", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""] ((Just "hhhhhhhhhhhhhhhh122"))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 ["cccc", "ccKiwic", "ccc"] ((Just "ccKiwic"))
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 ["   ", "bun\259 ziua", " ", "   ", "         ", "\9711\9711\9711", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 ["  a  ", "bb", "ccc", "  a  ", "bb"] ((Just "  a  "))
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 ["ccccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "ccc", "ccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 ["", "        ", "   ", "     ", "\t"] ((Just "        "))
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 ["1", "", "\1087\1088\1080\1074\1077\1090,", "hhhhhhhhhhhhhhhh122", "44444", "\9711", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", "", "77777"] ((Just "hhhhhhhhhhhhhhhh122"))
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 ["iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\9711", "ccc", "bb", "b"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [" ", "   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711", " "] ((Just "         "))
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 ["DOiNG", "\9711\9711\9711", "bun\259 ziua", " ", "55555         ", "\9711\9711\9711"] ((Just "55555         "))
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 ["1", "22", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"] ((Just "10000000000"))
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 ["  a  ", "bb", "ccc", "bb", "bb", "bb"] ((Just "  a  "))
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 ["", "Bonjour,", "\246\228\252", "\223", "\216", "\339", "\63743", "\216"] ((Just "Bonjour,"))
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 ["qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,", "qeeeeeeeeee"] ((Just "BonAvoJNGmH,Okrdojour,"))
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 ["defghijklmnop", "  ", " ", "\128512\128512\128512", "         "] ((Just "defghijklmnop"))
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 ["1", "", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "77771227", "55555", "666666", "77777", "88888888"] ((Just "77771227"))
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 ["cccc", "TSNvGfDd", "ccKiwic", "ccc"] ((Just "TSNvGfDd"))
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 ["1", "22", "333", "77777", "4444", "666666", "777a\339bc777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 ["    ", "bun\259 ziua", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 ["", "Bonjour,", "\246\228\252", "\223", "\216", "\339"] ((Just "Bonjour,"))
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 ["aaaa", "bbbbbb", "ccccccccc", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 ["", "bun\259 ziua", "\9711\9711\9711\9711", " ", "\128512\128512\128512", "55555", "         ", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "Bonjour,", "Bonjour,"] ((Just "defghijklmnop"))
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 ["1", "22", "333", "4444", "55555", "666666", "7777b777", "88888888", "999999999", "10000000000", "666666", "333", "1"] ((Just "10000000000"))
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 ["ccccc", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "888888888", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 ["1", "", "\1087\1088\1074\1077\1090,", "\1087\1088\1080\1074\1077\1090,", "122", "4444", "iiiiiiiiiiiiiiiiiiiAvocado", "6Aplple66666", "77777", "88888888", " 999999999", "999999999", "999999999"] ((Just "iiiiiiiiiiiiiiiiiiiAvocado"))
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 ["qeeeeeeeeee", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 ["1", "9999999999", "", "\1087\1088\1080\1074\1077\1090,", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\9711", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""] ((Just "hhhhhhhhhhhhhhhh122"))
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 ["", "BonjourDuriaccccccccn,", "bun\259 ziua", " ", "         ", "\9711\9711\9711"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 ["1", "\1087\1088\1080\1074\1090\1077\1090,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"] ((Just "10000000000"))
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 ["   ", "bun\259 ziua", " ", "   ", " a", "         ", "\9711\9711\9711", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "333", "4444", "55555", "66666\216", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "7777777"] ((Just "10000000000"))
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "Mango", "Orange"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 ["55", "Apple", "bbccc", "bbccc"] ((Just "Apple"))
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"] ((Just "Blueberry"))
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 ["Or", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 ["Apple", "MMango", "Avocado", "Banana", "Cyherry", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"] ((Just "88888888"))
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 ["   ", "bun\259 ziua", " ", "       ", " a", "         ", "\9711\9711\9711", "\9711\9711\9711"] ((Just "bun\259 ziua"))
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 ["1", "\1087\1088\1080\1074\1077\1090,", "22", "33", "444", "66qeeeeeeeee6666", "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"] ((Just "Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 ["", "\246\228\252", "\223", "\216", "\230", "\339", "\63743", "\246\228\252"] ((Just "\246\228\252"))
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 ["Or", "  a  ", "ccc", "bb", "bb", "99999999", "bb"] ((Just "99999999"))
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "bbCherry"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 ["Avocado", "Banan\1087\1088\1074\1077\1090,a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"] ((Just "Duriaccccccccn"))
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 ["Avocado", "Banan\1087\1088\1074\1077\1090,a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre", "Banan\1087\1088\1074\1077\1090,a"] ((Just "Duriaccccccccn"))
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "7755777", "1", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 ["Apple", "Avocado", "Blueberry", "Durian", "\9711\9711\9711\9711", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"] ((Just "Blueberry"))
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 ["1", "\1087\1088\1080\1074\1077\1090,", "122", "333", "4444", "11", "55555", "666666", "   ", "7777777", "88888888", "999999999", "10000000000", "\1087\1088\1080\1074\1077\1090,"] ((Just "10000000000"))
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 ["22", "333", "\1087\1088bun\259", "666666", "7777777", "88888888", "999999999", "10000000000", "88888888"] ((Just "10000000000"))
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\1087\1088\1074\1077\1090,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana", "Avocado"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 ["", "\9711\9711\9711", " ", "\128512\128512\128512", "   ", "", ""] ((Just "\9711\9711\9711"))
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 ["qeeeeeeeeeee", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "Mango", "Orange", "44Orange"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", " a", "10000000000", "22", "7777777"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb", "eeeeeeeeee"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 ["cccc", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088bun\259 ziua\1074\1077\1090", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola, \1087\1088bun\259 ziua\1074\1077\1090"))
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado", "Cyherry"] ((Just "Blueberry"))
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "\128512\128512\128512", "iiiiiiiiiiiiiiiiiii", "bbbbbbb", "eeeeeeeeee"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 ["abc", "defghijklmnop", " ", "qr", " "] ((Just "defghijklmnop"))
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 ["", "bun\259 ziua", " ", "         ", "\9711\9711\9711", " "] ((Just "bun\259 ziua"))
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 ["  a    "] ((Just "  a    "))
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 ["  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"] ((Just "kdefghijklmnop"))
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 ["\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "cccc", "ccc", "ccc", "ccc"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 ["cccc", "ccKiwic", "ccc", "ccc", "ccc"] ((Just "ccKiwic"))
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 ["defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 ["6666666", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"] ((Just "88888888"))
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 ["Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\339", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Grape"] ((Just "Blueberry"))
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 ["tODAY?", "\63743\&6Aplple66666", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 ["", "MMango", "     ", "22", ""] ((Just "MMango"))
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 ["Apple", "bbccc", "bbccc", "bbccc"] ((Just "Apple"))
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 ["1", "9999999999", "", "\1087\1088\1080\1074\1077\1090,", "hhHello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090hhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\9711", "999999bbbbbb999", "666666", "77777", "88888888", "999999999"] ((Just "hhHello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090hhhhhhhhhhhhhh"))
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 ["qeeeeeeeeee", "a\339bc", "qeeeeHola,eee", "         qr", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"] ((Just "qeeeeHola,eee"))
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 ["\9711\9711\9711", " ", "\128512\128512\128512", "    \t"] ((Just "    \t"))
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [" ", "", " ", "\128512\128512\128512", "         ", "\1087\1088\1080\1074\1077\1090,", "\9711\9711\9711", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\9711", "ccc", "bb", "bbb"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [" ", "   ", "  ", "         ", "\9711\9711\9711", "\9711", "\9711\9711\9711", "\9711\9711\9711", " "] ((Just "         "))
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 ["iiiiiiiiiiiiiiiiiii", "Mango", "Appple", "10000000000", "bb", "\9711", "ccc", "bbCherry"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 ["Hello, Hola, Bonjour, \12371\12435\12395\12385\12399, \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090\&555555", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello", "\3754\3760\3738\3762\3725\3732\3765, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080\1074\1077\1090"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090\&555555"))
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 ["qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOFkrdojour,", "qeeeeeeeeee", "qeeeeeeeeee"] ((Just "BonAvoJNGmH,Okrdojour,"))
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 ["", "bun\259 ziua", "", "\9711\9711\9711\9711", " ", "\128512\128512\128512", "         ", " "] ((Just "bun\259 ziua"))
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "ggggggggggggg"] ((Just "Liiiiiiiiiiiiiiiiiiiemon"))
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 ["Durian", "ccc"] ((Just "Durian"))
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 ["abc", "defghijklmnop", "Bonjour,", "", "BonjourDuriaccccccccn,", "qeeeeHola,eee", "Bonjour,"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 ["ziua", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"] ((Just "Blueberry"))
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 ["1", "22", "333", "4444", "55555", "666666", "7777777", "66Avocao", "88888888", "aaaa", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"] ((Just "66qeeehelloeeeeee6666"))
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 ["Apple", "Avocado", "Orangne", "Banana", "Blueberry", "qeeeeeeeee", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn", "Kiwi"] ((Just "Duriaccccccccn"))
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 ["22", "333", "44444", "555555", "666666", "7777777", "88888888", "999999999", "666666"] ((Just "999999999"))
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 ["Avocado", "Banan\1087\1088\1074\1077\1090,a", "Avocado", "NDOiNG", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"] ((Just "Duriaccccccccn"))
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 ["Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Oranege", "Blueberry"] ((Just "fffffffffff"))
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 ["", "    \t", "   ", "     ", "\t", "   \t"] ((Just "    \t"))
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 ["   ", " ", "\128512\128512\128512", "         ", "\9711\9711\9711", "tODAY?", "\128512\128512\128512", "\9711\9711\9711", "tODAY?"] ((Just "         "))
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 ["ziua", "  a  ", "bb", "ccc", "bb", "bb", "B9999999999eeeeeeonjour,", "bb"] ((Just "B9999999999eeeeeeonjour,"))
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "9999\9711\9711\9711\9711\&99999", "7777777", "666666", "1"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 ["1", "\1087\1088\1080\1074\1090\1077\1090,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "44444", "4444", "1", "7777777"] ((Just "10000000000"))
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 ["", "\246\228\252", "\223", "\216", "\339", "\63743", "", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 ["qeeeeeeeeee", "defghijklmnop", "", "qr", "qr", "defghijklmnop"] ((Just "defghijklmnop"))
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 ["1", "", "\1087\1088\1080\1074\1077\1090,", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1", "88888888"] ((Just "999999999"))
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 ["", "        ", "    \t", "   ", "\t55", "\t", "   \t"] ((Just "        "))
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 ["Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090", "\12371\12435\12395\12385\12399, Bonjour,u Hello, Hola,H \1087\1088\1080\1074\1077\1090", "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\1080NEs\1074\1077\1090", "\1087\1088\1080\1074\1077\1090, Hola, Bonjour, \12371\12435\12395\12385\12399, Hello"] ((Just "Hello, Bonjour, \12371\12435\12395\12385\12399, Hola, \1087\1088\&77771227\1080NEs\1074\1077\1090"))
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 ["", "\246\228\252", "", "\216", "\339", "\63743", "", "\339", "\63743"] ((Just "\246\228\252"))
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Beeeeeeeeeeonjour,", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"] ((Just "BonAvoJNGmHOkrdojour,"))
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Cyhry", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"] ((Just "Blueberry"))
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 ["iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb", "ccc"] ((Just "iiiiiiiiiiiiiiiiiii"))
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 ["\63743\&6Aplple66666", "\223", "\246\228\252", "\216", "\339", "\63743"] ((Just "\63743\&6Aplple66666"))
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 ["", " ", "         ", "\9711\9711\9711"] ((Just "         "))
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 ["Apple", "abc", "defghijklmnop", "Bonjour,", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 ["are", "bb", "ccc", "ccc"] ((Just "are"))
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 ["", "\9711\9711\9711", "bun\259 ziua", " ", "\128512\128512\128512", "55555         "] ((Just "55555         "))
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 ["Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Avocadqro", "Grape", "Kiwi", "DOiNG", "55555", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 ["Hello", "dBlueberryefghijklmnop", "", "qr", "Grap\12371\12435\12395\12385\12399,"] ((Just "dBlueberryefghijklmnop"))
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"] ((Just "Duriaccccccccn"))
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 ["Apple", "Appple", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "Mango", "Orange", "44Orange", "Durian"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "DOiNG", "Bonjour,"] ((Just "BonjourDuriaccccccccn,"))
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh"] ((Just "hhhhhhhhhhhhhhhh"))
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 ["Apple", "Avocado", "Banana", "555555", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "bQYg", "Kiwi", "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090", "Mango", "Orange", "44Orange"] ((Just "\12371\12435\12395\12385\12399, Bonjour, Hello, Hola, \1087\1088\1080\1074\1077\1090"))
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 ["22", "33         3", "44444", "666666", "7777777", "88888888", "999999999", "666666"] ((Just "33         3"))
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "666666", "1"] ((Just "Beeeeeeeeeeonjour,"))
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 ["ccfffffffffff", "  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"] ((Just "kdefghijklmnop"))
  putStrLn "ok 934 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  chunk0011
  chunk0012
  chunk0013
  chunk0014
  chunk0015
  chunk0016
  chunk0017
  chunk0018
  putStrLn "OK"
