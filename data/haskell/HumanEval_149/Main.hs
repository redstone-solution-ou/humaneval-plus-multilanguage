module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [String] -> [String] -> IO ()
check c lst expected = do
  let result = sortedListSum lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 ["aa", "a", "aaa"] ["aa"]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ["school", "AI", "asdf", "b"] ["AI", "asdf", "school"]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 ["d", "b", "c", "a"] []
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ["d", "dcba", "abcd", "a"] ["abcd", "dcba"]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ["AI", "ai", "au"] ["AI", "ai", "au"]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ["a", "b", "b", "c", "c", "a"] []
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 ["aaaa", "bbbb", "dd", "cc"] ["cc", "dd", "aaaa", "bbbb"]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ["programming", "python", "java", "ruby"] ["java", "ruby", "python"]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ["apple", "orange", "banana", "grapefruit"] ["banana", "orange", "grapefruit"]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ["abcd", "efgh", "ijkl", "mnop"] ["abcd", "efgh", "ijkl", "mnop"]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ["hello", "world", "this", "is", "a", "test"] ["is", "test", "this"]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ["dog", "cat", "bird", "fish", "lizard"] ["bird", "fish", "lizard"]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ["aaaa", "bb", "cccc", "ddd"] ["bb", "aaaa", "cccc"]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ["the", "quick", "fox", "jumps", "over", "the", "lazy", "dog"] ["lazy", "over"]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ["python", "is", "a", "popular", "language"] ["is", "python", "language"]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 ["this", "list", "has", "words", "of", "different", "lengths"] ["of", "list", "this"]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ["racecar", "deified", "civic", "level", "rotor"] []
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ["bb", "cccc", "ddd"] ["bb", "cccc"]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ["efgh", "ijkl", "mnop"] ["efgh", "ijkl", "mnop"]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ["popuolar", "python", "is", "", "popular", "language"] ["", "is", "python", "language", "popuolar"]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 ["hello", "world", "this", "jumpshello", "telizardst", "istest", "a", "test"] ["test", "this", "istest", "jumpshello", "telizardst"]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ["abcdifferentd", "efgh", "ijkl", "mnop"] ["efgh", "ijkl", "mnop"]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ["aajavaa", "fox", "cccc", "ddd"] ["cccc"]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ["programming", "python", "", "java", "ruby"] ["", "java", "ruby", "python"]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ["aaaa", "bb", "cccc", "ccccc", "ddd"] ["bb", "aaaa", "cccc"]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ["popuolar", "lizardpython", "is", "", "popular", "jumps"] ["", "is", "popuolar", "lizardpython"]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ["popuolar", "is", "", "popular", "language"] ["", "is", "language", "popuolar"]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ["poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps"] ["", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ["python", "is", "popular", "language", "language"] ["is", "python", "language", "language"]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ["aajavaa", "fox", "ddd", "fox"] []
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ["programming", "python", "ruby"] ["ruby", "python"]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ["bb", "cccc", "ddd", "ddd"] ["bb", "cccc"]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ["poupular", "lizardpython", "is", "", "popular"] ["", "is", "poupular", "lizardpython"]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ["poupular", "lizardpython", "is", "popular"] ["is", "poupular", "lizardpython"]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ["this", "list", "halevels", "words", "of", "different", "lengths"] ["of", "list", "this", "halevels"]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 ["the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "dog"] ["lazy", "over"]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ["aajavaa", "appleffoxox", "ddd", "fox", "aajavaa"] []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ["apple", "ojumpsnge", "banana", "bananna", "grapefruit"] ["banana", "grapefruit"]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ["dog", "cat", "bird", "fish", "lizard", "fish"] ["bird", "fish", "fish", "lizard"]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ["popuolar", "python", "is", "hello"] ["is", "python", "popuolar"]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ["hello", "st", "world", "this", "is", "a", "test", "this"] ["is", "st", "test", "this", "this"]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ["aapple", "orange", "banana", "aapple", "banana"] ["aapple", "aapple", "banana", "banana", "orange"]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ["hello", "world", "this", "jumpshello", "telizardst", "hetestllo", "istest", "a", "test", "a"] ["test", "this", "istest", "jumpshello", "telizardst"]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ["aaaa", "bb", "cccc", "ccccc", "cccc", "ddd"] ["bb", "aaaa", "cccc", "cccc"]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ["aajaisaa", "ddd", "fox"] ["aajaisaa"]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ["hlizardello", "hello", "world", "this", "has", "a", "test"] ["test", "this"]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ["hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test", "istest"] ["test", "this", "istest", "istest", "jumpshello", "telizardst"]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ["hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test"] ["test", "this", "istest", "jumpshello", "telizardst"]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ["python", "java", "ruby"] ["java", "ruby", "python"]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ["banan", "orange", "banana", "aapple", "banana"] ["aapple", "banana", "banana", "orange"]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ["quick", "fox", "jumps", "over", "the", "lazy", "dog"] ["lazy", "over"]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ["bb", "a", "orange", "ddd", "ddd"] ["bb", "orange"]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 ["poupular", "banan", "orange", "banana", "aapple", "banana"] ["aapple", "banana", "banana", "orange", "poupular"]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ["abcd", "popuolar", "lizardpython", "is", "", "popular", "jumps"] ["", "is", "abcd", "popuolar", "lizardpython"]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ["aaaa", "bb", "cccc", "ccccc"] ["bb", "aaaa", "cccc"]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ["lizardplython", "abcd", "popuolar", "lizardpython", "is", "", "popular", "jumps"] ["", "is", "abcd", "popuolar", "lizardpython"]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ["aajavajumpshelloa", "appleffoxox", "ddd", "fox", "aajavaa"] []
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ["abcd", "popuolar", "lizardpython", "is", "bananna", "popular", "jumps"] ["is", "abcd", "popuolar", "lizardpython"]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ["efgh", "ijkl", "mlizardplythonnop"] ["efgh", "ijkl"]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ["poupular", "lizardpython", "is", "", "popular", ""] ["", "", "is", "poupular", "lizardpython"]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ["hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test", "istest", "this"] ["test", "this", "this", "istest", "istest", "jumpshello", "telizardst"]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ["poupular", "popuolar", "poupuar", "lizardpython", "is", "", "popular", "jumps"] ["", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ["popuolar", "python", "is", "sis", "hello"] ["is", "python", "popuolar"]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ["aaaa", "bb", "cccc", "ccccc", "bb"] ["bb", "bb", "aaaa", "cccc"]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ["racecar", "deified", "civic", "level", "rotor", "racecar"] []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ["programming", "python", "ruby", "programming"] ["ruby", "python"]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ["aaaa", "bb", "cccc", "ccccc", "ddd", "cccc", "ddd"] ["bb", "aaaa", "cccc", "cccc"]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ["popuolar", "lizardpython", "is", "", "popular", "jumps", "jumps"] ["", "is", "popuolar", "lizardpython"]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ["poupular", "appleffoxoxle", "banan", "orange", "banana", "aapple", "banana"] ["aapple", "banana", "banana", "orange", "poupular"]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ["abcdracecar", "efgh", "ijkl", "abdracecar", "mnop", "mnop", "mnop"] ["efgh", "ijkl", "mnop", "mnop", "mnop", "abdracecar"]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ["poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps", "is"] ["", "is", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ["racecar", "cicvic", "deified", "civic", "level", "rotor", "civic"] ["cicvic"]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ["aaaa", "bb", "cccc", "lengths", "ddd", "cccc", "ddd"] ["bb", "aaaa", "cccc", "cccc"]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ["aajavaa", "aaajavaa", "cccc"] ["cccc", "aaajavaa"]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ["cccccc", "aaaa", "cccc", "ccccc"] ["aaaa", "cccc", "cccccc"]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ["hello", "world", "this", "a", "hello"] ["this"]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 ["aaaa", "bb", "cccc", "ccccc", "ddd", "cccc", "ddd", "bb"] ["bb", "bb", "aaaa", "cccc", "cccc"]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ["aaaa", "bb", "cccc", "", "ccccc", "ddd"] ["", "bb", "aaaa", "cccc"]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ["poupular", "world", "popuolar", "lizardpython", "abcdifferentd", "is", "", "popular", "jumps"] ["", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ["the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "dog", "the"] ["lazy", "over"]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ["poupular", "iss", "lizardpython", "is", "popular"] ["is", "poupular", "lizardpython"]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ["abcd", "popuolar", "lizardpython", "is", "popuar", "", "popular", "jumps"] ["", "is", "abcd", "popuar", "popuolar", "lizardpython"]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ["banan", "orange", "banana", "aapple", "aapccccccple", "banana"] ["aapple", "banana", "banana", "orange", "aapccccccple"]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ["python", "is", "aa", "a", "language", "aa", "a"] ["aa", "aa", "is", "python", "language"]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ["abcdifferentd", "efgh", "ijkl", "mnrubyp"] ["efgh", "ijkl"]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ["bbb", "aaaa", "bb", "cccc", "ccccc", "cccc", "ddd", "lizardpython", "ddd"] ["bb", "aaaa", "cccc", "cccc", "lizardpython"]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ["efgh", "iijkl", "ijkl", "mnop"] ["efgh", "ijkl", "mnop"]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ["poupular", "iss", "lizardpython", "poupulworldar", "is", "popular"] ["is", "poupular", "lizardpython"]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ["banan", "banana", "aapple", "aapccccccple", "banana"] ["aapple", "banana", "banana", "aapccccccple"]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ["the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "the", "fojavax", "the"] ["lazy", "over"]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ["this", "racecarlengths", "list", "has", "words", "of", "different", "lengths", "has"] ["of", "list", "this", "racecarlengths"]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ["aaaa", "cccccc", "bb", "cccc", "", "ccccc", "ddd"] ["", "bb", "aaaa", "cccc", "cccccc"]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 ["abcdifferentd", "abcdifferrentd", "effgh", "ijkl", "mnop"] ["ijkl", "mnop", "abcdifferrentd"]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ["cccc", "appleffoxox", "aajavaa"] ["cccc"]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 ["popuolar", "python", "is", "sis", "hello", "hello"] ["is", "python", "popuolar"]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ["aaaa", "b", "cccc", "ccccc", "ddd", "cccc", "ddd", "bb"] ["bb", "aaaa", "cccc", "cccc"]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 ["abcdifferentd", "efgh", "ijkl", "mnrubyp", "efgh"] ["efgh", "efgh", "ijkl"]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 ["cccccc", "aaaaa", "cccc", "ccccc", "aaaaa"] ["cccc", "cccccc"]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ["python", "is", "l", "popular", "language", "language"] ["is", "python", "language", "language"]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ["dog", "cat", "bird", "birdorange", "fish", "lizard", "fish"] ["bird", "fish", "fish", "lizard", "birdorange"]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ["jumlistps", "popuolar", "lizardpython", "is", "", "popular", "jumps", "jumps"] ["", "is", "popuolar", "lizardpython"]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ["racecar", "deified", "civic", "level", "lizardplython", "rotor"] []
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ["jumlistps", "popuolar", "lizardpython", "is", "", "jumps", "jumps"] ["", "is", "popuolar", "lizardpython"]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ["poupular", "world", "popuolar", "lizardpython", "abcdifferentd", "is", "", "jumps"] ["", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ["poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps", "is", "is"] ["", "is", "is", "is", "popuolar", "poupular", "lizardpython"]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ["isappleffoxox", "python", "is", "a", "popular", "language"] ["is", "python", "language"]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ["poupular", "orange", "banana", "paapple", "banana", "paapple"] ["banana", "banana", "orange", "poupular"]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ["a", "bc", "def", "ghij", "klmno"] ["bc", "ghij"]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ["abcd", "efg", "hi", "jkl", "mno"] ["hi", "abcd"]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ["abc", "def", "ghi", "jkl", "mno"] []
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ["aaa", "aa", "a", "bbb", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ["apple", "banana", "cherry", "date", "grape", "kiwi", "lemon"] ["date", "kiwi", "banana", "cherry"]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 ["aaaa", "bbb", "ccc", "dddd", "ee", "ffffff"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ["Hello", "world", "Programming", "is", "awesome", "Python"] ["is", "Python"]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 ["aaa", "aa", "a", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ["aaa", "aa", "", "bb", "bb"] ["", "aa", "bb", "bb"]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 ["abcd", "efg", "ccccc", "jkl", "mno"] ["abcd"]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ["a", "bc", "def", "ghij", "klmno", "klmno"] ["bc", "ghij"]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ["Hello", "world", "Programming", "is", "klmno", "Python"] ["is", "Python"]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ["a", "ghj", "bc", "def", "ghij", "klmno"] ["bc", "ghij"]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ["a", "bc", "def", "klmnccccco", "ghij", "klmno"] ["bc", "ghij", "klmnccccco"]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ["aa", "bc", "def", "klmnccccco", "ghij", "klmno"] ["aa", "bc", "ghij", "klmnccccco"]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ["aaa", "aa", "a", "bb", "b", "a"] ["aa", "bb"]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 ["abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno"] ["abcd", "aklmncccccobcd"]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ["apple", "banana", "cherry", "datdddd", "grape", "kiwi", "lemon"] ["kiwi", "banana", "cherry"]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ["Hello", "world", "Programming", "aaaa", "awesome", "Python"] ["aaaa", "Python"]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ["aa", "bc", "def", "klmnccccco", "klmno"] ["aa", "bc", "klmnccccco"]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 ["stu", "world", "Programming", "is", "awesome", "Programmaaaaing", "Python"] ["is", "Python"]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ["a", "bc", "def", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ["Hello", "world", "Programming", "is", "klmno", "Python", "Programming"] ["is", "Python"]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ["Hello", "world", "Programming", "is", "klmno", "aaa"] ["is"]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ["Hello", "Programming", "is", "awesome"] ["is"]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ["Hello", "world", "Programming", "is", "klmno", "Python", "cccc", "Programming"] ["is", "cccc", "Python"]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ["a", "bc", "ddef", "klmnccccco", "gcccchij", "klmno"] ["bc", "ddef", "gcccchij", "klmnccccco"]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ["aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 ["aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc"] ["ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ["aa", "a", "bbbb", "bb", "b"] ["aa", "bb", "bbbb"]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ["hqri", "abcd", "efg", "hiee", "jkl", "mno"] ["abcd", "hiee", "hqri"]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ["sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Python"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ["apple", "zzzzz", "banana", "cherry", "date", "grape", "kiwi", "lemon"] ["date", "kiwi", "banana", "cherry"]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ["aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc"] ["bb", "ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ["aa", "bc", "def", "klmnccccco", "klmno", "bc"] ["aa", "bc", "bc", "klmnccccco"]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ["Hello", "world", "zzzzz", "Programming", "is", "klmno", "Python"] ["is", "Python"]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ["apple", "sssssss", "banana", "cherry", "date", "grape", "lemon"] ["date", "banana", "cherry"]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 ["aaa", "aa", "a", "bb", "b", "a", "a"] ["aa", "bb"]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ["a", "Python", "def", "ghij", "kiwi"] ["ghij", "kiwi", "Python"]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ["a", "Python", "def", "ghij", "kiwi", "kiwi"] ["ghij", "kiwi", "kiwi", "Python"]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ["aa", "aaa", "bbbb", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming"] ["is", "date", "Python"]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ["Hello", "world", "Programming", "is", "", "Python"] ["", "is", "Python"]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world"] ["is", "date", "Python"]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "rrrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr"]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ["Hello", "world", "is", "klmno", "Pythonklmno", "cccc", "klmno"] ["is", "cccc"]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ["abcd", "ccccc", "efg", "ccccc", "jkl", "mno"] ["abcd"]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ["aa", "a", "cccc", "bb", "b", "bbbb"] ["aa", "bb", "bbbb", "cccc"]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ["cccc", "abc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr"]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ["lemon", "aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ["Hello", "world", "Programming", "is", "", "Pytthon"] ["", "is"]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ["cccc", "ddd", "ee", "zzzz", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ["Hellddddd", "Hello", "worlld", "world", "Programming", "wdorld", "aaaa", "awesome", "Python", "awesome"] ["aaaa", "Python", "wdorld", "worlld"]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ["awesddefome", "sttghju", "world", "wobcrld", "Programming", "is", "awesome", "Programmaaraaing", "Python"] ["is", "Python", "Programmaaraaing"]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ["aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ["datdddd", "aaa", "aa", "", "bb", "bb"] ["", "aa", "bb", "bb"]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 ["aa", "bc", "klmnccccco", "klmno"] ["aa", "bc", "klmnccccco"]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ["abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "mno"] ["hi", "abcd"]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ["stu", "world", "Progra", "ee", "awesome", "Programmaaaaing", "Python"] ["ee", "Progra", "Python"]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 ["a", "bc", "def", "ghijHello", "klmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "vwxy"]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ["a", "bc", "yy", "def", "ghij", "klmno", "klmno", "ghij", "def"] ["bc", "yy", "ghij", "ghij"]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cccc"] ["ee", "yy", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ["Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Hello"] ["is", "Python", "nklmno", "woorld"]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ["abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"] ["hi", "abcd"]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 ["dbananaef", "a", "Python", "def", "ghij", "kiwi", "kiwi"] ["ghij", "kiwi", "kiwi", "Python"]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ["dbananaef", "a", "Python", "def", "ghij", "ikiwi", "kiwi"] ["ghij", "kiwi", "Python"]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ["stu", "world", "Programming", "is", "Programmaaaaing", "Python"] ["is", "Python"]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ["a", "bcc", "def", "ghijHello", "bb", "pp", "qr", "stu", "vwxy"] ["bb", "pp", "qr", "vwxy"]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 ["cccc", "ddd", "ee", "yy", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "rrrrrr"]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 ["aa", "bc", "klmnccccco", "o", "klmno"] ["aa", "bc", "klmnccccco"]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 ["aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff"] ["ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ["Hello", "world", "Programming", "is", "", "Pytthon", "world"] ["", "is"]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 ["cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss"] ["yy", "cccc", "rrrrrr"]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 ["a", "ghj", "bc", "def", "gghij", "klmno", "def"] ["bc"]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 ["a", "def", "kiwi"] ["kiwi"]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ["a", "bc", "def", "ghij", "o", "sssssssklmno", "p", "stu", "vwxy"] ["bc", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 ["a", "bc", "def", "klmnccccco", "klmno"] ["bc", "klmnccccco"]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ["cccc", "ee", "yy", "xxxxx", "rrrrrr", "sssssss", "sssssss"] ["ee", "yy", "cccc", "rrrrrr"]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 ["apple", "banana", "cherry", "date", "grapre", "grape", "kiwi", "lemon"] ["date", "kiwi", "banana", "cherry", "grapre"]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 ["sttu", "world", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "Python"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 ["aaa", "aa", "ikiwi", "bb", "b", "a"] ["aa", "bb"]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 ["aaa", "bc", "def", "klmnccccco", "klmno", "bc"] ["bc", "bc", "klmnccccco"]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "vwxy"] ["bc", "qr", "ghij", "vwxy", "vwxy"]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 ["aa", "bc", "klmnccccco", "o", "wobcrld"] ["aa", "bc", "klmnccccco"]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ["cccc", "abc", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"] ["ee", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 ["stu", "prld", "Progra", "ee", "awesome", "Progmmaaaaing", "Python"] ["ee", "prld", "Progra", "Python"]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "xxxxxx", "sssssss"] ["ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr", "xxxxxx"]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 ["cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "ddddat", "rrrrrr"]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 ["sttu", "world", "is", "awesome", "Programmaaraaing", "Python"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "rrrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr"]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ["Hello", "rrraarrr", "zzzzz", "Programming", "is", "klmno", "Python"] ["is", "Python", "rrraarrr"]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 ["a", "def", "klmnccccco", "klmno"] ["klmnccccco"]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 ["aa", "aaa", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "eeeeee"]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 ["aa", "o", "bbbb", "bb", "b"] ["aa", "bb", "bbbb"]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 ["aa", "klmnccccco", "o", "cwobcrld"] ["aa", "cwobcrld", "klmnccccco"]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 ["Hello", "world", "Progrprldamming", "is", "klmno", "Python", "cccc", "Programming"] ["is", "cccc", "Python"]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 ["stu", "Prograomming", "is", "awesome", "Programmaaaaing", "Python"] ["is", "Python", "Prograomming"]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 ["aa", "aaa", "bbbb", "ddddd", "eeeeee"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 ["aa", "aaa", "ccccc", "ddddd", "eeeeee", "aaa"] ["aa", "eeeeee"]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 ["yy", "sttu", "world", "is", "awesome", "Programmaaraaing", "Python", "world"] ["is", "yy", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 ["cccc", "abc", "zzzz", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"] ["cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 ["Hello", "world", "Programming", "", "klmno", "aaa", "aaa"] [""]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 ["a", "Python", "def", "ghij", "kiwi", "kiwi", "def"] ["ghij", "kiwi", "kiwi", "Python"]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 ["klmno", "abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "abcd"] ["abcd", "abcd", "aklmncccccobcd"]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 ["Hello", "world", "is", "HeHellollo", "klmno", "Python", "Programming"] ["is", "Python", "HeHellollo"]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 ["a", "def", "klmnccccco", "klmno", "a"] ["klmnccccco"]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 ["sttu", "world", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "Python", "ikiwi"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 ["ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 ["world", "is", "", "Pytthon", "world"] ["", "is"]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 ["Hello", "world", "Programing", "is", "awesome", "Python"] ["is", "Python", "Programing"]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 ["a", "ee", "def", "ghij", "o", "sssssssklmno", "p", "stu", "vwxy"] ["ee", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 ["abcd", "efg", "ccc", "hi", "jkl", "mno"] ["hi", "abcd"]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 ["Hello", "Porogramming", "is", "awesome"] ["is", "Porogramming"]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 ["vwxy", "world", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "klmno"] ["is", "cccc", "vwxy", "wdorld"]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 ["aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc", "ccc"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "Python"] ["is", "date", "Python", "Python"]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 ["cccc", "ddd", "ee", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "rrrrrr"]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 ["rrrrrr", "bc", "def", "ghij", "klmno", "mklmno"] ["bc", "ghij", "mklmno", "rrrrrr"]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy"] ["bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 ["hqri", "efg", "hiee", "jkl", "mno"] ["hiee", "hqri"]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 ["aaa", "ab", "a", "bbb", "bb", "b"] ["ab", "bb"]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 ["a", "def", "ghijHello", "klmno", "p", "qr", "stu", "vvwxy"] ["qr"]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 ["Hello", "world", "Programming", "is", "rrraarrr", "date", "Python", "Programming", "Programming"] ["is", "date", "Python", "rrraarrr"]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 ["a", "Python", "vvwxy", "def", "kiwwi", "ghij", "kiwi"] ["ghij", "kiwi", "Python"]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "Python", "world"] ["is", "date", "Python", "Python"]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 ["aa", "aaa", "awesome", "ccccc", "ddd", "ddddd"] ["aa"]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 ["a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 ["a", "ghhj", "bc", "def", "gghij", "klmno", "def"] ["bc", "ghhj"]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 ["a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "vwxy", "kolmddddno"] ["bc", "ghij", "vwxy", "kolmddddno", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 ["Hello", "rrraarrr", "zzzzz", "Programming", "is", "klmno", "cwobcrld"] ["is", "cwobcrld", "rrraarrr"]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 ["apple", "banana", "lemmon", "cherry", "datdddd", "grape", "kiwi", "lemon"] ["kiwi", "banana", "cherry", "lemmon"]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 ["dddefef", "aa", "aaa", "bbbb", "ddddd", "ddef"] ["aa", "bbbb", "ddef"]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "zzzz", "zzzz"] ["ee", "yy", "cccc", "dddd", "zzzz", "zzzz", "zzzz", "rrrrrr"]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 ["apple", "sssssss", "banana", "cherry", "date", "grape", "lemonn", "banana", "lemonn"] ["date", "banana", "banana", "cherry", "lemonn", "lemonn"]
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 ["aa", "aa", "ccccc", "ddbananaefdd", "ddddd", "eeeeee", "aaa"] ["aa", "aa", "eeeeee", "ddbananaefdd"]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 ["a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 ["a", "bc", "def", "vvwxyhij", "klmnccccco", "ghij", "klmno"] ["bc", "ghij", "vvwxyhij", "klmnccccco"]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 ["cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"] ["yy", "yy", "cccc", "rrrrrr"]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 ["Hello", "is", "awesome"] ["is"]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 ["abcd", "jis", "efg", "hi", "jkworlldl", "kiwi", "mno"] ["hi", "abcd", "kiwi"]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 ["Hello", "p", "world", "Programming", "is", "awesome", "Python"] ["is", "Python"]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 ["aa", "aaa", "awesome", "ccccc", "ddd"] ["aa"]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 ["Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Hello", "is", "nklmno"] ["is", "is", "Python", "nklmno", "nklmno", "woorld"]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 ["abcd", "jjis", "efg", "hi", "jkworlldl", "jkl", "mno"] ["hi", "abcd", "jjis"]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 ["ddbananaefdd", "cbc", "aaa", "bc", "def", "klmno", "bc"] ["bc", "bc", "ddbananaefdd"]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 ["aa", "o", "grapebbbb", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 ["aa", "aa", "ddbananaefdd", "ddddd", "eeeeee", "aaa"] ["aa", "aa", "eeeeee", "ddbananaefdd"]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 ["ddbananaefdd", "cbc", "aaa", "bc", "klmno", "bc"] ["bc", "bc", "ddbananaefdd"]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 ["Hello", "is", "awesome", "is"] ["is", "is"]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 ["cccc", "ddd", "ee", "zzznklmnolz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cccc"] ["ee", "yy", "cccc", "cccc", "dddd", "rrrrrr"]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 ["Hello", "world", "Programming", "is", "klmno", "aaa", "Hello"] ["is"]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 ["a", "bc", "def", "worlld", "klmnccccco", "ghij", "klmno", "klmnccccco", "a"] ["bc", "ghij", "worlld", "klmnccccco", "klmnccccco"]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 ["aa", "o", "bbbb", "bb", "b", "b"] ["aa", "bb", "bbbb"]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 ["world", "is", "awesome", "Programmaaraaing", "Python"] ["is", "Python", "Programmaaraaing"]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 ["a", "bc", "def", "ghij", "klmnccccco", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "def"] ["bc", "qr", "ghij", "vwxy", "klmnccccco", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 ["aaaa", "bb", "ghij", "cPytthonc", "dddd", "ee", "ffffff", "ccc", "aaaa"] ["bb", "ee", "aaaa", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 ["aaaa", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 ["datdddd", "aaa", "aa", "", "bb"] ["", "aa", "bb"]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 ["Programmaaaaing", "aaa", "aa", "", "bb", "bb", ""] ["", "", "aa", "bb", "bb"]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 ["aa", "o", "bbbb", "Programmaaaaing", "bb", "b"] ["aa", "bb", "bbbb"]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 ["abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "Programmaaaaing", "jkl"] ["hi", "abcd"]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 ["bbc", "awesome", "yy", "ddef", "klmnccccco", "gcccchij", "klmno"] ["yy", "ddef", "gcccchij", "klmnccccco"]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 ["cccc", "dddgrape", "yy", "xxxxx", "rrrrrrr", "sssssss", "yy"] ["yy", "yy", "cccc", "dddgrape"]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 ["stu", "lemonn", "is", "awesome", "Programmaaaaing", "Python"] ["is", "Python", "lemonn"]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 ["apple", "banana", "cherry", "date", "grapre", "grape", "kiwi", "lemon", "grape"] ["date", "kiwi", "banana", "cherry", "grapre"]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cbccc"] ["ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "xxxxx", "rrrrrr", "cbccc", "xxxxx"] ["ee", "cccc", "zzzz", "rrrrrr", "rrraarrr"]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 ["a", "Python", "def", "ghij", "kiwi", "def"] ["ghij", "kiwi", "Python"]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 ["Hello", "pp", "world", "iss", "Programming", "is", "awesome", "Pybccthon"] ["is", "pp"]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 ["cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 ["aa", "bc", "klmnccccco", "sttu", "wobcrld"] ["aa", "bc", "sttu", "klmnccccco"]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 ["aa", "bbbb", "bb", "b", "hqri", "b"] ["aa", "bb", "bbbb", "hqri"]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 ["abcd", "jis", "efg", "hi", "jkworlldl", "mno"] ["hi", "abcd"]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 ["cccc", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"] ["ee", "yy", "cccc", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world"] ["is", "date", "Python"]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 ["Hello", "world", "Programmigrapeng", "is", "klmno", "aaa"] ["is", "Programmigrapeng"]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 ["cccc", "ddd", "ee", "zzzz", "yy", "zzzzz", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 ["abcd", "efg", "ddddat", "hi", "jkl", "mno"] ["hi", "abcd", "ddddat"]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 ["abcd", "efg", "mnprld", "hi", "jkl", "mno"] ["hi", "abcd", "mnprld"]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 ["aa", "bc", "ab", "sttu", "wobcrld"] ["aa", "ab", "bc", "sttu"]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 ["dbananaef", "a", "df", "Python", "ghij", "kiwi", "kiwi"] ["df", "ghij", "kiwi", "kiwi", "Python"]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 ["stu", "world", "Progra", "ee", "jjis", "awesome", "Programmaaaaing", "Python"] ["ee", "jjis", "Progra", "Python"]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 ["worghhjld", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "is"] ["is", "is", "Programmaaraaing"]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 ["a", "bc", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 ["world", "Programming", "is", "klmno", "yPython", "Programming"] ["is"]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 ["abcd", "efg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno"] ["abcd", "aklmncccccobcd"]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 ["aa", "efg", "a", "cccc", "bb", "b", "bbbb"] ["aa", "bb", "bbbb", "cccc"]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 ["cccc", "ee", "yy", "yaklmncccccobcdy", "xxxxx", "rrrrrr", "sssssss", "sssssss"] ["ee", "yy", "cccc", "rrrrrr", "yaklmncccccobcdy"]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 ["ddbananaefdd", "cbc", "rrrrrr", "aaa", "bc", "def", "klmno", "c"] ["bc", "rrrrrr", "ddbananaefdd"]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 ["lemon", "aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc", "aaaa"] ["ee", "aaaa", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 ["Hello", "world", "Programming", "is", "dddefef", "", "", "Python"] ["", "", "is", "Python"]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 ["oo", "aa", "apple", "klmnccccco", "o"] ["aa", "oo", "klmnccccco"]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 ["aaaa", "bbb", "aaaaa", "cc", "dddd", "ee", "ffffff", "ccc", "ccc", "ee", "ccc"] ["cc", "ee", "ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 ["a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "xvwxy"] ["bc", "qr", "ghij", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "rrrrrr", "cbccc", "xxxxx", "ee"] ["ee", "ee", "cccc", "zzzz", "rrrrrr", "rrraarrr"]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 ["Hello", "world", "Programming", "isgrape", "klmno", "Python", "world"] ["Python"]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxxx", "rrrrrr", "sssssss", "yy", "eee", "yy"] ["ee", "yy", "yy", "yy", "cccc", "zzzz", "rrrrrr", "xxxxxx"]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 ["Hello", "Programming", "zzznklmnolz", "", "kklmno", "aaa", "aaa"] ["", "kklmno"]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 ["aaa", "ab", "a", "bbb", "bb", "b", "aaa"] ["ab", "bb"]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 ["aaakolmddddno", "aa", "ikiwi", "bb", "b", "a", "ikiwi"] ["aa", "bb"]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 ["abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl"] ["hi", "abcd"]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 ["cccc", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr"] ["ee", "yy", "cccc", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 ["Hello", "world", "Programming", "is", "klmno", "b"] ["is"]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy", "p"] ["bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 ["abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"] ["hi", "abcd", "jkwrorlldl"]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 ["aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff"] ["ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 ["sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Python", "is"] ["is", "is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 ["cccc", "abc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 ["world", "klikiwimno", "Programming", "is", "klmno", "yPython", "Programming"] ["is", "klikiwimno"]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 ["a", "ghj", "bc", "def", "ghij", "klmno", "bc"] ["bc", "bc", "ghij"]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 ["ccccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "c", "xxxxx", "rrraarrr"] ["ee", "yy", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 ["aaa", "aa", "a", "worldbb", "b", "a"] ["aa"]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 ["i", "Hello", "is", "sawesome", "i"] ["is", "sawesome"]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 ["abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "mno"] ["abcd", "aklmncccccobcd"]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 ["hqri", "efg", "bbb", "jkl", "mno"] ["hqri"]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 ["dbananaef", "a", "df", "Python", "ghij", "kiwi"] ["df", "ghij", "kiwi", "Python"]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 ["Hello", "world", "is", "klmno", "Pythoonklmno", "cccc", "klmno"] ["is", "cccc", "Pythoonklmno"]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 ["aaaa", "bb", "ghij", "gghij", "dddd", "ee", "ffffff", "ccc"] ["bb", "ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 ["aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff", "dddd"] ["ee", "aaaa", "bbbb", "dddd", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 ["vwxy", "world", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "Pybccthon"] ["is", "cccc", "vwxy", "wdorld"]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 ["cccc", "ddd", "yy", "xxxxx", "rrrrrr", "ssssssss", "awesddefomessssssss", "yy"] ["yy", "yy", "cccc", "rrrrrr", "ssssssss"]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 ["abcd", "efg", "jkklmnokl", "ddddat", "hi", "jkl", "mno", "abcd"] ["hi", "abcd", "abcd", "ddddat"]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 ["Helcccco", "Programming", "is", "awesome", "awesome"] ["is", "Helcccco"]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 ["aa", "aaa", "bbbb", "ddd", "ddddd", "eeeeee"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 ["a", "b", "def", "ighij", "ghij"] ["ghij"]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 ["abcd", "efg", "ccc", "hi", "jkl", "mno", "mno"] ["hi", "abcd"]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 ["Helighijlo", "world", "Programming", "is", "awesome", "Python"] ["is", "Python", "Helighijlo"]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 ["klmnccccco", "o", "cwobcrld", "klmnccccco"] ["cwobcrld", "klmnccccco", "klmnccccco"]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 ["cherry", "Porogramming", "aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc", "yaklmncccccobcdy", "aaaaa"] ["ee", "aaaa", "dddd", "cherry", "ffffff", "Porogramming", "yaklmncccccobcdy"]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 ["aaaa", "bbb", "aaaaa", "ccc", "dddd", "cccc", "ffffff", "ccc"] ["aaaa", "cccc", "dddd", "ffffff"]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 ["cccc", "ee", "zzzz", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 ["aaa", "aa", "ikiwi", "", "b", "a"] ["", "aa"]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 ["world", "is", "", "ddddd", "Pytthon", "world", "ddddd"] ["", "is"]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 ["ccccc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr"] ["ee", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr"]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 ["apple", "sssssss", "bb", "banana", "cherry", "date", "grape", "lemonn", "banana", "lemonn"] ["bb", "date", "banana", "banana", "cherry", "lemonn", "lemonn"]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 ["rrrrrr", "bc", "def", "ghij", "klmno", "mklmno", "def"] ["bc", "ghij", "mklmno", "rrrrrr"]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 ["aaaa", "bbb", "aaaaa", "ccc", "aaaaba", "dddd", "bcc", "ffffff", "ccc", "ccc", "abc", "aaaaba"] ["aaaa", "dddd", "aaaaba", "aaaaba", "ffffff"]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 ["ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python", "apple"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 ["abcd", "oo", "efg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno", "aklmncccccobcd"] ["oo", "abcd", "aklmncccccobcd", "aklmncccccobcd"]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 ["grapebbbb", "klmnccccco", "o", "cwobcrld", "klmnccccco"] ["cwobcrld", "klmnccccco", "klmnccccco"]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 ["cccc", "abc", "ee", "ghj", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "jklxxxxx", "rrraarrr", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "jklxxxxx", "rrraarrr", "rrraarrr"]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 ["a", "bc", "def", "ssssssskslmno", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 ["Hello", "wolrld", "world", "Programming", "aaaa", "awesome", "Python"] ["aaaa", "Python", "wolrld"]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 ["awoorlda", "aaa", "aaaa", "awesome", "ccccc", "ddd"] ["aaaa", "awoorlda"]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 ["a", "bc", "def", "ghij", "klmno", "", "sssssssklmno", "p", "qr", "stu", "vwxy"] ["", "bc", "qr", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ["a", "aa", "def", "kiwi"] ["aa", "kiwi"]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 ["klmmno", "vwxy", "nklmno", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "klmno", "klmno"] ["is", "cccc", "vwxy", "klmmno", "nklmno", "wdorld"]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 ["datdddd", "aa", "", "bb"] ["", "aa", "bb"]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 ["abcd", "efg", "mnprld", "hi", "jkl", "aa", "mno"] ["aa", "hi", "abcd", "mnprld"]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 ["cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "ddddat", "rrrrrr"]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 ["oo", "aa", "apple", "a", "klmnccccco", "aaa", "o"] ["aa", "oo", "klmnccccco"]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 ["aaa", "aa", "a", "bb", "b", "aa"] ["aa", "aa", "bb"]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 ["Hello", "world", "Programming", "is", "klmno", "", "date", "Python", "Programming", "world", "Python", "klmno"] ["", "is", "date", "Python", "Python"]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 ["cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "cccc"] ["ee", "yy", "cccc", "cccc", "zzzz", "ddddat", "rrrrrr"]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 ["abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl", "jkl"] ["hi", "abcd"]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 ["a", "bc", "def", "ghij", "klmno", "cPytthonc", "p", "qr", "stu", "vwxy", "vwxy"] ["bc", "qr", "ghij", "vwxy", "vwxy"]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 ["world", "Programming", "is", "klmno", "yPython", "Programming", "is"] ["is", "is"]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 ["aaa", "aa", "a", "worldbb", "b", "a", "a"] ["aa"]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 ["a", "bc", "def", "aa", "ghij", "klmno", "klmno"] ["aa", "bc", "ghij"]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 ["a", "bc", "def", "worlld", "klmnccccco", "ddd", "ghij", "klmno", "world", "a"] ["bc", "ghij", "worlld", "klmnccccco"]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 ["a", "bc", "def", "ghgij", "Programing", "ghij", "klmno", "p", "qr", "stu", "vwxy"] ["bc", "qr", "ghij", "vwxy", "Programing"]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 ["aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "date"] ["bb", "ee", "aaaa", "date", "dddd", "ghij", "ffffff"]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 ["hqri", "effg", "efg", "jkl", "mno", "mno"] ["effg", "hqri"]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 ["cccc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "sProgrprldammingss", "zzzz"] ["ee", "yy", "cccc", "zzzz", "zzzz", "rrrrrr", "sProgrprldammingss"]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 ["a", "bcc", "def", "ghijHello", "bb", "pp", "vwxyy", "stu", "vwxy"] ["bb", "pp", "vwxy"]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 ["a", "bc", "def", "klmno", "cPytthonc", "p", "qr", "stu", "vwxy", "vwxy"] ["bc", "qr", "vwxy", "vwxy"]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 ["cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "cccc", "sssssss"] ["ee", "yy", "cccc", "cccc", "zzzz", "ddddat", "rrrrrr"]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 ["aa", "o", "grapebbbb", "bb", "b", "o"] ["aa", "bb"]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 ["world", "Programming", "is", "klmno", "abcd", "Programming", "is"] ["is", "is", "abcd"]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 ["world", "is", "", "ddddd", "Pytthon", "world"] ["", "is"]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 ["stu", "Hello", "world", "worghhjldawesome", "is", "awesome", "Programmaaaaing", "Python"] ["is", "Python", "worghhjldawesome"]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "yy", "eeeeee", "aaa"] ["aa", "yy", "bbbb", "eeeeee"]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 ["aaa", "aa", "ikiwi", "", "b", "a", "b"] ["", "aa"]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 ["cccc", "dddgrape", "yy", "xxxxx", "rrrrrrr", "sssssss", "lemonn", "yy"] ["yy", "yy", "cccc", "lemonn", "dddgrape"]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 ["ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python", "apple", "apple"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 ["a", "b", "bc", "def", "jjisklmno", "bbc", "aa", "klmno", "klmno"] ["aa", "bc"]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 ["aaa", "aa", "b", "a", "a"] ["aa"]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 ["Hello", "world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "world", "aaa", "world"] ["date", "ghhj", "Python"]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 ["aaaa", "bbb", "ghij", "ccc", "world", "ee", "ffffff", "ccc", "aaaa"] ["ee", "aaaa", "aaaa", "ghij", "ffffff"]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 ["aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc", "ccc", "ffffff"] ["ee", "aaaa", "dddd", "ghij", "ffffff", "ffffff"]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 ["world", "is", "awesome", "Python"] ["is", "Python"]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 ["Helcccco", "Programming", "is", "awesome", "awesome", "Programming"] ["is", "Helcccco"]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 ["aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc", "ee", "dddd"] ["bb", "ee", "ee", "aaaa", "dddd", "dddd", "ghij", "ffffff"]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 ["rrrrrr", "Programmaaaaing", "def", "ghij", "klmno", "zzzzz", "mklmno", "def"] ["ghij", "mklmno", "rrrrrr"]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 ["a", "def", "kiwi", "def"] ["kiwi"]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 ["oo", "aa", "a", "klmnccccco", "aaa", "avxya", "o"] ["aa", "oo", "klmnccccco"]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 ["worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing"] ["is", "Programmaaraaing", "Programmaaraaing"]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 ["world", "klikiwimno", "Programming", "is", "klmno", "yPythnon", "Programming"] ["is", "yPythnon", "klikiwimno"]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 ["aa", "aaa", "bbbb", "ccccc", "jiyys", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 ["world", "klikiwimno", "Programming", "is", "klmno", "yPythnon", "klmnoo", "Programming"] ["is", "klmnoo", "yPythnon", "klikiwimno"]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 ["aa", "aaa", "ccccc", "ddd", "date", "ddddd", "eeeeee", "aaa"] ["aa", "date", "eeeeee"]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 ["Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world", "is"] ["is", "is", "date", "Python"]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 ["world", "Programming", "is", "awesome", "Python"] ["is", "Python"]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 ["a", "bc", "def", "ghijHello", "klmno", "qr", "stu", "vwxy"] ["bc", "qr", "vwxy"]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 ["abcd", "oo", "efeg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno", "aklmncccccobcd"] ["oo", "abcd", "efeg", "aklmncccccobcd", "aklmncccccobcd"]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 ["qr", "zzzzz", "banana", "cherry", "date", "grape", "kiwi", "lemon", "banana"] ["qr", "date", "kiwi", "banana", "banana", "cherry"]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 ["Helcccco", "Programming", "is", "awesome", "awesome", "awesome"] ["is", "Helcccco"]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 ["aa", "aa", "ddbananaefdd", "ddddd", "eeeeee", "aaaa"] ["aa", "aa", "aaaa", "eeeeee", "ddbananaefdd"]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 ["Hello", "world", "Programming", "is", "", "world"] ["", "is"]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 ["cccc", "abc", "ee", "rrraarrr", "zzzz", "cbccc", "xxxxx", "ee", "ee"] ["ee", "ee", "ee", "cccc", "zzzz", "rrraarrr"]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 ["aaa", "aaaa", "awesome", "ccccc", "ddd", "aaa"] ["aaaa"]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 ["abcd", "jis", "efg", "jlldl", "jkl", "Programmaaaaing", "jkl"] ["abcd"]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 ["worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing", "awesome"] ["is", "Programmaaraaing", "Programmaaraaing"]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 ["klmno", "abcd", "efg", "aklmncccccobcd", "jkl", "mno", "abcd"] ["abcd", "abcd", "aklmncccccobcd"]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 ["a", "bc", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "xvwxy", "stu"] ["bc", "ghij", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 ["world", "yPgrapebbbbython", "Programming", "is", "yPython", "Programming", "is"] ["is", "is", "yPgrapebbbbython"]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 ["abcd", "ccccc", "Programing", "ccccc", "jkl", "mno"] ["abcd", "Programing"]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 ["ccccc", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr", "zzzz"] ["yy", "zzzz", "zzzz", "ddddat", "rrraarrr", "rrraarrr"]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 ["aaakolmddddnoa", "bcc", "def", "eee", "ghijHello", "bb", "pp", "qr", "stu", "debbcf", "vwxy"] ["bb", "pp", "qr", "vwxy", "debbcf", "aaakolmddddnoa"]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 ["hqri", "efg", "bbb", "mno"] ["hqri"]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 ["aaakolmddddno", "aa", "ikiwi", "effg", "bb", "b", "a", "ikiwi"] ["aa", "bb", "effg"]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 ["datdddd", "aaa", "aa", "dddgrape", "bb"] ["aa", "bb", "dddgrape"]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 ["datdddd", "aaaddd", "aaa", "aa", "", "bb", "bb"] ["", "aa", "bb", "bb", "aaaddd"]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 ["aa", "aaa", "bbbb", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 ["Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Helllo", "is", "nklmno"] ["is", "is", "Helllo", "Python", "nklmno", "nklmno", "woorld"]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 ["Hello", "world", "Programming", "ghhj", "klmno", "date", "PythworHeHellolloldn", "Programming", "world", "aaa", "world"] ["date", "ghhj", "PythworHeHellolloldn"]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 ["a", "aaa", "def", "kiwi"] ["kiwi"]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "datdddd", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 ["aaaa", "bbb", "ghij", "ccc", "ee", "ffffff", "ccc", "ccc", "ffffff"] ["ee", "aaaa", "ghij", "ffffff", "ffffff"]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 ["klmnoo", "cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"] ["yy", "yy", "cccc", "klmnoo", "rrrrrr"]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 ["a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "p"] ["bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 ["aaadddyPgrapebbbbython", "aaa", "aa", "", "bb", "bb"] ["", "aa", "bb", "bb", "aaadddyPgrapebbbbython"]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 ["stu", "Prograomming", "is", "awesome", "Prolemongrammaaaaing", "Python", "awesome"] ["is", "Python", "Prograomming", "Prolemongrammaaaaing"]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 ["a", "bc", "def", "ghij", "klmno", "klmno", "ghij"] ["bc", "ghij", "ghij"]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 ["lklmno", "a", "bc", "def", "ghij", "klmno", "klmno", "ghij"] ["bc", "ghij", "ghij", "lklmno"]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 ["Hello", "world", "Programming", "isProgra", "klmno", "sttu", "", "date", "Python", "Programming", "world", "Python", "klmno"] ["", "date", "sttu", "Python", "Python", "isProgra"]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 ["aa", "bbbb", "rrrrrrr", "b", "hqri", "b", "hqri"] ["aa", "bbbb", "hqri", "hqri"]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 ["a", "b", "bc", "def", "jjisklmno", "bbc", "aa", "klmno", "xxxxx"] ["aa", "bc"]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 ["a", "def", "klmklikiwimnonccccco", "klmno"] ["klmklikiwimnonccccco"]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 ["ccc", "ddd", "ee", "y", "worlld", "lemon", "rrrrrr", "sssssss", "rrrrrr"] ["ee", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 ["Hello", "world", "Programming", "is", "dddefef", "", "", "Python", "Hello"] ["", "", "is", "Python"]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 ["ccccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "c", "rrraarrr", "rrraarrr"] ["ee", "yy", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 ["a", "Python", "vvwxy", "def", "ikiwwi", "ghij", "kiwi"] ["ghij", "kiwi", "Python", "ikiwwi"]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 ["a", "bc", "def", "worlld", "klmnccccco", "ghij", "klmno", "kiwigcccchij", "a"] ["bc", "ghij", "worlld", "klmnccccco", "kiwigcccchij"]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 ["stu", "world", "Programming", "is", "awesome", "Programmaaaaing"] ["is"]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 ["aaaa", "bbb", "PythworHeHellolloldnbbb", "ghij", "ccc", "dddd", "ee", "ffffff"] ["ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 ["abcd", "hi", "jkkl", "aa", "mno"] ["aa", "hi", "abcd", "jkkl"]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 ["a", "bc", "avxya", "klmnccccco", "klmno"] ["bc", "klmnccccco"]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 ["stu", "lemonn", "is", "awesome", "Python", "Python"] ["is", "Python", "Python", "lemonn"]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 ["Helcccco", "Programming", "is", "awesome", "awesome", "iis", "Programming"] ["is", "Helcccco"]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 ["aaakolmddddno", "aa", "ikiwi", "bb", "b", "a", "bcc", "ikiwi", "bb"] ["aa", "bb", "bb"]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 ["apple", "banana", "lemmon", "cherry", "datdddd", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry", "cherry", "lemmon"]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 ["aa", "efg", "a", "cccc", "grape", "bb", "b", "bbbb"] ["aa", "bb", "bbbb", "cccc"]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 ["a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "stu"] ["bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 ["a", "bc", "def", "aa", "ghij", "klmno", "klmno", "klmno"] ["aa", "bc", "ghij"]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 ["hqri", "effg", "eefg", "jkl", "mno", "mno"] ["eefg", "effg", "hqri"]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 ["stu", "Prograomming", "is", "awesome", "Prolemongrammaaaaing", "Python", "jkwrorlldl", "awesome"] ["is", "Python", "jkwrorlldl", "Prograomming", "Prolemongrammaaaaing"]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 ["cccc", "abc", "ee", "ghj", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 ["Programmaaaaing", "aaa", "aa", "", "bb", "bb", "", "Programmaaaaing", "bb"] ["", "", "aa", "bb", "bb", "bb"]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 ["ddddd", "sttu", "apple", "is", "awesome", "Programmaaraaing", "Python"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 ["Heello", "Proxxxxxgramming", "Hello", "world", "Programming", "is", "klmno", "aaa", "Hello"] ["is", "Heello", "Proxxxxxgramming"]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 ["cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "sssssss"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 ["aaa", "c", "def", "aHelccccoaa", "klmnccccco", "klmno", "bc", "bc"] ["bc", "bc", "klmnccccco"]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 ["world", "is", "", "ddddd", "Pytthon", "world", "world"] ["", "is"]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 ["Hello", "world", "Programming", "is", "debbcf", "", "", "Python"] ["", "", "is", "Python", "debbcf"]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 ["def", "klmklikiwimnonccccco", "klmno"] ["klmklikiwimnonccccco"]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 ["ddddd", "sttu", "apple", "", "awesome", "Programmaaraaing", "Python", "apple"] ["", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 ["Hello", "HelyPgrapebbbbythonlo", "world", "Programming", "is", "", "Pytthon"] ["", "is"]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 ["apple", "banana", "lemmon", "cherry", "datefegdddd", "datdddd", "grape", "kiwi", "lemon", "cherry", "lemon", "datdddd"] ["kiwi", "banana", "cherry", "cherry", "lemmon"]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 ["bcc", "ddd", "sawesomeee", "zzzz", "yy", "yyy", "xxxxxx", "rrrrrr", "sssssss", "yy", "eee", "yy"] ["yy", "yy", "yy", "zzzz", "rrrrrr", "xxxxxx", "sawesomeee"]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 ["a", "bc", "def", "aa", "Helllo", "ghij", "klmno", "klmno", "klmno"] ["aa", "bc", "ghij", "Helllo"]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 ["a", "bc", "def", "ghij", "klmno", "ddd", "ghij"] ["bc", "ghij", "ghij"]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 ["def", "kiwi", "def"] ["kiwi"]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 ["aaaa", "bbb", "ghij", "ccc", "dddd", "ffffff", "ccc", "ccc", "ffffff"] ["aaaa", "dddd", "ghij", "ffffff", "ffffff"]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 ["Hello", "world", "Programming", "isgrape", "klmno", "Python", "world", "wxxxxxorld"] ["Python", "wxxxxxorld"]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 ["Helcccco", "aaa", "a", "bbb", "bb", "b", "bbb"] ["bb", "Helcccco"]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 ["cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "mnoddd", "sssssss"] ["ee", "yy", "cccc", "zzzz", "mnoddd", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 ["aaa", "ab", "a", "bbb", "bb", "worlld", "b"] ["ab", "bb", "worlld"]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 ["Hello", "world", "Programming", "isgrape", "Python", "world", "wxxxxxorld", "Programming"] ["Python", "wxxxxxorld"]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 ["Hello", "Progrprldamming", "is", "klmno", "Python", "cccc", "Prgogramming", "Programming"] ["is", "cccc", "Python", "Prgogramming"]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 ["abcd", "mworldno", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "mno"] ["abcd", "mworldno", "aklmncccccobcd"]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 ["sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Programmig", "Python"] ["is", "sttu", "Python", "Programmig", "Programmaaraaing"]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 ["Hello", "world", "Programming", "klmno", "date", "Programming", "world", "aaa", "world"] ["date"]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 ["aa", "a", "cccc", "bb", "ghi", "b", "bbbb"] ["aa", "bb", "bbbb", "cccc"]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 ["aa", "bc", "klmnccccco", "ghij", "klmno", "klmno"] ["aa", "bc", "ghij", "klmnccccco"]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 ["aaaa", "bb", "ghij", "cPytthonc", "Pytthon", "dddd", "ee", "ffffff", "ccc", "aaaaa"] ["bb", "ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 ["ddddd", "stsssssssklmnou", "apple", "awesme", "is", "awesomekiwi", "Programmaaraaib", "Python"] ["is", "Python", "awesme"]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 ["Hello", "world", "jkklmnoklProgramming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world", "is"] ["is", "is", "date", "Python", "jkklmnoklProgramming"]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 ["Programming", "awesome", "awesome", "Programming"] []
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "prldyy", "eeeeee", "aaa"] ["aa", "bbbb", "eeeeee", "prldyy"]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 ["aaaa", "bbb", "ghij", "ccc", "ee", "ccc", "ccc", "ffffff"] ["ee", "aaaa", "ghij", "ffffff"]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 ["abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "efgg", "jkl", "mno", "jkl"] ["hi", "abcd", "efgg", "jkwrorlldl"]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 ["aa", "aa", "ddddd", "eeeeee"] ["aa", "aa", "eeeeee"]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 ["bb", "bc", "def", "ghij", "klmno", "klmno", "ghij"] ["bb", "bc", "ghij", "ghij"]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 ["Hello", "world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "datelklmno", "world", "aaa", "world", "world"] ["date", "ghhj", "Python", "datelklmno"]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 ["Hello", "world", "Programming", "is", "rrraarrr", "date", "Programming", "Programming"] ["is", "date", "rrraarrr"]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu"] ["bc", "qr", "ghij"]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 ["ddbananaefdd", "cbc", "aaa", "bbc", "bc", "def", "kklmno", "ddbananaedd", "cherry", "bc"] ["bc", "bc", "cherry", "kklmno", "ddbananaefdd"]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 ["bc", "klmnccccco", "klmncccccco", "sttu", "wobcrld"] ["bc", "sttu", "klmnccccco"]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 ["aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "worlld"] ["ee", "aaaa", "dddd", "ghij", "ffffff", "worlld"]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 ["aaa", "aa", "", "b", "a"] ["", "aa"]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 ["cccc", "ddd", "ee", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr"] ["ee", "yy", "cccc", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 ["ddbananaefdd", "cbc", "aaa", "bc", "def", "klmno", "c", "klmno", "klmno"] ["bc", "ddbananaefdd"]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 ["a", "bc", "def", "ssssssskslmno", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy", "klmno"] ["bc", "qr", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 ["abcd", "jis", "efg", "hi", "jkworlldl", "kiwi"] ["hi", "abcd", "kiwi"]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 ["aaa", "aa", "grape", "bb", "bb"] ["aa", "bb", "bb"]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 ["aa", "o", "bbbb", "Praogrammaaaaing", "bb", "b", "bbbb"] ["aa", "bb", "bbbb", "bbbb", "Praogrammaaaaing"]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 ["efg", "a", "cccc", "grape", "bb", "b", "bbbb"] ["bb", "bbbb", "cccc"]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 ["aaa", "bbbb", "ccccc", "jiyys", "aaaa", "ddd", "dddddd", "eeeeee", "aaa"] ["aaaa", "bbbb", "dddddd", "eeeeee"]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 ["ddbananaefdd", "cbc", "ccbc", "rrrrrr", "aaa", "bc", "def", "klmno", "c"] ["bc", "ccbc", "rrrrrr", "ddbananaefdd"]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 ["aaa", "aa", "ikiwi", "rrraarrr", "", "b", "a", "b"] ["", "aa", "rrraarrr"]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 ["cccc", "ee", "yy", "xxxxx", "rrrrrr", "ssss", "sssssss"] ["ee", "yy", "cccc", "ssss", "rrrrrr"]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 ["Hello", "world", "Programming", "is", "", "world", "world"] ["", "is"]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 ["jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"] ["hi"]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 ["a", "b", "bc", "def", "jjisklmno", "bbc", "Programmigaa", "aa", "klmno", "xxxxx"] ["aa", "bc", "Programmigaa"]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 ["aa", "bc", "def", "klmnccccco", "klmno", "bc", "klmno"] ["aa", "bc", "bc", "klmnccccco"]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 ["a", "bc", "def", "ghijHello", "klmno", "p", "qr", "stu", "vwxy", "p"] ["bc", "qr", "vwxy"]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 ["awoorlda", "aa", "aaa", "aaaa", "awesome", "ccccc", "ddd", "ccccc"] ["aa", "aaaa", "awoorlda"]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 ["cccc", "ddd", "ee", "zzzz", "yy", "dddd", "awesddefome", "xxxxx", "rrrrrr", "sssssss", "cccc"] ["ee", "yy", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 ["hqri", "efg", "jkl", "mno"] ["hqri"]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 ["Helcccco", "Programming", "isikiwi", "awesome", "awesome", "Programming"] ["Helcccco"]
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 ["stu", "Hello", "world", "worghhjldawesome", "is", "awesome", "Programmaaaaing", "Python", "awesome"] ["is", "Python", "worghhjldawesome"]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 ["cccc", "ddd", "ee", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "mnoddd", "sssssss"] ["ee", "yy", "cccc", "mnoddd", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 ["Helcccco", "aaa", "a", "bbb", "bb", "b", "bikiwwibb", "bbb"] ["bb", "Helcccco"]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 ["cccc", "ddd", "ee", "xxxxx", "rrrrrr", "sssssss"] ["ee", "cccc", "rrrrrr"]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 ["worlda", "bc", "def", "klmno", "p", "qr", "stu", "vwxy", "vwxy"] ["bc", "qr", "vwxy", "vwxy", "worlda"]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 ["aaaa", "bbb", "aaaaa", "cc", "dddd", "ee", "fffffff", "ccc", "ccc", "ee", "ccc"] ["cc", "ee", "ee", "aaaa", "dddd"]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 ["abcd", "Programing", "jkl", "mno"] ["abcd", "Programing"]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 ["Heello", "Programming", "is", "awesome"] ["is", "Heello"]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 ["Hello", "ffffff", "world", "Progrefgamming", "isgrape", "klmno", "Python", "world"] ["Python", "ffffff", "Progrefgamming"]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 ["aaaa", "bbbb", "bbb", "ghij", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff"] ["ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 ["jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl", "jis"] ["hi"]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 ["stu", "lemonn", "is", "awesome", "Python", "Python", "lemonn"] ["is", "Python", "Python", "lemonn", "lemonn"]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 ["rrrrrr", "bc", "def", "ghij", "klmno", "mklmno", "mklmno"] ["bc", "ghij", "mklmno", "mklmno", "rrrrrr"]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 ["Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "is", "ikiwi"] ["is", "is", "Programmaaraaing"]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 ["abcd", "efg", "jkklmnokl", "ddddat", "hi", "jkl", "mno", "abcd", "jkl"] ["hi", "abcd", "abcd", "ddddat"]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 ["ccccc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr", "yy"] ["ee", "yy", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr"]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 ["a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qqr", "stu", "vwxyy", "bcc", "vwxy", "sssssssklmno"] ["bc", "ghij", "vwxy", "kolmddddno", "sssssssklmno", "sssssssklmno"]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 ["Programming", "is", "ikiwi", "Programmaaraainrg", "awesome", "Programmaaraaing", "is", "ikiwi"] ["is", "is", "Programmaaraaing"]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 ["cccc", "ddd", "ee", "worlld", "rrrrrrr", "rghirrrrr", "rrrrrr", "sssssss", "rrrrrr"] ["ee", "cccc", "rrrrrr", "rrrrrr", "worlld"]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 ["prldyyabcd", "jis", "mneeo", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"] ["hi", "prldyyabcd"]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 ["cabcd", "abcd", "hi", "jkkl", "aa", "mno"] ["aa", "hi", "abcd", "jkkl"]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 ["aaa", "aaaa", "awesome", "ccccc", "ddd", "aaa", "awesome"] ["aaaa"]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 ["aaaa", "bbb", "ccc", "dddd", "ddddd", "ee", "ffffff"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 ["cccc", "ddd", "sssssssssssskslmnoss", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "xxxxxx", "sssssss", "dddProgramming"] ["ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr", "xxxxxx", "dddProgramming", "sssssssssssskslmnoss"]
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 ["a", "bc", "def", "ghij", "klmno", "klmno", "klmno"] ["bc", "ghij"]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 ["a", "bc", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "xvwxy"] ["bc", "ghij", "kolmddddno", "sssssssklmno"]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 ["a", "Python", "vvwxy", "def", "kiwwi", "ghij", "kii"] ["ghij", "Python"]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 ["oo", "aa", "apple", "a", "klmnccccco", "aaa", "o", "oo"] ["aa", "oo", "oo", "klmnccccco"]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 ["Hello", "Porogramming", "is"] ["is", "Porogramming"]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 ["ddbananaefdd", "apple", "cbc", "aaa", "bbc", "bc", "def", "kklmno", "ddbananaedd", "bc"] ["bc", "bc", "kklmno", "ddbananaefdd"]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 ["klmjklxxxxxno", "a", "bc", "yy", "def", "ghij", "klmno", "klmno", "ghij", "def"] ["bc", "yy", "ghij", "ghij"]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 ["ccccc", "ee", "rrraardaterr", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "Pythoonklmno", "sssssss", "xxxxx", "rrraarrr"] ["ee", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr", "Pythoonklmno", "rrraardaterr"]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 ["aa", "aaa", "aweskolmddddnoome", "ccccc", "ddd", "ddddd"] ["aa"]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 ["aaa", "worHeHellollold", "aa", "bb", "bb"] ["aa", "bb", "bb"]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 ["", "bcc", "def", "ghij", "kolmddddno", "sssssssvvwxyhijklmno", "sssssssklmno", "p", "qqr", "stu", "vwxyy", "bcc", "vwxy", "sssssssklmno"] ["", "ghij", "vwxy", "kolmddddno", "sssssssklmno", "sssssssklmno", "sssssssvvwxyhijklmno"]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 ["aaakolmddddno", "aa", "ikiwi", "effg", "abcd", "bb", "bikiwwibb", "a", "ikiwi"] ["aa", "bb", "abcd", "effg"]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 ["cccc", "abc", "ee", "ghj", "zzzzz", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "ssssssss", "rrraarrr", "xxxxx"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr", "ssssssss"]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 ["sttu", "world", "Programming", "is", "ikiwi", "awesome", "ython", "stu", "Programmaaraaing", "Python", "ikiwi"] ["is", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 ["abcd", "jis", "efg", "jkworlldl", "efgg", "jkl", "jkl", "jkworlldl"] ["abcd", "efgg"]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 ["cccc", "abc", "ee", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"] ["ee", "yy", "cccc", "rrrrrr", "rrraarrr"]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 ["oo", "aa", "apple", "a", "klmncccco", "aaa", "o"] ["aa", "oo"]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 ["sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Programmig", "Pytkiihon"] ["is", "sttu", "Programmig", "Programmaaraaing"]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 ["efg", "hi", "jkworlldl", "mno", "jkl"] ["hi"]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 ["Hello", "world", "Programming", "hieeiis", "klmno", "Python", "cccc", "Programming"] ["cccc", "Python"]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 ["hhi", "abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl"] ["hi", "abcd"]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 ["aaaa", "bbbb", "bbb", "ghij", "dddd", "ddyaklmncccccobcdydd", "ee", "bbbbb", "ffffff"] ["ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 ["aaaa", "bb", "ghij", "cPytthonc", "Pytthon", "dddd", "ee", "ffffff", "ccc", "bbbb", "aaaaa"] ["bb", "ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff"]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 ["cccc", "ddd", "e", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx"] ["yy", "cccc", "zzzz", "ddddat", "rrrrrr"]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 ["world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "world", "aProgrammigrapengaa", "world"] ["date", "ghhj", "Python"]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 ["a", "bc", "def", "ghij", "klmno", "sssssssklmno", "p", "qr", "vwxy"] ["bc", "qr", "ghij", "vwxy", "sssssssklmno"]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 ["datdddd", "", "aa", "", "bb"] ["", "", "aa", "bb"]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 ["abcd", "efg", "mnprld", "hi", "jkl", "aa", "", "mno"] ["", "aa", "hi", "abcd", "mnprld"]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 ["a", "bc", "def", "klmnccccco", "ghij", "klmno", "klmnccccco"] ["bc", "ghij", "klmnccccco", "klmnccccco"]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 ["apple", "sssssss", "banana", "cherry", "date", "grape", "ssssssss", "lemonn", "banana", "lemonn"] ["date", "banana", "banana", "cherry", "lemonn", "lemonn", "ssssssss"]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 ["aa", "a", "cccc", "bb", "ghi", "b", "bbbbb"] ["aa", "bb", "cccc"]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 ["yy", "sttu", "is", "awesome", "Programmaaraaing", "Python", "world"] ["is", "yy", "sttu", "Python", "Programmaaraaing"]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 ["aaa", "aa", "a", "bb", "b", "a", "a", "bb", "a"] ["aa", "bb", "bb"]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 ["klmnoo", "cccc", "ddd", "yy", "xxxxx", "rrrrrr", "ssssssss", "yy"] ["yy", "yy", "cccc", "klmnoo", "rrrrrr", "ssssssss"]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 ["aaa", "aaaa", "awesome", "ccccc", "ddd", "wxxxxxorld", "aaa"] ["aaaa", "wxxxxxorld"]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 ["cccc", "ssss", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr", "xxxxx"] ["ee", "yy", "cccc", "ssss", "rrrrrr", "rrraarrr", "rrraarrr"]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 ["dbananaef", "a", "df", "zzznklmnolz", "ghij", "kiwi", "kiwi"] ["df", "ghij", "kiwi", "kiwi"]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy", "vwxy"] ["bc", "qr", "ghij", "vwxy", "vwxy"]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 ["rghirrrrr", "worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing"] ["is", "Programmaaraaing", "Programmaaraaing"]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 ["abcd", "hi", "jkl", "mno"] ["hi", "abcd"]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 ["Hello", "world", "Programming", "is", "", "Pytthon", "Pytthon"] ["", "is"]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 ["aa", "bc", "def", "klmnnccccco", "ghij", "klmno"] ["aa", "bc", "ghij"]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 ["a", "bcc", "def", "ghijHello", "bb", "pp", "vwxyy", "stu", "vwxy", "ghijHello"] ["bb", "pp", "vwxy"]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 ["aa", "o", "grapebbbb", "bb"] ["aa", "bb"]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 ["a", "bc", "def", "ghij", "klmno", "ddd", "ghij", "klmno"] ["bc", "ghij", "ghij"]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 ["abc", "mmno", "abklmklikiwimnoncccccoc", "def", "ghi", "hiee", "mno"] ["hiee", "mmno"]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 ["lemon", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc", "aaaa"] ["ee", "aaaa", "dddd", "ffffff"]
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 ["wodrld", "Hello", "world", "Programming", "is", "", "world"] ["", "is", "wodrld"]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 ["cccc", "ddd", "ee", "zzzz", "efg", "dddd", "xxxxx", "rrrrrr", "sssssss", "cbccc"] ["ee", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 ["ddbananaefdd", "rrrrrr", "aaa", "bc", "def", "klmno", "c"] ["bc", "rrrrrr", "ddbananaefdd"]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 ["aaa", "bbbb", "ccccc", "jiyys", "aaaa", "ddd", "dddddd", "eeeeee", "aaa", "ccccc"] ["aaaa", "bbbb", "dddddd", "eeeeee"]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 ["abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl", "hi"] ["hi", "hi", "abcd", "jkwrorlldl"]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 ["a", "edef", "ghijHello", "klmno", "p", "qr", "stu", "vvwxy"] ["qr", "edef"]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 ["aaa", "aa", "aklmncccccobcd", "b", "a"] ["aa", "aklmncccccobcd"]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 ["aaa", "aa", "aklmnccccProgrammaaraaibcd", "b", "aa"] ["aa", "aa", "aklmnccccProgrammaaraaibcd"]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 ["aaa", "worHeHellollold", "aa", "bb", "bbython", "bb", "aaa"] ["aa", "bb", "bb"]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 ["a", "bc", "def", "aaa", "ghij", "klmno", "klmno", "klmno"] ["bc", "ghij"]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 ["apple", "banana", "cherry", "datdddd", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry", "cherry"]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 ["efg", "a", "grape", "bbb", "b", "bbbb"] ["bbbb"]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 ["world", "Progra", "ee", "awesome", "Programmaaaaing", "Python"] ["ee", "Progra", "Python"]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 ["aaaa", "bb", "ghij", "cPytthonc", "dddd", "ee", "ffffff", "ccc", "aaa"] ["bb", "ee", "aaaa", "dddd", "ghij", "ffffff"]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 ["Helcccco", "Programming", "is", "awesome", "awesome", "iis", "Programming", "Helcccco"] ["is", "Helcccco", "Helcccco"]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 ["worlld", "is", "", "ddddd", "Pytthon", "world", "world"] ["", "is", "worlld"]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 ["aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccavxyaccobcdydd", "ee", "ffffff"] ["ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff"]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 ["sttu", "world", "Programming", "is", "ikiwi", "Programmaaraaing", "Python", "Programmaaraaing"] ["is", "sttu", "Python", "Programmaaraaing", "Programmaaraaing"]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 ["apple", "sssssss", "banana", "cherry", "date", "grape", "ssssssss", "lemonn", "ssprldsssss", "banana", "lemonn", "ssprldsssss"] ["date", "banana", "banana", "cherry", "lemonn", "lemonn", "ssssssss"]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 ["abc", "defg", "hij", "klmno"] ["defg"]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [] []
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 ["abcdefg"] []
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 ["abc"] []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 ["a"] []
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 ["aa"] ["aa"]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 ["abc", "def", "g", "hij"] []
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 ["a", "cc", "dddd", "b", "a", "cc"] ["cc", "cc", "dddd"]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 ["ab", "de", "a", "cc", "d", "b", "a", "cc", "aaa"] ["ab", "cc", "cc", "de"]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 ["1234", "9", "0", "12"] ["12", "1234"]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 ["ap", "banana", "date", "grape", "kiwi", "lemon"] ["ap", "date", "kiwi", "banana"]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 ["a", "ghij", "knlmno"] ["ghij", "knlmno"]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 ["abc", "mnno", "def", "ghi", "jkl", "mno"] ["mnno"]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 ["apple", "banana", "cherry", "grape", "kiwi", "lemon"] ["kiwi", "banana", "cherry"]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 ["adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon"] ["ap", "date", "kiwi", "adatep", "banana", "datedddd"]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 ["aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee"] ["aa", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 ["aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["bbbb", "eeee", "eeeeee"]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa"] ["aa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 ["cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 ["apple", "banana", "cheyrry", "grape", "kiwi", "lemon"] ["kiwi", "banana"]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 ["b", "aaa", "aa", "a", "bbb", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 ["apple", "cherry", "grape", "kiwi", "lemon"] ["kiwi", "cherry"]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 ["abc", "def", "ghi", "jkl", "mno", "ghi"] []
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 ["abc", "def", "isi", "jkl", "mno", "abc"] []
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 ["apple", "banana", "datedddd", "grape", "kiwi", "lemon"] ["kiwi", "banana", "datedddd"]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 ["bc", "def", "ghij", "klmno"] ["bc", "ghij"]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 ["isi", "a", "ghij", "knlmno", "jkl", "a"] ["ghij", "knlmno"]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 ["aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 ["aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 ["cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "rrrrrr"]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 ["Hello", "world", "is", "awesome", "Python"] ["is", "Python"]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 ["a", "bc", "kklmno", "def", "ghij", "klmno"] ["bc", "ghij", "kklmno"]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd"] ["aa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 ["world", "abc", "def", "ghi", "jkl", "gh", "mno"] ["gh"]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 ["aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 ["ghijj", "knlmno", "dateddddknlmno"] ["knlmno", "dateddddknlmno"]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 ["knlmno", "dateddddknlmno", "ghijj"] ["knlmno", "dateddddknlmno"]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 ["cccc", "xxxxx", "ddd", "ee", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 ["aaaa", "bbb", "ccc", "dddd", "ffffff"] ["aaaa", "dddd", "ffffff"]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 ["cherry", "apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry", "cherry"]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "qr"] ["bc", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 ["a", "ghij", "knlmno", "a"] ["ghij", "knlmno"]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 ["hghijj", "knlmno", "dateddddknlmno", "ghijj"] ["hghijj", "knlmno", "dateddddknlmno"]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"] ["ee", "yy", "yy", "cccc", "date", "zzzz", "rrrrrr"]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 ["abcd", "efg", "jkl"] ["abcd"]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 ["abc", "isi", "jkl", "mno", "jkl", "abc"] []
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 ["abcd", "efg", "jkl", "jkl", "abcd"] ["abcd", "abcd"]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 ["jklbc", "abcd", "efg", "jkl", "jkl", "abcd"] ["abcd", "abcd"]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 ["a", "kklmno", "def", "ghij", "klmno", "kklmno", "def"] ["ghij", "kklmno", "kklmno"]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 ["ccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "zzzz", "rrrrrr"]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 ["ee", "bbb", "ccc", "dddd", "ddd", "ee", "ffffff"] ["ee", "ee", "dddd", "ffffff"]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 ["bc", "def", "ghij", "klisimno"] ["bc", "ghij", "klisimno"]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 ["deef", "abc", "def", "isi", "jkl", "mno", "cccmno", "abc"] ["deef", "cccmno"]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 ["cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "ydef", "zzzz", "rrrrrr"]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 ["a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "kklmno"] ["ghij", "kklmno", "kklmno", "kklmno"]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr"] ["bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 ["ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"] ["ee", "yy", "zzzz", "rrrrrr"]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 ["a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr"] ["bc", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 ["world", "Programming", "i", "awesome", "Python"] ["Python"]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "yystu", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 ["apple", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"] ["date", "date", "kiwi", "banana", "cherry"]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 ["cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"] ["bb", "ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "ddd"] ["aa", "bbbb", "eeeeee"]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 ["mno", "apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry"]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 ["cccc", "zz", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "zzzz"] ["ee", "yy", "zz", "cccc", "zzzz", "zzzz", "rrrrrr"]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 ["aa", "bbbb", "eeee", "hghijj", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "eeeeee", "hghijj"]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yjklbcy", "rrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa", "aaa"] ["aa", "bbbb", "eeee"]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 ["apple", "dateddddknlmno", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"] ["date", "date", "kiwi", "banana", "cherry", "dateddddknlmno"]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 ["datedddd", "isi", "jkl", "mno", "jkl", "abc", "jkl"] ["datedddd"]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddddd", "aaaa", "aaa", "aaa"] ["aa", "aaaa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 ["aa", "bbbb", "eeee", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 ["aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "dateddddknlmno"] ["aa", "bbbb", "eeee", "eeeeee", "dateddddknlmno"]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 ["aa", "bbbb", "eeee", "ccccc", "ddd", "gh", "eeeeee", "aaa", "ccccc", "ccccc"] ["aa", "gh", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 ["eeddddee", "aaaaaa", "aaa", "bbbb", "ddd", "yjklbcy", "ddd", "aaa"] ["bbbb", "aaaaaa", "eeddddee"]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 ["cherry", "apple", "banana", "cheyrry", "grape", "kiwi", "yystu", "lemon", "cherry"] ["kiwi", "banana", "cherry", "cherry"]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 ["Hello", "world", "is", "awesome", "Python", "awesome"] ["is", "Python"]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 ["datedddd", "isi", "jkl", "mno", "jkl", "abc", "vwxy", "", "jkl"] ["", "vwxy", "datedddd"]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 ["apple", "cherry", "grape", "kiwi", "lemon", "lemon"] ["kiwi", "cherry"]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 ["abcd", "efyystug", "jkl", "jkl", "abcd"] ["abcd", "abcd", "efyystug"]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aa"] ["aa", "aa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 ["adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon", "banana"] ["ap", "date", "kiwi", "adatep", "banana", "banana", "datedddd"]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 ["abc", "def", "isi", "jkl", "mno", "abcc"] ["abcc"]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 ["cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "ssssssss", "yy"] ["ee", "yy", "cccc", "rrrrrr", "ssssssss"]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 ["def", "sssssss"] []
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 ["aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 ["aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "Python", "aaa"] ["aa", "bbbb", "eeee", "Python", "eeeeee"]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 ["eeddddee", "aa", "yystu", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "abcd", "aaa"] ["aa", "abcd", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 ["xvwxy", "aa", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr"] ["aa", "bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 ["aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def"] ["aa", "bc", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 ["a", "ghij", "datedddd", "a"] ["ghij", "datedddd"]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 ["apple", "dateddddknlmno", "banana", "cherry", "date", "grape", "kiwi", "loemon", "lemon", "date"] ["date", "date", "kiwi", "banana", "cherry", "loemon", "dateddddknlmno"]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 ["cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "eee", "ssssssss", "yy", "eee"] ["ee", "yy", "cccc", "rrrrrr", "ssssssss"]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 ["a", "ghij", "knlmno", "jkl", "a"] ["ghij", "knlmno"]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 ["abcd", "jkl", "jkl"] ["abcd"]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 ["apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry"]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd"] ["aa", "bbbb", "eeee"]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 ["eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeee"] ["bbbb", "eeee", "eeee", "eeddddee"]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd", "yy"] ["ee", "yy", "yy", "yy", "cccc", "date", "zzzz", "rrrrrr"]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb"] ["aa", "bbbb", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 ["aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"] ["aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 ["eeddddee", "aa", "zzz", "e", "aaa", "eeabccee", "bbbb", "ccccc", "ddd", "ddddd"] ["aa", "bbbb", "eeabccee", "eeddddee"]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 ["abc", "isi", "jkl", "mno", "jkl", "abc", "mno"] []
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 ["cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy"] ["bb", "ee", "yy", "zz", "cccc", "cheyrrya"]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 ["world", "is", "awesome", "Python", "awesome", "is"] ["is", "is", "Python"]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 ["datedddd", "isi", "jkl", "jkl", "abc", "jkl"] ["datedddd"]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 ["apple", "dateddddknlm", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"] ["date", "date", "kiwi", "banana", "cherry", "dateddddknlm"]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 ["ghijj", "knlmno", "b", "dateddddknlmno"] ["knlmno", "dateddddknlmno"]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 ["datedddd", "isi", "jkl", "jkl", "abc", "jkl", "isi"] ["datedddd"]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 ["cccc", "ddd", "rrrrr", "", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"] ["", "ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aa", "aaa"] ["aa", "aa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 ["aaa", "aa", "a", "bbb", "bb", "zzz"] ["aa", "bb"]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"] ["ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr"]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 ["adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon", "banan"] ["ap", "date", "kiwi", "adatep", "banana", "datedddd"]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 ["apple", "banana", "grape", "kiwi", "lemon"] ["kiwi", "banana"]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 ["aa", "aaa", "bbbbbbb", "eeee", "ccccc", "ddd", "jkl", "eeeeee", "aaa"] ["aa", "eeee", "eeeeee"]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 ["banana", "cherry", "date", "grape", "kiwi", "lemon", "date"] ["date", "date", "kiwi", "banana", "cherry"]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 ["a", "ghij", "a"] ["ghij"]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 ["bc", "def", "klmno"] ["bc"]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 ["apple", "banana", "date", "grape", "date", "lemon", "kiwi"] ["date", "date", "kiwi", "banana"]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 ["apple", "banana", "date", "grape", "date", "lemon"] ["date", "date", "banana"]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 ["aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"] ["bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 ["adatep", "ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap"] ["ap", "ap", "date", "adatep", "banana", "banacheyrryn"]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 ["aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def", "qr"] ["aa", "bc", "qr", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 ["a", "bc", "klemonklmno", "def", "ghij", "klmno"] ["bc", "ghij"]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 ["abcd", "efg", "hi", "jkl", "mno", "efg"] ["hi", "abcd"]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 ["aa", "aaa", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "eeee", "cccccc", "eeeeee"]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 ["aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa", "ccccc"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 ["b", "aaa", "aa", "a", "bbb", "bb", "b", "aaa"] ["aa", "bb"]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 ["datedddd", "isi", "jkl", "mno", "vwxy", "", "jkl", ""] ["", "", "vwxy", "datedddd"]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 ["apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry", "kiwi"] ["kiwi", "kiwi", "banana", "cherry"]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 ["xvwxy", "jklbPython", "efg", "jkl", "jkl", "abcd"] ["abcd", "jklbPython"]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 ["adatep", "ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap", "lemon"] ["ap", "ap", "date", "adatep", "banana", "banacheyrryn"]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 ["aa", "aaa", "bbbb", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "cccccc", "eeeeee"]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 ["world", "Programming", "awesome", "Python"] ["Python"]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 ["aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeccceeecceee", "aaa", "ccccc"] ["aa", "bbbb", "cccccc", "ccceeecc", "eeeccceeecceee"]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 ["eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bbbb"] ["aa", "bbbb", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 ["aa", "bbbb", "eeee", "", "cccccc", "ddddd", "eeeeee", "Python", "aaa"] ["", "aa", "bbbb", "eeee", "Python", "cccccc", "eeeeee"]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 ["banacheyrryqrna", "apple", "banana", "date", "grape", "edate", "lemon", "kiwi"] ["date", "kiwi", "banana"]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 ["abcd", "ghi", "efg", "hi", "jkl"] ["hi", "abcd"]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 ["abcd", "jkl", "jkl", "abcd"] ["abcd", "abcd"]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 ["apple", "banana", "date", "gre", "date", "lemon", "kiwi"] ["date", "date", "kiwi", "banana"]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 ["abc", "abccccccc", "def", "ghi", "jkl", "mno"] []
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 ["a", "knlmno"] ["knlmno"]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 ["aa", "aaa", "bbbbbbb", "eeee", "ccccc", "jkl", "eeeeee", "ajklbPython"] ["aa", "eeee", "eeeeee"]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 ["abc", "mnno", "def", "ghi", "monno", "jkl", "mno", "mnno"] ["mnno", "mnno"]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 ["knlmno", "dateddddknlmno", "ghijj", "ghijj"] ["knlmno", "dateddddknlmno"]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 ["cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "rrrrrr", "ssssss", "yy"] ["bb", "ee", "yy", "cccc", "zzzz", "rrrrrr", "ssssss"]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 ["b", "aaa", "aa", "a", "bbb", "bb", "mnnoaa", "b", "aaa"] ["aa", "bb", "mnnoaa"]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 ["aa", "aaa", "bbbb", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "ddd"] ["aa", "bbbb", "eeee", "cccccc", "eeeeee"]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 ["mno", "apple", "cheyrry", "grape", "lemon", "cherry", "cherry"] ["cherry", "cherry"]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 ["cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy", "ee"] ["bb", "ee", "ee", "yy", "zz", "cccc", "cheyrrya"]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 ["adatep", "ap", "banana", "date", "kiwi", "datedddd", "lemon", "banan"] ["ap", "date", "kiwi", "adatep", "banana", "datedddd"]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 ["ghij", "knlmnno", "knlmno"] ["ghij", "knlmno"]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 ["aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "def", "def"] ["aa", "bc", "qr", "ghij"]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 ["abc", "isi", "mno", "jkl", "gh", "abc", "abcc", "mno"] ["gh", "abcc"]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 ["aaa", "eeee", "ccccc", "ddd", "vwxy", "ddddd", "cccmno"] ["eeee", "vwxy", "cccmno"]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "aaa", "eeeeee", "bbbb"] ["aa", "bbbb", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 ["aa", "aaa", "bbmnnoaabb", "ddd", "ddddd", "eeeeee"] ["aa", "eeeeee", "bbmnnoaabb"]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 ["ahghijjbcd", "abcd", "efyystug", "jkl", "jkl", "abcd"] ["abcd", "abcd", "efyystug", "ahghijjbcd"]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 ["aa", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"] ["aa", "bbbb", "dddddd", "eeeeee"]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 ["cheyrrya", "jkl", "ghijj", "abcd"] ["abcd", "cheyrrya"]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 ["cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "ssssss", "yy"] ["bb", "ee", "yy", "cccc", "zzzz", "ssssss"]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 ["datedddd", "jkl", "mno", "vwxy", "", "jkl", ""] ["", "", "vwxy", "datedddd"]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 ["eeee", "abcd", "ghi", "ef", "hi", "jkl"] ["ef", "hi", "abcd", "eeee"]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 ["a", "zz", "a"] ["zz"]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 ["aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "ydef", "eeeeee"]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 ["cccc", "ddd", "ee", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"] ["ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss"]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 ["b", "isi", "jkl", "mno", "abcc"] ["abcc"]
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 ["aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "bbbb"] ["aa", "bbbb", "bbbb", "ydef", "eeeeee"]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 ["Hello", "world", "Programming", "klisimno", "awesome", "Python"] ["Python", "klisimno"]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 ["mno", "apple", "cheyrry", "grape", "lemon", "cherry"] ["cherry"]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 ["a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "qr"] ["qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 ["sssssssklmno", "cccc", "ddd", "ee", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"] ["ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss", "sssssssklmno"]
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 ["aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "cccccc", "aaa"] ["aa", "bbbb", "eeee", "cccccc", "eeeeee"]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 ["aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "def", "def"] ["aa", "bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 ["applae", "apple", "cheyrry", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "applae", "cherry"]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 ["b", "aa", "a", "bbb", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 ["apple", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date", "cherry"] ["date", "date", "kiwi", "banana", "cherry", "cherry"]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 ["aa", "aaa", "bbbb", "ccccc", "dd", "bbbb", "ddddd", "eeeeee", "bbbb", "bbbb", "eeeeee"] ["aa", "dd", "bbbb", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeee"]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 ["aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aa", "ccccc"] ["aa", "aa", "bbbb", "eeeeee"]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 ["eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bb", "aaa"] ["bb", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 ["aaaa", "ffbbbbffff", "bbb", "ccc", "dddd", "ffffff"] ["aaaa", "dddd", "ffffff", "ffbbbbffff"]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "ssssssss", "yjklbcy", "rrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr", "ssssssss"]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 ["a", "abc", "zz", "a"] ["zz"]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 ["eeddddee", "aaa", "bbbb", "eeee", "ccccc", "aaaa", "aaa", "aaa"] ["aaaa", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 ["abcd", "efg", "hi", "jkl", "efg"] ["hi", "abcd"]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 ["aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "bbbb", "ydef"] ["aa", "bbbb", "bbbb", "ydef", "ydef", "eeeeee"]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 ["aa", "aaa", "cheyrrya", "bbbb", "eeee", "cccccc", "dcherryd", "ddddd", "eeeeee", "aaa"] ["aa", "bbbb", "eeee", "cccccc", "eeeeee", "cheyrrya", "dcherryd"]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 ["a", "kklmno", "def", "ghij", "klmno", "kklmno", "kklmno"] ["ghij", "kklmno", "kklmno", "kklmno"]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 ["a", "klemonklmno", "def", "ghij", "klmno"] ["ghij"]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 ["cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "sssssss", "yy", "zzzz"] ["ee", "yy", "cccc", "ydef", "zzzz", "zzzz"]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 ["aa", "datedddd", "a"] ["aa", "datedddd"]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 ["datedddd", "jkl", "mno", "vwxy", "", "jkl", "", "datedddd"] ["", "", "vwxy", "datedddd", "datedddd"]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 ["a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "a"] ["ghij", "kklmno", "kklmno"]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 ["cccc", "xxxxx", "d", "ee", "zzzz", "b", "xxxxx", "rrrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "zzzz"]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 ["aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def", "ddddd", "qr"] ["aa", "bc", "qr", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 ["aa", "datedddd", "a", "a"] ["aa", "datedddd"]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa"] ["aa", "bbbb", "eeee"]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb", "eeeeee", "ddddd"] ["aa", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeee"]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 ["a", "bc", "def", "klmno", "klmno"] ["bc"]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 ["eeddddee", "zz", "aa", "aaa", "bbbb", "eeee", "yjklbcy", "ddd", "ddddd", "aa", "aaa"] ["aa", "aa", "zz", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 ["apple", "dateddddknlmno", "banaaaa", "cherry", "date", "grape", "kiwi", "loemon", "lemon", "lemon"] ["date", "kiwi", "cherry", "loemon", "dateddddknlmno"]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 ["ahghijjbcd", "jabcdkl", "abcd", "efyystug", "yystu", "jkl", "abcd"] ["abcd", "abcd", "efyystug", "ahghijjbcd"]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 ["a", "nknlmno", "knlmno"] ["knlmno"]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 ["ddd", "ee", "zzzz", "yy", "qr", "xxxxx", "rrrrrr", "sssssss", "ddd"] ["ee", "qr", "yy", "zzzz", "rrrrrr"]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 ["knlmno", "dateddddknlmno", "ghijj", "ghijj", "dateddddknlmno"] ["knlmno", "dateddddknlmno", "dateddddknlmno"]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 ["bbb", "ccc", "dddd", "ddd", "ee", "ffffff"] ["ee", "dddd", "ffffff"]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 ["cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "dddd", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 ["adatep", "ap", "banana", "date", "kiwi", "datedddd", "datdedddd", "lemon"] ["ap", "date", "kiwi", "adatep", "banana", "datedddd"]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 ["aa", "cheyrrya", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"] ["aa", "bbbb", "dddddd", "eeeeee", "cheyrrya"]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 ["abcd", "jkl"] ["abcd"]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 ["cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "dddd", "rrrrrr", "sssssss", "yy", "cccc", "cccc"] ["ee", "yy", "cccc", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 ["ee", "abc", "def", "ghi", "jkl", "dcherrydghi", "d", "mno", "ghi"] ["ee"]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 ["jkl", "ccc"] []
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 ["abc", "def", "ghi", "jkl", "d", "mno", "ghi"] []
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 ["aa", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeddddddee"] ["aa", "bbbb", "dddddd", "eeeeddddddee"]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 ["ee", "ab", "def", "ghi", "jkl", "dcherrydghi", "d", "mno", "ghi"] ["ab", "ee"]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 ["ddefgdd", "bbb", "ccc", "dddd", "dddd", "ddd", "ee", "ffffff"] ["ee", "dddd", "dddd", "ffffff"]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 ["cccc", "ddd", "zzzjabcdklz", "ee", "zzzz", "yy", "xxxxx", "cheyrry", "yystu", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 ["ghij", "knlmno", "a", "knlmno"] ["ghij", "knlmno", "knlmno"]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 ["datedddd", "isi", "jkl", "jkl", "abc", "jkl", "isi", "jkl"] ["datedddd"]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 ["b", "aa", "bbb", "bb", "b", "bb"] ["aa", "bb", "bb"]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 ["datedddd", "isi", "jkl", "abc", "jkl", "ac", "isi", "jkl"] ["ac", "datedddd"]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 ["ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap", "lemon"] ["ap", "ap", "date", "banana", "banacheyrryn"]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 ["aa", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeccceeecceee", "aaa", "ccccc", "cccccc"] ["aa", "cccccc", "cccccc", "ccceeecc", "eeeccceeecceee"]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 ["ee", "bbb", "ccc", "dddddd", "ddd", "ee", "ffffff", "bbb"] ["ee", "ee", "dddddd", "ffffff"]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 ["ahghijjbcd", "jabcdkl", "abcd", "efyystug", "yystu", "jkl", "abcd", "abcd"] ["abcd", "abcd", "abcd", "efyystug", "ahghijjbcd"]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 ["a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "v", "qr", "vwxy"] ["qr", "qr", "ghij", "vwxy", "vwxy"]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "bffffff", "stu", "vwxy", "qr"] ["bc", "qr", "qr", "ghij", "vwxy"]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 ["abc", "abccccccc", "awesome", "ghi", "jkl", "mno", "jkl"] []
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 ["knlmno", "dateddddknlmno", "ghijj", "ee"] ["ee", "knlmno", "dateddddknlmno"]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 ["abcd", "efg", "jkl", "mno"] ["abcd"]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 ["a", "bc", "klemonklmno", "def", "aa", "ghij", "klmno"] ["aa", "bc", "ghij"]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 ["aa", "aaaa", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "aaaa", "eeee", "cccccc", "eeeeee"]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 ["aaa", "bbbb", "eeee", "ccccc", "ddd", "eeeeee", "aaa", "ccccc", "ccccc"] ["bbbb", "eeee", "eeeeee"]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 ["bbb", "ccc", "dddd", "ddd", "ee", "ffffff", "ee"] ["ee", "ee", "dddd", "ffffff"]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 ["apple", "banana", "datedddd", "grape", "kiwi", "lemon", "apple"] ["kiwi", "banana", "datedddd"]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 ["klisimno", "rrrrrr", "kklmno", "def", "klmno"] ["kklmno", "rrrrrr", "klisimno"]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 ["bb", "bbbb", "eeee", "ddd", "ddddd", "eeeeee", "aaa", "ddd", "eeee"] ["bb", "bbbb", "eeee", "eeee", "eeeeee"]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 ["apple", "banana", "cherry", "rgrape", "kiwi"] ["kiwi", "banana", "cherry", "rgrape"]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 ["cccc", "ddd", "ee", "e", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"] ["ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss"]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 ["aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "dateddddknlmno"] ["aa", "bbbb", "eeee", "eeeeee", "dateddddknlmno"]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr", "vwxy"] ["bc", "qr", "ghij", "vwxy", "vwxy"]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 ["aaa", "rrrrrr", "bbbb", "dateddddrrrr", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"] ["bbbb", "rrrr", "eeeeee", "rrrrrr", "dateddddrrrr"]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 ["aaa", "aa", "a", "bbb", "bb", "zzz", "bbb"] ["aa", "bb"]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 ["ap", "banana", "date", "grape", "kiwi", "lemon", "lemon"] ["ap", "date", "kiwi", "banana"]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "cccc"] ["ee", "yy", "yy", "cccc", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 ["v", "aa", "a", "bbb", "bb", "zzz"] ["aa", "bb"]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 ["eeddddee", "aaaaaa", "eeddddeapplaee", "aaa", "bbbb", "ddd", "yjklbcy", "ddd", "aaa"] ["bbbb", "aaaaaa", "eeddddee", "eeddddeapplaee"]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 ["v", "aa", "a", "aadcherrydghi", "bffffff", "bb", "zzz"] ["aa", "bb"]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 ["bc", "def", "klmno", "klmno"] ["bc"]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 ["abcd", "ghi", "efg", "hi", "jkl", "jkl", "ghi"] ["hi", "abcd"]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 ["jkl", "c"] []
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 ["abcd", "efgdef", "jkrgrapel"] ["abcd", "efgdef"]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 ["dateddddnlmno", "ghijj", "knlmno", "dateddddknlmno"] ["knlmno", "dateddddknlmno"]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 ["ghij", "knlmnno", "knlmno", "ghij", "knlmnno"] ["ghij", "ghij", "knlmno"]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 ["b", "", "aaa", "aa", "a", "bbb", "bb", "b"] ["", "aa", "bb"]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 ["aaa", "rrrrrr", "bbbb", "cdateddddcccc", "ddd", "ddddd", "eeeeee", "rrrr", "bffffff", "ddd"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 ["knlmno", "dateddddknlmno", "ghijj", "knlmno"] ["knlmno", "knlmno", "dateddddknlmno"]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 ["Hello", "ieeeccceeecceees", "world", "is", "awesome", "PythoPn", "awesome"] ["is", "ieeeccceeecceees"]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa", "aa"] ["aa", "aa", "bbbb", "eeee"]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 ["acccccc", "a", "knlmno"] ["knlmno"]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 ["ccc", "ddd", "ee", "zzzz", "jabcdkl", "xxxxx", "rrrrrr", "sssssss"] ["ee", "zzzz", "rrrrrr"]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 ["eeee", "ghi", "ef", "hi", "jkl"] ["ef", "hi", "eeee"]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 ["aa", "a", "", "bc", "def", "ghij", "klmno", "qr", "stu", "def", "def"] ["", "aa", "bc", "qr", "ghij"]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 ["a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "kklmno", "def"] ["ghij", "kklmno", "kklmno", "kklmno"]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 ["aa", "bbbb", "eeee", "ccccc", "ddd", "applaegh", "eeeeee", "aaa", "ccccc", "ccccc"] ["aa", "bbbb", "eeee", "eeeeee", "applaegh"]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 ["abccccccc", "def", "ghi", "mno"] []
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 ["abccccccc", "ghi", "mno"] []
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 ["ahghijjbcd", "jabcdkl", "abcd", "efyystug", "rgrape", "yystu", "jkl"] ["abcd", "rgrape", "efyystug", "ahghijjbcd"]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 ["a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr", "vwxy", "p", "vwxy"] ["qr", "ghij", "vwxy", "vwxy", "vwxy"]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 ["a", "def", "ghij"] ["ghij"]
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 ["rrrrrr", "bbbb", "dateddddrrrr", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"] ["bbbb", "rrrr", "eeeeee", "rrrrrr", "dateddddrrrr"]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 ["aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "a"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 ["cccc", "ddd", "rrrrr", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"] ["yy", "yy", "cccc", "date", "zzzz", "rrrrrr"]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 ["eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bb", "cccaaa", "aaaa"] ["bb", "aaaa", "bbbb", "eeee", "cccaaa", "eeddddee"]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 ["aa", "aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "aaa"] ["aa", "bbbb", "eeee"]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 ["aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "PythoPn"] ["aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 ["aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "bbb", "aaa"] ["bbbb", "eeee", "eeeeee"]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 ["ee", "abc", "def", "ghi", "jkl", "ghgi", "dcherrydghi", "d", "mno", "ghi"] ["ee", "ghgi"]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 ["abc", "def", "ddef", "ghi", "jkl", "mno", "ghi"] ["ddef"]
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 ["world", "abc", "ghi", "hi", "gh", "mno"] ["gh", "hi"]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 ["aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "aaa"] ["bbbb", "eeee"]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 ["world", "Programming", "ab", "i", "awesome", "Python"] ["ab", "Python"]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 ["apple", "banana", "datedddd", "grapeawesome", "kiwi", "lemon"] ["kiwi", "banana", "datedddd", "grapeawesome"]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 ["aa", "bbb", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"] ["aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 ["cccc", "ddd", "abcd", "rrrrr", "", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"] ["", "ee", "yy", "abcd", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb", "bbbb"] ["aa", "bbbb", "bbbb", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 ["a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "aa", "rqr"] ["aa", "bc", "qr", "ghij", "vwxy"]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 ["ahghijjbcd", "jabcdkl", "abcd", "rgrape", "yystu", "bffffff", "jkl"] ["abcd", "rgrape", "ahghijjbcd"]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "crrrrrrcc", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 ["eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "abccccccc", "bb", "aaa"] ["bb", "bbbb", "eeee", "eeddddee"]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 ["klemonklmno", "aa", "aaa", "bbbbbbb", "e", "ccccc", "jkl", "eeeeee", "ajklbPython"] ["aa", "eeeeee"]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 ["aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "dateddddknlmno", "eeeeee"] ["aa", "bbbb", "eeee", "eeeeee", "eeeeee", "dateddddknlmno"]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 ["aa", "aaa", "dcherrydghi", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"] ["aa", "bbbb", "dddddd", "eeeeee"]
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 ["cherry", "apple", "banana", "kiiwi", "cheyrry", "grape", "kiwi", "yystu", "lemon", "cherry"] ["kiwi", "banana", "cherry", "cherry"]
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 ["aa", "a", "", "bc", "def", "ghij", "gjhij", "klmno", "qr", "def", "def"] ["", "aa", "bc", "qr", "ghij"]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 ["ccc", "ddd", "ee", "zzzz", "ddebananf", "yy", "xxxxx", "rrrrrr", "sssssss", "ddd"] ["ee", "yy", "zzzz", "rrrrrr"]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 ["aa", "aaaa", "eeeapplaee", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "aaaa", "eeee", "cccccc", "eeeeee", "eeeapplaee"]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 ["aaa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "aaa", "eeeeee", "bbbb"] ["bbbb", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 ["abcd", "ghi", "efg", "hi", "jkl", "jkl", "ghi", "ghi"] ["hi", "abcd"]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 ["world", "is", "awesome", "Python", "zzz", "is", "world"] ["is", "is", "Python"]
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 ["deefyystugf", "abc", "def", "ghi", "jkl", "mno"] []
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 ["aa", "aaa", "bbbb", "eeee", "ccccc", "ddddd", "eeee"] ["aa", "bbbb", "eeee", "eeee"]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 ["aaa", "rrrrrr", "bbbb", "ccccc", "ghijj", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 ["cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "sssssss", "yy", "zzzz", "ydef"] ["ee", "yy", "cccc", "ydef", "ydef", "zzzz", "zzzz"]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 ["bc", "def", "klisimno"] ["bc", "klisimno"]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 ["world", "Proggreramming", "Programming", "i", "awesome", "Python"] ["Python", "Proggreramming"]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 ["vwxy", "isi", "abbc", "jkl", "mno", "jkl", "abc", "jkl"] ["abbc", "vwxy"]
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 ["aa", "aef", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "abffffffa", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 ["cccc", "jklbc", "ddd", "rrssssssrrr", "", "ee", "zzzz", "rrrrrr", "sssssss", "yy"] ["", "ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 ["bbbb", "apple", "banana", "rgrape", "kiwi"] ["bbbb", "kiwi", "banana", "rgrape"]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 ["aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa", "r", "ddd"] ["bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 ["abc", "sssssssklmno", "deHello", "ghi", "jkl", "mno", "ghi"] ["sssssssklmno"]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 ["b", "isi", "jkl", "mno", "abcc", "b"] ["abcc"]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "sssssss", "yy"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 ["mno", "apple", "banana", "bannana", "cheyrry", "datdedddd", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry"]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 ["aaa", "bbbb", "deHelloe", "ccccc", "ddd", "ddddd", "eeeeee", "bbb", "aaa", "eeeeee"] ["bbbb", "eeeeee", "eeeeee", "deHelloe"]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 ["jkl", "ghijj", "abcd"] ["abcd"]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 ["cccc", "ddd", "ee", "bb", "cheryrr", "dcherryd", "xxxxx", "sssssss", "yy", "ee"] ["bb", "ee", "ee", "yy", "cccc", "dcherryd"]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 ["ghi", "cheyrrya", "jjkl", "ghijj", "abcd", "abcd"] ["abcd", "abcd", "jjkl", "cheyrrya"]
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "sssssyystu", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"] ["ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr", "sssssyystu"]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 ["deef", "abc", "jkklmnol", "def", "isi", "jkl", "mno", "ap", "cccmno", "abc"] ["ap", "deef", "cccmno", "jkklmnol"]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 ["cccc", "xxxxx", "ddd", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 ["a", "ghij"] ["ghij"]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 ["apple", "banana", "dateghidddd", "grape", "kiwi", "dd", "lemon"] ["dd", "kiwi", "banana"]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 ["datedddd", "isi", "jkl", "abc", "jkl", "ac", "isi"] ["ac", "datedddd"]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 ["a", "bc", "kklmno", "defssssss", "ghij", "klmno"] ["bc", "ghij", "kklmno"]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 ["aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa", "aaa"] ["bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 ["ghij", "acccccc", "a"] ["ghij"]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 ["aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "eeeeee", "sssssss", "rrrr", "aaa", "ccccc"] ["bbbb", "rrrr", "eeeeee", "rrrrrr"]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 ["abccccccc", "ghi"] []
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 ["world", "is", "awesome", "Python", "zzz", "is"] ["is", "is", "Python"]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 ["aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "dcherryd"] ["bbbb", "eeee", "dcherryd"]
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 ["bbb", "ccc", "dddd", "ddd", "qr", "ee", "ffffff"] ["ee", "qr", "dddd", "ffffff"]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "sssssyystu", "rddddrrrrr", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd", "ddd"] ["ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr", "rddddrrrrr", "sssssyystu"]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 ["aa", "aaa", "cheyrrya", "bbbb", "eeee", "cccccc", "dcherryd", "ddddd", "eeeeee", "aaa", "cheyrrya"] ["aa", "bbbb", "eeee", "cccccc", "eeeeee", "cheyrrya", "cheyrrya", "dcherryd"]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 ["datedddd", "jkl", "mno", "vwxy", "", "jkl", "dateadddd", ""] ["", "", "vwxy", "datedddd"]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 ["a", "nknlmno"] []
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 ["ahghijjbcd", "abcd", "absssssyystucd", "efyystug", "abcd"] ["abcd", "abcd", "efyystug", "ahghijjbcd", "absssssyystucd"]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 ["mno", "apple", "banana", "cheyrry", "ggrape", "grape", "kiwi", "lemon", "cherry"] ["kiwi", "banana", "cherry", "ggrape"]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 ["Hello", "ieeeccceeecceees", "Programming", "is", "awesome", "Python"] ["is", "Python", "ieeeccceeecceees"]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 ["aaa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "aaa", "eeeeee", "bbbb"] ["bbbb", "bbbb", "bbbb", "eeeeee"]
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 ["bbbb", "apple", "banana", "eeee", "rgrape", "kiwi"] ["bbbb", "eeee", "kiwi", "banana", "rgrape"]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 ["aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "eeeeee", "sssssss", "aaa", "ccccc"] ["bbbb", "eeeeee", "rrrrrr"]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 ["ghij", "knlmno", "a", "klmno", "knlmno"] ["ghij", "knlmno", "knlmno"]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 ["bbap", "apple", "banana", "eeee", "rgrape", "kiwi"] ["bbap", "eeee", "kiwi", "banana", "rgrape"]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 ["aa", "aaa", "ccyystu", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["aa", "bbbb", "eeee", "eeeeee"]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 ["abcd", "efg", "jkl", "jkl", "abcd", "efg"] ["abcd", "abcd"]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 ["aa", "ydef", "ccccc", "ddd", "eeeeee", "eeeee", "aaa", "bbbb"] ["aa", "bbbb", "ydef", "eeeeee"]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 ["b", "aa", "a", "bb", "b"] ["aa", "bb"]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 ["cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xabcdxxxx", "rrrrrr", "sssssss", "yjklbcy", "rrrrr", "rrrrr"] ["ee", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 ["rrrrr", "cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy", "ee", "cheryrr"] ["bb", "ee", "ee", "yy", "zz", "cccc", "cheyrrya"]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 ["cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "sssssss"] ["ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 ["zz", "aa", "aaa", "bbbbbbb", "e", "ccccc", "jkl", "eeeeee"] ["aa", "zz", "eeeeee"]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 ["b", "isi", "jkl", "abcc", "b"] ["abcc"]
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 ["klisimno", "rrrrrr", "kklmno", "def", "klmno", "kklmno"] ["kklmno", "kklmno", "rrrrrr", "klisimno"]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 ["aa", "aaa", "bbbb", "cccccc", "bffffff", "ccccc", "ddd", "ddddd"] ["aa", "bbbb", "cccccc"]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 ["aa", "aaai", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aa", "ccccc", "ddddd"] ["aa", "aa", "aaai", "bbbb", "eeeeee"]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 ["aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeghijee", "eeeeee", "bbbb"] ["aa", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeghijee"]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 ["apple", "banana", "deefdate", "grape", "kiwi", "lemon"] ["kiwi", "banana", "deefdate"]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 ["jjkl", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"] ["bbbb", "eeee", "jjkl", "eeeeee"]
  putStrLn "ok 985 HEP_OK_TOKEN"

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
  putStrLn "OK"
