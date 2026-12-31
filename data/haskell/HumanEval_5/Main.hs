module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> [Int] -> IO ()
check c numbers delimiter expected = do
  let result = intersperse numbers delimiter
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] (7) []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [5, 6, 3, 2] (8) [5, 8, 6, 8, 3, 8, 2]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [2, 2, 2] (2) [2, 2, 2, 2, 2]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 2, 3] (0) [1, 0, 2, 0, 3]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [2, 4, 6, 8] (1) [2, 1, 4, 1, 6, 1, 8]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [9, 9, 9, 9, 9, 9] (7) [9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [10] (5) [10]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [5, 7] (2) [5, 2, 7]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [1, 3, 5, 7] (4) [1, 4, 3, 4, 5, 4, 7]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [2, 3] (1) [2, 1, 3]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [5, 10, 15] (0) [5, 0, 10, 0, 15]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [0, 0, 0] (7) [0, 7, 0, 7, 0]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 9, 5, 6] (3) [1, 3, 9, 3, 5, 3, 6]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [2, 3] (0) [2, 0, 3]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [0, 0, 0] (8) [0, 8, 0, 8, 0]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 2, 3, 2] (0) [1, 0, 2, 0, 3, 0, 2]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [7] (2) [7]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [3] (1) [3]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [5, 7] (3) [5, 3, 7]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [5, 7] (5) [5, 5, 7]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [] (2) []
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [9, 9, 9, 9, 9, 9, 9] (7) [9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [5, 7] (15) [5, 15, 7]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [3] (0) [3]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 9, 5, 6, 5] (3) [1, 3, 9, 3, 5, 3, 6, 3, 5]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [2, 2] (1) [2, 1, 2]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [0, 0, 0, (-1)] (7) [0, 7, 0, 7, 0, 7, (-1)]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [7, 9] (15) [7, 15, 9]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [2, 3, 2, (-46)] (0) [2, 0, 3, 0, 2, 0, (-46)]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [] (1) []
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [3] (7) [3]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1, 1, 1, 1, 1, 1] (0) [1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [(-2), 5, 10, (-5), 2] ((-8)) [(-2), (-8), 5, (-8), 10, (-8), (-5), (-8), 2]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [3, 6, 2, 5, 1, 9] (0) [3, 0, 6, 0, 2, 0, 5, 0, 1, 0, 9]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [7, 3, 6, 8, 4, 2, 1] ((-1)) [7, (-1), 3, (-1), 6, (-1), 8, (-1), 4, (-1), 2, (-1), 1]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [4, 1, 2, 3] (4) [4, 4, 1, 4, 2, 4, 3]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [1, 2, 3, 4] (4) [1, 4, 2, 4, 3, 4, 4]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [4] (4) [4]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [(-1), (-2), (-3)] ((-4)) [(-1), (-4), (-2), (-4), (-3)]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 2, 3, 4] (10000) [1, 10000, 2, 10000, 3, 10000, 4]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [] (8) []
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [3, 4] (10000) [3, 10000, 4]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [3, 4] ((-8)) [3, (-8), 4]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [3, 6, 2, 5, 1, 9] (1) [3, 1, 6, 1, 2, 1, 5, 1, 1, 1, 9]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [(-2), 5, 10, (-5), 2] ((-7)) [(-2), (-7), 5, (-7), 10, (-7), (-5), (-7), 2]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [3, 6, 2, 3, 5, 1] ((-1)) [3, (-1), 6, (-1), 2, (-1), 3, (-1), 5, (-1), 1]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [1, 1, 1, 1, 1, 1] ((-5)) [1, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 1]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [4] ((-5)) [4]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 3, 4] (10000) [1, 10000, 3, 10000, 4]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [2, 3, 4] (10000) [2, 10000, 3, 10000, 4]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [(-2), 3, 4] ((-8)) [(-2), (-8), 3, (-8), 4]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [(-2), 5, 10, (-5), 2, 5] (5) [(-2), 5, 5, 5, 10, 5, (-5), 5, 2, 5, 5]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [4, 4] ((-5)) [4, (-5), 4]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 3, 4, 1] (6) [1, 6, 3, 6, 4, 6, 1]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 2, 3, 4] (6) [1, 6, 2, 6, 3, 6, 4]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [3, 6, 5, 1, 9] (0) [3, 0, 6, 0, 5, 0, 1, 0, 9]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [(-2), 2, 5, 10, (-5), 2] ((-7)) [(-2), (-7), 2, (-7), 5, (-7), 10, (-7), (-5), (-7), 2]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [7, 1, 1, 1, 1, 1, 1] ((-5)) [7, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 1]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [3, 7, 5, 1, 9] (9) [3, 9, 7, 9, 5, 9, 1, 9, 9]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [1, 2, 3, 4] (9) [1, 9, 2, 9, 3, 9, 4]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [3, 2, 4] ((-8)) [3, (-8), 2, (-8), 4]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [2, 3, 4] (5) [2, 5, 3, 5, 4]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [7, 1, 1, 1, 1, 1] ((-5)) [7, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 1]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [3, 7, 5, 6, 1, 9] (9) [3, 9, 7, 9, 5, 9, 6, 9, 1, 9, 9]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [2, 3, 4] (10001) [2, 10001, 3, 10001, 4]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [(-2), 2, 4, 4] ((-8)) [(-2), (-8), 2, (-8), 4, (-8), 4]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [4, 4] ((-4)) [4, (-4), 4]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [7, 1, 1, 1, 1, 1, 1] ((-3)) [7, (-3), 1, (-3), 1, (-3), 1, (-3), 1, (-3), 1, (-3), 1]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [3, 3, 4] (5) [3, 5, 3, 5, 4]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [3, 7, 2, 1, 9] (1) [3, 1, 7, 1, 2, 1, 1, 1, 9]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [6, 3, 7, 5, 1, 9, 3] (7) [6, 7, 3, 7, 7, 7, 5, 7, 1, 7, 9, 7, 3]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 2, 3, 4] (9999) [1, 9999, 2, 9999, 3, 9999, 4]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [3, 7, 5, 7, 9] (9) [3, 9, 7, 9, 5, 9, 7, 9, 9]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [6, 3, 7, 7, 1, 9, 3] (7) [6, 7, 3, 7, 7, 7, 7, 7, 1, 7, 9, 7, 3]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [] ((-5)) []
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 1, 1, 1, 1, 1, 1] (10000) [1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [3, (-4), 6, 5, 1, 9] (1) [3, 1, (-4), 1, 6, 1, 5, 1, 1, 1, 9]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [7, 3, 6, 8, 4, 2, 1] (10) [7, 10, 3, 10, 6, 10, 8, 10, 4, 10, 2, 10, 1]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [(-2), 7, 2, 1, 9] (2) [(-2), 2, 7, 2, 2, 2, 1, 2, 9]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [5, 15, 63, 2, (-2), 5, 9, 100, 5, (-9)] (8) [5, 8, 15, 8, 63, 8, 2, 8, (-2), 8, 5, 8, 9, 8, 100, 8, 5, 8, (-9)]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 2, 4, 4] (6) [1, 6, 2, 6, 4, 6, 4]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [3, 4] ((-5)) [3, (-5), 4]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [3, 6, 5, 1, 9, 6, 1] (0) [3, 0, 6, 0, 5, 0, 1, 0, 9, 0, 6, 0, 1]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [7, 1, 1, 1, 1, 1, 7] ((-5)) [7, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 1, (-5), 7]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 1, 1, 1, 1, 1] ((-6)) [1, (-6), 1, (-6), 1, (-6), 1, (-6), 1, (-6), 1]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [7, 1, 1, 1, 1, 1, 1] ((-4)) [7, (-4), 1, (-4), 1, (-4), 1, (-4), 1, (-4), 1, (-4), 1]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [(-2), 7, 2, 1, (-1)] (2) [(-2), 2, 7, 2, 2, 2, 1, 2, (-1)]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [3, 6, 5, 1, 9, 6, 1] (10001) [3, 10001, 6, 10001, 5, 10001, 1, 10001, 9, 10001, 6, 10001, 1]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [(-4), (-4), 6, 5, 1, 9] (1) [(-4), 1, (-4), 1, 6, 1, 5, 1, 1, 1, 9]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [(-6), 4] (4) [(-6), 4, 4]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [(-4), (-4), 6, 5, 1, 9] (2) [(-4), 2, (-4), 2, 6, 2, 5, 2, 1, 2, 9]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [3, 63, 3] (10000) [3, 10000, 63, 10000, 3]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [3, 63, 3, 3] (10000) [3, 10000, 63, 10000, 3, 10000, 3]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [4] (63) [4]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [3, 6, 5, 1, 9, 1] (0) [3, 0, 6, 0, 5, 0, 1, 0, 9, 0, 1]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [4, 1, 2, 3, 2] (2) [4, 2, 1, 2, 2, 2, 3, 2, 2]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [(-2), 2, 4, 4] ((-7)) [(-2), (-7), 2, (-7), 4, (-7), 4]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [7, 3, 6, 8, 4, 2, 2] (10) [7, 10, 3, 10, 6, 10, 8, 10, 4, 10, 2, 10, 2]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [5, 15, 63, 2, (-2), 5, 9, 100, 5, (-9), 100] (8) [5, 8, 15, 8, 63, 8, 2, 8, (-2), 8, 5, 8, 9, 8, 100, 8, 5, 8, (-9), 8, 100]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [15, 63, 2, (-2), 5, (-93), 100, 5, (-9)] (9) [15, 9, 63, 9, 2, 9, (-2), 9, 5, 9, (-93), 9, 100, 9, 5, 9, (-9)]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [7, 1, 1, 1, 1, 2] ((-4)) [7, (-4), 1, (-4), 1, (-4), 1, (-4), 1, (-4), 2]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [4, 4, 4] ((-5)) [4, (-5), 4, (-5), 4]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [] (4) []
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [4] (8) [4]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [9, 3] (6) [9, 6, 3]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [5, 5] (5) [5, 5, 5]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 1, 2, 2, 3, 3] (4) [1, 4, 1, 4, 2, 4, 2, 4, 3, 4, 3]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [2, 3, 3, 2] (3) [2, 3, 3, 3, 3, 3, 2]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [] (0) []
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [5] (2) [5]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [2, 3, 4] (1) [2, 1, 3, 1, 4]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [5, 6, 7, 8] (5) [5, 5, 6, 5, 7, 5, 8]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 2, 4, 4] (3) [1, 3, 2, 3, 4, 3, 4]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 2, 3, 4, 1] (0) [1, 0, 2, 0, 3, 0, 4, 0, 1]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 2, 4, 4] (2) [1, 2, 2, 2, 4, 2, 4]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [7, 3, 6, 8, 4, 2, 1, 3] ((-1)) [7, (-1), 3, (-1), 6, (-1), 8, (-1), 4, (-1), 2, (-1), 1, (-1), 3]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [4, 1, 1, 2, 3] (4) [4, 4, 1, 4, 1, 4, 2, 4, 3]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [3, 6, 2, 5, 1] (0) [3, 0, 6, 0, 2, 0, 5, 0, 1]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [(-1), 1, (-2), (-3)] ((-3)) [(-1), (-3), 1, (-3), (-2), (-3), (-3)]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [1, 2, 3] (4) [1, 4, 2, 4, 3]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [4, 1, 2, 3, 3] (7) [4, 7, 1, 7, 2, 7, 3, 7, 3]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [10, (-2), 5, 10, (-5), 2, 10] ((-8)) [10, (-8), (-2), (-8), 5, (-8), 10, (-8), (-5), (-8), 2, (-8), 10]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 1, 1, 1, 1] (0) [1, 0, 1, 0, 1, 0, 1, 0, 1]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [4, 4] (4) [4, 4, 4]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [4, 1, 2, 3] (6) [4, 6, 1, 6, 2, 6, 3]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 1, 4, 4] ((-2)) [1, (-2), 1, (-2), 4, (-2), 4]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [4, 1, 2, 3, 3, 4] (3) [4, 3, 1, 3, 2, 3, 3, 3, 3, 3, 4]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [(-1), (-2), (-3)] (2) [(-1), 2, (-2), 2, (-3)]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [4, 1, 2, 3, 3, 4] (10000) [4, 10000, 1, 10000, 2, 10000, 3, 10000, 3, 10000, 4]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [3, 1, 2, 3, 4] (10000) [3, 10000, 1, 10000, 2, 10000, 3, 10000, 4]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [3, 4, 4, 4] (3) [3, 3, 4, 3, 4, 3, 4]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [(-1), (-2), (-3), (-3)] (2) [(-1), 2, (-2), 2, (-3), 2, (-3)]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [3, 2, 3, 4] (10000) [3, 10000, 2, 10000, 3, 10000, 4]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [(-48), 4, 1, 2, 3] (3) [(-48), 3, 4, 3, 1, 3, 2, 3, 3]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [3, (-8), 3, 4] ((-48)) [3, (-48), (-8), (-48), 3, (-48), 4]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [4, 1, 2, 3, 3, (-5)] (10000) [4, 10000, 1, 10000, 2, 10000, 3, 10000, 3, 10000, (-5)]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [(-22), 1, 2, 18] (5) [(-22), 5, 1, 5, 2, 5, 18]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [7, 3, 6, 8, 4, 2, 1, 3, 4] ((-1)) [7, (-1), 3, (-1), 6, (-1), 8, (-1), 4, (-1), 2, (-1), 1, (-1), 3, (-1), 4]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [1, 2, 4] ((-1)) [1, (-1), 2, (-1), 4]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [4] (9) [4]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 2, 4, 4, 1] (2) [1, 2, 2, 2, 4, 2, 4, 2, 1]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [1, 2, 4] (0) [1, 0, 2, 0, 4]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [4, 4, 4] (4) [4, 4, 4, 4, 4]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2] (0) [1, 0, 2]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [1, 1, 2, 3] (0) [1, 0, 1, 0, 2, 0, 3]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [3, (-8), 4, 4] ((-48)) [3, (-48), (-8), (-48), 4, (-48), 4]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [2, 3, 4] (4) [2, 4, 3, 4, 4]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [3, 2, 3, 4, 3] (19) [3, 19, 2, 19, 3, 19, 4, 19, 3]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [10, (-2), 5, 10, (-5), 2, 10] ((-9)) [10, (-9), (-2), (-9), 5, (-9), 10, (-9), (-5), (-9), 2, (-9), 10]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [(-1), 1, (-2), (-2), (-3)] (10000) [(-1), 10000, 1, 10000, (-2), 10000, (-2), 10000, (-3)]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [(-22), 1, 2, 18, 1] (5) [(-22), 5, 1, 5, 2, 5, 18, 5, 1]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [3, (-8), 3, 4, (-8)] ((-48)) [3, (-48), (-8), (-48), 3, (-48), 4, (-48), (-8)]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [(-22), 1, 2, (-52)] (5) [(-22), 5, 1, 5, 2, 5, (-52)]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 2, 4, 4] (0) [1, 0, 2, 0, 4, 0, 4]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [1, 2, (-9), 4, 4] (0) [1, 0, 2, 0, (-9), 0, 4, 0, 4]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 1, 1, 2, 1] (0) [1, 0, 1, 0, 1, 0, 2, 0, 1]
  putStrLn "ok 155 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  putStrLn "OK"
