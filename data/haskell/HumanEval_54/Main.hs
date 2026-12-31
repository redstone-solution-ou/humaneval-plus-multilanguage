module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> String -> Bool -> IO ()
check c s0 s1 expected = do
  let result = sameChars s0 s1
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "eabcdzzzz" "dddzzzzzzzddeddabc" True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "abcd" "dddddddabc" True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "dddddddabc" "abcd" True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "eabcd" "dddddddabc" False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "abcd" "dddddddabcf" False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "eabcdzzzz" "dddzzzzzzzddddabc" False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "aabb" "aaccc" False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "ab" "cd" False
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "abcd" "cbad" True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "aaa" "aaa" True
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "abc" "def" False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "aaabbbccc" "abbabcbc" True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "abcdefg" "gfedcba" True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "abbcccddddeeeee" "abcde" True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "12345" "54321" True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "hello" "world" False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "" "" True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "524321" "5432" False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "cdcd" "" False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "aaabbbccc" "abbbabcbc" True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "abbabcbc" "abc" True
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "123445" "54321" True
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "hoelldefo" "helldefo" True
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "aaabbbccc" "world" False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "adbbcccddddeeeeehelldefo" "abcde" False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "abcde" "abcde" True
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "abecde" "abecde" True
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "5432cababecdead" "cababecdead" False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "5432cababecdead" "5432cababecdead" True
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "5432caaaababecdead" "5432cababecdead" True
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "ab54321fg" "gfedcba" False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "aaa1234a5bbbccc" "aaa1234a5bbbccc" True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "123445" "514321" True
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "5432caaaabacababecdeadbecdead" "5432cababecdead" True
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "ab" "cbad" False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "abcdegfedcba" "abcdegfedcba" True
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "5432" "cdcd5432" False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "543543221" "abcdeadbbcccddddeeeeehelldefogfedcba" False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "5432caaaabacaabcd" "abcd" False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "abbcccddddeeeee" "" False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "123445" "5143241" True
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "5432caaaabacaababbcccddddeeeeecd" "abcd" False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "llo" "helleo" False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "123445" "" False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "abcdcb5143241a514321de" "abcdcbadcbade" False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "abcd" "aabcdbcd" True
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "abcdegfedcba" "aabcdegfedcba" True
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "abcdeadbbcccddddeeeeehelldefogfedcba" "54321" False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "abcdeadbbcccddddeeeeehelabdcba" "54321" False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "cdcd" "ccd5143241cd" False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "aab" "cd" False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "aabcdefgb" "12345" False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "abbbabcbc" "1234545" False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "5432" "abcdegfedcba" False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "aabcdefgb" "aaa" False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "abcc" "def" False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "54342" "5432" True
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "5432caaaabacababecdeadbecdead" "5432cababecdaabcdefgbead" False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "llohelldefo" "llo" False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "abcdcb5143241a514321db" "cd" False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "5432caaaabacaababbcccddddeeeeecd" "abcabcdcb5143241a514321db" False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "5432" "cababecdead" False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "abbhelleoc" "abbhelleoc" True
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "cdcd" "cdcd" True
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "aab" "123" False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "5432caaaabacaababbcccddddeeeeecd" "cabcd" False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "abcdcbadcbade" "aabcdefgb" False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "5432caaaababecdead" "aabcdbcd" False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "aaa" "aaaa" True
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "abcdegfedcba" "5432" False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "5432caaaabacaababbcccddddeeeeecd" "abbabcbc" False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa" "abcdeadbbcccddddeeeeehelldefogfedcba" False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "aabcdcbadcbade" "aabcdefgb" False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "llaaa1234a5bbbccco" "llo" False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "aaabbbccc" "a5432caaaabacababecdeadbecdeadbabcbc" False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "abcdcb5143241a514321de" "abcdeadbbcccddddeeeeehelabdcbabecde" False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "abde" "abcde" False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "54321" "helldefo" False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "5432caaaababecdead" "5432c3ababecdead" True
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "abcdcb5143241a514321de" "54321" False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "123454" "1234545" True
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "cabbhelleoc" "ableoc" False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa" "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa" False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "abbbcabcbc" "1234545" False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "abc" "abc" True
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "54321" "abcdeadbbcccddddeeeeehefogfedcba" False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "5432caaaabacaabcd" "cabcd" False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "cabeoc" "cabbhelldefeoc" False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "5432caaaabacaababbcccddddeeeeecd" "cabc" False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "abaabde" "a5432caaaabacababecdeadbecdeadbabcbc" False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "hlello" "hlello" True
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "5432caaaabacababecdeaadbecdead" "5432cababecdead" True
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "abbbabcbc54321" "abbbabcbc" False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "5432cabecdead" "5432cababecdead" True
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "123abde45" "54321" False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "5c432cababecdea" "5c4aabcdcbadcbade32cababecdead" True
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "abcabcdcb514324aaa1a514321db" "abcabcdcb5143241a514321db" True
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "5432caaaabacaababhoelldefobcccddddeeeeecd" "abbaabbbabcbcbcbc" False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "544cbaaaa1234a5bbbcccd32" "544cbad32" False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "abcdcbadcbade" "abbc" False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "aaabbbccdcd5432cc" "abbabcbc" False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "aabcdbcd" "hlello" False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "cd" "abcd" False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "abbbabcbc" "1234123445545" False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "abcdeadbbcccddddeeeeehelldefogfedcba" "abbhelleoc" False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "babbabcbc" "5432" False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "abcdeadbbcccaebcdeadbbcccddddeeeeehelabdcbaaa" "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa" False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "aaaaaeeeiou" "iaueoaiueiiaaa" True
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" True
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "Hello, World!" "lohedrWl!o ," False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "1234567890" "0987654321" True
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "tacocat" "cattaco" True
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "may the force be with you" "The Force Is Strong With You" False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "abcdefghijklmnopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "gazelle!" "The Force Is Strong With You" False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "beabcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "tacocspecterat" False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "gazelle!" "The Force Is Sthrong With You" False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "Amaze" "The hquick brown fox jumps over the lazy dog" False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "0987654321" "0987654321" True
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "you" "cattaco" False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "1234567890" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "foStrongrce" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "may" "0987654321" False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps over the lazy dog" False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "gaz!elle!" "gazelle!" True
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "may" "of" False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "Sthrong" "0987654321" False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "12345lohedrWl!o ,67890" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "0987654321" "foStrongrce" False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "abcdefghijknopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "tacocat" "cattlohedrWl!oco" False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "12345lohedrWl!o ,67890" "12345lohedrWl!o ,67890" True
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "12345lohedrWl!o" "The Force Is Strong With You" False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "tacocspeGod!e" "tacocspeGod!e" True
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "specter" "habcddogefghijklmnopqrstuvwxyz" False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "specterSthrong" "0987654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "cattaco" False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "you" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "wSthrongith" "cat" False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "may the force be wiaueoaiueiiaaaith you" "The Force Is Strong With You" False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "gaze!" "gaze!" True
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps ovenr the lazy dog" False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "gaze!" "tacocspecteThe Force Is Sthrong With Yourat" False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "may the force be with" "The Force Is Strong With You" False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "caattacco" "caattaco" True
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "mayy" "jumps" False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "1234567890" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" True
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "mayy" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "dazzling" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "0987654321" "ovenr098765432gazelle!" False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "Amaze" "Amaze" True
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "with" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "cattlohedrWl!gaze!oco" "cattlohedrWl!oco" False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "abcdefghijknopqrstuv0987654321wxyz" "abcgorgeous,defghijknopqrstuv0987654321wxyz" False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "abcdefghijklmnoprqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "12345678gorgeous,90" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "The Force Is Sttrong With You" "The Force Is Strong With You" True
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "1234567890" "abcdefghijklmnopqrstuvyz" False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "1234567890" "1234567890" True
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "ovenr098765432gazelle!" "ovenr098765432gazelle!" True
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "09876543221" "0987654321" True
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "tacocspecterat" "tacocspecterat" True
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeeZeZeZeZeZeZeZeZeZeZe" "cattaco" False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "force" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "Amaze" "0987654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "m" "of" False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "foStrongrce" "you" False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "Tbrown fox jumps ovenr the lazy dog" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "cattlohedrWl!gaze!oco" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "12345lohedrWl!o ,678090" "12345lohedrWl!o ,67890" True
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghijklmnopqrrstuvwxyz" False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "Hello," "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" True
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "gaze!" False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "The Force Is Sttrong With You" "The Force Is Sttrong With You" True
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "mayy" "jpumps" False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "12345lohedr!Wl!o ,678090" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "12345lohedrWl!o" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" True
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" True
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "sltunning," "sltunning," True
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "ZYXWVUTSMRQPONMLKJIHGFEDCBA" "abcdefghijknopqrstuvwxyz" False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "with" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "sltunning," "sltnning," False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "abcdefghuijknopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "aaaaaeeeiou" "aaaaaeeeiou" True
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "taocat" "tacocat" True
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "iaueoaiueiiaaa" "The quick brown fox jumps ove the lazy dog" False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "122345678990" "12345678990" True
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "bewitching," "0987654321" False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "Tbrown fox jumps ovenr the lazy dog" "dog21" False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "throng" "0987654321" False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "catttaco" "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "tacocat" "tacocat" True
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "12345cat678990" "12345678990" False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "dog21" "dog21" True
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "catttaco" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" True
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "caattaco" "12345lostunning,hedrWl!o ,67890" False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "Tbrown fox jumps over the lazy dog" "Tbrown fox jumps over the lazy dog" True
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "dog" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "" "the" False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "ZYXWVUTSMRQPONMLKJIHGFEDCBA" "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "12o345lohedrWl!o" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "mayyy" "jumps" False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "ttolohedrWl!oco" "ttlohedrWl!oco" True
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "taoocat" "tacocat" True
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "m" "0987654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "abcdefghijklmnoprqrstuvwxyz" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "Sttrong" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps over the lazyx dog" False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "sltnning," "sltunni" False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "foxdazzling" "abcdefghijklmnouvwxyz" False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "tacocspecterat" "tacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "gazelle!" "gazellze!" True
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "12345You678990" "122345678990" False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZYXWVUTSRQPONMLKJIHGFEDCBA" True
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "cat" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "mayy" "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!" False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco" "tacocat" False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "The hquick brown fox jumps over the lazy dog" "The hquick brown fox jumps over the lazy dog" True
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "12345lohedrWl!o ,67890" "abcdefghijklmnuvwxyz" False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "forrce" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "God!" "God!" True
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxytacocatA" "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "cattlohedrWl!gaze!oco" "Sttrong" False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "e quick brown fox jum0987654321azy dog" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "mayy" "mayy" True
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "tacocspecterat" "The Force Is Strong With You" False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "The quick brown fox jumps ovve the lazy dog" "The quick brown fox jumps ove the lazy dog" True
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "may the force hbe with you" "The Force Is Strong Wth You" False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "The Force Is Stronfoxg With You" "The Force Is Strong With You" False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "foStrongrce" "theyou" False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "of" "The" False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "thrtong" "abcdefghijklmnopqrrstuvwxyz" False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "dog121" "dog21" True
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "cattlohedrWl!gaze!oco" "cattlohedrWl!oo" False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "abcdefghijknopqrstuv0987654321wxyz" "dog121" False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "theyou" False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "caattaco" "123o45lostunning9,hedrWl!o ,67890" False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "1234r5Hello,lohedrWl!o ,678090" "1234r5lohedrWl!o ,678090" False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "aaaaaeeeiou" "Sthrong" False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "may" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "The quick brown fox jumps ovve the lazy dog" "The quick brown fox jumps ovve the lazy dog" True
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321" "0987654321" False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "Ztacocspecteratabcdefghijklmnoprqrstuvwxyz4321YXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "God!" False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "foStrongrce" False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "gorgeous,!" "oStrongre" False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "orgeous," "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" True
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "09876543221" "tacocspecterat" False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "0987654The quick brown fox jumps over the lazy dog21" "of" False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "cat" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "gazelle!" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "mayyy" "12o345lohedrWl!o" False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "abcdfefghiGod!" "abcdfefghiGod!" True
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "specter" "force" False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "The hqudazThebStrongabcdefghijknoxyzrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "12345567890" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "cattlohedrWl!oco" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "The quick brown fox jumps ovve the lazy dog" "cat" False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "habcddogefghijklmnopqrstuvwxyz" "Hello, World!" False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "ZYXWVUTSMRQPONMLKjumpsCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "specterSthrong" "Strongabcdefghijknopqrstuvwxyz" False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "ovenr" "12345lohedrWl!o ,67890" False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "tacocspecteThe Force Is Sthrong With Yourat" "tacocspecteThe Force Is Sthrong With Yourat" True
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "123645567890" "12345567890" True
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "foxdazzling" "The Force Is Strong With Yuou" False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "taoocafoStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrcet" "tacocat" False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "abofcdefghijklmnopqrstuvwxyz" "World!" False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "12345lohedr!Wl!forceo" "The Force Is Strong With You" False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "123456789" "1234567890" False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "Sthrobewitching,ng" "Sthrong" False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" True
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "Sttrong" "Sttrong" True
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "12345lohedrWl!o ,678090" "12345lohedrWl!o ,678090" True
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "mm" "of" False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "habcddogecfghijklmnopqrstuvwxyz" "habcddogefghijklmnopqrstuvwxyz" True
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "The hquick brown fox juer thelazy dog" "The hquick brown fox jumps over the lazy dog" False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "12o345lohedrWl!o" "The Force Is Strongabcdefvwxyz Wityh You" False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "abcdefghijklmnopqrstuvwxyz" "Sttrong" False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "12345lohedr3Wl!o" "12345lohedrWl!o" True
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "12345You678990" "12345You678990" True
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "of" False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "The hquick bro" "The hquick brown foxdog" False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "may the force be wiaueoaiueiiaaaith you" "e" False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "caattaco" "caattaco" True
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "Strongabcdefghijknoxyz" "tacocspeabcdefghiGod!" False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "The Force Iofs Sttrong forrceWith You" "The Force Is Sttrong With You" False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "you" "you" True
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "The" "The Force Is Strong Wth You" False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "juer" "Sttro" False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "afbcdefghijfklmnopqrstuvwxyz" "dog" False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "the" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar Strongabcdefghijknoxyzgazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "09876543221" "09876543221" True
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "gazel!le!" "gazellze!" True
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "may the force be with you" "The Force Is Strong W ith You" False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "Yuou" "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "mayy" "God! Amaze a stunning, g orgeous, bewitchabcdefghijklmnopqrstuvyzing, and dazzling specter of myThe hquick brown fox jumps over the lazy dog gtdear gazelle!" False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco" "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog" False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "12o345loheWthdrWl!o" "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "tacoforrceWithcspectet" "tacocspectet" False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "The Force Is Strongabcdefvwxyz Wityh You" "Tbrown fox jumps over the lazyx dog" False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "klmnopThe Force Is Sthrong With You" "abcdefghijklmnopThe Force Is Sthrong With You" False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "dog21" "mayy" False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "gazgcattaco" "gazcattaco" True
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "gggaze!" "ggaze!" True
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "gazelle!" "juer" False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "Hello," "tacocspecteThe Force Is Sthrong With Yourat" False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" True
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "The Force Is oStrong W ith You" "The Force Is oStrong W ith You" True
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do1" "098765423221" False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "Strongabcdefghijknoxyz" "tacocspecteThe Force Is Sthrong With Yourat" False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "madbewitching,y" "may" False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "Tbrown fox jumps over the lazy dog" "mm" False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "ZYXWVMLKJIHGFEDCBA" "abcdefghijknopqrstuvwxyz" False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "ZYXWVUTSMRQPONMLZYXWVMLKJIHGFEDCBA" "tacocspecteThe Force Is Sthrong With Yourat" False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "caatbewitchabcdefghijklmnopqrstuvyzing,taco" "123o45lostunning9,hedrWl!o ,67890" False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "speceter" "specter" True
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "122345678990" "122345678990" True
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!" False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "gazelle!" "gazellae!" True
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "abcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "tacoforrceWithcspectet" False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter ofr my gdear gazelle!own fox jumps over the lazy do1" "098765423221" False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "abcdefghijknopqrstuvwxyz" "tacocspectet" False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "Sttro" "Sttro" True
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "aaaaiou" "Sthrong" False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "may theThe Force Is Strong Wth You force be with you" "Yourat" False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21" False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "theyou" False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "m" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "gazbbbbbbbbaaaaaaaaaaaaaaaaaaaaaaelle!nopqrstuvwxyz" "abcdefghuijknopqrstuvwxyz" False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "klmnopThe Force Is Sthrong With You" False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "gazgcattaco" "The qugazelle!ownickZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA brown fox jumps over the lazy dog" False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "e quick brown fox jum0987654321azy dog" "abcdefghijklmnopqrstuvyz" False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "dog121" "dog121" True
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "throng" "rthrong" True
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1" True
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "0987654The quick brown fox jumps over the lazy dog21" "0987654The quick brown fox jumps over the lazy dog21" True
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21" "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21" True
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "gazelle!" "hqudazThebrGod!" False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "Sttorong" "Sttrong" True
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "The hquick browwn fox jumps over the lazy dog" "The hquick brown fox jumps over the lazy dog" True
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "abcdefghuijknopqrstuvwxyz" "The quick brown fox jumps ovve the lazy dog" False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "God! Amaze a stunning, gorgeous, bewitching, and dazzling spttolohedrWl!ocoecter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "lazyx" "juer" False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "tacoovenrcspecterat" "tacocspecterat" False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "of" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "123456789" "123456790" False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "mayy" "hbe" False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "tacocspectera1234r5Hello,lohedrWl!ot" "gtdeThe Force Is Sthrong With Your" False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "of" "of" True
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "God! Amaze a stunn,678090l!ogrce" "God! Amazar gazelle!" False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "tacocspecteroat" "tacocspecterat" True
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "mmay" "madbewitching,y" False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitchille!own fox jumps over the lazy do1" True
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "mm" "God!" False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "gzgaze!" "Strongabcdefghijknoxyz" False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "StrongabcddeitThe  Force Is Strong Wth Youz" "StrongabcdeitThe  Force Is Strong Wth Youz" True
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "taoocafoStron1234r5Hello,lohrW12345lohedr!Wl!o" "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog" False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "gmay" "0987654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "gazcattaco" "abcdefghuijknopqrstuvwxyz" False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "cattlohedrWl!gaze!oco" "cattlohedrWl!gaze!oco" True
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "1The Force Is Sttrong With You2345You6789960" "122345678990" False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "Strongabcdefghijknopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "m" "m" True
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "foStrongrce" "gazelle!own" False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "0987Yourat654321" "0987Yourat654321" True
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "cattlohedrWl!oco" "gazelle!own" False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "The Force Is Strong With You" "The Force Is Sttrong With You" True
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "Sttoong" "cat" False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "tacocspecteThe Fo With Yourat" "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321" False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "Tbrown fox jumps over the lazy dog" "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "12o345lohmedrWl!o" "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You" False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "The hquick brown fox jumps over the lazy dog" "The quick brown fox jumps ove the lazy dog" True
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "The quick brown fox jumps over thle lazy dog" "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "0987Yourat654321" "0912o345loheWthdrWl!o87Yourat654321" False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "gagazelle!cteratze!" "gaze!" False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "Strongabcdefg12345lohedrWl!o ,67890hijknopqrstuvwxyz" "forrceWith" False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "The quick brown fox jumps over the lazy dog" "ovenr" False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "dazzling" "tacocspectergtdeart" False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog" "Tbrown fox jumps ovenr the lazy dog" False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "orgoverStrongabcdefghijknoxyzgazelle!heeous," "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "catmayy" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "gazel!le!" "cattaco" False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "Sthrobewitching,ng" "Sthrobewitching,ng" True
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "lazyx" "gazgcattaco" False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "The Force Is Strongabcdefvwxyz Wityh You" "The Force Is Strongabcdefvwxyz Wityh You" True
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "gaze!" False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "may the force be with you" "may the force be with you" True
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "Sthrobewitching,ng" "The Force Is Strong W ith You" False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "foStrongrcThe hquick brown fox jumps over the lazy doge" False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "Tbrown fox jumps over the lazyx dog" "Tbrown fox jumps over the lazyx dog" True
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "beabcdefghijklmnopqrstuvwxyz" "1234567890" False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "tacoabcdefghijklmnoprqrstuvwxyzcat" "tacoabcdefghijklmnoprqrstuvwxyzcat" True
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzlilng specter of my dear gazelle!" True
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" "Tbrown fox jumps over the lazy dog" False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "f" "f" True
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "foxdog" "mayyy" False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "tacocspectera1234r5Hello,lohedrWl!ot" "tacocspecteThe Force Is Sthrong With Yourat" False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "habcddogefghijklmnopqrstuvwxyz" "morgeous,ayy" False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "gzgaze!" "12345You678990" False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "Sttoong" "Sttoong" True
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "StStro" "Sttro" True
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "abcgorgeous,defghijknopqrstuv0987654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "ezzzezezezezezezeeeezezezezezezezeeee" "0987654321" False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "The quick brown fox jumps ovve the lazy dog" "The quick brown  fox jumps ovve the lazy dog" True
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "mamyy" "mayy" True
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "12345lohedr!Wl!o ,678090" "12345lohedr!Wl!o ,678090" True
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "12345lohedrWl!o" "Hello, World!" False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "Hello, World!" "gggaze!" False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "09876543221" "Sthrong" False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "Iofs" "cattlohedrWl!oco" False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "iaueoaiueiiaaa" "iaueoaiueiiaaa" True
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "y" "you" False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "Yuou" "Yuou" True
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "tacocspectet" False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "habcddogefghijklmnopqrstuvwxyz" "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "juer" "juer" True
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "12345lohedrWl!o" "The Force IsYourat Strong With You" False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "theyou" "theyou" True
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "ZYXWVUTSMRQPONMLKJIGHGFEDTbrown fox jumps over the lazy dogCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "ZYXWVUTSMRQPONMLKjumpsCBA" "ZYXWVUTSMRQPONMLKJI12345lohedr!Wl!forceoGHGFEDCBA" False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "Stabcdefghijklmnopqrrstuvwxyz" "Sttro" False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "mmay" "of" False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "wtith" "habcddogecfghijklmnopqrstuvwxyz" False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "e quick brown fox jum0987654321azy dog" "The hquick brown fox jumps over the lazy dog" False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "Tbrown fox jumps over the lazyx ddazTheog" "Tbrown fox jumps over the laszyx dog" True
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "ZYXWVVUTSRQPONMLKJIHGFEDCBA" "ZYXWVUTSRQPONMLKJIHGFEDCBA" True
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "abcdefghijklmnuvwxyz" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "yuou" "yuou" True
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "gazelle!own" "Sthrobewitching,ng" False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "force" "force" True
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of ,678090l!ogrcemy gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "SttrZYXWVVUTSRQPONMLKJIHGFEDCBAong" "Sttrong" False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "abcdefghijklabcdefghijklmnouvwxyzmnopqrstuvyz" "abcdefghijklmnopqrstuvyz" False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 ",67890hijknopqrstuvwxyz" "gaze!" False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "tacocspectera1234r5Hello,lohedrWl!ot" "tacocspectera1234r5Hello,lohedrWl!ot" True
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdghijklmnopqrstuvwxyz" False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "Tbrown fox jumps over the lastaoo" "Tbrown fox jumps over the lastaoo" True
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "Sttro" "tacocspeGodof!e Amaze a stunning, gorgetacoabcdefghijklmnoprqrstuvwxyzcatous, bewitching, and dazzling specter of my dear gazelle!cterat" False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "madbewitching,,y" "madbewitching,y" True
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "tacocspecteThe Force Is Sthrong With Yourat" "gggaze!" False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "The Force Is Strongabcdefghijknopqrstuvwxyz With You" "iwith" False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "iwforrceith" "juer" False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" True
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "Tbrown fox jumps over the lazyx dog" "may theThe Force Is Strong Wth You force be with you" False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "1234abcdefghijklmnopqrrstuvwxyz0" "12345lohedrWl!o,678090" False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "GoGd!" "God!" True
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 ",6708090l!ogrcemy" "forrce" False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "12345lohedrWl!o ,67890" "," False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "tacocspeGodof!e" "Sttrng" False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "gagazelle!cteratze!" "cattlohedrWl!oco" False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "cattaco" False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "sgazelle!tunning," "mayy" False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "ZYXWVMLKJIHGFEDCBA" "the" False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do" "maay" False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "12345cat678990catacoovenrcspecteratttaco" "catacoovenrcspecteratttaco" False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "gazelle!" "gllae!" False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "12o345loheWthdrWl!o" False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "12345lostunning,hedrWl!o" "iaueoaiueiiaaa" False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "StttrSo" "Sttro" True
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "f1The Force Is Sttrong With You2345You6789960" "force" False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "dog" "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "may the force be wiaueoaiueiiaaaith you" "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog" False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "mm" "bro" False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA" "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA" True
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "1234567890" "f" False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" True
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "bro" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "specter" "fforce" False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "StrongabcdefghijklohedrWl!onopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox ejumps over the lazy do1" False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "laszyx" "iwith" False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "tacoabcdefghijklmnoprqrstuvwxyzcat" "tacoabcdefghijklmn,67890oprqrstuvwxyzcat" False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "Tbrown fox jumps over the lazyx dog" "Tbrown foxgggaze! jumps over the lazyx dog" False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "caattacco" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "lastaoo" False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "abcdefgbrohijknopqrstuv0987654321wxyz" "abcdefghijknopqrstuv0987654321wxyz" True
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "e quick brownc fox jum0987654321azy dog" "abcdefghijklmnopqrstuvyz" False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "ith" "throng" False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "abcdefghijklmnuvwxyz" "The" False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 ",67890hijknopqrstuvwxyz" "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lThe Force Is Strongabcdefghijknopqrstsuvwxyz With Youazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 ",678090" "12345lohedrWl!o ,67890" False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You" False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv09T87654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" True
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "theyou" "gzaze!" False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "forrceWith" False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "gaaze!" "gaze!" True
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "Strongabcdefghijknopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeoustunn,678090l!ogrces, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "maay" "tacocat" False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "gazel!le!" "12345You6" False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21" False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "12345lohedrWl!o ,67890" "iaueoaiueiiaaa" False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "tacoovenrcspecterat" "caatbewitchabcdefghijklmnopqrstuvyzing,taco" False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "theyou" "g182345lohedrWl!ooverzaze!" False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" True
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrce" "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" True
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "12345lohedr!Wl!forceo" "wSthrongith" False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "cattlohedrWl!oco" "God! Amaze a stunning, gorgeous, beabcdefghuijknopqrstuvwxyzwitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "12345lohedrWl!o,678090" False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "1234r5Hello,lohedrWl!o" False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "098765423221" "The quick brown fox jumps ovve the lazy dog" False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "hbe" "mayy" False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa" "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa" True
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "12345678gorgeous,90" "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "The quick browlazyn fox jumr the lazy dog" "The quick brown fox jumr the lazy dog" True
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "jtacocspecteTheumps" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" True
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "12345cat678990catacoovenrcspecteratttaco" "12345cat678990catacoovenrcspecteratttaco" True
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "gazcattaco" "gazcattaco" True
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "lastaoto" "lastaoto" True
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "StrongabcdeitThe  Force Is Strong Wth YfoStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrceouz" "StrongabcdeitThe  Force Is Strong Wth Youz" False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "iwhith" "iwith" True
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "abcdefghijklmnopqrrstuvwxyz" "abcdefghijklmnopqrrstuvwxyz" True
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "gzaze!" "gzaze!" True
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "Tbrown jumps ovenr the lazy dog" "Tbrown jumps ovenr the lazy dog" True
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "of" "0987h654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "oSthrong" "Sthrong" True
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "e quick brown Strongabcdefghijknoxyzgazelle!fox jum098765432y1azy dog" "abcdefghijklmnopqrstuvyz" False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "orgeous," False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "over" "oIofsver" False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "The Force Is Strongabcdefghijknopqrstuvwxyz With You" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" True
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "The hquick brown foxdog" "0987654321" False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "The hquick brown fox jumps over the lazy dog" False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "God! Amaze a stunning, gorgeoyuouus,! bewitching, and dazThe hquick brown fox jumps over the lazy dog spoecter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" True
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling s peZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "hquick" False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "lastaoto" "lastathrongo" False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "Yourat" "throng" False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!" "mayyy" False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "12345lostunning,hedrWl!o" "you" False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "Amaze" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "Strongabcdefghijknoxyz" "Yuou" False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "GGd!" "God!" False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "Tbrown fox jumps ovenr the lazy dog" "abcdefghijklmnopqrstuvwxmorgeous,ayyyz" False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "The quick brown fox jumps ovve the lazy dcattacoog" "cat" False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "specterSthrng" "StrongabcdeitThe" False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "dog2123o45lostunning9,hedrWl!o ,678901" "dog21" False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "f1The" False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "tu" False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "tacocat" "tacoFocat" False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "Strongabcdefghijknoxyz" "Yu" False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "9,6708090l!ogrcemy" "forrce" False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "12345lostunning,hedrWl!o" False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" True
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "1234567890" False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "GGd!m" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "tacoabcdefghijklmnoprqrstugazcattacovwxyzcat" "tacoabcdefghijklmnoprqrstuvwxyzcat" True
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "ce" "force" False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!" "God!o Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!" True
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "cattlohedrWl!gaze!oco" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "12o345lohWl!o" False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" True
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA" "ZYXWVUTSMRQPONMLKjumpsCStrmay the force be wiaueoaiueiiaaaith youongabcdefvwxyzBA" False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "With" "0987654The quick brown fox jumps over the lazy dog21" False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "overStrongaabcdfefghiGod!bcdefghijknoxyzgazelle!he" ",67890hijknopqrstuvwxyz" False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "gagazellel!cterate!" "gaze!" False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "aStttrSoaaaaeeeiou" "aaaaiou" False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "12345lohedr!Wl!o ,678090" "iwith" False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "gtdeThe" "Tbrown fox jumps over the laszyx dog" False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "lastathrongo" "lastatthrongso" True
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "wtith" "SttrSong" False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "caattacco" "rthrong" False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "gaz!elle!" "12345lohedrWrl!o ,678090" False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "dog" "odog" True
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "abcdefghaijknopqrstuvwxyz" "tacocspectet" False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "ezzzezezezezezezeeeezezezezezezezeeee" "tacoabcdefghijklmnoprqrstuvwxyzcat" False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz" "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz" True
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "wittheTheh" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "Amaze" "0987654The quick brown fox jumps over the lazy dog2o1" False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "Sttrong" "ZYXWVUTSMRQPONMLAmazarKJIGHGFEDCBA" False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "12345cat678990catacoovenrcspecteratttaco" "Tbrown fox jumps over the lazy dog" False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa" True
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" "abcgorgeous,defghijknopqrstuv0987654321wxyz" False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "127890" "127890" True
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "God! Amaze a stunning, gorgeous, bewitchTbrown fox jumps over the laszyx doging, and dazStrongabcdefvwxyzer of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!" False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "foSgtdeThe Force Is Sthrong With Yourtrongrce" "foStrongrce" False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 ",678090" ",678sltunning,90" False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "cattlohedrWl!oco" False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "mabcdefghijklmnopThe Force Is Sthrong With Youayy" "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!" False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "speceter" "speceter" True
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "aaabbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaaaaeeeiou" "aaaaaeeeiou" False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "gazgcattaco" "yuou" False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "abcdefghijklmnoprqrstuvwxyz" "may the force be with" False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "0987Yourat654321" "0912o345l1234r5lohedrWl!o ,678090urat654321" False
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "12345locattlohedrWl!ocohedr3Wl!o" "12345lohedr3Wl!o" False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "oagazellae!venr" "oagazellae!venr" True
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "12345cat678990catacoovenrtacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyzcspecteratttaco" "12345cat678990catacoovenrcspecteratttaco" False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "" "abcd" False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "abcd" "" False
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 " " " " True
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "abcdefghijklmnopqrstuvwxyz" "" False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "a" "a" True
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "\n\t" "\n\t" True
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "!$%^&*" "*&^%$!" True
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "aaeaaaeeedogiou" "aaaaaeeedogiou" True
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "abcdefghijklmnopqrstuvwxyz" "may" False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "12345607890" "0987654321" True
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "aaeaaaeeedogiou" "may" False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "The quick brown fox jumps over the lazy dog" "The quick brown fox jumps over the lazy dog" True
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "may" "09876541321" False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "The quick brown fobrownx jumps over the lazy dog" "The quick brown fox jumps over the lazy dog" True
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "my" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "force" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "1234567890" "may" False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "brown" "brown" True
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "abcdefghijklmnopqrstutvwxyz" "abcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "dear" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "abcdefghijklmnopqrhstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "abcdefghijklmnopqrstmayuvwxyz" "abcdefghijklmnopqrstmayuvwxyz" True
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "12034567890" "may" False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "a" "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "The quicky brown fox jumps over the lazy dog" "gazelle!" False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "maay" "may the force be with you" False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "and" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "may" "stunning," False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "JAut" "JAut" True
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "aaaaa" "aaaaaeeeiou" False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "aaeaaaeeedogiou" "aaaaaeeedHello," False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbdogiou" "aaaaaeeedHello," False
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "With" "lohedrWl!o ," False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "you" "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "may the forcfe be with you" "may the forcfe be with you" True
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "JAuAt" "JAut" True
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "ezzzezezemay the forcfe be with youzezezezeeeezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "lohedrWl!o ," "Hello, World!" False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "nbrown" "you" False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "may" "may" True
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "abcdefghijklmnopqrstutvwxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "abcdefghijklmnopqrstutvwxyz" "aaaaa" False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "may the forcfe be with you" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "ezzmay the force be with youemay the foreee" "ezzzezezemay the foreee" False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "dear" "dear" True
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "over" "quick" False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "maay" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "The quick brown fobHello, World!rownx jumps over the lazy dog" "fobrownx" False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "youemay" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "brown" "brandwn" False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "Hello, World!" "aaaaa" False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "nbrown" "my" False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "abcdefghijklmnopqrstutvwxyz" "oabcdefghijklmnopqrstutvwxyz" True
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "Amaze" False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "youzezezezeeeezezezezezezezeeee" "aaaaaeeedHello," False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "JATheuAt" "JAut" False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "fox" "abcdTheefghijklmnopqrstuvwxyz" False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "The quick brown fobrownx jumps over the lazy dog" False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "quick" "aaaaaeeedogiou" False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "JAuAt" "JuAut" True
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "dWorld!rownxog" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "nbrown" "JAut" False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "aaeeaaaee" "aaeaaaeeedogiou" False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "may the force be with you" "e Is Strong With You" False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "may the forcfe be with you" "may the forcfe be wit" False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "ezzzezezemay the foreee" False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "the" "aaaastunning,aaaaaaaaaaaaaa" False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "With" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "," "aaaaaeeedogiou" False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "The Force Is Strong With" False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "ezzmay the force be with youemay the foreee" "aaaastunning,aaaaaaaaaaaaaa" False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" True
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "may the forcfe be with you" "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu" False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "abcdefghijklmnopqrtvwxyz" "oabcdefghijklmnopqrstutvwxyz" False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "aaaaaeeeiou" "iaueoaiquickyueiiaaa" False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "and" "bbbbbbbbaaaaaaaaafobHello,aaaaaa" False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "forcfe" False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "abcdefghijklmnopqrtvwxyz" "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu" False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "my" "may" False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "bewitching," "may the forcfe be wit," False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "abcxdefghijklmnopqrtvwxyz" "abcdefghijklmnopqrtvwxyz" True
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "maay" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "tacocat" "The quicky brown fox jumps over the lazy dog" False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "bewitching," "God!" False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "yoThe" "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "ezzzezezThe Force Is Strong may the force be with youWithezezezezeeeezezezezezezezeeee" "Strong" False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "The quicky brown fox jumps over  the lazy dog" "brandwn" False
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "brandwn" "and" False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "the" "the" True
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "aaaaaa" "aaaaa" True
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa" "iaueoaiueiiaaa" False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "abcdefghijklmnopqrstutvwxyz" "oabcdefghijklmnoThe Force Is Strong Witphpqrstutvwxyz" False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "abcdefghijklmnopqrtvwxyz" False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "gorgeous," "aaaaaeeedogiou" False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "ZYXWVUTSRQSPONMLKJIHGFEDCBA" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" True
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "my" False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "JJAut" "JJAut" True
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" True
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" True
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "nbn" "JAut" False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "The Force Is Strong With You" "abcdefghijklmnopqrstuvwxWorld!rownxyz" False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "bewitchcattacoing," "bewitchhing," False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "" "aaaquickaaeeedogiou" False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "JuAlohedrWl!out" "bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb" False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "aaeeiou" "aaaaaeeeiou" True
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "abcdefghijklmnopqrstuvwxWoprld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" True
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "mygorgeous," "my" False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "ezzzezezezezezezeeeezezezezezezezeeee" "dWorld!rownxog" False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "ezzmay the force be withh youemay the foreeee" "aaaastuanning,aaaaaaaaaaaaaa" False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "aaaastunning,aaaaaaaaaaaaaa" "aaaastunning,aaaaaaaaaaaaaa" True
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "brown" "1234567890" False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "foreetheee" False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "dear" "ayouemaybcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "my" "ymay" False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "eIs" "e" False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "gorgeous," "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" False
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "aaeaaaee12345607890edogiou" "aaaaaeeedHello," False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "e Is Strong With You" "the" False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "yoThe" False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "abcdefghijklmnopqrhstuvwxyz" "JAut" False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "abccdefghijklmnopqrstuvwxyz" "abcdpefghijklyourstuvwxyz" False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "bewitbewitchcattacoing,ching," "God!" False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "aaeeiou" "aeaaaaeeeiou" True
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "abcd!rownxyz" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "youzezezezeeeezezezezezezezeeee" "abcdefghijklmnopqrtvwxyz" False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "JuAut" "JAut" True
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "force" "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "nand" "bbbbbbbbaaaaaaaaafobHello,aaaaaa" False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "wiaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbh" "with" False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe" "may" False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "ezzzezezThe" "may" False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "yoThe" "yoThe" True
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" True
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "abcdefghijklmnopqrtvwxyyz" False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "the" "aaaastuandnning,aaaaaaaaaaaaaa" False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "The quicky brown fox jumps over the lazy do" "The quicky brown fox jumps over the lazy do" True
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" True
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "abcdefghijklmnopqrstmayuvwxyz" "abcdefghijklmnopzqrstmayuvwxyz" True
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "JAuAt" "brown" False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" "specter" False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "my" "y" False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "The quick brown fox jumps over the lazy dog" "Witphpqrstutvwxyz" False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "abcdefghijklmnopqrstuvwxWoprld!rownxyz" "dogu" False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "With" "you" False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "aaeaaaee12345607890edogiou" "ezzezezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "abcdefghijklmnopqrstuvwxWorld!rownxyznfox" "abcdefghijklmnopqrstuvwxWorld!rownxyzfox" True
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "bewitchcattacoing," "iaueoaiueiiaaaaalohedrWl!oa" False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "youZeZeZeZe" "youZeZeZeZe" True
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee" "ezzmay the force be with youemay the foreee" False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "Hello, Wodrld!" "aThe Force Is Strong Withaaaa" False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "The quick brown fox jumpps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "ezzmay the force be withh youemay the foreeee" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "ezzmay the forc e be with youemay the foreee" "ezzmay the force be with youemay the foreee" True
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "abcxdefghijklmnopqrtvwxyz" "abcxdefghijklmnopqrtvwxyz" True
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "tacocat" "brown" False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "withWithaaaa" "with" False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" True
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" "aaeaaaee12345607890edogiou" False
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "JuAut" "foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" False
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "The Force Is Strong Withu" "you" False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "stunniabcd!rownxyzng," "stunning," False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "The Force Is Strong Withu" "gazelle!ou" False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" True
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "nbwithWithaaaan" "nbn" False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "the" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "JuAut" "ezzzezezemay the foreee" False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "bewitching," "may the fwit," False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "may the fwit," "12345678390" False
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "may the fwit," "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "nbrown" "aaeaaaeeoeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "dWorld!rownxog" "ZYJuAutXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "and" "and" True
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopstuvwxyz" False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "yobewitching,aaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "aaaaa" "aaaaa" True
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "stunning," "The quick brown fox jumps over the lazy dog" False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "ezzfwift,he foreeee" "ezzfwift,he foreeee" True
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "ezzzezezemay tehe foreoabcdefghijklWorvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "The quicky brown fox jumps over the lazy do" "JuAut" False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "JAuAt" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "abhijklmnopqrtvwxyz" "," False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "may the forcfe be with you" "may theZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe forcfe be wit" False
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "bewitchcattacwithhg," "bewitchhing," False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "fox" "abcdTheefghijklmnopqrstuvwyxyz" False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "abchdTheefghijklmnopqrstuvwxyz" "abcdTheefghijklmnopqrstuvwxyz" True
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "abcdefghijklmnopqrhstuvwxyz" "ZYXWVUTSRQPONMLwitKJIHGFEDCBA" False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "abcdTheefghijklmnopqrstuvwxyz" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "youzezezezeeeeezezezezezezezeeee" "abcdefghijklmnopqrtvwxyz" False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "aaaastuforeoabcdefgGod!a" "bewitchhing," False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "12345607890" "01" False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "aaaaaaeeeiou" "aaaaaeeeiou" True
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" True
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "over" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeedHello," False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "ayouemaybcdefghijklmnopqrsftuvwxyz" "ayouemaybcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "Force" "ezzzezezemay the foreee" False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "aaaeaaaee12345607890edogiou" "aaeaaaee12345607890eThe quicky brown fox jumps over the lazy dodogiou" False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "aaeaaaee123ezzzezezezezezezeeGod!" "The Force Is Strong With" False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "angazelle!hijklmnopqrstutvwxyzed" "and" False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "aafobrownxaaaeeeiou" "aafobrownxaaaeeeiou" True
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "aaaaaeeeedHello," "aaaaaeeedHello," True
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay" "ZYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "Hello, World!" "aaaastunning,aaaaaaaaaaaaaa" False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "wit," "wit," True
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "stunniabncd!rownxyzng," "The Force Is Strong Withu" False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "maay" "maay" True
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "iaueoaiueiaiaaa" "iaueoaiueiiaaa" True
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "brandwn" "brandwn" True
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" True
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "Jt" "JWithaaaaAut" False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "gorgeous," "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "gorgeous," "JAuA" False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "Amaze" "abcxdefghijklmnopqrtvwxyz" False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "foreee" False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "ZYXWVUTSRQPONMLwitKJIHGFEDCBA" "0987654321" False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "may the forcfe be with yoThe quicvk brown fobrownx jumps over the lazy dogu" "abcdefghijkwithhlmnopqrtvwxyz" False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "ezzzezezezezezezeeeezezThe quick brown fox jumps over the lazy dogezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe" "mmay" False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "JuAut" "JuAut" True
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "abcdefghijklmnopqrstutvwxyz" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "oabcdefghijklmnoThe" "ezzzezezemay the foreohabcdefghijklmnopqrstutvwxyze" False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "aaaaaaaaaaaaaaaaaaaaaaaaaaabb" "you" False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "abcdetuvwxWoprld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "ablcdefghijklmnopqrstuvwxWoprld!rownxyz" "dogoabcdefghijklmnoTheu" False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "Witphpqrstutvwxyz" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "nbwithWithaaan" "nbn" False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "aaaeaaaee12345607890edogiou" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "gorggeous," "iaueoaiueiiaaa" False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "Jt" "wit," False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "mygorgeous," False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "aaaeaaaee12345607890edogiou" "oabcdefghijklmnopqrstutvwxyz" False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "eIs" "ezzmay the force be with youemay the foreee" False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "aThe" "1234567890" False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "Hello," "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz" False
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "lohedrWl!o ," "Amaze" False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "gazelle!eezezezezezezezeeee" "aafobrownxaaaeeeiou" False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "youaaeaaaee12345607890eThe" "annd" False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "iaiquickyueiiaaa" "iaueoaiquickyueiiaaa" False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "Hello," "Helolo," True
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "with" False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "abcdefghijklmnopqrtvwxyz" "abcdefghijklmnopqrtvwxyz" True
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "ZYXWVUTSRQSPONMFEDCBA" "ZYXWVUTSRQSPONMFEDCBA" True
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "tacocat" "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa" False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "over" "bewitching," False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyzZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZenfoxvwxyz" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" True
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "bewitching,aaaaaaaaaabewitching,aaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZjumpsYXWVUTSRQPONMLKJIHGFEDCBA" False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "aaaee" "aaeeaaaee" True
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "You" "abcdefghijklmnopqrstmayuvwxyz" False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "aaaaaeeeiou" "aaaaaeeieiou" True
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou" "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, aand dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou" True
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "fox" "aaaaaaeeeiou" False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "uJAut" "JAut" True
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "bewitching," "Godnand!" False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "may the force be with y" "The Force Is Strong With You" False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "a" "ado" False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "aaaquickaeeedogi" "aaaquickaaeeedogi" True
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "quiaaaastuandnning,aaaaaaaaaaaaaack" "quick" False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "iaueoaiueiaiaaa" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "The quicky brown fox jumps over the lazy dog" "quicky" False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "gorgeous," "JJAuA" False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "ezzfwift,he fore" "ezzfwift,he foreeee" True
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezeeee" "aafobrownxaaaeeeiou" False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "The quick brown fox jumps over the lazy dog" "bewitchcattacoing," False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "gazelle!" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" False
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "abccdefghijklmnopqrstuvwxyz" "abcd!rownxyz" False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeedHell," False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "aaaeaaaeea12345607890edogiou" False
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "nbn" False
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "oabcdefghijklmnopqrstutvwxyz" False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "The Force Is Strong Withu" "aaaaaeeeedHello," False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "JAuAt" "0987654321" False
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "stunning," "aaaquickaeeedogi" False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "quiaaaasuaWorld!ndnning,aaaaaaaaaaaaaack" "quWithu,aaaaaaaaaaaaaack" False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "nbrownoabfcdefghijklmnoeIsThe" "The Force Is Strong With You" False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "lohedrWl!o ," "lohedrWl!o ," True
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezymayeeee" "JuAut" False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZequicvkZeZeZeZeZeZeZeZeZeZeZeZe" "abcdefghijklmnopqrstutvwxyz" False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "ayouemaybcdefghijklmnopqrsftuvwxyz" "with" False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "aaaeaaaee12345607890edogiou" "JuAlohedrWl!out" False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "abcdetuvwxWoprld!rownxyz" "abcdetuovwxWoprld!rownxyz" True
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "aaaastunning,aaaaaaaaaaaaaa" "the" False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" True
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "tezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "the" False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "bewitbewforehcattacoing,ching," "God!" False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "Jt" "The Force Is Strong With You" False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "bewitching," "Amazmay" False
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" True
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "abcdetuvwxWoprld!rownxyz" False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "aaeaaaee12345607890edogiou" "aaeaaaee12345607890edogiou" True
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeiou" False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee" "ezzmay the force be with youemay tthe foreee" False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "World!you" "you" False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "Witphpqrstutvwxyz" "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" False
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "nbrown" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" False
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "fore" "fore" True
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "do" "abcdefghijkwithhlmnGod!" False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "stunniabcZYJuAutXWVUTSRQPONMLKJIHGFEDCBAd!rownxyzng," "stunniabcd!rownxyzng," False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "tacocat" "bewitbewitchcattacoing,ching," False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "brarndwn" "brandwn" True
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "123456foreoabcdefgGod!890" "1234567890" False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "aaaeaaaee12345607890edogiou" "oabcdefghijeklmnopqrstutvwxyz" False
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "fobrowyouZeZeZeZenx" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "brown" False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "aaeaaaee12345607890edogiou" "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "fabcdefghijklmnopqrhstuvwxyzoreohabcdefghijklmnopqrstutvwxyze" "aaaaaeeedogiou" False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "ablcdefghijklmnopqrstuvwxWoprld!rownxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "ZYXWVUTSRQPONMLKJIHGFEDFCBA" "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" False
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "abcdetuovwxWoprld!rownxmyyz" "abcdetuovwxWoprld!rownxyz" False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "ZYXWVUTSRQPOUForceNMLKJIHGFEDCBA" "brandw" False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "aaaastunning,aaaaaaaaaaaaaa" "aaaastuquicvknning,aaaaaaaaaaaaaa" False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "nbwithWithaaan" "nabcdefghijklmnopqrstmayuvwxyzbn" False
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "specter" "specter" True
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "witheZeZeZZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth" "witheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth" True
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "nbrownoabfcdefghijklmnoeIsThe" "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" False
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "foreetheee" "catctaco" False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "aaaastuforeoabcdefgGod!a" "my" False
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "bewitchingwitheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth," "bewitchezzfwift,heing," False
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "mmay the fwit,ay" "stunning," False
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "eIsZYXWVUTSRQSPONMFEDCBA" "ezzzezezemay tehe foreoabcdefghijklWorvwxyze" False
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "withWThe quick brown fox jumps over the lazy dogithaa" "ezzmay" False
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz" "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz" True
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" True
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "ee12345607890edogiou" "aaaeaaaee12345" False
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "The Force Is Strong Witrh" "The Force Is Strong With" True
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "youzezezezeeeeezezezezezezezeeee0987654321" "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!" False
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "e Is Strong With You" False
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe" True
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" True
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "12345607890" "12345607890" True
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "AmaJJAuAze" "aaeaaaee123ezzzezezezezezezeeGod!" False
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "abcdefghijkwithhlmnopqrtvwxyz" "stunniabcd!rownxyzng," False
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "youZeZeZeZe" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" False
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "lohedrWl!o" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" False
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "iaiquickyueiiaaa" "12345678390" False
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "bewitcZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" "lohedrWl!o ," False
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "dWorld!Forcerownxog" "dWorld!rownxog" False
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "stunniabcd!rownxyzng," "stunniabcd!rownxyzng," True
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijjklmnopqrstuvwxyz" False
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" True
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "bewidogezezezezezeeeehing," "Amazmay" False
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "foxran" "bran" False
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "e Is Strong With You" "e Is Strong With You" True
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "abcdefghijklmnopqrstutvwx" "aaaaa" False
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "ezzzezezezezezezeeeezeezezezezezezeeee" "ezzzeHello, Wodrld!zezezezezezeeewithhezezezezezezezeeee" False
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz" "abcdefghijklmnotacocatpqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" False
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "ZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "aaaaa" "aaa" True
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 "ezzzezezemay tehe foreorvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" False
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" True
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "He!" "Hello, Wodrld!" False
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "abcdefghijklmnopqrstutvwbxyz" "abcdefghijklmnopqrstutvwbxyz" True
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "aaeaaaee123ezzzezezezezezezeeGod! Amaze a sGtunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" True
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 "dWorld!rownxog" "dWorld!rownxog" True
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 "iaueoaiueiiaaaaalohedrWl!oa" "thhe" False
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 "abcxdefghijkklmnopqrtvwxyz" "JJAuA" False
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, andaaaaaaaaaaaaaaabbbbdogiou" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" False
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 "quickghijklyourstuvwxyz" "abcdpefghijklyourstuvwxyz" False
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 "AmaabcdefghijklmnopqrstmayuabcdefgohijklmnopqrstuvwxWorld!rownnxyznfoxvwxyzze" "ezzezezezezezezezeeeezezezezezezezeeee" False
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 "dear" "ayouremaybcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 "Hello, World!" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" False
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 "09876541321" "aaaaaeeieJAuAtu" False
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 "ezzmay the force be with youemay the foreee" "ezzzezezfemay the foreee" False
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 "eaaeeiou" "may the forcfe bhe wit" False
  putStrLn "ok 1005 HEP_OK_TOKEN"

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
  chunk0019
  chunk0020
  putStrLn "OK"
