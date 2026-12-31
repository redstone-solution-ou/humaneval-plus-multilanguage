module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> Int -> [String] -> IO ()
check c s n expected = do
  let result = selectWords s n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "Mary had a little lamb" (4) ["little"]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "Mary had a little lamb" (3) ["Mary", "lamb"]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "simple white space" (2) []
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "Hello world" (4) ["world"]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "Uncle sam" (3) ["Uncle"]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "" (4) []
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "a b c d e f" (1) ["b", "c", "d", "f"]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "apple banana cherry" (3) ["apple", "banana"]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "random words are fun to write" (5) []
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "the quick brown fox jumps over the lazy dog" (6) []
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "the cat in the hat" (2) ["the", "cat", "the", "hat"]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "jingle bells jingle bells jingle all the way" (8) []
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "Python is a popular programming language" (3) []
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "" (1) []
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "this is a test string with multiple words containing different numbers of consonants" (7) ["consonants"]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "quack quack goes the duck" (2) ["goes", "the"]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG" (6) []
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "apple banana cherry" (6) []
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "random words are fun to write" (2) ["fun"]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "Python isp a popular programming language" (3) []
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "apple banana chernry" (3) ["apple", "banana"]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "random words are fun to write" (8) []
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "apple banana cherry" (2) []
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "" (2) []
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "apple banana cherry" (1) []
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "apple banana chethe cat in the hatrry" (6) []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "the quick brown fox jumps over the lazy dog" (1) []
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "quack quack goes the duck" (1) []
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "the quick browan fox jumps over the lazy dog" (0) []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "Python isp a popular programming languagePython is a popular progrmming language" (2) ["isp"]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "appna cherry" (2) []
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "the quick brown fox jumps og" (1) ["og"]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "this is a test string with multiple words containing different numbers of consonants" (6) ["containing", "different"]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "Python isp a popular programmia popular progrmming language" (2) ["isp"]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "jingle bells jingle bells jingle all the way" (2) ["all", "the", "way"]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "apple banappna cherryana cherry" (2) []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "apple banappna cherryana cherry" (1) []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "apple banaapple banana chethe cat in the hatrryppna cherryana cherry" (8) ["hatrryppna"]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "Python isp a popular programmia popular progrmming language" (1) []
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG" (5) []
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "Python isp a popular programming language" (0) ["a"]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "Python isp a popular programmia popular progrmming language" (3) []
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "Python isp a popular mprogramming language" (7) []
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "apple banana cherapple banaapple banana chethe cat ine hatrryppna cherryana cherryry" (2) ["cat"]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "apple banana chernry" (1) []
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "apple banappna cherryana cherr" (1) []
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "the quick brown fox jumps over the lazy dog" (0) []
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "apple banana chethe cat in the hatrry" (3) ["apple", "banana"]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "this is a test sThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGds containing different numbers of consonants" (7) ["consonants"]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "Pythion isp a popular programmia popular progrmming language" (2) ["isp"]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "apple banana cherapple banaapple banana chethe cat ine hatrrypypna cherryana cherryry" (2) ["cat"]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "Python isp a popular program ming language" (3) ["ming"]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "apple banana cherapple banaapple banana chethe cat ine hatrrypypna cherryana chcerryry" (2) ["cat"]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "the quick browan fox jumps over the lazy dog" (2) ["the", "fox", "over", "the", "dog"]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "Python isp a popular program ming language" (1) []
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "apple banaapple banana chethe cat in the hatrryppna cherryana cherry" (1) ["in"]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "the quick brown fox jumps over the lazy dog" (8) []
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "eapple banana chernry" (8) []
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "apple banana cherry" (5) ["cherry"]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "random words are fun to write" (9) []
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "Pythion isp a popular programmia popular progrmming language" (1) []
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "ThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoG" (5) ["program", "languageeR"]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "this is a test s tring with multiple words containing different numbers of consonants" (5) ["multiple", "numbers"]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "Python isp a popular program ming language" (5) ["Python", "program"]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "this is a test s tring with multiple words containing different numbers of consonants" (6) ["containing", "different"]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "apple banana chernry" (6) ["chernry"]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "apple banana cheraptple banaapple banana chethe cat ine hatrrypypna cherryana chcerryry" (2) ["cat"]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "apple banana cherPython isp a popular mprogramming languageapple banaapple banana chethe cat ine hatrrypypna cherryana cherryry" (2) ["isp", "cat"]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "Thapple banana cherPython isp a popular mprogramming languageapple banaapple banana chethe cat ine hatrrypypna cherryana cherryryE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG" (6) ["cherryana"]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "the quick browan fox jumps over the lazy dog" (7) []
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "the quic k brown fox jumps over the lazy dog" (8) []
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "apple banaapple banana chethe cat in the hatrryppna cherryana cherry" (5) ["banaapple", "cherry"]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "the quick browan fox jgumps over the lazy dog" (3) ["quick", "lazy"]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "aeppna cherry" (2) []
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "Python isp a popular program mithe quick browan fox jgumps over the lazy dogng language" (1) []
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "Python isp a popular program ming language" (0) ["a"]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "the quick brown fox jumps over the laapanana chethe cat ine hatrrypypna cherryana chcerryryzy dog" (1) ["ine"]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "this is a test string with multiplePython isp a popular program ming language words containing different numbers of consonants" (1) ["is", "of"]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "ther quick browan fox jumps over the lazy dog" (0) []
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "the quick brown fox jumps over tvhe lazy dog" (0) []
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "apple banaThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoGna cherry" (1) []
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "eapple banana cher nry" (8) []
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "apple banappna cherryana cherry" (0) []
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "jingle bells jingle bellthe quick brown fox jumps over the lazy dog all the way" (2) ["fox", "over", "the", "dog", "all", "the", "way"]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "this is a test sThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGds containing different numbers of consonants" (6) ["containing", "different"]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "apple banaapple apple banana cherrybanana chethe cat in the hatrryppna cherryana cherry" (1) ["in"]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "apple banappna cherryanra cherry" (9) []
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "apple baanana chernry" (6) ["chernry"]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG" (9) []
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "Python isp a popular programming language" (9) []
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGS oVeR tHe LaZy DoG" (6) []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "jingle bells jingle bells jingle all the way" (3) []
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG" (2) ["ThE", "fOx", "oVeR", "tHe", "DoG"]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "aeppnac cherry" (0) []
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "jingle bells jingle bells jingle all t he way" (2) ["all", "way"]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "the quick browan fox jPython isp a popular program mithe qugick browan fox jgumps over the lazy dogng languageumps over the lazy dog" (0) ["a"]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "Pythapple banappna cherryana cherron isp a popular mprogramming language" (7) ["Pythapple"]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "Python isp a popular programming language" (2) ["isp"]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "Python isp a popular programminPython isp a popular programming languagePython is a popular progrmming languageg language" (0) ["a", "a", "a"]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "apple banaapple apple banana cherrybanana chethe cat in the hatrryppna cherryana cherry" (6) ["cherryana"]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "ThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoG" (6) ["oVPython"]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "the quick browan fox jPython isp a popular program mithe qugick browan fox jgumps over the lazy dogng languageumps over the lazy dog" (1) []
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "the quick brown fox jumps  og" (1) ["og"]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "the quick brown fox jumps over tvhe lazy dog" (1) []
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "eapple banana chernry" (7) []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "Python isp a popular programminPython isp a populathis is a test string with multiplePython isp a popular program ming language words containing different numbers of consonants programming  languagePython is a popular progrmming languageg language" (0) ["a", "a", "a", "a", "a"]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "random words are funy to wrPython isp a popular programming languageite" (5) ["languageite"]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "" (5) []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "aaa eee iii ooo uuu" (3) []
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "The quick brown fox jumped over the lazy dog" (6) []
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "The quick brown fox jumped over the lazy dog" (3) ["quick", "lazy"]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "The Quick brown fox jUmPed over the lAzY dog" (5) []
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "ABCDEFGH" (0) []
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "Mississippi River" (4) []
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "ab cd ef gh ij" (2) ["cd", "gh"]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "the quick brown fox" (3) ["quick"]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "Qwertyuiopasdfghjklzxcvbnm" (10) []
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "The" (5) []
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "The Quick brown fox jUmPed over the lAzY dog" (2) ["The", "fox", "over", "the", "dog"]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "Qwertyuiopasdfghjklzxcvbnm" (3) []
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "brown" (4) ["brown"]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "bwrown" (5) ["bwrown"]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "Thee Quick brown fox jUmPed over the lAzY dog" (2) ["Thee", "fox", "over", "the", "dog"]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "The Quick brown fox jUmPed over the lAzY dog" (4) ["brown", "jUmPed"]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "the quick brown fox" (6) []
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "The" (3) []
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "uuu" (3) []
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "uuu" (0) ["uuu"]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "The quick brown fox jumped over the lazy dog" (5) []
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "the quick brown fox" (2) ["the", "fox"]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "ABCDEFGH" (10) []
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "ab cd ef gh ij" (3) []
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "ThTe" (3) ["ThTe"]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "brown" (5) []
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "Mississippi River" (5) []
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "River" (3) ["River"]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "aaa eee iii ooo uuu" (1) []
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "The quick brown fojx jumped over the lazy dog" (5) []
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "The quick brown fox jumped over the lazy dog" (0) []
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "The quick brown fojex jumped over the lazy dog" (5) []
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "Qwertyuiopasdfghjklzxcvbnm" (4) []
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "The Quick brown fox jUmPed over the lAzY dog" (9) []
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "gh" (0) []
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "The quick brown fojexd jumped over the lazy dog" (5) []
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "aaa eee iii ooo uuu" (2) []
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "jumpedABCDEFGH" (10) ["jumpedABCDEFGH"]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "aaa eee iii ooo uuu" (0) ["aaa", "eee", "iii", "ooo", "uuu"]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "the quick brown fox" (0) []
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "Qwertyvbnm" (4) []
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "aaa eee iii ooo uuuQuick" (6) []
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "guuuh" (1) []
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "Thee" (3) []
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "uuuu" (0) ["uuuu"]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "Theooo quick brown fox jumped over the lazy dog" (6) []
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "u" (3) []
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "Theooo quieck brown fox jumped over the lazy dog" (6) []
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "the quick brown fox" (1) []
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "guuuuh" (3) []
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "wbwrown" (5) []
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "uuuQuick" (10) []
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "guuuuh" (2) ["guuuuh"]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "ab cd ef g ij" (2) ["cd"]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "The Quick brown fox jUmPed over the lAzY dog" (8) []
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "Thee Quick brown fox jUmPed over the lAzY dog" (3) ["Quick", "lAzY"]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "Misesissippi River" (1) []
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "Quick" (6) []
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "The quick brown fox jumped over the lazy dog" (4) ["brown", "jumped"]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "The Quick brown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "Misppi River" (5) []
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "Thee Quick brown fox jUmPed over the lAzY dog" (4) ["brown", "jUmPed"]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "thhe quick buuurown fox" (0) []
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "u" (2) []
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "The Quick brown fox jUmPed over the lAzY dog" (6) []
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "" (3) []
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "" (9) []
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "foTheooo quick browjn fox jumped over the lazy dog" (4) ["jumped"]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "Thee Quick brown fox jUmPed over the lAzY dog" (8) []
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "Misppi Riuuuuver" (5) []
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "aaoa eee iii ooo uuuQuick" (6) []
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "The Quick bnrown fox jUmPed over the lAzY dog" (9) []
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "Quick" (5) []
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "The Quick brown fox jUmPed over the lAzY dog" (10) []
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "guuuu" (9) []
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "iii" (0) ["iii"]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "The Quick bnrown fox jUmPed over the lAzY doggh" (2) ["The", "fox", "over", "the"]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "The Quick brown fox jQuickUmPed over the lAzY dog" (5) []
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "buuurown" (1) []
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "the quick brown fox" (10) []
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "ab cd efb gh ij" (3) []
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "guuuuh" (9) []
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "aaoa eee iii oou uuick" (2) ["uuick"]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "doggh" (3) []
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "The quick brown fojx jumped over the lazy dog" (10) []
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "iii" (6) []
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "iicdi" (0) []
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "aadoga eee iii ooo uuu" (2) ["aadoga"]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "iiiMississippi River" (6) []
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "braaoa eee iii ooo uuuQuickn" (9) []
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "the quick brown foxwbwrown" (4) ["brown"]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "ab cdf gh ij" (3) ["cdf"]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "Thee Quick brown fox jUmPed over the lAzY dog" (9) []
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "ab" (4) []
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "the quick brown fox" (5) []
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "Qwertyuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "thhe quick buuurownfox" (1) []
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "The quick brown fojx jumped over the lazy dog" (3) ["quick", "fojx", "lazy"]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "ab cd ef gh ij" (10) []
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "Thee" (9) []
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "The Quick bnrown fox jUmPed over the lAzY doggh" (6) []
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "aaa eee iii ooo uuuQuickguuuuh" (9) []
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "brown" (0) []
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "quick" (9) []
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "ab cd ef g ij" (1) ["ab", "ef", "g", "ij"]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "The quick brown fox jumped over rthe lanzy dog" (5) []
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "bnrown" (3) []
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "Misesissippi River" (0) []
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "Qwertyuiopasdfghjklzxmcvbnm" (4) []
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "ab cd ef g ij" (6) []
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "lAzY" (5) []
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "quick" (10) []
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "bnrown" (9) []
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "iii" (5) []
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "aadoga eee iii ooo uuu" (5) []
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "The Quick brown foxaadoga jUmPed over the lAzY dog" (5) []
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "The quick brown fojx jumped over the lazy dog" (2) ["The", "over", "the", "dog"]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "thjumpede quick brown fox" (0) []
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "iicdi" (2) ["iicdi"]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "thher quick buuurownfox" (1) []
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "ab ij" (10) []
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "ab cdguuuh ef g ij" (1) ["ab", "ef", "g", "ij"]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "aaa eee iii ooo uuu" (10) []
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "The Quick brown foxaadoga jUmPed over the lAzY dog" (10) []
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "doggh" (6) []
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "Thab cdf gh ijy dog" (0) []
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "doge" (9) []
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "ed over the lazy dog" (5) []
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "Tee" (9) []
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "MisesissippiRiver" (0) []
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "the" (2) ["the"]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "ab cd h ij" (3) []
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "ef" (10) []
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "ab cd ef g ij" (9) []
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "doggh" (1) []
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "iiicdi" (2) ["iiicdi"]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "afoxb" (4) []
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "iii" (1) []
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "ij" (9) []
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "guu" (9) []
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "The" (10) []
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "Tee" (4) []
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "uuuQuick" (2) []
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "ab cddog ef gh ij" (2) ["gh"]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "The Quick brown fox jUmPed over tlanzyhe lAzY dog" (5) []
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "The Quick brown fox juuuUmPed oveer the lAzY dog" (9) []
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "aaoa eee iii oou uuick" (1) []
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "ABCDab cd h ijEFGH" (5) []
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "aaoathher" (1) []
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "doghgh" (6) []
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "ed over the lazy dohg" (5) []
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "TeThe Quick brown fox jUmPed over the lAzY doge" (4) ["brown", "jUmPed"]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "thher quick buuurownfox" (10) []
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "jumpedABCCDEFGH" (10) []
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "The Quick brown fox jUmPed over the lAzY dog" (3) ["Quick", "lAzY"]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "thher quick buuurowuuuQuickguuuuhnfox" (7) []
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "ijEFGH" (5) []
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "ef" (9) []
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "ef" (11) []
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "iicdi" (10) []
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "iij" (9) []
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "The Quick bnrown fox jUmPed over the lAzY doggh" (8) []
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "The Quick bnrown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "Mispspi River" (5) ["Mispspi"]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "iiab cdf gh ij" (2) ["gh"]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "The quick brown fojx jumped oviiiMississippier the lazy dog" (10) []
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "guuuuab cd ef gh ijh" (2) ["guuuuab", "cd", "gh", "ijh"]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "Tee" (0) []
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "iiafb cdf gh ij" (2) ["iiafb", "gh"]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "The quick brown fox jumped over rthe lyanzy dog" (1) []
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "aaa eee iii obrownoo uuuQuickguuuuh" (5) ["uuuQuickguuuuh"]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "the quick browab" (2) ["the"]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "the qquick brown fox" (2) ["the", "fox"]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "cd" (7) []
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "uu" (3) []
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "foTheooo quick browjn fox jumped over the lazy dog" (0) []
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "uuuu" (3) []
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "doggh" (11) []
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "ab cd ef g ij" (5) []
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "Qwertyuiopasdfghjklkzxcvbnm" (6) []
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "ab cdf gh ij" (2) ["gh"]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "aaa eee iii ooo uuu" (9) []
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "The Quick brown fox jUmPed over the lAzY afoxbdog" (6) []
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "The Quick brown fox jUmPed over the lAzY dog" (0) []
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "foxaadoga" (7) []
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "thher quick buuurownfox" (11) []
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "aaacdguuuuh" (5) []
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "The Quick brown fox jUmPed over the lAzY aab cd ef g ijfoxbdog" (6) ["ijfoxbdog"]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "The quick brown fojx jumped oviiiMississippier the lazy dog" (6) []
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "iiii" (0) ["iiii"]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "Mab cd ef g ijisppi River" (5) []
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "cddog" (0) []
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "Thee Quick brown fox jUmPed over the lAzY dog" (5) []
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "ab cddog ef gh ij" (0) []
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "Thee Quick brohwn fox jUmPed over the lAzY dog" (10) []
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "aaoathher" (6) []
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "aaa eee iii ooo uuuQuick" (4) []
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "The Quick brown foxaadAoga jUmPed over the lAzY dog" (5) []
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "lazy" (3) ["lazy"]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "Misppi Rsr" (4) ["Misppi"]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "ab cdf gdh ij" (3) ["cdf", "gdh"]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "The quick brown fox jumped over rthe lyanzy dog" (5) ["lyanzy"]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "MMississippi River" (4) []
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "thher quick buuurownfox" (9) []
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "ab cddog ef g" (2) []
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "guuuuh" (4) []
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "aaoa eee iii oou uuuick" (7) []
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "g" (2) []
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "Misesissippi River" (11) []
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "wbwrown" (9) []
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog" (9) []
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "Qwerbtyuiopasdfghjklzxcvbnm" (4) []
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "aadee iii ooo uuu" (5) []
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "Misesissippi ooover" (11) []
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "oviiiMississippier" (6) []
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "rthe" (6) []
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "iiab cdf gh ij" (0) []
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "ab cd h ij" (10) []
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "MisesssippiRiver" (2) []
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "iiiMississippi River" (10) []
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dog" (9) []
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "obrownoo" (4) ["obrownoo"]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "guuuuh" (8) []
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "Misesissippi River" (7) ["Misesissippi"]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "iiab cdf gh ij" (1) ["iiab", "ij"]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "The Quick bnrown fox jUmPed oUver the lAzY dog" (9) []
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "aadee" (0) []
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "MisesissippiRiver" (11) []
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "foxwbwrown" (5) []
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "aaa eee iii ooo uuu" (5) []
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "Thee Quick brown fox jUmPed ov dog" (4) ["brown", "jUmPed"]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "aiiafbadee iii ooo uuu" (5) []
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog" (10) []
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "lanzy" (10) []
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "doggh" (9) []
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "ab cd ef g ij" (0) []
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "oviiiMississippier" (10) []
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "The Quick brown fox Qwertyuiopasdfghjklkzxcvbnmver the lAzY dog" (9) []
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "ijEFiGH" (5) []
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "the quick browab" (5) []
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "iiafb cdf gh ij" (7) []
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "Misesissippi ooover" (7) ["Misesissippi"]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "aadoga eee iii ooo uuu" (1) []
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "lyanzy" (8) []
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "ijy" (5) []
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "The Quick bnrown fox jUmPed oUver the lgAzY dog" (5) ["bnrown"]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "efab ij" (12) []
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "thher quick buuuroMisesissippiRiverx" (1) []
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "quieck" (2) []
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "juuuUmPed" (5) []
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "The Quick brown folx jUmPed over tlanzyhe lAzY dog" (5) []
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "the qudoghghick brown fox" (2) ["the", "fox"]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "aaa eee iii obrownoo uuuQuickguuuuh" (4) ["obrownoo"]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "jumpedABCDQuiQwertyuiopasdfghjklkzxcvbnmverckEFGH" (10) []
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "The Quick bnrown fox jUmPed oUver the lg" (4) ["jUmPed"]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "The quick brown  fojexd jumped oover the lazy dog" (5) []
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "oviiiMississippier" (7) []
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "cd" (12) []
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "ABCDab cd Gh ijEFGH" (5) []
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "oviiiMississippier" (4) []
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "doghggh" (11) []
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "Thab" (4) []
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "The Quick Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dogbrown fox jUmPed over the lAzY aab cd ef g ijfoxbdog" (6) ["dogbrown", "ijfoxbdog"]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "iicd" (1) []
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "MisesissippiRiver" (4) []
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "TeThe Quick berown fox jUmPed over the lAzY doge" (6) []
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "aaoathher" (5) []
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "aadoga eee iii ooo uu" (2) ["aadoga"]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "Mab cd ef g ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverr" (13) []
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "The Quick brown folx jUmPed over tlanzyhe lAzY dog" (4) ["brown", "jUmPed"]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "braaoa eee iii ooo uuuQuickn" (5) []
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "rthe" (3) ["rthe"]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "quick" (12) []
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "guuuu" (2) []
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "MisesssippiTeeRiver" (2) []
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "Qwertyuiopasdfghjklzxmcvbnm" (6) []
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "The Quick brown fox jUmPed eover the lAzY dog" (0) []
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "dh" (6) []
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "foxwbrwron" (5) []
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "doggh" (7) []
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "thhe quick buuhurownfox" (1) []
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "QwertyuiopasdfQwertyuiopasdfghjklkzxcvbnmverghjklzxcvbnm" (10) []
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "bwrown" (0) []
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "dogghh" (9) []
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "The quick d over the lazy dog" (6) []
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "ij" (10) []
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "ThTe" (11) []
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "thher quick buuurownfox" (6) ["buuurownfox"]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "uu" (5) []
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "aaa eee iii obrowunoo uuuQuickguuuuh" (5) ["uuuQuickguuuuh"]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "Thee Quick brown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "guuuu" (7) []
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "thhe" (3) ["thhe"]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "The quick brown fojx jumped oviiiMississippier the lazy dog" (5) []
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "buuuroMisesissippiRiverx" (8) []
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "aaa eeeThe Quick brown fox jQuickUmPed over the lAzY dog iii ooo uuuQuick" (4) ["brown"]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "t he quick brown fox" (3) ["quick"]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "ab cad ef gh ij" (10) []
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "thher quick buuurownfox" (13) []
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "MisesissippiRiverQwerbtyuiopasdfghjklzxcvbnm" (0) []
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "TeThe Quick brown fox jUmPed oab cddog ef gver the lAzY doge" (4) ["brown", "jUmPed", "cddog"]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "The Quick brownThTheooo over the lAzY afoxbdog" (6) []
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "Misppi Riuuuuver" (7) []
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "bwrown" (12) []
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "Thee Quick brown fox jUmP ed over the lAzY dog" (9) []
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "Qwertyuiopasdfghjklzxcvbnm" (9) []
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "iiab cdf gch ij" (1) ["iiab", "ij"]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "iijy" (5) []
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "thher quick buuurownfox" (8) []
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "tlanzyhe" (5) []
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "t he quick brown fox" (12) []
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "guuuuh" (11) []
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "gownuh" (3) []
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "ab ij" (6) []
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "brrowwn" (4) []
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "ga" (7) []
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "bwrown" (4) []
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "aaa eee iii obrownoo uuuQuickguuuuh" (1) []
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "uu" (7) []
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "Misesissippi River" (12) []
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "aadoga eee iii ooo uuu" (0) ["eee", "iii", "ooo", "uuu"]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "browThee" (5) ["browThee"]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "guu" (8) []
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "ABCDab cd Gh ijEFGH" (4) ["ABCDab", "ijEFGH"]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "MisppMi Rsr" (4) []
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "the qrown fox" (7) []
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "bworon" (5) []
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "rthe" (2) []
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "iiii" (4) []
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "Misesssipaaoa eee iii ooo uuuQuickpiRiver" (2) []
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "TeThe" (0) []
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "uuuQuickTheooo quieck brown fox jumped over the lazy dogpiRiveruuu" (0) []
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "iijiii" (6) []
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "e" (12) []
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog" (5) []
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "the quick bthjumpedeown fox" (10) []
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "the quick brown foxwbwrown" (0) []
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "gaa" (7) []
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "Mab cd ef g ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe" (5) []
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "ab cad ef gh ijthe quick brothherown foxwbwrown" (0) []
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "aaoa eee iii oou uuobrowunooick" (7) []
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "Mab" (5) []
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "ijEFiGH" (3) []
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "ThTe" (4) []
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "aadberownoga eee iii ooo uuu" (2) []
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "iiTheooo quieck brown fox jumped over the lazy dogicdi" (10) []
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "The Quickab cddog ef g brown fox jQuickUmPed over the lAzY dog" (5) []
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dog" (4) ["brown", "fThab", "jUmPed"]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "uuobrowunooick" (2) []
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "iicdi" (3) []
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "uuThe Quick brown fox jQuickUmPed over the lAzY dog" (5) []
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "The Quick brown fox jUmPed over iicdithe lAzY dog" (7) []
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "Misesissippi" (10) []
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "The quick brown fox jumped over rthe lyanzy  dog" (5) ["lyanzy"]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "ee" (9) []
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "Theeab" (2) []
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "guthe quick bthjumpedeown foxuuuh" (3) ["guthe", "quick", "foxuuuh"]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "aadoga eee iii ooo uuu" (10) []
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "doge" (5) []
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "MMississippi River" (3) ["River"]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "Misesissippi River" (8) []
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "pjumpDEFGH" (10) []
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "ab cd h ij" (4) []
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "QweTeThe Quick brown fox jUmPed over the lAzY dogertyuiopasdfghjklzxmcvbnm" (6) []
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "TeThe Quick berown fox jUmPed over the lAzY doge" (7) []
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "juuuUmPed" (10) []
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "euuue" (9) []
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "lanlzy" (10) []
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "bnrown" (11) []
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "The Quick brown fox juuuUmPed oveer the lAzY dogaaoa eee iii oou uuick" (2) ["The", "fox", "oveer", "the", "dogaaoa", "uuick"]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "jUmP" (5) []
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "bworon" (10) []
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "Qwertyuiopasdfghjklzxcvberownbnm" (4) []
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "The Quick brown fox juuuUmPed oveer the lAzY dogaaoa eee iii oou uuick" (3) ["Quick", "lAzY"]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "ab ij" (9) []
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "ooover" (12) []
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "aaaab" (4) []
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "bwrrown" (0) []
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "ed over the lazy dog" (2) ["over", "the", "dog"]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "ABCDab cd h ijEFGH" (2) ["cd"]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe" (4) []
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "MisesissipipiRiver" (0) []
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "guuuu" (11) []
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "uuuQuick" (8) []
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe" (3) []
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "aadoga eee iii oab cddog ef gh ijoo uuu" (0) ["eee", "iii", "uuu"]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "The Quick brown fox jUmPed over the lAzY dog" (12) []
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe" (5) []
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "jumpedABCCDEFGH" (4) []
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "The quick brown fojex jumped over theg" (5) []
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "MisppMi Rsr" (10) []
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "cc" (7) []
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "e quick brown foxwbwrown" (3) ["quick"]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "ABCDEFGH" (4) []
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "cc" (13) []
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "eQwerbtyuiopasdfghjklzxcvbnm" (1) []
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "Misppi River" (9) []
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "The Quick brown fox jUmPed over tlanzyhe lAzY dog" (12) []
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "thjumpede quick brown fox" (7) []
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "e quick brown foxwbwrown" (12) []
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "RrtheiveQwertyuiopasdfghjklkzxcvbnmverr" (4) []
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "The Quick brown folx jUmPed over tlanzyhe lAzY do" (4) ["brown", "jUmPed"]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "guuuuab cd ef gh ijh" (6) []
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "lanlzy" (11) []
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "thhe quick buuurownfox" (0) []
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "iicd" (4) []
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "RrtheiveQwerityuiopasdfghjklkzxcvbnmverrThe" (4) []
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "aadoga eee iiid ooo uuu" (5) []
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "eTee" (4) []
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "guuuuab cd ef gh ijh" (1) ["ef"]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "efab ijgownuh" (3) []
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "abaaa eeeThe Quick brown fox jQuickUmPed over the lAzY dog iii ooo uuuQuick cd h ij" (3) ["Quick", "lAzY", "uuuQuick"]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "Gh" (11) []
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "Thee Quick brohwn fox jUmPed over the lAzY dog" (4) ["jUmPed"]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "lanlzy" (9) []
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "dogicdi" (7) []
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "ab ij" (7) []
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "aaa eeeef iii obrownoo uuuQuickguuuuh" (5) ["uuuQuickguuuuh"]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "obrowunoo" (5) []
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "doge" (12) []
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "aadoga eee iii ooo uuu" (7) []
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog" (8) []
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "aaoa eee iii  oou uuick" (7) []
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "cd" (5) []
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "ov" (9) []
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "guuuuuh" (8) []
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "The Quick brown fox jUmPed over the lAijthegchdog" (4) ["brown", "jUmPed"]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "quieck" (8) []
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "oab" (5) []
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "e quick brown foxwbwrown" (11) []
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "eaaacdguuuuhrown foxwbwrown" (4) []
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "folx" (6) []
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "ABCDab cd Gh ijEFGH" (12) []
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "folx" (12) []
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "thher quick buuuroMisesissippiRiverx" (4) ["thher"]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "TheTheooo Quick brown fox jUmPed over the lAzY dog" (5) []
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "guuuuuh" (11) []
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "ThTe" (8) []
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "Mab cd ef gThe Quick brown fox jUmPed over the lAzY aab cd ef g ijfoxbdog ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverr" (13) []
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "c" (10) []
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "Qwertiyuiopasdfghjklzxcvbnm" (3) []
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "iiTheooo" (9) []
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "ddogicdi" (7) []
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "jUmPed" (7) []
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "jumpedABCCDE" (10) []
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "t he quick brown fox" (13) []
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "ABCDEFGH" (5) []
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "MMississippi" (2) []
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "thhe quick buuhurownfox" (5) []
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "dbrownThTheooooge" (11) []
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "ijthe" (8) []
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "ab cd ef g ij" (10) []
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "ab ddog ef g" (12) []
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "The Quick brown fox jUmPed over tlanzyhe lAzY dog" (10) []
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "e quick brown foxwbwrown" (4) ["brown"]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "ed" (0) []
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "ab cd ef  ij" (6) []
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "dogghh" (6) []
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "aiiafbadee iii ooo uuulyanzy" (11) []
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "ab cddog ef aiiafbadee iii ooo uuulyanzygh ij" (0) ["iii", "ooo"]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "Te" (9) []
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "doggh" (8) []
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "eTeafoxbdoge" (4) []
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "iiiMississipp" (6) []
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "Mispspi" (5) ["Mispspi"]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "The Quick brown fox jUmPed over tbuuurownhe lAzY dog" (8) []
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "dijy" (13) []
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "MisppiijEFGH Riuuuuver" (7) []
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "Theetbuuurownhe" (3) []
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "aaoa eee iii  oou uuick" (9) []
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "The quick brown fox jumped over the lazy dog" (1) []
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "t xhe quick brown fox" (11) []
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "gouwnuh" (3) []
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "ooab" (5) []
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "Theeab cd h ij Quoverh the lAzY dog" (10) []
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "ijEFiGH" (7) []
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "uuab cdf gdh iju" (0) []
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "brown" (3) []
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "guuiiab cdf gch ijuu" (7) []
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "Thee Quick brown fox jUmPed over the lAzY dog" (12) []
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "uuuQuickTheooo quieck brown fox jumped over the lazy dogpiRiveruuu" (3) ["quieck", "lazy"]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "ThTheooo quieck brown fox jumped over th e lazy doge Quick brown fox jUmPed over the lAzY dog" (7) []
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "bthjumpedeown" (4) []
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "tdbrownThTheoooogehe qquick brorwn fox" (2) ["fox"]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "iiTheooo quieck brown fox jumped over the lazy dogicdi" (2) ["iiTheooo", "fox", "over", "the"]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "The Quick bnrown fox jUmPed oUver the lAzY dog" (8) []
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "cdddog" (7) []
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "the qudoghghick brown fox" (5) []
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "The Quick brown folx jUmPed over tlanzyhe lAzY do" (2) ["The", "over"]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "gdh" (5) []
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "brorwn" (5) ["brorwn"]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "The" (0) []
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "aoou brorwnuuuick" (7) ["brorwnuuuick"]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "dooeoveroggTheeabh" (6) []
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "MisebrowTheesissippi River" (6) []
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "iiii" (9) []
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "ij" (3) []
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "fox" (10) []
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "MisesisaoousippiRiver" (0) []
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "c" (9) []
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "wdobwrown" (5) []
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "oooaob" (8) []
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "The quick brown fox jumped over rthe lyanzy dog" (4) ["brown", "jumped"]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "MisebrowTheepsissippi River" (6) []
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "the quick browno fox" (7) []
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "thher quck buuurownfox" (11) []
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "      " (3) []
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "" (0) []
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "aaa euee iii ooo uuu" (3) []
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "Quick" (3) ["Quick"]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "Quick" (4) []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "aaa eee iiai oo" (3) []
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "aaa eeMissefissippie iiaia oo" (3) []
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "Quicck" (4) ["Quicck"]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "The quick brown fox jumped over tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "quick" (3) ["quick"]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "ABCDEFGH" (6) ["ABCDEFGH"]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "the quick browcd fox" (3) ["quick"]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "aaa eee iiii ooo uuu" (3) []
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "iiiThe quick brown fox jumped over tzy dogi" (3) ["quick", "tzy"]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "quicqk" (3) []
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "aaa eee iiai oo" (2) []
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "" (6) []
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "ABCDEFGH" (9) []
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "aaa" (5) []
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "rRiver" (6) []
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "ABCDEFGH" (2) []
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "ABCDEFG" (0) []
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "the quick browcd fox" (9) []
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "the quAjUmPedBCDEFQuicckGick browcd fox" (10) []
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "aadoguu" (5) []
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "The" (4) []
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "over" (5) []
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "ABCDEFGH" (3) []
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "oo" (3) []
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "the quAjUmPedBCDEFQuicowcd fox" (3) []
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "The quick brown fox jumped over tzy dog" (0) []
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "cd" (3) []
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "the quAjUmPedBCDEFQuicowcd fox" (4) []
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "the quAjUmPedBCDEFQuicckGick browcd fox" (0) []
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "overQwertyuiopasdfghjklzxcvbnm" (0) []
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "the quick browcd fox" (0) []
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "the quAjUmPedBCDEFQuicckGick browcd fox" (11) []
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "MississiThe quick brown fox jumped over the lazy  dog River" (4) ["brown", "jumped"]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "MississiThe qujUmPedick brown fox jumped over the lazy  dog River" (4) ["brown", "jumped"]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "MississiThe qujUmPedick brown fox jumped over the lazy  dog River" (3) ["lazy", "River"]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "the quAjUmPedBCDEFQuicckGick browcd fox" (12) []
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "QQuick" (4) ["QQuick"]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "MississiThe quick rbrown fox jumped over the lazy  dog River" (4) ["jumped"]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "overxQwertyuiopasdfghjklzxcvbnm" (9) []
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "ABCDEFGH" (11) []
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "aaa" (3) []
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "dogEABCDEFGH" (2) []
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "tzyk" (5) []
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "aaa eee  oo" (3) []
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "The quick brown fox jumped over the lazy dog" (10) []
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "The quick brown fox jumped over tz y dog" (0) []
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "lazy" (5) []
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "quick" (0) []
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "quAjUmPedBCDEFQuicckGick" (0) []
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "aaa euee iii ooo uuu" (2) []
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "aaa eee iiii ooo uuu" (4) []
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "the quAjUmPedBCDEFQuicowcd fox" (10) []
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "aaa eee  oo" (4) []
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "Toohe quick brown fox jumped overrbrownQwertyuiopasdfghjklzxcvbnm tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "aaa eee iiai oo" (5) []
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "the quAjUmPedBCDEFQuicckGick browcdfox" (2) ["the"]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "the quick browcd fox" (10) []
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "MississiThe qujUmPedick brown fox jumped over the lazy  dog River" (0) []
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "the quAjUmPedBDCDEFQuicckGick browcdfox" (1) []
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "the quAjUmPedBCDEFQuicckGick browcd fox" (6) []
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "The quickiiii brown fox jumped over tz y dog" (0) []
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "the quick browcd fox" (11) []
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "overQwuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "aaa eee iiii ooo uuu" (0) ["aaa", "eee", "iiii", "ooo", "uuu"]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "Quick" (12) []
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "MississiThe quick rbrown fox jumped over the lazy  dog River" (11) []
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "iiiThe quick brownr tzy dogi" (9) []
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "aaaa" (3) []
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "qukick" (3) []
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "Toohe quick brown fox jumped overrbrownQwertyuiopasdfghjklzxcvbnm tzy dog" (4) ["brown", "jumped"]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "aaaaa" (3) []
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "QQuicThe quickiiii brown fox jumped over tz y dogk" (12) []
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "aadogu" (5) []
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "overrbrownQwertyuiopasdfghjklzxcvbnm" (1) []
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "aadoguu" (3) []
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "QQuicThe quickiiii brown fox jumped over tz y dogk" (1) ["y"]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "QQuicThe quickiiii brown fox jumped over tz y dogk" (11) []
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "overthexQwertyuiopasdfghjklzxcvbnm" (9) []
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "the quAjUmPedBCDEFQuifcox" (4) []
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "the quAjUmPedBCDEFQuicckGick browcd fox" (7) []
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "brownr" (3) []
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "QQuicThe quickiiii brown fox jumped over tz y dogk" (13) []
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "Missisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog River" (4) ["brown", "jumped"]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (2) ["Toohe", "fox", "dog"]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "ABCDEFGAH" (6) ["ABCDEFGAH"]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "iiiThe quick brownr tzy dogi" (10) []
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "the" (11) []
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "Qwertyuiopasdfghjklzxcvbnm" (11) []
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "the quAjUmPedBCDEFQuicckGick browcd fox" (3) []
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "Quick" (1) []
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "rer" (8) []
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "the quick browcd fox" (6) []
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "quAjUmPedBCDEFQuicowcd" (3) []
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "browcdfox" (3) []
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzoverQwuiopasdfghjklzxcvbnmy dog" (2) ["Toohe", "fox", "dog"]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "brownr" (11) []
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "ab cd ef gh iquickiiiij" (3) []
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "aaarbrownaa" (3) []
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "brown" (1) []
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "qujUmPedick" (11) []
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "" (11) []
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "re" (8) []
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "oo" (4) []
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "nthe quick brox" (3) ["nthe", "quick", "brox"]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "quuick" (3) ["quuick"]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "The quick brown fox jumped over tz y dog" (3) ["quick"]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "bo" (1) ["bo"]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "quick" (1) []
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (12) []
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "QQuicThe quickiiii brown fox jumped over tz y dogk" (6) []
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "qujUmiiiiPedick" (11) []
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "aaa euee iii ooo uuucd" (12) []
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "dogiquick" (3) []
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "The quick brown fox jumped over tzy dog" (6) []
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "ABCBDEFGHoverQwuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "overQwuiopasdfghjklzxcvbnm" (9) []
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "quicqk" (4) ["quicqk"]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "QQuicThe quickiiii brown fox jumped over tz y dogk" (7) []
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "brownr" (4) []
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "overQwuiopasdfghhjklzxcvbnm" (9) []
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "lazy" (7) []
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "The Quick brown fox jUmPed over the lAzY dog" (11) []
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "Qaaa eee iiai oouick" (1) ["Qaaa"]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "aadoaaaguu" (3) []
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "Theaadoaaaguu" (0) []
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (4) ["jumped"]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "The quick brown fox jumpedover the lazy dog" (6) ["jumpedover"]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "quAjUmPEedBCDEFQuicowcd" (4) []
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "rer" (3) []
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "quAjUmPedBCDEFQuifcox" (3) []
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox" (7) []
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "wn fox jumped over the lazy  dog River" (13) []
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "ABCBDEFGHovwuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "browonr" (3) []
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "the quick browcdx" (0) []
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "lazy" (2) []
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "Quiick" (4) []
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "the quAjUmPedBCDEFQuicowcd fox" (0) []
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "aaaaaa" (3) []
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "ABCDEFGAH" (0) []
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "ABCDEFGA" (6) []
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "rRiver" (2) []
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "ab" (3) []
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "a aa euee iii ooo uuucd" (0) ["a", "aa", "euee", "iii", "ooo"]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr" (3) []
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "the quAjUmPedBCDEFQuicowcd fox" (1) []
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "euee" (0) ["euee"]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "foxbrowonr" (10) []
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "browcdfox" (12) []
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "T he quick brown fox jumped over tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "cd" (10) []
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "aaa eee iiii ooo uuu" (2) []
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "re" (2) []
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "rRnthever" (2) []
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "browonABCDEFGHr" (12) []
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "ab cd ef gh ij" (8) []
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "aaaaa" (0) ["aaaaa"]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "over" (9) []
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "ABCDEFGA" (3) []
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "the quicktzoverQwuiopasdfghjklzxcvbnmybrowcdx" (0) []
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "aaa eee iiii ooo uuu" (1) []
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "T he quick brown fox jumped over tzy dog" (4) ["brown", "jumped"]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "lazzy" (2) []
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "aaa eee  oo" (12) []
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "River" (8) []
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (0) []
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "lazzy" (1) []
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "The quick brown fox jumped over tzy dog" (1) []
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "MississiThe quick rbrown fox jumped over the lazy  dog River" (2) ["fox", "over", "the", "dog"]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "the quick browcdx" (7) []
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "theMississiThe quick rbrown fox jumped over the lazy  dog River" (11) []
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "MississiThe" (4) []
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "quAPEedBCDEFQuicowcd" (7) []
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "the" (8) []
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "uuu" (2) []
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "oever" (9) []
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "lazy" (10) []
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "lazzy" (4) ["lazzy"]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "Qaaa" (5) []
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "QQuick" (3) []
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "aaa eee iiiABCDEFGAi ooo uuu" (2) []
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "rer" (12) []
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "ab cd ef glazyh ij" (2) ["cd"]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "wn fox jumped over the lazy  dog River" (14) []
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "Quick" (8) []
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "he" (1) ["he"]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "ABCFDEFGH" (9) []
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "uuucd" (4) []
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "QQuick" (1) []
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "ab cthe quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd foxd ef glazyh ij" (2) []
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "MississiThe quick brown fox jumped over the lazy  dog River" (5) []
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "aaa eee reriiii ooo uuu" (2) ["reriiii"]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "the quAjUmPedBCDEFQuicowcd fox" (9) []
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "ucd" (7) []
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "qukick" (8) []
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "Qick" (1) []
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "aaa eee iiii" (2) []
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "ABCDEFGH" (8) []
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "aaa eee iiii ooo u" (4) []
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "the quAjUmPedoBCDEFQuicowcd fox" (10) []
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "the quAjUmPedBCDEFQuicckthe quAjUAmPedBCDEFQuicckGick browcd foxwcd fox" (7) []
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "lazz" (2) []
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "the quAjUmPedBCDEFQuicowcd fox" (2) ["the", "fox"]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "Mississippi" (6) []
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "lazzMissisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog Rivery" (1) []
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "over" (2) ["over"]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "The quick brown fox jumped over tzy dog" (5) []
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "foxwcd" (4) []
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "the quAjUmPedoBCDEFQuicoox" (10) []
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "overQwertyuiopasdfghjklzxcvbnm" (3) []
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "bo" (2) []
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "quick" (5) []
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "reriiii" (5) []
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "the quAjUmPedBCDEthe quAjUmPedBCDEFQuicckGick browcd foxFQuicowcd fox" (11) []
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "browonr" (6) []
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "Qaaa" (10) []
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "The quick brown fox jumpedover the lazy dog" (1) []
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "the quAjUmPedBCDEFQuicckGiMississippick browcd fox" (12) []
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "rRnnthever" (2) []
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "quAjUmPeudBCDEFQuicowcd" (2) []
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "QuiQcck" (4) []
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "MississippiquAjUmPedBCtheDEFQuicowcdver" (4) []
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "BABCDEFGH" (11) []
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "ulazyuucd" (4) []
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "r" (8) []
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "QQuiucThe quickiiii brown fox jumped over tz y dogk" (1) ["y"]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "theMississiThe quick rbrown fox jumped over ththe quAjUmPedBCDEFQuicckGick browcd fox lazy  dog River" (9) ["theMississiThe"]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "wn" (11) []
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "MississiThe qujUmPedick brown fox jumped over the lazy  dog River" (2) ["fox", "over", "the", "dog"]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "River" (10) []
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr" (4) []
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "ucd" (6) []
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "quAjUmPEedBCDEFQduicowcd" (4) []
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "dogiquick" (7) []
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "Quick" (11) []
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr" (11) []
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "browonABCDEFGHr" (11) ["browonABCDEFGHr"]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "QutzoverQrwuiopasdfghjklzxcvbnmyick" (4) []
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "ab cd ef glazyh ij" (13) []
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (6) []
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "qucicquk" (3) []
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzoverQwuiopasdfghjklzxcvbnmy dog" (3) ["quick"]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "The quick brownRivery fox jumped over the lazy dog" (10) []
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "lAzY" (2) []
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "he" (2) []
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "brownonr" (6) ["brownonr"]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "the quAjUmPe" (10) []
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "tzoverQwuiopasdfghjklzxcvbnmy" (4) []
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "quAjUmPedBCDEFQuicowcd" (11) []
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "aadoguu" (9) []
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "ABCDEFGH" (14) []
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "The quick brown fox jumped overQwernm tzy dog" (3) ["quick", "tzy"]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "foxbrowonr" (1) []
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "overQwuiopasdfghjklzxzcvbnm" (2) []
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "dogEABCDEFGH" (3) []
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "oo" (1) []
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "the quAjUmPedBCDEFQuicckGick browcd fx" (10) []
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "QQuicThe quickiiii brown fox jumped over tz y dogk" (3) ["quickiiii", "dogk"]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "ucd" (4) []
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "aaoguu" (10) []
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "ABCDEFdogiquick" (0) []
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "The quick brown fox jumped over tzy dog" (9) []
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "the quAjUmPedBCDEFQuicckGick browcdfox" (10) []
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "browonr" (7) []
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "fx" (3) []
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "aaa eee iiai oo" (1) []
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "quicqk" (9) []
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "QQuickquick" (0) []
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "The" (6) []
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "overxQwertyuiopasdfghjklzxcvbnm" (10) []
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "overthexQwertyuiopasdfghjklzxcvbnm" (8) []
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "a aa euee iii ooo uuucd" (11) []
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "cQuiick" (4) ["cQuiick"]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "ABCBDEFGHoverQwuiopajsdfghjklzxcvbnm" (2) []
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox" (9) []
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "qtheMississiThe quick rbrown fox jumped over the lazy  dog Riverck" (5) ["rbrown", "Riverck"]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "overthexQwertyuiopasdfghjklzxcvbnm" (11) []
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog" (1) []
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "qucicuk" (0) []
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "rquickiiiiRiver" (2) []
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "aaa eee iii ouoo uuu" (1) []
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "fox" (8) []
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "lAzAY" (2) []
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "dogEABCDEFGH" (6) []
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "The quick browRnRivery fox jumped over the lazy dog" (10) []
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "ABCDEFdogiquick" (3) []
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "dgogi" (11) []
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "ctheABCDEFGH" (2) []
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "ABCBDEFGHovijerQABCDEFGAwuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "aaa eee iiii o uuu" (3) []
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "overQwuiopasdfghjklzxcvbnm" (1) []
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "tfoxFQuicowcdhe quick browcd fox" (6) []
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "tfoxFQuicowcdhe quick browcd fox" (2) ["fox"]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "quAoeverPEedBCDEFQuicowcd" (7) []
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "aa" (0) ["aa"]
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "the ouooquAjUmPedoBCDEFQuicoox" (10) []
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "overthexQwertyuiopasdfghjklzxcvbnm" (1) []
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "reriiii" (4) []
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "he" (13) []
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "ABCDEFG" (5) ["ABCDEFG"]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "ABCBDEFGHoverQwuiopajsdfghjklzxcvbnm" (10) []
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "QuiQcckQuick" (4) []
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "foxwcdy" (5) []
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "the quick browcd fox" (8) []
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "ab" (1) ["ab"]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "the quickwn fox jumped over the lazy  dog Riverbrowcdx" (0) []
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "aaa eee iii overthexQwertyuiopasdfghjklzxcvbnmooo uuu" (2) []
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "Quiick" (5) []
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "overrbrownQwertyuiopasdfghjklzxcvbnm" (12) []
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "dog" (4) []
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "overxQwertyuiopasdfghjklzxcvbnm" (2) []
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "iii" (9) []
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "rRntheve" (2) []
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "overrbrownQwertyuiopabsdfghjklzxcvbnm" (12) []
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "wn fox jumped over the lazy  dog River" (11) []
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "QwertyuiopasdfghjklzxcvQQuiucThe quickiiii brown fox jumped over tz y dogkbnm" (10) []
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "quuick" (6) []
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "ucd" (9) []
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "the quAjUmPedBCDEFQuicckGick browcdfox" (12) []
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "re" (3) []
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "the quAjUmPedBCDEFQuricckGick browcdfox" (2) ["the"]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "Qaaaa" (5) []
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "the quAjUmPedBDCDEFQuicckGick browcdfox" (12) []
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "browonABCDEF" (12) []
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "aaa eee iiii ooou uuu" (2) []
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "browcodfox" (12) []
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "The quick brown fox jumped over tzy dog" (10) []
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "the" (12) []
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "tPhe quAjUmPe" (7) []
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "cd" (2) ["cd"]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "MississippiquAjUmPedBCtheDEFQuicowcdver" (0) []
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "aaa erRnnthevero" (10) []
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "the quick brown fox" (12) []
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "The quick brown fox jumped overQwernm tzy dog" (2) ["The", "fox", "dog"]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "QQuick" (13) []
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "y" (11) []
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "ABCBDEFGHovijerQABCDEFGAwuiopasdfghjklzxcvbnm" (7) []
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "AG" (11) []
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "quioverrbrownQwertyuiopabsdfghjklzxcvbnmck" (5) []
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox" (8) []
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "aaa euee iii o uuu" (3) []
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "The quick brown fox jumped over the lazy dg" (6) []
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "qujUmPedick" (12) []
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "ooo" (3) []
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "Mississippi River" (0) []
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "iiaia" (10) []
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "ethe" (6) []
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "browoFnABCDthe quAjUmPedBCDEFQuicckGiMississippick browcd foxGHr" (3) []
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "quAjUmPedBDCDEFQuicckGick" (4) []
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "quioverrbrownQwertyuiopabsdfghjklzxcvbnmck" (12) []
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "the quictzk browcd fox" (0) []
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "TheQQuiucThe quick brown fox jumped over tzy dog" (9) []
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "quAjUmPedBCDEthe" (1) []
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "overQwuiopasdfghjklzxcvbnm" (0) []
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "oo" (0) ["oo"]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "the quAjUmPedBCDEFQuicowcd fox" (5) []
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "aaa eee iiii" (11) []
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "ulazyuucd" (12) []
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "QQuick" (14) []
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "ABCFDEFGHhe" (10) []
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "MississiThe" (3) []
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "ABCBDEFGHovijerQABCDEFGAwuiopasdfBghjklzxcvbnm" (8) []
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "T he quick brown fox jumped over tzy dog" (2) ["fox", "over", "dog"]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "dgab" (1) []
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "a" (11) []
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "aadogu" (4) []
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "quicqk" (11) []
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 "the quAjUmPedBCDEFQufoxwcdifcox" (4) []
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "qucicuk" (5) []
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "the qoverQwertyuiopasdfghjklzxcvbnmuick browcdx" (7) []
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "ab cd efToohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog gh ij" (8) []
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "ethhe" (6) []
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 "lazzMissisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog Rivery" (12) []
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 "iiiThe quick brownr tzy dogi" (11) []
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 "overthexQwertyuopasdfghjklzxcvbnm" (11) []
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 "quAjUmPedBDCDEFQuicckGick" (3) []
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 "browcdfoerRnntheverox" (3) []
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 "aaa eee iii overthexQwertyuiopasdfghjklzxcvbnmooo uuu" (3) []
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 "quAjUmPEedBCDEFQuicowcd" (12) []
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 "lQuiQcckQuickAzY" (2) []
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 "the quAjUmoouickPedBCDEFQuicowcd fox" (10) []
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 "dgab" (9) []
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 "quAjUmPedBCDEFQuicckGick" (1) []
  putStrLn "ok 1005 HEP_OK_TOKEN"
  check 1006 "tfioxFQuicowcdhe quick browcd fox" (6) []
  putStrLn "ok 1006 HEP_OK_TOKEN"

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
