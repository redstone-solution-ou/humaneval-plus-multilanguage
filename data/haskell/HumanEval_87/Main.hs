module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [[Int]] -> Int -> [(Int, Int)] -> IO ()
check c rows x expected = do
  let result = getRow rows x
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 1, 6], [1, 2, 3, 4, 5, 1]] (1) [(0, 0), (1, 4), (1, 0), (2, 5), (2, 0)]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6]] (2) [(0, 1), (1, 1), (2, 1), (3, 1), (4, 1), (5, 1)]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 1, 3, 4, 5, 6], [1, 2, 1, 4, 5, 6], [1, 2, 3, 1, 5, 6], [1, 2, 3, 4, 1, 6], [1, 2, 3, 4, 5, 1]] (1) [(0, 0), (1, 0), (2, 1), (2, 0), (3, 2), (3, 0), (4, 3), (4, 0), (5, 4), (5, 0), (6, 5), (6, 0)]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [] (1) []
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [[1]] (2) []
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [[], [1], [1, 2, 3]] (3) [(2, 2)]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [[], [], [], []] (10) []
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [[1, 2, 3], [4, 5, 6]] (5) [(1, 1)]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [[1, 1], [1, 2, 3], [4, 5, 6, 7]] (1) [(0, 1), (0, 0), (1, 0)]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [[1, 0, 4], [4, 8, (-1), 1], [0], [5, 5, 5, (-3)]] (0) [(0, 1), (2, 0)]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [], [0, 0, 0]] (0) [(0, 4), (0, 3), (0, 2), (0, 1), (0, 0), (1, 0), (2, 0), (4, 2), (4, 1), (4, 0)]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [[1, 2, 3], [4, 5, 6], [7, 8]] (3) [(0, 2)]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [] (5) []
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [[], [], []] (1) []
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [[1, 2], [2, 3, 4], [4, 5, 6, 7], [7, 8, 9, 10, 11]] (4) [(1, 2), (2, 0)]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [[1, 1, 1, 1], [2, 2, 2, 2, 2], [3, 3, 3], [4, 4], [5, 5, 5, 5, 5, 5, 5, 5]] (5) [(4, 7), (4, 6), (4, 5), (4, 4), (4, 3), (4, 2), (4, 1), (4, 0)]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [[1, 2], [2, 3, 4], [4, 5, 6, 6, 7], [4, 5, 6, 6, 7], [7, 8, 9, 10, 11], [2, 3, 4]] (4) [(1, 2), (2, 0), (3, 0), (5, 2)]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [[], [], []] (6) []
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [], [0, 0, 0]] ((-1)) []
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [[3, 1, 2, 3], [4, 5, 6]] (5) [(1, 1)]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [[1, 1, 1, 1], [2, 2, 2, 2, 2], [3, 3, 3], [4, 4], [5, 5, 5, 5, 5, 5, 5, 5], [2, 2, 2, 2, 2]] (5) [(4, 7), (4, 6), (4, 5), (4, 4), (4, 3), (4, 2), (4, 1), (4, 0)]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [[], [], [], []] (6) []
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [[], [0, 1, 1], []] (0) [(1, 0)]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [[1, 2], [2, 3, 4], [4, 5, 6, 7], [7, 8, 9, 10, 11], [7, 8, 9, 10, 11]] (4) [(1, 2), (2, 0)]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 25 [[], [0, 1, 1], []] ((-1)) []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [[1, 2], [2, 3, 4], [4, 5, 6, 7], [7, 8, 9, 10, 11]] (9) [(3, 2)]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [], [(-1), 0, 0, 0, 0]] (3) [(2, 3)]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [[1, 2, 3], [7, 8, 7]] (3) [(0, 2)]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 30 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [0, 0, 0]] ((-1)) []
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [0, 0, 0], [0, 1, 2, 3, 4, 5, 6, 7, 8]] (0) [(0, 4), (0, 3), (0, 2), (0, 1), (0, 0), (1, 0), (2, 0), (3, 2), (3, 1), (3, 0), (4, 0)]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [[3, 1, 2, 3], [4, 5, 6], [3, 1, 2, 3]] (5) [(1, 1)]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [[0, 0, 0, 0, 0], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6, 7, 8], [0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0]] ((-1)) []
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [[], [], [(-3), 35, 54, 0, (-3), (-92), 68, 7], [], []] (0) [(2, 3)]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [[1, 2], [2, 3, 4], [4, 5, 6, 7]] (9) []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [[3, 1, 2, 3], [4, 5, 6]] (8) []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [[1, 1], [1, 11, 3], [1, 11, 3], [4, 5, 6, 7]] (1) [(0, 1), (0, 0), (1, 0), (2, 0)]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [[3, 1, 2, 3], [4, 5, 6], [3, 1, 2, 3], [4, 5, 6]] (5) [(1, 1), (3, 1)]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [[0]] (1) []
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [[1]] (1) [(0, 0)]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [[1, 2], [2, 1, 3], [1, 3, 2, 1], [2, 1, 1]] (1) [(0, 0), (1, 1), (2, 3), (2, 0), (3, 2), (3, 1)]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (7) []
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [[1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5]] (5) [(0, 11), (0, 9), (0, 7), (0, 5), (0, 3), (0, 1)]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [[], [], [], [], []] (1) []
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [[], [], [], [], []] (10) []
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [[1], [1], [1], [1]] (1) [(0, 0), (1, 0), (2, 0), (3, 0)]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [[1], [1], [1], [1]] (2) []
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (2) [(0, 1), (1, 1), (2, 1), (3, 1), (4, 1)]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [[2, 0]] (1) []
  putStrLn "ok 49 HEP_OK_TOKEN"
  check 50 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (3) [(0, 2), (1, 0), (2, 2), (3, 0), (4, 2)]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [[]] (1) []
  putStrLn "ok 51 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 52 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (10) []
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [[], []] (0) []
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (10) []
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [[]] (0) []
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [[1, 2, 3], [3, 2, 1], [1, 2, 9, 3], [1, 2, 9, 3], [3, 2, 1], [1, 2, 3]] (3) [(0, 2), (1, 0), (2, 3), (3, 3), (4, 0), (5, 2)]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [[], []] ((-98)) []
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (62) []
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [[0]] (0) [(0, 0)]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [[], [], [], []] (1) []
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] ((-27)) []
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] ((-27)) []
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [[], [], [], [], []] (0) []
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [[], [], [1], [1], [1]] (0) []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [[3, 2, 1], [1, 2, 9, 3], [1, 2, 9, 3], [3, 2, 1], [1, 2, 3]] (7) []
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [[1, 3, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (62) []
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [[4, 3, 2, 5], [2, 1, 6]] ((-27)) []
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (4) []
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [[1, 2, 7], [3, 2, 1], [1, 2, 7], [1, 2, 3], [3, 2, 1], [1, 2]] (10) []
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [[3, 2, 1], [1, 2, 9, 3], [3, 2, 1], [1, 2, 3]] (8) []
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [[1], [1], [1]] (1) [(0, 0), (1, 0), (2, 0)]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (8) []
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [[1, 5], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (10) []
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (9) []
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [[]] (7) []
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (49) []
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6], [2, 1, 6]] (0) []
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [[1, 0, 0], [], [], [], [], []] (1) [(0, 0)]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (5) []
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6], [2, 1, 6]] (9) []
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [[0]] (9) []
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [[1, 2, 3], [3, 2, 1], [1, 2, 1, 3], [1, 2, 1, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (5) []
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (34) []
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [] ((-89)) []
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [[], [], [], [], []] (2) []
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [[1, 2, 3], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (5) []
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [] (10) []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [[1, 2], [2, 1, 3], [2, 1, 1]] (1) [(0, 0), (1, 1), (2, 2), (2, 1)]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [[3, 2, 1], [3, 2, 2], [1, 2, 9, 3], [3, 2, 2], [1, 2, 3]] (8) []
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1]] ((-27)) []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 92 [[], [], [], [], []] (62) []
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [[], [], [], [], [], []] ((-98)) []
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (34) []
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [[]] (6) []
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [] (6) []
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [[1, 5, 3, 5, (-66), 5, 9, 5, 11, 5, 13, 5]] (5) [(0, 11), (0, 9), (0, 7), (0, 5), (0, 3), (0, 1)]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1]] (3) [(0, 2), (1, 0), (2, 2), (3, 0), (4, 2), (5, 0)]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [[4, 3, 2, 5]] ((-27)) []
  putStrLn "ok 99 HEP_OK_TOKEN"
  check 100 [[1, 2, 3], [3, 2, 1], [1, 2, 1, 3], [1, 2, 1, 3], [3, 2, 1], [1, 2, 3], [1, 2, 3]] (5) []
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [[1, 0, 0], [], [], [], [], []] (9) []
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (74) []
  putStrLn "ok 102 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 103 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3], [1, 2, 3]] (4) []
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3]] (45) []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 106 [[0, 1, 0, 1, 1, 0, 1, 0], [1, 0, 0], [], [], [], [], []] (1) [(0, 6), (0, 4), (0, 3), (0, 1), (1, 0)]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1]] ((-26)) []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [[1, 2], [1, 1], [2, 1, 3], [1, 1]] (1) [(0, 0), (1, 1), (1, 0), (2, 1), (3, 1), (3, 0)]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [[1, 2], [2, 1, 3], [4, 3, 2, 4, 5], [4, 3, 2, 4, 5], [2, 1, 6], [2, 1, 6]] (62) []
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [[(-6), (-38), 25, 3, 45]] (0) []
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [[], [], []] ((-98)) []
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [[], [], []] (0) []
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 114 [[1, 2, 3], [3, 2, 1], [1, 2, 3], [3, 2, 1], [1, 2, 3], [1, 2, 3]] (2) [(0, 1), (1, 1), (2, 1), (3, 1), (4, 1), (5, 1)]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [] ((-1)) []
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [[], []] (13) []
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] ((-73)) []
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [[]] (8) []
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [[1, 5], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (44) []
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [[], [], [], []] (0) []
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [[], [], []] ((-1)) []
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [[], [], [], []] (4) []
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [[5]] (5) [(0, 0)]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [[1, 2, 3], [4, 5, 6], [7, 8, 9]] (0) []
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [[1, 1, 1], [1, 1, 1], [1, 1, 1]] (1) [(0, 2), (0, 1), (0, 0), (1, 2), (1, 1), (1, 0), (2, 2), (2, 1), (2, 0)]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [[1, 2, 3, 4], [1, 2, 3], [1, 2], [1]] (1) [(0, 0), (1, 0), (2, 0), (3, 0)]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [[], [], []] (5) []
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [[1, 2, 3, 4, 5]] (3) [(0, 2)]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [[1], [2], [3]] (2) [(1, 0)]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 131 [[1, 2], [2, 1, 3], [4, 3, 2, 5], [2, 1, 6]] (6) [(3, 2)]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 133 [[5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5]] (5) [(0, 10), (0, 8), (0, 6), (0, 4), (0, 2), (0, 0)]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [[(-59), 0]] (1) []
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [[(-59), 0]] (80) []
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [[2, 1], [1, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (6) [(4, 2)]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [[1, 0], [1, 0]] (80) []
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 139 [[1], [1], [1], [1], [1]] (1) [(0, 0), (1, 0), (2, 0), (3, 0), (4, 0)]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [[1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5, 3]] (0) []
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [[5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5], [5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5]] (4) []
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [] (0) []
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [[1, 2], [2, 1, 3], [1, 3, 2, 1], [2, 1, 1], [1, 2]] ((-95)) []
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [[1], [1], [1], [1]] (9) []
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [[1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 6, 5, 3]] (0) []
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [[1], [1], [1, 1], [1]] (2) []
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [[2, 1], [1, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (7) []
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [[1], [1], [1], [1], [1]] (2) []
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [[1], [1], [1], [1]] (0) []
  putStrLn "ok 149 HEP_OK_TOKEN"
  check 150 [[2, 1], [1, 4, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (7) []
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [[1], [1], [], [1]] (0) []
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [[1], [1]] (0) []
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [[1], [1], [1, 1], [1, 2], [1, 1]] (3) []
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [[1]] (10) []
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [[2, 1], [1, 2, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (7) []
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [[2, 1], [1, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (5) [(3, 3)]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [[80, 2, 1], [80, 2, 1], [1, 2], [80, 2, 1], [4, 3, 2, 5], [2, 1, 6], [80, 2, 1]] (5) [(4, 3)]
  putStrLn "ok 157 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 158 [[2, 1], [1, 2, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1], [2, 1]] (7) []
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [] (2) []
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [[1], [1], [11, 1], [1], [1]] (2) []
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [[2, 1], [1, 2, 2], [2, 1], [4, 3, 2, 5], [2, 1]] (8) []
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [[1], [1], [1, 1], [1]] (7) []
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [[1], [1], [2, 1], [2, 1], [1], [2, 1]] (11) []
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [[2, 0, 1], [1, 2], [2, 0, 1], [4, 3, 2, 5], [2, 1, 6], [2, 0, 1]] (6) [(4, 2)]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [[1, 2], [2, 1, 3], [1, 3, 2, 1], [2, 1, 1], [1, 2]] ((-96)) []
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [[(-59), 0], [(-59), 0]] (80) []
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [[], [1], [1], [1], []] (1) [(1, 0), (2, 0), (3, 0)]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [[2, 2], [1, 2], [2, 2], [4, 3, 2, 5], [2, 1, 6], [2, 2], [2, 2]] (5) [(3, 3)]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [[1], [1], [11, 1], [1]] (2) []
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [[1, 2], [2, 1, 3], [1, 3, 2, 1], [2, 1, 1], [1, 2], [1, 2]] (11) []
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [] ((-96)) []
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [[1], [1], [11, 1]] (0) []
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [[1], [1], [(-59), 11, 1]] (0) []
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [] ((-59)) []
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [[1, 0], [1, 0], [1, 0]] (81) []
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [[1], [1], [(-59), 11, 1]] (1) [(0, 0), (1, 0), (2, 2)]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [[1], [1, 1], [11, 1], [1, 1], [1]] (2) []
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [[2], [1, 2], [2], [4, 3, 2, 5], [2, 1, 6], [2], [2]] (5) [(3, 3)]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [[2, 1], [1, 2, 2], [1, 2, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1]] (7) []
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 181 [[1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5], [1, 5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5]] (5) [(0, 11), (0, 9), (0, 7), (0, 5), (0, 3), (0, 1), (1, 11), (1, 9), (1, 7), (1, 5), (1, 3), (1, 1)]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [[1], [1], [(-59), 11, 1]] (81) []
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [[1], [1], [1], [1], [1]] (0) []
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [[1]] (0) []
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [[1], [1], [], [1]] ((-28)) []
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [[1, 0], [1, 0]] ((-32)) []
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [[5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5], [5, 3, 5, 7, 5, 9, 5, 11, 5, 13, 5]] (5) [(0, 10), (0, 8), (0, 6), (0, 4), (0, 2), (0, 0), (1, 10), (1, 8), (1, 6), (1, 4), (1, 2), (1, 0)]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [[1, 1], [1], [1], [1], [1, 1], [1]] (2) []
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [[], [1], [1], [1], [], [1]] (1) [(1, 0), (2, 0), (3, 0), (5, 0)]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [[], [], [], [], []] ((-32)) []
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [[2, 1, 1], [1, 2], [2, 1, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1, 1]] (6) [(4, 2)]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [[1], [1], [1]] (9) []
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [] (79) []
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [[1], [2, 1, 3], [1, 3, 2, 1], [2, 1, 1], [1]] ((-96)) []
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [[(-59)]] (1) []
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [] ((-58)) []
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 198 [[1], [1], [], [1]] ((-1)) []
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [[(-59), 0], [(-59), 0], [(-59), 0]] (80) []
  putStrLn "ok 199 HEP_OK_TOKEN"
  check 200 [[2], [1], [11, 1], [1], [2]] (2) [(0, 0), (4, 0)]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [[2, 1], [4, 3, 3, 2, 5], [1, 2, 2], [2, 1], [4, 3, 3, 2, 5], [2, 1, 6], [2, 1], [2, 1]] (7) []
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [[1], [1], [1, 1], [1, 2], [1, 1]] (2) [(3, 1)]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [[2, 1], [1, 2, 2], [2, 1], [4, 3, 3, 2, 5], [2, 1, 6], [4, 3, 3, 2, 5], [2, 1], [2, 1]] (7) []
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 206 [[2, 1], [1, 2, 2, 2], [2, 1], [4, 3, 2, 5], [2, 1, 6], [2, 1], [1, 2, 2, 2], [2, 1]] (7) []
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [[1], [0], [1], [0], [1]] (2) []
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [[1], [1], [1, 1], [79, 2], [1, 1]] (3) []
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [[0], [], [], [], []] ((-32)) []
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [[1], [1], [1], [1]] (81) []
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [[1, 0], [1, 0], [1, 0], [1, 0]] (81) []
  putStrLn "ok 211 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  putStrLn "OK"
