module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> [Int] -> IO ()
check c array expected = do
  let result = sortArray array
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [5] [5]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [2, 4, 3, 0, 1, 5] [0, 1, 2, 3, 4, 5]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [2, 4, 3, 0, 1, 5, 6] [6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [2, 1] [1, 2]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [15, 42, 87, 32, 11, 0] [0, 11, 15, 32, 42, 87]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [21, 14, 23, 11] [23, 21, 14, 11]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [0, 0, 0, 0] [0, 0, 0, 0]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [1, 2, 3, 4] [1, 2, 3, 4]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [4, 3, 2, 1] [1, 2, 3, 4]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [4, 2, 3, 1] [1, 2, 3, 4]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [1, 9, 2, 8, 3, 7, 4, 6, 5] [9, 8, 7, 6, 5, 4, 3, 2, 1]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [1, 2, 3] [3, 2, 1]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [5, 7, 9, 11] [11, 9, 7, 5]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [30, 20, 10, 5] [5, 10, 20, 30]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [0, 1, 11, 0, 0, 0] [11, 1, 0, 0, 0, 0]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [7, 9, 11] [11, 9, 7]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [7, 9, 9] [9, 9, 7]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [9, 7, 9] [9, 9, 7]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [30, 2, 20, 10, 5] [2, 5, 10, 20, 30]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [7, 9, 11, 11] [11, 11, 9, 7]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [10, 9, 7, 9, 7] [7, 7, 9, 9, 10]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 2, 3, 1] [3, 2, 1, 1]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, 9, 2, 8, 3, 7, 4, 6, 5, 2] [1, 2, 2, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 9, 2, 8, 3, 7, 4, 6, 5, 5] [9, 8, 7, 6, 5, 5, 4, 3, 2, 1]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [3, 1, 9, 2, 8, 3, 7, 4, 6, 5] [9, 8, 7, 6, 5, 4, 3, 3, 2, 1]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [7, 9, 7] [9, 7, 7]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [2, 3, 4] [4, 3, 2]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [0, 1, 2, 3, 3, 5, 6, 7, 8, 9, 3] [0, 1, 2, 3, 3, 3, 5, 6, 7, 8, 9]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [8, 9, 9, 7, 9] [7, 8, 9, 9, 9]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [30, 2, 20, 1, 5] [1, 2, 5, 20, 30]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [10, 7, 9, 11, 11, 9] [7, 9, 9, 10, 11, 11]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 2, 3, 1, 1] [3, 2, 1, 1, 1]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [9, 7] [9, 7]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 9, 2, 7, 3, 7, 4, 6, 5, 5] [9, 7, 7, 6, 5, 5, 4, 3, 2, 1]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 1, 1, 2, 8, 1, 5, 1, 1, 1] [8, 5, 2, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [1, 2, 3, 1, 1, 2] [1, 1, 1, 2, 2, 3]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [2, 8, 7, 9, 9] [2, 7, 8, 9, 9]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [3, 1, 9, 2, 8, 3, 7, 3, 6, 5] [9, 8, 7, 6, 5, 3, 3, 3, 2, 1]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [3, 1, 6, 9, 2, 8, 3, 7, 4, 6, 5, 1] [9, 8, 7, 6, 6, 5, 4, 3, 3, 2, 1, 1]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [30, 20, 4, 5] [4, 5, 20, 30]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [1, 2, 3, 2] [1, 2, 2, 3]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [3, 1, 10, 6, 9, 2, 8, 3, 7, 4, 6, 5, 1] [10, 9, 8, 7, 6, 6, 5, 4, 3, 3, 2, 1, 1]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [1, 1, 1, 2, 8, 1, 5, 1, 1] [8, 5, 2, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [2, 1, 1] [1, 1, 2]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [7, 2, 3, 4] [2, 3, 4, 7]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [1, 30, 2, 20, 1, 5] [30, 20, 5, 2, 1, 1]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [4, 3, 3, 2, 1] [1, 2, 3, 3, 4]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [10, 7, 8, 9, 9, 11, 11, 11, 9] [7, 8, 9, 9, 9, 10, 11, 11, 11]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [0, 1, 20, 3, 3, 5, 6, 7, 9, 3] [0, 1, 3, 3, 3, 5, 6, 7, 9, 20]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 9, 2, 8, 3, 7, 4, 6, 5, 5, 8] [1, 2, 3, 4, 5, 5, 6, 7, 8, 8, 9]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [1, 2, 3, 2, 1, 1] [3, 2, 2, 1, 1, 1]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1, 2, 3, 2, 8, 6, 1, 1] [8, 6, 3, 2, 2, 1, 1, 1]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [0, 1, 11, 0, 0, 5, 0] [11, 5, 1, 0, 0, 0, 0]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [1, 2, 3, 2, 3, 2] [1, 2, 2, 2, 3, 3]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 9] [0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 9]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [1, 3, 2, 8, 6, 1, 1] [8, 6, 3, 2, 1, 1, 1]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 1, 0, 1, 1, 1] [1, 1, 1, 1, 1, 0]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [0, 1, 2, 3, 5, 6, 7, 9, 3] [0, 1, 2, 3, 3, 5, 6, 7, 9]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [8, 9, 9, 9] [8, 9, 9, 9]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [8, 10, 7, 9, 7] [7, 7, 8, 9, 10]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [5, 9, 11] [11, 9, 5]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [2, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 2]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [2, 1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1, 2]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [1, 9, 8, 3, 7, 4, 6, 5] [9, 8, 7, 6, 5, 4, 3, 1]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [20, 10, 10, 10] [20, 10, 10, 10]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [1, 9, 8, 7, 3, 7, 4, 6, 5] [9, 8, 7, 7, 6, 5, 4, 3, 1]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [0, 1, 11, 0, 0, 5, 0, 0] [11, 5, 1, 0, 0, 0, 0, 0]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [3, 1, 9, 2, 8, 3, 2, 7, 4, 6, 5] [9, 8, 7, 6, 5, 4, 3, 3, 2, 2, 1]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [9, 11] [11, 9]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 1, 1, 2, 8, 1, 5, 1, 1, 1, 1] [8, 5, 2, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [20, 10, 10, 10, 10, 20] [20, 20, 10, 10, 10, 10]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [1, 7, 9, 7] [9, 7, 7, 1]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [1, 2, 3, 2, 2, 3, 2] [1, 2, 2, 2, 2, 3, 3]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [5, 0, 1, 2, 3, 5, 6, 7, 10, 3] [10, 7, 6, 5, 5, 3, 3, 2, 1, 0]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 20, 3, 3, 5, 6, 7, 3] [20, 7, 6, 5, 3, 3, 3, 1]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [20, 11, 12] [20, 12, 11]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [9, 7, 9, 7, 7] [9, 9, 7, 7, 7]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [30, 20, 4] [30, 20, 4]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 9, 2, 8, 3, 4, 6, 5, 5, 8] [1, 2, 3, 4, 5, 5, 6, 8, 8, 9]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [1, 1, 2, 1, 1, 1, 1] [2, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [1, 1, 1, 2, 8, 1, 5, 1, 1, 2] [1, 1, 1, 1, 1, 1, 2, 2, 5, 8]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [5, 5, 5] [5, 5, 5]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [20, 10, 10, 10, 10, 20, 20] [20, 20, 20, 10, 10, 10, 10]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [30, 20, 4, 5, 5, 4] [30, 20, 5, 5, 4, 4]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [1, 7, 9, 7, 7] [9, 7, 7, 7, 1]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 3, 3, 1, 1] [3, 3, 1, 1, 1]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [9] [9]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [3, 1, 1, 1, 1, 1] [3, 1, 1, 1, 1, 1]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [8, 1, 1, 2, 8, 1, 5, 1, 1] [1, 1, 1, 1, 1, 2, 5, 8, 8]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [12, 11] [11, 12]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [8, 1, 1, 2, 8, 1, 5, 1, 0] [8, 8, 5, 2, 1, 1, 1, 1, 0]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [5, 0, 1, 2, 2, 5, 6, 7, 10, 3] [10, 7, 6, 5, 5, 3, 2, 2, 1, 0]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [20, 1, 5] [1, 5, 20]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [8, 1, 1, 2, 1, 5, 1, 0, 5] [0, 1, 1, 1, 1, 2, 5, 5, 8]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [2, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 2]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [8, 1, 1, 2, 8, 1, 5, 0, 0] [8, 8, 5, 2, 1, 1, 1, 0, 0]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 2, 3, 3] [3, 3, 2, 1]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [0, 5, 3, 6, 9, 8, 1, 12] [12, 9, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [10, 20, 30, 40, 50, 60] [60, 50, 40, 30, 20, 10]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [2, 2, 2, 3, 3, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [11, 30, 20, 50, 40, 60] [11, 20, 30, 40, 50, 60]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [11, 30, 20, 40, 50, 60] [11, 20, 30, 40, 50, 60]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110] [110, 100, 90, 80, 70, 60, 50, 40, 30, 20, 10]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 21] [51, 45, 39, 33, 27, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [2, 3, 4, 5, 6, 7, 8, 9, 1, 0] [9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0] [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [11, 30, 20, 40, 50] [11, 20, 30, 40, 50]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 2] [4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [10, 20, 30, 41, 40, 60, 41] [10, 20, 30, 40, 41, 41, 60]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [0, 5, 3, 6, 9, 1, 12] [12, 9, 6, 5, 3, 1, 0]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21] [51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [8, 2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 2] [8, 4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [0, 5, 3, 6, 9, 1, 12, 12] [12, 12, 9, 6, 5, 3, 1, 0]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 19, 21] [51, 45, 39, 33, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [45, 30, 20, 40, 50, 60] [20, 30, 40, 45, 50, 60]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [11, 30, 20, 40, 50, 60, 40] [11, 20, 30, 40, 40, 50, 60]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 5] [0, 1, 2, 3, 4, 5, 5, 6, 7, 8, 9, 10]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [20, 30, 40, 60] [60, 40, 30, 20]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 60] [110, 100, 90, 80, 70, 60, 60, 50, 40, 30, 20, 10]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [0, 5, 3, 6, 9, 8, 1, 12, 12] [12, 12, 9, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [0, 3, 6, 9, 8, 1, 12] [12, 9, 8, 6, 3, 1, 0]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [45, 30, 40, 50, 60] [30, 40, 45, 50, 60]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 3] [0, 1, 2, 3, 3, 4, 5, 6, 7, 8, 9, 10]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [20, 30, 50, 60, 70, 80, 90, 100, 110, 100] [110, 100, 100, 90, 80, 70, 60, 50, 30, 20]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 3, 6] [10, 9, 8, 7, 6, 6, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 0, 1] [80, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1] [1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 3, 15, 6, 0] [15, 10, 9, 8, 7, 6, 6, 5, 4, 3, 3, 2, 1, 0, 0]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [20, 30, 40, 61, 60] [61, 60, 40, 30, 20]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [20, 30, 50, 60, 70, 80, 90, 100, 69, 110] [110, 100, 90, 80, 70, 69, 60, 50, 30, 20]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [2, 2, 2, 3, 3, 3, 1, 1, 1, 1] [1, 1, 1, 1, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [10, 7, 4, 0, 8, 5, 2, 9, 6, 3, 0, 5] [0, 0, 2, 3, 4, 5, 5, 6, 7, 8, 9, 10]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [41, 11, 30, 20, 40, 50, 60] [11, 20, 30, 40, 41, 50, 60]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [0, 5, 3, 6, 9, 8, 9, 1, 12, 0] [12, 9, 9, 8, 6, 5, 3, 1, 0, 0]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [2, 2, 2, 3, 3, 3, 1, 60, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3, 3, 60]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [41, 30, 20, 40, 50, 60] [20, 30, 40, 41, 50, 60]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [8, 2, 2, 4, 3, 1, 3, 2, 1, 1, 1, 2] [8, 4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [11, 30, 20, 40, 50, 100, 40] [11, 20, 30, 40, 40, 50, 100]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [0, 5, 3, 6, 8, 8, 1, 12, 12, 8] [12, 12, 8, 8, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [30, 40, 50, 60, 40] [60, 50, 40, 40, 30]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [45, 30, 5, 20, 10, 50, 60] [5, 10, 20, 30, 45, 50, 60]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [11, 11, 30, 20, 40, 50, 20] [11, 11, 20, 20, 30, 40, 50]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [11, 31, 40, 40, 50, 29] [50, 40, 40, 31, 29, 11]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [11, 8, 40, 29, 29] [40, 29, 29, 11, 8]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [0, 3, 6, 29, 8, 1, 12] [29, 12, 8, 6, 3, 1, 0]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [11, 11, 31, 20, 40, 50, 20] [11, 11, 20, 20, 31, 40, 50]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [11, 30, 20, 50, 60] [11, 20, 30, 50, 60]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [2, 2, 2, 3, 3, 3, 1, 1, 1, 2] [3, 3, 3, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [11, 30, 60] [11, 30, 60]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [11, 30, 20, 40, 6, 60, 40, 11, 20] [6, 11, 11, 20, 20, 30, 40, 40, 60]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [20, 30, 60, 30, 50, 70, 80, 90, 100, 41, 110] [110, 100, 90, 80, 70, 60, 50, 41, 30, 30, 20]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [20, 30, 50, 60, 70, 80, 90, 100, 110, 100, 20] [110, 100, 100, 90, 80, 70, 60, 50, 30, 20, 20]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [0, 3, 6, 8, 8, 1, 12, 12, 8] [12, 12, 8, 8, 8, 6, 3, 1, 0]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 3] [1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [0, 5, 3, 6, 9, 8, 1, 12, 12, 3] [0, 1, 3, 3, 5, 6, 8, 9, 12, 12]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 1, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 11]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [2, 2, 2, 3, 3, 3, 1, 60, 1, 2, 1] [1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 60]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [0, 3, 6, 29, 20, 1, 12] [29, 20, 12, 6, 3, 1, 0]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 6]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [2, 2, 2, 3, 3, 3, 1, 60, 1, 2, 2, 1] [1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 60]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [2, 2, 2, 3, 3, 3, 1, 2, 1, 1] [1, 1, 1, 2, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [0, 5, 3, 6, 9, 8, 1, 12, 0, 8] [12, 9, 8, 8, 6, 5, 3, 1, 0, 0]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [11, 31, 40, 40, 50, 29, 29] [50, 40, 40, 31, 29, 29, 11]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [0, 3, 6, 11, 29, 8, 1, 12] [29, 12, 11, 8, 6, 3, 1, 0]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [0, 5, 3, 20, 9, 8, 1, 12, 12, 3] [0, 1, 3, 3, 5, 8, 9, 12, 12, 20]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [20, 30, 60, 30, 50, 70, 80, 100, 41, 110] [110, 100, 80, 70, 60, 50, 41, 30, 30, 20]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21] [51, 45, 45, 39, 27, 26, 21, 19, 11, 7, 4, 3]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [2, 2, 3, 3, 3, 1, 6, 60, 1, 2, 2, 1, 2, 1] [1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 6, 60]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [45, 30, 20, 40, 27, 60] [20, 27, 30, 40, 45, 60]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [0, 5, 3, 7, 9, 1, 12, 12] [12, 12, 9, 7, 5, 3, 1, 0]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [10, 7, 4, 1, 8, 5, 2, 8, 6, 3, 0, 3] [0, 1, 2, 3, 3, 4, 5, 6, 7, 8, 8, 10]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [45, 30, 80, 20, 21, 40, 60] [20, 21, 30, 40, 45, 60, 80]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [2, 2, 2, 3, 3, 3, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 3, 1] [1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [11, 30, 40, 50] [11, 30, 40, 50]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4] [3, 4, 4, 7, 11, 19, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [0, 5, 3, 6, 4, 9, 8, 1, 12, 12, 3, 12] [12, 12, 12, 9, 8, 6, 5, 4, 3, 3, 1, 0]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [10, 7, 4, 1, 5, 2, 6, 3, 0] [10, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [2, 2, 2, 3, 3, 4, 3, 1, 1, 1, 1, 1, 3, 1] [1, 1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [2, 2, 2, 3, 3, 3, 1, 2, 1, 1, 3] [1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [2, 2, 2, 10, 3, 3, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3, 3, 10]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 0, 1] [80, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [2, 11, 21, 20, 40, 50, 60] [60, 50, 40, 21, 20, 11, 2]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [0, 5, 3, 6, 9, 29, 8, 1, 12, 28, 12, 1] [0, 1, 1, 3, 5, 6, 8, 9, 12, 12, 28, 29]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [19, 5, 3, 7, 9, 1, 12, 0, 12] [0, 1, 3, 5, 7, 9, 12, 12, 19]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [2, 2, 2, 3, 3, 3, 1, 1, 1, 2, 2] [3, 3, 3, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1] [1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [0, 3, 6, 9, 8, 1, 12, 9, 9] [0, 1, 3, 6, 8, 9, 9, 9, 12]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [10, 7, 4, 1, 8, 5, 2, 9, 6, 10, 0, 3, 15, 6, 0] [15, 10, 10, 9, 8, 7, 6, 6, 5, 4, 3, 2, 1, 0, 0]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [2, 2, 2, 3, 3, 3, 1, 0, 1, 2, 2] [3, 3, 3, 2, 2, 2, 2, 2, 1, 1, 0]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [30, 20, 40, 50, 60] [60, 50, 40, 30, 20]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [10, 7, 4, 1, 8, 2, 9, 6, 3, 0, 3, 15, 6, 0] [15, 10, 9, 8, 7, 6, 6, 4, 3, 3, 2, 1, 0, 0]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [11, 31, 40, 40, 50, 29, 29, 11] [50, 40, 40, 31, 29, 29, 11, 11]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [51, 3, 45, 7, 11, 4, 26, 33, 14, 19, 21] [51, 45, 33, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [6, 0, 0, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [80, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [45, 30, 40, 51, 60] [30, 40, 45, 51, 60]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [2, 2, 2, 4, 3, 3, 1, 60, 1, 2, 2, 1] [1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4, 60]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [2, 2, 2, 3, 3, 3, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [11, 30, 20, 2, 60] [2, 11, 20, 30, 60]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [45, 30, 80, 20, 21, 60] [20, 21, 30, 45, 60, 80]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [10, 7, 4, 1, 8, 33, 5, 2, 9, 6, 10, 0, 3, 15, 6, 0, 10] [33, 15, 10, 10, 10, 9, 8, 7, 6, 6, 5, 4, 3, 2, 1, 0, 0]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [51, 3, 27, 45, 7, 39, 11, 4, 26, 14, 19, 21] [51, 45, 39, 27, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [10, 20, 30, 40, 60, 9] [9, 10, 20, 30, 40, 60]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [11, 31, 40, 40, 50, 29, 29, 40, 40] [11, 29, 29, 31, 40, 40, 40, 40, 50]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [0, 5, 3, 6, 9, 29, 8, 1, 12, 28] [29, 28, 12, 9, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [2, 2, 2, 3, 3, 3, 1, 0, 90, 2, 2] [90, 3, 3, 3, 2, 2, 2, 2, 2, 1, 0]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 7] [51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 7, 4, 3]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4, 39] [51, 45, 45, 39, 39, 27, 26, 21, 19, 11, 7, 4, 4, 3]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [2, 2, 2, 4, 3, 1, 3, 1, 1, 8, 1] [1, 1, 1, 1, 2, 2, 2, 3, 3, 4, 8]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [0, 5, 3, 7, 9, 0, 1, 12, 12] [12, 12, 9, 7, 5, 3, 1, 0, 0]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [2, 2, 2, 1, 3, 3, 3, 1, 1, 3, 1, 2] [3, 3, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [51, 3, 45, 7, 39, 11, 4, 45, 27, 19, 21, 4] [3, 4, 4, 7, 11, 19, 21, 27, 39, 45, 45, 51]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [11, 30, 20, 60, 50, 40, 60] [11, 20, 30, 40, 50, 60, 60]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [0, 5, 3, 6, 10, 9, 29, 8, 1, 12, 28, 12, 1] [0, 1, 1, 3, 5, 6, 8, 9, 10, 12, 12, 28, 29]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [11, 30, 50, 20, 50, 9] [50, 50, 30, 20, 11, 9]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [0, 3, 6, 9, 8, 1, 12, 9, 9, 12] [12, 12, 9, 9, 9, 8, 6, 3, 1, 0]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [6, 0, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0] [80, 6, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [30, 40, 50, 60, 40, 40, 60] [60, 60, 50, 40, 40, 40, 30]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [20, 30, 19, 40, 61, 60] [61, 60, 40, 30, 20, 19]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [2, 2, 2, 3, 3, 3, 1, 1, 70, 1, 3] [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 70]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [11, 8, 40, 29, 29, 29] [40, 29, 29, 29, 11, 8]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [11, 3, 20, 40, 50, 60] [3, 11, 20, 40, 50, 60]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [51, 3, 45, 7, 39, 11, 4, 26, 45, 45, 27, 19, 21, 4, 27] [51, 45, 45, 45, 39, 27, 27, 26, 21, 19, 11, 7, 4, 4, 3]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [2, 2, 2, 4, 3, 3, 1, 60, 3, 1, 2, 2, 1] [1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 4, 60]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [51, 3, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 4, 3]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [2, 2, 2, 3, 3, 4, 1, 3, 1, 1, 1, 1, 1, 3, 1] [1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [2, 2, 2, 3, 3, 3, 1, 1, 1, 2, 2, 3] [1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [2, 2, 2, 3, 12, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 2, 2, 3, 12]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [45, 30, 40, 60, 40] [30, 40, 40, 45, 60]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [0, 5, 3, 6, 8, 30, 1, 12] [30, 12, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [0, 3, 6, 9, 8, 1, 12, 1] [0, 1, 1, 3, 6, 8, 9, 12]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [20, 30, 50, 79, 60, 70, 80, 90, 110, 100] [110, 100, 90, 80, 79, 70, 60, 50, 30, 20]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [29, 3, 6, 29, 8, 1, 12] [1, 3, 6, 8, 12, 29, 29]
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [8, 2, 2, 2, 4, 3, 1, 3, 2, 1, 1, 1, 2, 2] [8, 4, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [51, 3, 45, 39, 11, 33, 15, 27, 19, 21] [51, 45, 39, 33, 27, 21, 19, 15, 11, 3]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [11, 20, 50, 60] [11, 20, 50, 60]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [51, 3, 45, 7, 70, 11, 51, 26, 45, 27, 19, 21] [70, 51, 51, 45, 45, 27, 26, 21, 19, 11, 7, 3]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [5, 51, 3, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [2, 2, 2, 3, 3, 3, 1, 60, 1, 69, 1, 60] [69, 60, 60, 3, 3, 3, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [2, 2, 3, 3, 3, 1, 6, 60, 1, 2, 3, 1, 2, 1] [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 6, 60]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [20, 30, 60, 30, 8, 0, 70, 80, 90, 100, 41, 110] [110, 100, 90, 80, 70, 60, 41, 30, 30, 20, 8, 0]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [2, 29, 3, 12, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 3, 12, 29]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [0, 5, 1, 20, 9, 8, 1, 12, 12, 3, 12, 5] [0, 1, 1, 3, 5, 5, 8, 9, 12, 12, 12, 20]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [11, 10, 7, 4, 1, 8, 2, 9, 6, 3, 0, 3, 6, 0] [0, 0, 1, 2, 3, 3, 4, 6, 6, 7, 8, 9, 10, 11]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [44, 45, 30, 40, 50, 60] [60, 50, 45, 44, 40, 30]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [0, 5, 20, 6, 9, 1, 12, 12] [20, 12, 12, 9, 6, 5, 1, 0]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [30, 40, 50, 40, 40, 44, 60] [60, 50, 44, 40, 40, 40, 30]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [11, 30, 20, 40, 6, 8, 60, 40, 11, 20] [6, 8, 11, 11, 20, 20, 30, 40, 40, 60]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [11, 10, 7, 4, 1, 8, 2, 9, 6, 3, 0, 3, 6, 0, 6] [0, 0, 1, 2, 3, 3, 4, 6, 6, 6, 7, 8, 9, 10, 11]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [0, 5, 3, 5, 29, 8, 1, 1, 12, 28] [29, 28, 12, 8, 5, 5, 3, 1, 1, 0]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [0, 5, 3, 6, 8, 30, 12] [30, 12, 8, 6, 5, 3, 0]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [20, 30, 30, 8, 0, 111, 70, 90, 100, 41, 110] [111, 110, 100, 90, 70, 41, 30, 30, 20, 8, 0]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [11, 30, 20, 2, 60, 2] [2, 2, 11, 20, 30, 60]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [70, 2, 2, 3, 3, 3, 1, 6, 60, 1, 2, 3, 1, 2] [70, 60, 6, 3, 3, 3, 3, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [11, 30, 20, 60, 50, 40] [11, 20, 30, 40, 50, 60]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [19, 2, 11, 21, 20, 40, 50, 60, 20] [2, 11, 19, 20, 20, 21, 40, 50, 60]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [12, 3, 20, 40, 50, 60] [60, 50, 40, 20, 12, 3]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [39, 2, 2, 3, 3, 3, 1, 2, 1, 1] [39, 3, 3, 3, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [2, 11, 21, 20, 40, 50, 60, 11, 50] [60, 50, 50, 40, 21, 20, 11, 11, 2]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [6, 0, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0] [80, 6, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [30, 80, 20, 21, 46] [80, 46, 30, 21, 20]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [0, 8, 3, 6, 8, 8, 1, 12, 12, 8] [12, 12, 8, 8, 8, 8, 6, 3, 1, 0]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [0, 3, 6, 11, 8, 1, 12, 11] [0, 1, 3, 6, 8, 11, 11, 12]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [0, 3, 26, 6, 9, 8, 1, 12, 9, 9, 12] [26, 12, 12, 9, 9, 9, 8, 6, 3, 1, 0]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [51, 3, 45, 7, 39, 11, 4, 26, 45, 45, 27, 19, 21, 4, 27, 4] [3, 4, 4, 4, 7, 11, 19, 21, 26, 27, 27, 39, 45, 45, 45, 51]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [10, 7, 4, 7, 8, 5, 2, 9, 6, 3, 0, 3, 6] [10, 9, 8, 7, 7, 6, 6, 5, 4, 3, 3, 2, 0]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 7, 3] [51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 7, 4, 3, 3]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [0, 5, 3, 6, 9, 8, 5, 12, 1, 8] [12, 9, 8, 8, 6, 5, 5, 3, 1, 0]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [0, 5, 3, 6, 8, 30, 12, 3] [0, 3, 3, 5, 6, 8, 12, 30]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4, 4] [3, 4, 4, 4, 7, 11, 19, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [30, 20, 40, 50] [50, 40, 30, 20]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [2, 2, 2, 4, 3, 1, 3, 1, 2, 1, 1, 2] [4, 3, 3, 2, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [3, 45, 7, 39, 11, 4, 26, 33, 14, 19, 21] [45, 39, 33, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [20, 30, 50, 60, 70, 80, 90, 100, 110, 100, 30, 20, 30] [110, 100, 100, 90, 80, 70, 60, 50, 30, 30, 30, 20, 20]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [30, 60] [60, 30]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [5, 61, 6, 9, 8, 1, 12, 0, 8, 9, 0, 12] [0, 0, 1, 5, 6, 8, 8, 9, 9, 12, 12, 61]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [10, 7, 4, 1, 44, 8, 5, 2, 9, 6, 3, 0] [44, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [2, 2, 2, 3, 3, 3, 1, 1, 2] [3, 3, 3, 2, 2, 2, 2, 1, 1]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [41, 30, 51, 51, 5, 20, 41, 40, 50, 60, 5] [60, 51, 51, 50, 41, 41, 40, 30, 20, 5, 5]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 0, 1] [80, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [11, 31, 40, 19, 40, 50, 29, 29] [50, 40, 40, 31, 29, 29, 19, 11]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [11, 10, 7, 4, 1, 8, 2, 9, 6, 3, 0, 3, 6, 0, 3] [11, 10, 9, 8, 7, 6, 6, 4, 3, 3, 3, 2, 1, 0, 0]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [46, 31, 40, 50, 60] [60, 50, 46, 40, 31]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [11, 30, 20, 40, 50, 100, 40, 20] [11, 20, 20, 30, 40, 40, 50, 100]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 1, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 11]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [31, 40, 40, 50, 29, 29, 12, 40, 40] [12, 29, 29, 31, 40, 40, 40, 40, 50]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [45, 30, 80, 20, 10, 60] [10, 20, 30, 45, 60, 80]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [45, 30, 20, 44, 40, 50, 60] [20, 30, 40, 44, 45, 50, 60]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [51, 3, 45, 7, 11, 4, 26, 33, 14, 19, 21, 51] [51, 51, 45, 33, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [0, 8, 3, 6, 8, 8, 1, 12, 18, 12, 8, 1] [0, 1, 1, 3, 6, 8, 8, 8, 8, 12, 12, 18]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [5, 61, 6, 9, 9, 1, 12, 0, 8, 9, 70, 12] [0, 1, 5, 6, 8, 9, 9, 9, 12, 12, 61, 70]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [0, 3, 6, 29, 8, 1, 12, 8] [29, 12, 8, 8, 6, 3, 1, 0]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [11, 30, 20, 30, 40, 50, 60, 40] [11, 20, 30, 30, 40, 40, 50, 60]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [46, 31, 40, 50, 60, 31] [31, 31, 40, 46, 50, 60]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [0, 5, 0, 5, 29, 8, 1, 1, 12, 28] [29, 28, 12, 8, 5, 5, 1, 1, 0, 0]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [45, 30, 80, 20, 21, 60, 45] [80, 60, 45, 45, 30, 21, 20]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [5, 3, 6, 8, 30, 12, 12] [3, 5, 6, 8, 12, 12, 30]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [0, 5, 3, 6, 9, 1, 5, 12] [12, 9, 6, 5, 5, 3, 1, 0]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0] [0, 1, 1, 2, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [5, 9, 3, 6, 8, 30, 12, 12] [3, 5, 6, 8, 9, 12, 12, 30]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [0, 5, 6, 9, 1, 12, 12] [12, 12, 9, 6, 5, 1, 0]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [0, 3, 6, 8, 8, 1, 12, 9, 39] [0, 1, 3, 6, 8, 8, 9, 12, 39]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [20, 30, 50, 60, 70, 80, 90, 100, 110, 100, 19, 20] [110, 100, 100, 90, 80, 70, 60, 50, 30, 20, 20, 19]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [51, 3, 45, 7, 11, 4, 26, 33, 90, 19, 22] [3, 4, 7, 11, 19, 22, 26, 33, 45, 51, 90]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [0, 5, 3, 6, 5, 9, 8, 5, 12, 1, 8] [12, 9, 8, 8, 6, 5, 5, 5, 3, 1, 0]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [61, 20, 30, 40, 61, 60] [20, 30, 40, 60, 61, 61]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [51, 0, 3, 90, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 61, 3] [90, 61, 51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 4, 3, 3, 0]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [2, 2, 2, 1, 3, 3, 3, 1, 1, 3, 2, 2, 2] [3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [51, 3, 45, 7, 11, 26, 33, 14, 19, 21, 51] [51, 51, 45, 33, 26, 21, 19, 14, 11, 7, 3]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [51, 3, 45, 7, 39, 11, 4, 9, 33, 14, 19, 21] [51, 45, 39, 33, 21, 19, 14, 11, 9, 7, 4, 3]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [2, 2, 2, 3, 3, 3, 1, 1, 2, 2, 3] [1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [20, 30, 30, 8, 70, 0, 111, 70, 90, 100, 41, 110, 0] [111, 110, 100, 90, 70, 70, 41, 30, 30, 20, 8, 0, 0]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [2, 2, 19, 15, 3, 1, 6, 60, 1, 2, 3, 1, 2, 1, 6] [60, 19, 15, 6, 6, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [30, 40, 50, 40, 40, 59, 44] [59, 50, 44, 40, 40, 40, 30]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [0, 5, 3, 20, 9, 8, 1, 12, 12, 7, 3] [0, 1, 3, 3, 5, 7, 8, 9, 12, 12, 20]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [0, 15, 5, 3, 6, 9, 1, 5, 12, 5, 1] [0, 1, 1, 3, 5, 5, 5, 6, 9, 12, 15]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [30, 31, 20, 40, 50] [50, 40, 31, 30, 20]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [11, 39, 31, 40, 41, 40, 29, 29] [41, 40, 40, 39, 31, 29, 29, 11]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [51, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4] [4, 4, 7, 11, 19, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [2, 2, 2, 12, 3, 1, 3, 44, 1, 1, 2] [44, 12, 3, 3, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [12, 30, 20, 40, 6, 60, 40, 11, 20] [60, 40, 40, 30, 20, 20, 12, 11, 6]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [51, 26, 3, 45, 7, 11, 26, 33, 14, 19, 21, 51] [51, 51, 45, 33, 26, 26, 21, 19, 14, 11, 7, 3]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [51, 3, 45, 7, 11, 26, 33, 14, 19, 21, 51, 14, 3] [51, 51, 45, 33, 26, 21, 19, 14, 14, 11, 7, 3, 3]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [51, 3, 45, 7, 39, 11, 4, 26, 69, 45, 27, 19, 21, 69] [69, 69, 51, 45, 45, 39, 27, 26, 21, 19, 11, 7, 4, 3]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [51, 3, 45, 7, 11, 4, 26, 33, 14, 6, 21] [51, 45, 33, 26, 21, 14, 11, 7, 6, 4, 3]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [29, 3, 6, 28, 8, 1, 12, 6] [1, 3, 6, 6, 8, 12, 28, 29]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [0, 15, 5, 10, 3, 6, 9, 1, 5, 5, 1] [0, 1, 1, 3, 5, 5, 5, 6, 9, 10, 15]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [6, 0, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 1, 0, 0, 0] [80, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [20, 81, 30, 50, 60, 70, 80, 90, 50, 110, 100, 30, 20, 30, 30] [110, 100, 90, 81, 80, 70, 60, 50, 50, 30, 30, 30, 30, 20, 20]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [0, 3, 6, 9, 8, 1, 12, 2, 2] [12, 9, 8, 6, 3, 2, 2, 1, 0]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [11, 31, 40, 40, 50, 0, 29] [50, 40, 40, 31, 29, 11, 0]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [20, 30, 40, 18, 61, 60] [61, 60, 40, 30, 20, 18]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [11, 80, 30, 20, 40, 50, 60, 20] [11, 20, 20, 30, 40, 50, 60, 80]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [0, 5, 3, 6, 10, 9, 29, 8, 1, 12, 28, 12, 3, 1] [0, 1, 1, 3, 3, 5, 6, 8, 9, 10, 12, 12, 28, 29]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [51, 3, 45, 39, 11, 33, 15, 27, 26, 19, 21] [51, 45, 39, 33, 27, 26, 21, 19, 15, 11, 3]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [51, 3, 45, 7, 39, 11, 4, 26, 45, 45, 27, 19, 21, 4, 27, 26] [3, 4, 4, 7, 11, 19, 21, 26, 26, 27, 27, 39, 45, 45, 45, 51]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [11, 20, 30, 40, 50, 60] [11, 20, 30, 40, 50, 60]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [0, 5, 3, 20, 2, 9, 8, 1, 12, 12, 7, 3] [0, 1, 2, 3, 3, 5, 7, 8, 9, 12, 12, 20]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [0, 14, 8, 3, 6, 8, 8, 1, 12, 12, 8] [14, 12, 12, 8, 8, 8, 8, 6, 3, 1, 0]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [59, 10, 20, 30, 40, 50, 60, 10] [10, 10, 20, 30, 40, 50, 59, 60]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [0, 5, 3, 6, 10, 9, 90, 8, 1, 12, 28, 12, 1] [0, 1, 1, 3, 5, 6, 8, 9, 10, 12, 12, 28, 90]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [11, 20, 40, 50, 60, 40] [11, 20, 40, 40, 50, 60]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [0, 5, 3, 6, 29, 9, 29, 8, 1, 12, 28, 12, 1, 3] [0, 1, 1, 3, 3, 5, 6, 8, 9, 12, 12, 28, 29, 29]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [20, 30, 18, 61, 60, 20] [61, 60, 30, 20, 20, 18]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [70, 51, 3, 45, 39, 11, 33, 15, 27, 26, 19, 21] [3, 11, 15, 19, 21, 26, 27, 33, 39, 45, 51, 70]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [5, 51, 3, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19, 39] [51, 45, 39, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [46, 40, 50, 60] [60, 50, 46, 40]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [11, 6, 60] [6, 11, 60]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [12, 30, 20, 60, 50, 40, 60] [60, 60, 50, 40, 30, 20, 12]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [20, 30, 19, 40, 40, 61, 60] [61, 60, 40, 40, 30, 20, 19]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [0, 3, 6, 9, 8, 1, 12, 10, 9] [0, 1, 3, 6, 8, 9, 9, 10, 12]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [30, 20, 50] [50, 30, 20]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [8, 2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 4, 2] [8, 4, 4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [39, 2, 2, 3, 3, 3, 1, 2, 1] [39, 3, 3, 3, 2, 2, 2, 1, 1]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [51, 3, 45, 39, 11, 33, 16, 15, 27, 26, 19, 20] [3, 11, 15, 16, 19, 20, 26, 27, 33, 39, 45, 51]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [11, 10, 7, 4, 1, 8, 2, 9, 6, 2, 0, 3, 6, 0, 6] [0, 0, 1, 2, 2, 3, 4, 6, 6, 6, 7, 8, 9, 10, 11]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 0, 5, 3, 6, 8, 8, 1, 12, 12, 8] [0, 1, 1, 3, 5, 6, 8, 8, 8, 12, 12]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [3, 6, 8, 1, 1, 12, 6] [1, 1, 3, 6, 6, 8, 12]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [0, 5, 3, 6, 9, 29, 8, 1, 12, 28, 5] [0, 1, 3, 5, 5, 6, 8, 9, 12, 28, 29]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [51, 3, 45, 7, 39, 11, 4, 26, 27, 19, 21, 4, 39] [51, 45, 39, 39, 27, 26, 21, 19, 11, 7, 4, 4, 3]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [51, 3, 45, 7, 39, 11, 4, 26, 12, 33, 14, 27, 19, 21, 7] [51, 45, 39, 33, 27, 26, 21, 19, 14, 12, 11, 7, 7, 4, 3]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [1, 70, 2, 2, 3, 3, 3, 1, 6, 60, 1, 2, 3, 1, 2] [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 6, 60, 70]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [2, 29, 3, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 3, 29]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [5, 33, 51, 3, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19, 33] [51, 45, 39, 33, 33, 33, 26, 21, 19, 19, 18, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [0, 5, 3, 6, 9, 29, 8, 1, 12, 28, 5, 9] [0, 1, 3, 5, 5, 6, 8, 9, 9, 12, 28, 29]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [45, 30, 80, 21, 60] [21, 30, 45, 60, 80]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [3, 45, 7, 39, 11, 4, 26, 33, 14, 19, 21, 33] [45, 39, 33, 33, 26, 21, 19, 14, 11, 7, 4, 3]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [20, 30, 19, 40, 61] [19, 20, 30, 40, 61]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 61, 7, 3] [61, 51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 7, 4, 3, 3]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [51, 3, 45, 7, 11, 26, 33, 14, 19, 51, 14, 3, 7] [51, 51, 45, 33, 26, 19, 14, 14, 11, 7, 7, 3, 3]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [46, 40, 50, 60, 81, 31, 31] [31, 31, 40, 46, 50, 60, 81]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [3, 6, 11, 8, 1, 12, 11] [12, 11, 11, 8, 6, 3, 1]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [5, 3, 20, 9, 8, 1, 12, 12, 7, 3] [20, 12, 12, 9, 8, 7, 5, 3, 3, 1]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [51, 3, 45, 7, 32, 11, 26, 33, 14, 19, 51, 14, 3, 26] [3, 3, 7, 11, 14, 14, 19, 26, 26, 32, 33, 45, 51, 51]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [2, 2, 2, 10, 3, 3, 8, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3, 3, 8, 10]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [0, 3, 6, 9, 8, 8, 1, 12, 9, 9, 12] [12, 12, 9, 9, 9, 8, 8, 6, 3, 1, 0]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [0, 8, 3, 6, 8, 8, 1, 18, 12, 8, 1] [0, 1, 1, 3, 6, 8, 8, 8, 8, 12, 18]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [10, 7, 4, 1, 44, 8, 5, 11, 2, 9, 6, 3, 0, 44] [44, 44, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [0, 81, 5, 29, 8, 1, 1, 12] [81, 29, 12, 8, 5, 1, 1, 0]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 1, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 11]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [5, 3, 6, 9, 8, 9, 1, 12, 0] [0, 1, 3, 5, 6, 8, 9, 9, 12]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [51, 3, 46, 7, 39, 11, 4, 26, 45, 45, 27, 19, 21, 4, 27, 4] [3, 4, 4, 4, 7, 11, 19, 21, 26, 27, 27, 39, 45, 45, 46, 51]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [2, 2, 2, 4, 3, 1, 3, 1, 1, 1, 3, 1, 2] [4, 3, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1, 1]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [60, 20, 40, 6, 8, 60, 40, 11, 20] [60, 60, 40, 40, 20, 20, 11, 8, 6]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [5, 3, 6, 9, 1, 12] [1, 3, 5, 6, 9, 12]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 3, 6, 6] [10, 9, 8, 7, 6, 6, 6, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [39, 11, 30, 20, 30, 40, 50, 60, 40] [11, 20, 30, 30, 39, 40, 40, 50, 60]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [11, 30, 50, 20, 50, 9, 11] [50, 50, 30, 20, 11, 11, 9]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 3, 15, 6, 0, 3] [0, 0, 1, 2, 3, 3, 3, 4, 5, 6, 6, 7, 8, 9, 10, 15]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [51, 3, 45, 29, 19, 39, 11, 15, 27, 19, 21] [51, 45, 39, 29, 27, 21, 19, 19, 15, 11, 3]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [11, 21, 20, 51, 40, 50, 60] [11, 20, 21, 40, 50, 51, 60]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [20, 30, 40, 10, 60] [60, 40, 30, 20, 10]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [51, 3, 45, 7, 11, 4, 26, 33, 14, 19, 21, 4] [3, 4, 4, 7, 11, 14, 19, 21, 26, 33, 45, 51]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [51, 3, 45, 29, 19, 39, 11, 15, 27, 19] [51, 45, 39, 29, 27, 19, 19, 15, 11, 3]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [0, 0, 1, 1, 1] [0, 0, 1, 1, 1]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [46, 31, 40, 50, 60, 31, 31] [31, 31, 31, 40, 46, 50, 60]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [0, 5, 3, 6, 10, 9, 29, 8, 1, 12, 50, 12, 1] [0, 1, 1, 3, 5, 6, 8, 9, 10, 12, 12, 29, 50]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [0, 5, 2, 6, 9, 29, 8, 1, 12, 28, 5, 9, 9, 8] [29, 28, 12, 9, 9, 9, 8, 8, 6, 5, 5, 2, 1, 0]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [39, 2, 2, 2, 3, 3, 1, 2, 1, 39] [39, 39, 3, 3, 2, 2, 2, 2, 1, 1]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [0, 5, 20, 1, 6, 9, 1, 12, 12] [20, 12, 12, 9, 6, 5, 1, 1, 0]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [0, 5, 3, 6, 4, 9, 8, 1, 12, 12, 3, 12, 6] [12, 12, 12, 9, 8, 6, 6, 5, 4, 3, 3, 1, 0]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [2, 2, 2, 3, 3, 3, 1, 1, 1, 81, 1] [1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 81]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [51, 3, 45, 7, 70, 11, 51, 26, 45, 27, 19, 27, 21] [70, 51, 51, 45, 45, 27, 27, 26, 21, 19, 11, 7, 3]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [5, 51, 3, 45, 7, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 7, 5, 4, 3]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [11, 10, 30, 60] [10, 11, 30, 60]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [51, 0, 3, 90, 44, 7, 39, 11, 4, 26, 14, 27, 19, 21, 61, 3] [90, 61, 51, 44, 39, 27, 26, 21, 19, 14, 11, 7, 4, 3, 3, 0]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [70, 51, 3, 45, 39, 11, 33, 15, 27, 26, 19, 59, 21] [3, 11, 15, 19, 21, 26, 27, 33, 39, 45, 51, 59, 70]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [30, 20, 40, 51, 30] [51, 40, 30, 30, 20]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [51, 3, 45, 3, 7, 39, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 39, 33, 26, 21, 19, 19, 18, 14, 7, 4, 3, 3]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [51, 3, 45, 39, 11, 33, 15, 27, 11, 18, 21, 15] [51, 45, 39, 33, 27, 21, 18, 15, 15, 11, 11, 3]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [51, 8, 3, 45, 7, 39, 11, 33, 14, 27, 19, 21] [51, 45, 39, 33, 27, 21, 19, 14, 11, 8, 7, 3]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [51, 26, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 39, 33, 26, 26, 21, 19, 19, 18, 14, 11, 7, 4]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [60, 20, 40, 6, 8, 60, 40, 11, 20, 20] [60, 60, 40, 40, 20, 20, 20, 11, 8, 6]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [70, 51, 3, 4, 45, 39, 11, 33, 15, 27, 26, 19, 21] [3, 4, 11, 15, 19, 21, 26, 27, 33, 39, 45, 51, 70]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [51, 4, 45, 7, 70, 11, 51, 26, 45, 27, 19, 21] [70, 51, 51, 45, 45, 27, 26, 21, 19, 11, 7, 4]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [51, 8, 3, 45, 7, 39, 33, 14, 27, 19, 21] [51, 45, 39, 33, 27, 21, 19, 14, 8, 7, 3]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [0, 3, 26, 6, 9, 8, 1, 9, 12, 9, 9, 79, 12] [79, 26, 12, 12, 9, 9, 9, 9, 8, 6, 3, 1, 0]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [2, 2, 2, 3, 3, 1, 60, 1, 69, 1, 60] [69, 60, 60, 3, 3, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [15, 51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4] [3, 4, 4, 7, 11, 15, 19, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [0, 5, 3, 6, 9, 29, 8, 1, 28, 28] [29, 28, 28, 9, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [51, 3, 45, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 61, 7, 3, 3] [61, 51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 7, 7, 4, 3, 3, 3]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [51, 3, 45, 39, 11, 33, 15, 27, 26, 19, 15] [51, 45, 39, 33, 27, 26, 19, 15, 15, 11, 3]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [0, 3, 2, 6, 29, 8, 1] [0, 1, 2, 3, 6, 8, 29]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 80]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [10, 7, 4, 1, 44, 8, 5, 11, 2, 9, 6, 3, 0, 44, 0] [44, 44, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [7, 0, 3, 26, 6, 9, 8, 1, 12, 9, 9, 12] [0, 1, 3, 6, 7, 8, 9, 9, 9, 12, 12, 26]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [2, 2, 19, 15, 3, 1, 6, 60, 2, 1, 2, 3, 1, 2, 2, 6] [60, 19, 15, 6, 6, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [2, 2, 2, 3, 32, 3, 3, 1, 60, 1, 2, 2, 1] [1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 32, 60]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [51, 3, 45, 39, 11, 4, 26, 33, 14, 27, 19, 21] [51, 45, 39, 33, 27, 26, 21, 19, 14, 11, 4, 3]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [11, 10, 7, 4, 1, 8, 2, 9, 6, 3, 26, 4, 0, 3, 6, 0, 6] [0, 0, 1, 2, 3, 3, 4, 4, 6, 6, 6, 7, 8, 9, 10, 11, 26]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [1, 0, 5, 3, 6, 8, 8, 1, 12, 12, 29, 8] [0, 1, 1, 3, 5, 6, 8, 8, 8, 12, 12, 29]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [12, 3, 20, 40, 61, 2, 50, 60, 2] [61, 60, 50, 40, 20, 12, 3, 2, 2]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [2, 2, 2, 3, 32, 3, 3, 1, 60, 1, 2, 2, 1, 2] [60, 32, 3, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [0, 3, 6, 29, 20, 1, 12, 29] [0, 1, 3, 6, 12, 20, 29, 29]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [51, 45, 7, 39, 11, 4, 26, 45, 27, 19, 21, 4, 27] [51, 45, 45, 39, 27, 27, 26, 21, 19, 11, 7, 4, 4]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [20, 30, 60, 30, 50, 70, 80, 100, 41] [20, 30, 30, 41, 50, 60, 70, 80, 100]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [6, 0, 0, 0, 22, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [80, 22, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [12, 3, 20, 40, 61, 2, 50, 60, 2, 3] [2, 2, 3, 3, 12, 20, 40, 50, 60, 61]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [0, 3, 11, 6, 29, 8, 1, 12] [29, 12, 11, 8, 6, 3, 1, 0]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [0, 5, 3, 6, 9, 51, 8, 1, 12, 12, 3] [0, 1, 3, 3, 5, 6, 8, 9, 12, 12, 51]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [45, 30, 20, 39, 27, 60] [20, 27, 30, 39, 45, 60]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [51, 90, 3, 46, 7, 39, 11, 4, 26, 45, 45, 27, 19, 39, 27, 4] [3, 4, 4, 7, 11, 19, 26, 27, 27, 39, 39, 45, 45, 46, 51, 90]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [29, 3, 6, 18, 8, 1, 12] [1, 3, 6, 8, 12, 18, 29]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [11, 11, 30, 20, 40, 30, 50, 30] [11, 11, 20, 30, 30, 30, 40, 50]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 0] [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [11, 80, 20, 40, 50, 60, 20] [11, 20, 20, 40, 50, 60, 80]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [2, 2, 4, 3, 1, 3, 1, 1, 1, 27, 3] [1, 1, 1, 1, 2, 2, 3, 3, 3, 4, 27]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [51, 3, 45, 7, 39, 11, 4, 12, 26, 45, 27, 19, 21, 4, 4] [3, 4, 4, 4, 7, 11, 12, 19, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [11, 20, 40, 50, 39, 60, 40] [11, 20, 39, 40, 40, 50, 60]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [3, 45, 7, 70, 11, 51, 26, 45, 27, 19, 27, 21] [70, 51, 45, 45, 27, 27, 26, 21, 19, 11, 7, 3]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [11, 30, 20, 39, 50, 60, 40] [11, 20, 30, 39, 40, 50, 60]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [5, 51, 3, 45, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19, 45] [51, 45, 45, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [30, 80, 19, 21, 46] [80, 46, 30, 21, 19]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [51, 3, 45, 7, 39, 11, 4, 26, 45, 45, 27, 4, 21, 4, 27, 4] [3, 4, 4, 4, 4, 7, 11, 21, 26, 27, 27, 39, 45, 45, 45, 51]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [3, 45, 7, 16, 70, 11, 51, 26, 45, 27, 12, 18, 27, 21] [70, 51, 45, 45, 27, 27, 26, 21, 18, 16, 12, 11, 7, 3]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [51, 8, 3, 45, 7, 39, 11, 18, 14, 27, 19, 21] [51, 45, 39, 27, 21, 19, 18, 14, 11, 8, 7, 3]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [5, 6, 9, 8, 1, 12, 0, 8, 9, 0, 12, 9] [12, 12, 9, 9, 9, 8, 8, 6, 5, 1, 0, 0]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [2, 2, 2, 3, 11, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 2, 2, 3, 11]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [0, 5, 3, 6, 4, 9, 39, 8, 1, 12, 12, 3, 12, 31] [0, 1, 3, 3, 4, 5, 6, 8, 9, 12, 12, 12, 31, 39]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [29, 3, 6, 28, 8, 1, 12] [1, 3, 6, 8, 12, 28, 29]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [11, 20, 40, 50, 100, 40, 20] [11, 20, 20, 40, 40, 50, 100]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [3, 45, 18, 7, 39, 11, 4, 26, 33, 14, 19, 21] [45, 39, 33, 26, 21, 19, 18, 14, 11, 7, 4, 3]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [20, 60, 30, 50, 70, 80, 100, 41, 110] [110, 100, 80, 70, 60, 50, 41, 30, 20]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [45, 30, 20, 39, 60] [20, 30, 39, 45, 60]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [20, 30, 50, 60, 70, 90, 100, 110, 100, 30, 20, 30] [110, 100, 100, 90, 70, 60, 50, 30, 30, 30, 20, 20]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [11, 80, 45, 30, 20, 40, 50, 60, 20] [11, 20, 20, 30, 40, 45, 50, 60, 80]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [51, 3, 45, 32, 11, 26, 33, 14, 19, 51, 14, 3, 26] [3, 3, 11, 14, 14, 19, 26, 26, 32, 33, 45, 51, 51]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1] [1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [7, 3, 26, 6, 9, 8, 1, 12, 9, 9, 12] [1, 3, 6, 7, 8, 9, 9, 9, 12, 12, 26]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [51, 3, 34, 45, 7, 39, 11, 4, 26, 33, 111, 19, 21, 45] [111, 51, 45, 45, 39, 34, 33, 26, 21, 19, 11, 7, 4, 3]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [39, 2, 9, 39, 2, 3, 3, 3, 1, 2, 2, 1, 1] [39, 39, 9, 3, 3, 3, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [20, 30, 60, 30, 8, 0, 70, 80, 90, 100, 110, 100] [110, 100, 100, 90, 80, 70, 60, 30, 30, 20, 8, 0]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [30, 28, 50, 20, 50, 9] [9, 20, 28, 30, 50, 50]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [51, 3, 45, 7, 70, 11, 51, 26, 27, 19, 27, 21] [70, 51, 51, 45, 27, 27, 26, 21, 19, 11, 7, 3]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [5, 9, 5, 3, 6, 8, 30, 12, 12] [3, 5, 5, 6, 8, 9, 12, 12, 30]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [60, 20, 40, 6, 60, 11, 20, 20] [60, 60, 40, 20, 20, 20, 11, 6]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [41, 11, 31, 20, 33, 50, 60, 11] [60, 50, 41, 33, 31, 20, 11, 11]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [7, 0, 18, 6, 3, 6, 9, 1, 12, 12] [0, 1, 3, 6, 6, 7, 9, 12, 12, 18]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [70, 51, 3, 45, 38, 11, 33, 15, 27, 26, 19, 59, 21] [3, 11, 15, 19, 21, 26, 27, 33, 38, 45, 51, 59, 70]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [20, 61, 30, 19, 38, 61] [19, 20, 30, 38, 61, 61]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [51, 3, 0, 7, 70, 39, 11, 4, 26, 33, 14, 27, 21, 7, 3, 27] [70, 51, 39, 33, 27, 27, 26, 21, 14, 11, 7, 7, 4, 3, 3, 0]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [3, 45, 17, 7, 39, 11, 4, 26, 10, 33, 14, 19, 21] [45, 39, 33, 26, 21, 19, 17, 14, 11, 10, 7, 4, 3]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [11, 40, 40, 50, 29, 29, 11] [50, 40, 40, 29, 29, 11, 11]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 80]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [3, 20, 40, 61, 2, 50, 60, 2, 20] [2, 2, 3, 20, 20, 40, 50, 60, 61]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [30, 81, 19, 21, 47, 47] [19, 21, 30, 47, 47, 81]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [0, 5, 3, 7, 9, 0, 1, 12, 12, 1, 7] [0, 0, 1, 1, 3, 5, 7, 7, 9, 12, 12]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [0, 5, 3, 6, 9, 8, 1, 17, 12, 12] [17, 12, 12, 9, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [20, 30, 60, 30, 50, 70, 80, 42, 100, 41] [20, 30, 30, 41, 42, 50, 60, 70, 80, 100]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [3, 2, 2, 4, 3, 1, 3, 1, 8, 1, 1] [8, 4, 3, 3, 3, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [0, 3, 26, 26, 9, 8, 1, 9, 12, 9, 9, 79, 12] [79, 26, 26, 12, 12, 9, 9, 9, 9, 8, 3, 1, 0]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [11, 39, 31, 40, 40, 29, 29] [40, 40, 39, 31, 29, 29, 11]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [10, 11, 7, 4, 1, 44, 8, 5, 12, 2, 40, 6, 3, 0] [44, 40, 12, 11, 10, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [20, 30, 60, 30, 61, 50, 70, 80, 42, 100, 41, 50] [100, 80, 70, 61, 60, 50, 50, 42, 41, 30, 30, 20]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [10, 70, 20, 30, 41, 40, 70, 60, 41] [10, 20, 30, 40, 41, 41, 60, 70, 70]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [2, 29, 3, 1, 0, 1, 2, 1, 1] [0, 1, 1, 1, 1, 2, 2, 3, 29]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [12, 3, 20, 40, 61, 69, 50, 16, 2] [69, 61, 50, 40, 20, 16, 12, 3, 2]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [2, 2, 4, 3, 1, 3, 1, 2, 1, 1, 2] [4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [3, 45, 7, 39, 11, 4, 26, 33, 14, 11, 19, 21, 33] [45, 39, 33, 33, 26, 21, 19, 14, 11, 11, 7, 4, 3]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [70, 51, 3, 4, 45, 39, 11, 15, 27, 26, 19, 21] [3, 4, 11, 15, 19, 21, 26, 27, 39, 45, 51, 70]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [2, 2, 4, 3, 1, 3, 1, 2, 1, 1, 10, 2] [10, 4, 3, 3, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [0, 5, 3, 6, 29, 81, 29, 8, 1, 12, 28, 12, 1, 3] [0, 1, 1, 3, 3, 5, 6, 8, 12, 12, 28, 29, 29, 81]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [11, 10, 7, 4, 1, 8, 2, 9, 6, 3, 0, 3, 6, 6, 0] [0, 0, 1, 2, 3, 3, 4, 6, 6, 6, 7, 8, 9, 10, 11]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [10, 20, 30, 40, 60, 9, 9] [9, 9, 10, 20, 30, 40, 60]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [11, 20, 40, 50, 38, 100, 40] [11, 20, 38, 40, 40, 50, 100]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [2, 2, 19, 15, 3, 1, 3, 6, 60, 1, 2, 3, 1, 2, 1, 6, 3] [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 6, 6, 15, 19, 60]
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [5, 3, 6, 4, 9, 12] [3, 4, 5, 6, 9, 12]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [70, 2, 2, 3, 3, 3, 1, 6, 60, 1, 2, 1, 2] [70, 60, 6, 3, 3, 3, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [51, 3, 7, 39, 11, 4, 26, 33, 14, 27, 19, 21, 61, 7, 3, 3] [61, 51, 39, 33, 27, 26, 21, 19, 14, 11, 7, 7, 4, 3, 3, 3]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [3, 45, 7, 39, 11, 4, 26, 33, 14, 19, 21, 3] [45, 39, 33, 26, 21, 19, 14, 11, 7, 4, 3, 3]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [31, 1, 40, 26, 60, 31] [60, 40, 31, 31, 26, 1]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [8, 2, 2, 2, 4, 3, 1, 3, 2, 1, 1, 2, 2] [8, 4, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [20, 62, 61, 19, 38, 61, 61] [19, 20, 38, 61, 61, 61, 62]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [0, 3, 6, 9, 9, 1, 12, 2, 2] [12, 9, 9, 6, 3, 2, 2, 1, 0]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [5, 51, 3, 45, 7, 7, 39, 11, 4, 26, 18, 33, 14, 19, 21, 19, 14] [3, 4, 5, 7, 7, 11, 14, 14, 18, 19, 19, 21, 26, 33, 39, 45, 51]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [20, 30, 60, 30, 50, 70, 100, 41, 20] [100, 70, 60, 50, 41, 30, 30, 20, 20]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [45, 2, 2, 3, 3, 3, 1, 1, 1, 2] [1, 1, 1, 2, 2, 2, 3, 3, 3, 45]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [51, 3, 45, 7, 17, 26, 33, 90, 19, 22, 22] [3, 7, 17, 19, 22, 22, 26, 33, 45, 51, 90]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [60, 20, 40, 6, 60, 29, 19, 20, 20] [60, 60, 40, 29, 20, 20, 20, 19, 6]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [70, 51, 3, 4, 45, 39, 11, 15, 27, 26, 19, 21, 4] [70, 51, 45, 39, 27, 26, 21, 19, 15, 11, 4, 4, 3]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [11, 80, 30, 20, 40, 50, 60, 20, 11] [80, 60, 50, 40, 30, 20, 20, 11, 11]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [0, 3, 6, 9, 8, 1, 12, 1, 3] [0, 1, 1, 3, 3, 6, 8, 9, 12]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [20, 30, 60, 30, 50, 70, 80, 100, 30] [100, 80, 70, 60, 50, 30, 30, 30, 20]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 61]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [11, 30, 20, 2, 60, 2, 30] [2, 2, 11, 20, 30, 30, 60]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [10, 7, 4, 7, 8, 5, 2, 9, 7, 6, 3, 0, 3, 6] [10, 9, 8, 7, 7, 7, 6, 6, 5, 4, 3, 3, 2, 0]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [15, 51, 3, 45, 7, 39, 11, 4, 26, 45, 27, 18, 21, 4] [3, 4, 4, 7, 11, 15, 18, 21, 26, 27, 39, 45, 45, 51]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [20, 30, 60, 30, 50, 70, 80, 100, 41, 30] [100, 80, 70, 60, 50, 41, 30, 30, 30, 20]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [0, 5, 3, 6, 4, 9, 39, 8, 1, 12, 12, 3, 12, 31, 31] [0, 1, 3, 3, 4, 5, 6, 8, 9, 12, 12, 12, 31, 31, 39]
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [20, 2, 60, 2] [60, 20, 2, 2]
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [0, 5, 3, 6, 10, 9, 29, 8, 1, 12, 28, 12, 4, 1, 29, 29] [0, 1, 1, 3, 4, 5, 6, 8, 9, 10, 12, 12, 28, 29, 29, 29]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [51, 8, 3, 45, 7, 39, 11, 18, 14, 14, 27, 19, 28, 21] [51, 45, 39, 28, 27, 21, 19, 18, 14, 14, 11, 8, 7, 3]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [51, 3, 45, 39, 11, 33, 16, 15, 27, 26, 19, 20, 46, 39] [51, 46, 45, 39, 39, 33, 27, 26, 20, 19, 16, 15, 11, 3]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [30, 20, 31, 40, 50, 60, 40, 30] [60, 50, 40, 40, 31, 30, 30, 20]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [39, 2, 2, 51, 3, 3, 1, 1, 2, 1, 3] [51, 39, 3, 3, 3, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [2, 2, 69, 2, 3, 12, 1, 0, 1, 2, 1] [0, 1, 1, 1, 2, 2, 2, 2, 3, 12, 69]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [32, 3, 6, 9, 8, 9, 1, 12, 0] [32, 12, 9, 9, 8, 6, 3, 1, 0]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [2, 2, 2, 3, 3, 3, 1, 1, 1, 2, 1] [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [3, 45, 7, 39, 11, 5, 4, 26, 33, 14, 21] [45, 39, 33, 26, 21, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [51, 3, 45, 7, 28, 4, 26, 33, 14, 19, 21, 51] [51, 51, 45, 33, 28, 26, 21, 19, 14, 7, 4, 3]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [30, 28, 50, 20, 50] [50, 50, 30, 28, 20]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [51, 45, 7, 39, 11, 4, 45, 27, 19, 21, 4] [4, 4, 7, 11, 19, 21, 27, 39, 45, 45, 51]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [2, 2, 2, 10, 3, 3, 8, 33, 11, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3, 3, 8, 10, 11, 33]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [0, 3, 0, 6, 29, 20, 1, 12] [29, 20, 12, 6, 3, 1, 0, 0]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [1, 0, 5, 3, 6, 8, 8, 9, 45, 12, 12, 8] [0, 1, 3, 5, 6, 8, 8, 8, 9, 12, 12, 45]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [0, 0, 1, 0, 1, 0] [1, 1, 0, 0, 0, 0]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [51, 3, 45, 7, 39, 11, 4, 26, 27, 19, 21, 4, 38, 3] [51, 45, 39, 38, 27, 26, 21, 19, 11, 7, 4, 4, 3, 3]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [20, 62, 61, 19, 38, 61, 61, 19] [19, 19, 20, 38, 61, 61, 61, 62]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [30, 5, 20, 10, 50, 60] [60, 50, 30, 20, 10, 5]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [0, 5, 1, 2, 20, 9, 8, 1, 12, 12, 3, 12, 5] [0, 1, 1, 2, 3, 5, 5, 8, 9, 12, 12, 12, 20]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [5, 14, 9, 3, 6, 8, 30, 13, 12] [3, 5, 6, 8, 9, 12, 13, 14, 30]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [2, 2, 3, 3, 1, 1, 70, 1, 3, 1] [1, 1, 1, 1, 2, 2, 3, 3, 3, 70]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [2, 2, 2, 10, 3, 3, 3, 1, 1, 1, 1] [1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 10]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [20, 30, 60, 30, 50, 50, 70, 100, 41, 20] [100, 70, 60, 50, 50, 41, 30, 30, 20, 20]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [0, 5, 3, 6, 4, 9, 39, 9, 1, 12, 12, 3, 12, 31] [0, 1, 3, 3, 4, 5, 6, 9, 9, 12, 12, 12, 31, 39]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [49, 30, 40, 50, 60, 40] [30, 40, 40, 49, 50, 60]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [2, 2, 2, 3, 16, 3, 1, 1, 1, 2, 1] [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 16]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [5, 61, 6, 9, 1, 12, 0, 8, 9, 0, 12] [0, 0, 1, 5, 6, 8, 9, 9, 12, 12, 61]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [51, 3, 45, 7, 39, 11, 4, 26, 4, 14, 27, 19, 21] [51, 45, 39, 27, 26, 21, 19, 14, 11, 7, 4, 4, 3]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [20, 70, 30, 50, 60, 70, 80, 90, 100, 69, 110, 69, 70] [110, 100, 90, 80, 70, 70, 70, 69, 69, 60, 50, 30, 20]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [0, 5, 28, 3, 7, 9, 1, 12, 1, 12, 9] [0, 1, 1, 3, 5, 7, 9, 9, 12, 12, 28]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [2, 0, 5, 1, 20, 9, 8, 1, 12, 12, 3, 12, 5] [0, 1, 1, 2, 3, 5, 5, 8, 9, 12, 12, 12, 20]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [8, 2, 2, 2, 4, 3, 3, 1, 3, 2, 1, 1, 1, 2, 2, 8] [8, 8, 4, 3, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [0, 3, 6, 29, 21, 1, 12] [29, 21, 12, 6, 3, 1, 0]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [11, 80, 30, 20, 40, 50, 60, 20, 12] [11, 12, 20, 20, 30, 40, 50, 60, 80]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [11, 30, 50, 20, 50, 9, 11, 11, 30] [9, 11, 11, 11, 20, 30, 30, 50, 50]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [5, 0, 3, 6, 9, 8, 27, 1, 12, 1] [27, 12, 9, 8, 6, 5, 3, 1, 1, 0]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [51, 3, 45, 7, 17, 26, 33, 90, 19, 22, 6, 22] [3, 6, 7, 17, 19, 22, 22, 26, 33, 45, 51, 90]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [11, 31, 40, 50, 29, 29] [50, 40, 31, 29, 29, 11]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [45, 30, 20, 40, 80, 50, 79, 60] [20, 30, 40, 45, 50, 60, 79, 80]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [20, 39, 50, 60, 70, 80, 90, 100, 69, 110, 50] [110, 100, 90, 80, 70, 69, 60, 50, 50, 39, 20]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [2, 2, 2, 3, 3, 3, 1, 1, 4, 1, 3] [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [51, 3, 45, 7, 39, 4, 26, 4, 14, 27, 19, 21] [51, 45, 39, 27, 26, 21, 19, 14, 7, 4, 4, 3]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [10, 7, 4, 1, 44, 9, 5, 2, 9, 6, 3, 0, 5] [0, 1, 2, 3, 4, 5, 5, 6, 7, 9, 9, 10, 44]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [5, 61, 6, 9, 9, 1, 12, 0, 9, 70, 12] [0, 1, 5, 6, 9, 9, 9, 12, 12, 61, 70]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [45, 30, 5, 20, 50, 60] [5, 20, 30, 45, 50, 60]
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [39, 2, 2, 3, 3, 3, 1, 2, 29, 1, 1] [39, 29, 3, 3, 3, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [2, 2, 2, 10, 3, 3, 3, 1, 1, 1, 3] [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 10]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [5, 3, 7, 9, 1, 12, 28, 12] [1, 3, 5, 7, 9, 12, 12, 28]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [11, 50, 9, 50, 9, 11] [50, 50, 11, 11, 9, 9]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [5, 3, 7, 9, 0, 1, 12, 12] [0, 1, 3, 5, 7, 9, 12, 12]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [0, 3, 6, 29, 2, 1, 12, 8] [29, 12, 8, 6, 3, 2, 1, 0]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [11, 38, 40, 50, 100, 40, 20] [11, 20, 38, 40, 40, 50, 100]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [51, 3, 45, 7, 39, 11, 33, 15, 19, 21] [51, 45, 39, 33, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [11, 10, 7, 11, 4, 1, 8, 2, 9, 6, 2, 0, 3, 6, 0, 6] [0, 0, 1, 2, 2, 3, 4, 6, 6, 6, 7, 8, 9, 10, 11, 11]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [0, 5, 3, 7, 9, 0, 1, 12, 11] [0, 0, 1, 3, 5, 7, 9, 11, 12]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [20, 5, 2, 6, 9, 29, 8, 1, 12, 28, 5, 9, 9, 8] [29, 28, 20, 12, 9, 9, 9, 8, 8, 6, 5, 5, 2, 1]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [10, 7, 4, 7, 8, 5, 2, 9, 6, 3, 0, 3, 6, 6] [10, 9, 8, 7, 7, 6, 6, 6, 5, 4, 3, 3, 2, 0]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [11, 10, 7, 4, 1, 8, 50, 2, 6, 6, 3, 0, 3, 6, 0, 6] [0, 0, 1, 2, 3, 3, 4, 6, 6, 6, 6, 7, 8, 10, 11, 50]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [30, 20, 31, 40, 50, 60, 40, 30, 30] [60, 50, 40, 40, 31, 30, 30, 30, 20]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [5, 51, 3, 45, 7, 39, 40, 11, 4, 26, 18, 33, 14, 19, 21, 19] [51, 45, 40, 39, 33, 26, 21, 19, 19, 18, 14, 11, 7, 5, 4, 3]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [4294967295] [4294967295]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [4294967295, 4294967295, 4294967295, 4294967295, 4294967295] [4294967295, 4294967295, 4294967295, 4294967295, 4294967295]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [4294967295, 1, 2, 3, 4] [1, 2, 3, 4, 4294967295]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [1, 2, 3, 4, 4294967295] [4294967295, 4, 3, 2, 1]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [4294967295, 1, 2, 3] [4294967295, 3, 2, 1]
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 2, 3, 4294967295] [4294967295, 3, 2, 1]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [9223372036854775807] [9223372036854775807]
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [1, 1, 1, 1, 1] [1, 1, 1, 1, 1]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [0, 0, 0, 0, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [21, 10, 20, 30, 40, 50, 60] [10, 20, 21, 30, 40, 50, 60]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 80] [110, 100, 90, 80, 80, 70, 60, 50, 40, 30, 20, 10]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 21, 27] [51, 45, 39, 33, 27, 27, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [51, 3, 45, 33, 7, 39, 11, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 19, 19, 15, 11, 7, 3]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 1] [10, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [11, 30, 21, 50, 40, 60] [11, 21, 30, 40, 50, 60]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [0, 5, 3, 6, 9, 8, 1, 12, 6] [12, 9, 8, 6, 6, 5, 3, 1, 0]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [0, 5, 3, 6, 9, 8, 8, 1, 9] [0, 1, 3, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [10, 20, 30, 40, 50, 70, 80, 90, 100, 110, 90, 100] [110, 100, 100, 90, 90, 80, 70, 50, 40, 30, 20, 10]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 39, 27, 19, 21, 39] [3, 6, 7, 11, 15, 19, 21, 27, 33, 33, 39, 39, 39, 45, 51]
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [52, 3, 45, 33, 7, 39, 11, 33, 15, 27, 19, 21, 19, 33] [3, 7, 11, 15, 19, 19, 21, 27, 33, 33, 33, 39, 45, 52]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [0, 5, 52, 3, 6, 9, 8, 8, 1, 9] [0, 1, 3, 5, 6, 8, 8, 9, 9, 52]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [11, 30, 20, 40, 50, 60, 40, 40] [11, 20, 30, 40, 40, 40, 50, 60]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [11, 30, 20, 40, 60, 40, 40] [11, 20, 30, 40, 40, 40, 60]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [10, 15, 4, 1, 8, 5, 2, 9, 6, 3, 0] [15, 10, 9, 8, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [20, 30, 40, 21, 50, 60, 10, 60] [60, 60, 50, 40, 30, 21, 20, 10]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [0, 5, 3, 6, 5, 9, 8, 1, 12] [12, 9, 8, 6, 5, 5, 3, 1, 0]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [10, 7, 4, 1, 8, 5, 2, 9, 6, 20, 0] [20, 10, 9, 8, 7, 6, 5, 4, 2, 1, 0]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [0, 5, 3, 6, 9, 8, 1, 12, 3] [0, 1, 3, 3, 5, 6, 8, 9, 12]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [11, 30, 20, 6, 40, 60] [6, 11, 20, 30, 40, 60]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [0, 5, 3, 6, 19, 8, 1, 12] [19, 12, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [21, 10, 20, 30, 0, 40, 50, 60] [0, 10, 20, 21, 30, 40, 50, 60]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [51, 3, 45, 7, 90, 11, 33, 15, 27, 19, 21] [90, 51, 45, 33, 27, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [0, 5, 3, 6, 9, 8, 8, 1, 2, 9] [0, 1, 2, 3, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [10, 15, 4, 1, 8, 2, 9, 6, 3, 0] [15, 10, 9, 8, 6, 4, 3, 2, 1, 0]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [10, 7, 4, 1, 8, 5, 2, 9, 6, 20, 0, 6] [20, 10, 9, 8, 7, 6, 6, 5, 4, 2, 1, 0]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [0, 5, 4, 6, 9, 8, 8, 1, 9] [0, 1, 4, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [11, 70, 50, 40, 60] [11, 40, 50, 60, 70]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [2, 3, 4, 5, 6, 7, 8, 9, 0, 8] [9, 8, 8, 7, 6, 5, 4, 3, 2, 0]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [12, 30, 20, 20, 40, 50, 60, 40, 40] [60, 50, 40, 40, 40, 30, 20, 20, 12]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [10, 20, 30, 40, 50, 60, 80, 90, 100, 110, 80] [110, 100, 90, 80, 80, 60, 50, 40, 30, 20, 10]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [20, 30, 40, 21, 50, 60, 10, 60, 60] [60, 60, 60, 50, 40, 30, 21, 20, 10]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [11, 29, 20, 40, 50, 60] [11, 20, 29, 40, 50, 60]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 0, 0, 0, 0, 0, 90, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [90, 19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [52, 3, 45, 33, 39, 11, 33, 15, 27, 19, 21, 19, 33, 21] [3, 11, 15, 19, 19, 21, 21, 27, 33, 33, 33, 39, 45, 52]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19] [2, 3, 7, 11, 15, 19, 27, 33, 39, 45, 51]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [3, 11, 30, 20, 40, 60, 33, 40] [3, 11, 20, 30, 33, 40, 40, 60]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [2, 51, 3, 9, 45, 8, 39, 11, 33, 15, 27, 19] [2, 3, 8, 9, 11, 15, 19, 27, 33, 39, 45, 51]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [2, 2, 2, 70, 3, 3, 3, 1, 1, 2] [70, 3, 3, 3, 2, 2, 2, 2, 1, 1]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [21, 10, 20, 30, 0, 40, 50, 12, 60] [0, 10, 12, 20, 21, 30, 40, 50, 60]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [21, 10, 20, 30, 0, 40, 50, 60, 0] [0, 0, 10, 20, 21, 30, 40, 50, 60]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [5, 3, 6, 9, 8, 8, 1, 9] [9, 9, 8, 8, 6, 5, 3, 1]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [15, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110] [15, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [21, 10, 20, 30, 0, 40, 50, 12, 60, 10, 10] [0, 10, 10, 10, 12, 20, 21, 30, 40, 50, 60]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [3, 11, 30, 20, 15, 60, 33, 33, 40, 15] [60, 40, 33, 33, 30, 20, 15, 15, 11, 3]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [2, 2, 2, 3, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 3, 3]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [21, 10, 30, 0, 40, 50, 60, 0] [0, 0, 10, 21, 30, 40, 50, 60]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [10, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0] [20, 10, 9, 8, 7, 6, 5, 4, 3, 1, 0]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [51, 45, 7, 90, 11, 33, 15, 27, 19, 21] [90, 51, 45, 33, 27, 21, 19, 15, 11, 7]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 51] [2, 3, 7, 11, 15, 19, 27, 33, 39, 45, 51, 51]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [10, 15, 4, 3, 1, 8, 5, 2, 9, 6, 3, 0] [15, 10, 9, 8, 6, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [10, 15, 4, 1, 3, 8, 2, 9, 6, 3, 0] [15, 10, 9, 8, 6, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 4, 27, 19, 21, 39] [3, 4, 6, 7, 11, 15, 19, 21, 27, 33, 33, 39, 39, 45, 51]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [2, 2, 2, 3, 3, 3, 1, 1] [1, 1, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [11, 29, 30, 20, 50, 40, 60] [11, 20, 29, 30, 40, 50, 60]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [60, 2, 2, 3, 3, 1, 1, 1, 1] [1, 1, 1, 1, 2, 2, 3, 3, 60]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [11, 30, 20, 40, 50, 60, 40, 40, 11] [60, 50, 40, 40, 40, 30, 20, 11, 11]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [2, 51, 3, 45, 7, 39, 11, 33, 5, 15, 27, 19] [2, 3, 5, 7, 11, 15, 19, 27, 33, 39, 45, 51]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [11, 30, 20, 10, 40, 50] [10, 11, 20, 30, 40, 50]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [10, 7, 4, 1, 8, 5, 2, 9, 6, 20, 0, 6, 9] [0, 1, 2, 4, 5, 6, 6, 7, 8, 9, 9, 10, 20]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [11, 30, 20, 50, 40] [11, 20, 30, 40, 50]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [11, 30, 20, 10, 40, 50, 30] [10, 11, 20, 30, 30, 40, 50]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [2, 3, 4, 5, 6, 7, 9, 0, 8] [9, 8, 7, 6, 5, 4, 3, 2, 0]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [2, 2, 70, 3, 3, 3, 1, 1, 2] [70, 3, 3, 3, 2, 2, 2, 1, 1]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [21, 10, 20, 30, 60, 0, 40, 50, 12, 60, 10, 10] [0, 10, 10, 10, 12, 20, 21, 30, 40, 50, 60, 60]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [51, 3, 45, 33, 7, 39, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 19, 19, 15, 7, 3]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [1, 0, 0, 0, 0, 90, 0, 0, 0, 0, 0, 0, 0, 19, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 90]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [11, 12, 30, 20, 10, 40, 50, 30, 40] [10, 11, 12, 20, 30, 30, 40, 40, 50]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [15, 20, 30, 40, 50, 60, 70, 80, 90, 100] [15, 20, 30, 40, 50, 60, 70, 80, 90, 100]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [11, 30, 20, 50, 40, 40] [11, 20, 30, 40, 40, 50]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [30, 10, 40, 50, 30, 11] [10, 11, 30, 30, 40, 50]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [10, 15, 4, 1, 8, 2, 9, 3, 0] [15, 10, 9, 8, 4, 3, 2, 1, 0]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [11, 20, 39, 50, 30] [11, 20, 30, 39, 50]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [10, 15, 4, 3, 1, 8, 5, 2, 9, 3, 0] [15, 10, 9, 8, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [0, 5, 52, 3, 6, 9, 8, 8, 9] [0, 3, 5, 6, 8, 8, 9, 9, 52]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [10, 30, 20, 30, 40, 50, 60, 80, 90, 100, 110, 80, 21, 100] [110, 100, 100, 90, 80, 80, 60, 50, 40, 30, 30, 21, 20, 10]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 39, 2, 27, 19, 21, 39] [2, 3, 6, 7, 11, 15, 19, 21, 27, 33, 33, 39, 39, 39, 45, 51]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [10, 30, 20, 40, 50, 60] [60, 50, 40, 30, 20, 10]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [10, 30, 20, 30, 40, 50, 60, 80, 90, 100, 110, 79, 21, 100] [110, 100, 100, 90, 80, 79, 60, 50, 40, 30, 30, 21, 20, 10]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [2, 2, 2, 3, 3, 3, 1, 0, 1] [0, 1, 1, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [11, 20, 50, 30] [11, 20, 30, 50]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 27] [51, 45, 39, 33, 27, 27, 19, 15, 11, 7, 3]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [51, 3, 45, 33, 7, 39, 11, 33, 40, 27, 19, 21, 19] [51, 45, 40, 39, 33, 33, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [11, 50, 11, 30] [11, 11, 30, 50]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [1, 0, 0, 0, 0, 90, 0, 0, 29, 0, 0, 0, 0, 19, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 29, 90]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [1, 0, 0, 0, 0, 0, 90, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 90]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [0, 5, 3, 6, 9, 8, 1, 12, 6, 9] [0, 1, 3, 5, 6, 6, 8, 9, 9, 12]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [52, 3, 45, 33, 39, 11, 33, 15, 26, 19, 21, 19, 33, 21] [3, 11, 15, 19, 19, 21, 21, 26, 33, 33, 33, 39, 45, 52]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [0, 11, 5, 20, 6, 9, 8, 1, 12, 6, 9] [0, 1, 5, 6, 6, 8, 9, 9, 11, 12, 20]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [11, 15, 4, 1, 8, 2, 9, 3, 0] [0, 1, 2, 3, 4, 8, 9, 11, 15]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [6, 51, 3, 45, 33, 7, 39, 11, 33, 8, 15, 39, 2, 27, 19, 21, 39] [2, 3, 6, 7, 8, 11, 15, 19, 21, 27, 33, 33, 39, 39, 39, 45, 51]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [11, 30, 20, 50, 59] [59, 50, 30, 20, 11]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [0, 5, 4, 7, 9, 8, 8, 1, 9] [0, 1, 4, 5, 7, 8, 8, 9, 9]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [51, 45, 7, 90, 11, 33, 15, 27, 19, 21, 19] [90, 51, 45, 33, 27, 21, 19, 19, 15, 11, 7]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [11, 20, 52, 50, 30] [11, 20, 30, 50, 52]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [11, 2, 50, 40, 60] [2, 11, 40, 50, 60]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [11, 30, 20, 40, 50, 60, 40, 40, 11, 60] [11, 11, 20, 30, 40, 40, 40, 50, 60, 60]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 39, 27, 19, 21, 39, 19] [3, 6, 7, 11, 15, 19, 19, 21, 27, 33, 33, 39, 39, 39, 45, 51]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [11, 30, 40, 50, 40] [11, 30, 40, 40, 50]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 19, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 33]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [10, 7, 4, 3, 1, 8, 5, 2, 9, 6, 3, 0] [10, 9, 8, 7, 6, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [10, 7, 1, 8, 5, 2, 9, 6, 0, 6] [10, 9, 8, 7, 6, 6, 5, 2, 1, 0]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [51, 45, 7, 90, 33, 27, 19, 11] [90, 51, 45, 33, 27, 19, 11, 7]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [2, 11, 29, 20, 40, 50, 60] [60, 50, 40, 29, 20, 11, 2]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 11, 110] [110, 100, 90, 80, 70, 60, 50, 40, 30, 20, 11, 10]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [28, 2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 51] [2, 3, 7, 11, 15, 19, 27, 28, 33, 39, 45, 51, 51]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [21, 10, 20, 30, 0, 40, 50, 12, 60, 60] [0, 10, 12, 20, 21, 30, 40, 50, 60, 60]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [11, 29, 40, 50, 60] [11, 29, 40, 50, 60]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [11, 30, 20, 40, 50, 60, 60] [11, 20, 30, 40, 50, 60, 60]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [51, 3, 45, 33, 7, 39, 11, 50, 33, 40, 27, 19, 21, 19, 33, 51] [51, 51, 50, 45, 40, 39, 33, 33, 33, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [11, 12, 30, 20, 10, 40, 50, 51, 30, 40] [10, 11, 12, 20, 30, 30, 40, 40, 50, 51]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [11, 30, 20, 40, 60, 40, 40, 11, 30] [11, 11, 20, 30, 30, 40, 40, 40, 60]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [21, 10, 20, 30, 0, 40, 50, 60, 61] [61, 60, 50, 40, 30, 21, 20, 10, 0]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [11, 12, 20, 10, 80, 40, 50, 30, 40] [10, 11, 12, 20, 30, 40, 40, 50, 80]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [10, 7, 4, 1, 8, 5, 2, 9, 6, 3, 0, 8] [10, 9, 8, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [50, 3, 45, 33, 7, 39, 33, 15, 27, 19, 21, 19, 15] [3, 7, 15, 15, 19, 19, 21, 27, 33, 33, 39, 45, 50]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [51, 3, 45, 33, 10, 7, 39, 11, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 19, 19, 15, 11, 10, 7, 3]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [6, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [0, 5, 3, 6, 3, 9, 8, 1, 12, 6, 9, 3] [0, 1, 3, 3, 3, 5, 6, 6, 8, 9, 9, 12]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [1, 0, 0, 0, 0, 90, 0, 0, 0, 60, 0, 0, 0, 0, 19, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 60, 90]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [1, 0, 0, 0, 0, 90, 0, 0, 29, 0, 0, 0, 0, 19, 1, 0, 1] [90, 29, 19, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [11, 20, 50] [11, 20, 50]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 27, 15] [51, 45, 39, 33, 27, 27, 19, 15, 15, 11, 7, 3]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [30, 40, 21, 50, 60, 10, 60] [60, 60, 50, 40, 30, 21, 10]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [33, 0, 5, 3, 6, 9, 8, 8, 1, 9, 3] [33, 9, 9, 8, 8, 6, 5, 3, 3, 1, 0]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [0, 5, 52, 3, 52, 9, 8, 8, 9] [0, 3, 5, 8, 8, 9, 9, 52, 52]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [11, 15, 4, 1, 2, 9, 3, 0] [0, 1, 2, 3, 4, 9, 11, 15]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [1, 51, 3, 45, 7, 39, 11, 33, 27, 19] [51, 45, 39, 33, 27, 19, 11, 7, 3, 1]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 33, 0, 19, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 30, 33]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [10, 7, 5, 1, 8, 5, 2, 9, 6, 3, 0] [10, 9, 8, 7, 6, 5, 5, 3, 2, 1, 0]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 19, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 33, 33]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [19, 6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 4, 27, 19, 79, 21, 39] [79, 51, 45, 39, 39, 33, 33, 27, 21, 19, 19, 15, 11, 7, 6, 4, 3]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [0, 5, 4, 6, 9, 8, 8, 1, 9, 0] [9, 9, 8, 8, 6, 5, 4, 1, 0, 0]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [0, 5, 3, 6, 19, 8, 12, 8, 8] [19, 12, 8, 8, 8, 6, 5, 3, 0]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [10, 7, 4, 1, 8, 5, 1, 9, 6, 20, 0] [20, 10, 9, 8, 7, 6, 5, 4, 1, 1, 0]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [33, 0, 5, 3, 6, 9, 8, 8, 1, 9, 3, 9] [33, 9, 9, 9, 8, 8, 6, 5, 3, 3, 1, 0]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [2, 51, 3, 45, 39, 11, 33, 5, 15, 27, 19] [2, 3, 5, 11, 15, 19, 27, 33, 39, 45, 51]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 19, 0, 1, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 33]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [10, 6, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0] [20, 10, 9, 8, 7, 6, 6, 5, 4, 3, 1, 0]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [0, 11, 9, 5, 20, 6, 8, 1, 12, 6, 9] [0, 1, 5, 6, 6, 8, 9, 9, 11, 12, 20]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [0, 5, 3, 6, 9, 8, 8, 1, 9, 6] [9, 9, 8, 8, 6, 6, 5, 3, 1, 0]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [10, 20, 29, 40, 50, 60, 15, 70, 80, 90, 100, 110, 80] [110, 100, 90, 80, 80, 70, 60, 50, 40, 29, 20, 15, 10]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [2, 2, 2, 3, 3, 3, 3, 1, 1] [1, 1, 2, 2, 2, 3, 3, 3, 3]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [5, 3, 6, 9, 8, 1, 12, 5, 6, 9] [12, 9, 9, 8, 6, 6, 5, 5, 3, 1]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [80, 45, 7, 90, 33, 27, 19, 11, 7] [7, 7, 11, 19, 27, 33, 45, 80, 90]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 51, 51] [2, 3, 7, 11, 15, 19, 27, 33, 39, 45, 51, 51, 51]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [10, 6, 7, 4, 8, 5, 3, 9, 6, 20, 0] [20, 10, 9, 8, 7, 6, 6, 5, 4, 3, 0]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [12, 40, 30, 20, 20, 40, 50, 60, 40, 40] [60, 50, 40, 40, 40, 40, 30, 20, 20, 12]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [0, 5, 3, 6, 9, 8, 8, 7, 1, 9] [0, 1, 3, 5, 6, 7, 8, 8, 9, 9]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [80, 90, 91, 45, 7, 90, 33, 27, 19, 11, 7] [7, 7, 11, 19, 27, 33, 45, 80, 90, 90, 91]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [70, 5, 3, 6, 9, 8, 1, 12] [70, 12, 9, 8, 6, 5, 3, 1]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [30, 10, 40, 50, 30, 11, 10] [50, 40, 30, 30, 11, 10, 10]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [51, 3, 45, 10, 7, 39, 11, 33, 15, 27, 19, 39, 19] [51, 45, 39, 39, 33, 27, 19, 19, 15, 11, 10, 7, 3]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [1, 10, 15, 8, 4, 3, 1, 8, 5, 2, 9, 3, 0] [0, 1, 1, 2, 3, 3, 4, 5, 8, 8, 9, 10, 15]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [0, 11, 5, 20, 6, 9, 8, 1, 12, 6, 9, 0] [20, 12, 11, 9, 9, 8, 6, 6, 5, 1, 0, 0]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [80, 45, 7, 90, 33, 27, 19, 11, 7, 27] [7, 7, 11, 19, 27, 27, 33, 45, 80, 90]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [50, 3, 45, 33, 7, 39, 33, 15, 38, 27, 19, 21, 19, 15] [3, 7, 15, 15, 19, 19, 21, 27, 33, 33, 38, 39, 45, 50]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [5, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 20] [5, 10, 20, 20, 30, 40, 50, 60, 70, 80, 90, 100]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [0, 5, 4, 6, 9, 8, 28, 8, 1, 9] [0, 1, 4, 5, 6, 8, 8, 9, 9, 28]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [2, 2, 2, 8, 3, 3, 3, 1, 0] [8, 3, 3, 3, 2, 2, 2, 1, 0]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [40, 11, 30, 40, 50, 60] [60, 50, 40, 40, 30, 11]
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [51, 3, 45, 33, 10, 20, 7, 39, 11, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 20, 19, 19, 15, 11, 10, 7, 3]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [0, 5, 4, 6, 9, 8, 8, 1, 9, 4] [9, 9, 8, 8, 6, 5, 4, 4, 1, 0]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [0, 5, 4, 6, 9, 8, 8, 1, 9, 0, 9] [0, 0, 1, 4, 5, 6, 8, 8, 9, 9, 9]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [2, 10, 15, 4, 3, 1, 8, 5, 2, 9, 6, 3, 0] [15, 10, 9, 8, 6, 5, 4, 3, 3, 2, 2, 1, 0]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [10, 15, 4, 1, 15, 8, 5, 2, 9, 6, 3, 0, 5] [0, 1, 2, 3, 4, 5, 5, 6, 8, 9, 10, 15, 15]
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [11, 30, 38, 20, 50, 40, 60] [11, 20, 30, 38, 40, 50, 60]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [10, 8, 15, 4, 1, 8, 2, 9, 6, 3, 0, 6] [15, 10, 9, 8, 8, 6, 6, 4, 3, 2, 1, 0]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [51, 45, 7, 90, 91, 33, 27, 19, 11] [91, 90, 51, 45, 33, 27, 19, 11, 7]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [0, 5, 4, 6, 9, 8, 8, 2, 9] [0, 2, 4, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [40, 11, 30, 40, 50, 60, 50] [60, 50, 50, 40, 40, 30, 11]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [51, 3, 45, 7, 39, 11, 33, 15, 27, 27] [51, 45, 39, 33, 27, 27, 15, 11, 7, 3]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [21, 10, 21, 30, 0, 40, 50, 60, 0] [0, 0, 10, 21, 21, 30, 40, 50, 60]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [11, 30, 20, 10, 40, 50, 30, 11] [50, 40, 30, 30, 20, 11, 11, 10]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [51, 3, 45, 33, 7, 11, 33, 40, 27, 19, 21, 19, 45] [51, 45, 45, 40, 33, 33, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [2, 2, 2, 4, 3, 3, 3, 3, 1, 1] [1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 7] [2, 3, 7, 7, 11, 15, 19, 27, 33, 39, 45, 51]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [51, 3, 45, 39, 33, 15, 27, 27, 33] [51, 45, 39, 33, 33, 27, 27, 15, 3]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [7, 0, 39, 5, 52, 3, 6, 9, 8, 8, 1, 9] [52, 39, 9, 9, 8, 8, 7, 6, 5, 3, 1, 0]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [51, 3, 45, 33, 7, 39, 11, 33, 15, 27, 21, 19, 33] [51, 45, 39, 33, 33, 33, 27, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [8, 2, 3, 4, 5, 6, 7, 8, 9, 1, 0] [9, 8, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [10, 7, 8, 4, 1, 8, 5, 2, 9, 6, 3, 0] [10, 9, 8, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [2, 2, 2, 4, 3, 3, 3, 1, 1] [1, 1, 2, 2, 2, 3, 3, 3, 4]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [51, 3, 45, 33, 7, 39, 11, 33, 15, 27, 21, 19] [51, 45, 39, 33, 33, 27, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [2, 2, 2, 4, 3, 3, 3, 3, 1] [1, 2, 2, 2, 3, 3, 3, 3, 4]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 19, 0, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 19]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [2, 11, 29, 20, 40] [40, 29, 20, 11, 2]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [10, 15, 4, 3, 1, 8, 5, 2, 9, 3, 0, 10] [15, 10, 10, 9, 8, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [10, 70, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0] [70, 20, 10, 9, 8, 7, 6, 5, 4, 3, 1, 0]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [50, 3, 45, 33, 7, 39, 28, 33, 38, 27, 19, 21, 19, 15] [3, 7, 15, 19, 19, 21, 27, 28, 33, 33, 38, 39, 45, 50]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [11, 30, 20, 40, 60, 40, 40, 11, 30, 40] [11, 11, 20, 30, 30, 40, 40, 40, 40, 60]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [10, 6, 7, 4, 8, 5, 3, 9, 6, 0] [10, 9, 8, 7, 6, 6, 5, 4, 3, 0]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [11, 30, 27, 20, 50, 40] [11, 20, 27, 30, 40, 50]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 39] [2, 3, 7, 11, 15, 19, 27, 33, 39, 39, 45, 51]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 27, 7] [51, 45, 39, 33, 27, 27, 19, 15, 11, 7, 7, 3]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [51, 3, 45, 33, 7, 39, 11, 51, 33, 40, 27, 32, 19, 21, 19, 33, 51] [51, 51, 51, 45, 40, 39, 33, 33, 33, 32, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [5, 70, 50, 40, 60] [5, 40, 50, 60, 70]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [0, 5, 4, 6, 9, 8, 8, 1, 9, 9] [0, 1, 4, 5, 6, 8, 8, 9, 9, 9]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [51, 3, 45, 33, 7, 39, 14, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 19, 19, 15, 14, 7, 3]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [2, 11, 29, 20, 40, 11] [2, 11, 11, 20, 29, 40]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [11, 12, 30, 10, 40, 50, 30, 40, 40] [10, 11, 12, 30, 30, 40, 40, 40, 50]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [2, 2, 2, 8, 3, 3, 3, 1, 0, 0, 2] [8, 3, 3, 3, 2, 2, 2, 2, 1, 0, 0]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [3, 33, 0, 5, 3, 6, 9, 8, 8, 1, 9, 3] [33, 9, 9, 8, 8, 6, 5, 3, 3, 3, 1, 0]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 100, 27, 27] [100, 51, 45, 39, 33, 27, 27, 27, 19, 15, 11, 7, 3]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [2, 11, 20, 40] [40, 20, 11, 2]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [10, 7, 3, 1, 8, 5, 2, 9, 6, 20, 0, 6] [20, 10, 9, 8, 7, 6, 6, 5, 3, 2, 1, 0]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [2, 110, 3, 45, 7, 11, 39, 11, 33, 15, 27, 19, 39] [2, 3, 7, 11, 11, 15, 19, 27, 33, 39, 39, 45, 110]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [2, 51, 3, 45, 46, 39, 11, 33, 5, 15, 27, 19] [2, 3, 5, 11, 15, 19, 27, 33, 39, 45, 46, 51]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [10, 7, 4, 1, 8, 5, 2, 9, 6, 80, 0] [80, 10, 9, 8, 7, 6, 5, 4, 2, 1, 0]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [50, 2, 45, 33, 7, 39, 33, 15, 38, 27, 19, 21, 19, 15] [2, 7, 15, 15, 19, 19, 21, 27, 33, 33, 38, 39, 45, 50]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [11, 30, 20, 40, 60, 8, 40, 40, 11, 30] [8, 11, 11, 20, 30, 30, 40, 40, 40, 60]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [2, 51, 3, 45, 8, 39, 11, 33, 15, 27, 19, 51] [2, 3, 8, 11, 15, 19, 27, 33, 39, 45, 51, 51]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [6, 0, 5, 4, 6, 9, 8, 8, 1, 9, 9, 1] [0, 1, 1, 4, 5, 6, 6, 8, 8, 9, 9, 9]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [51, 3, 45, 33, 7, 39, 11, 33, 40, 27, 19, 21, 19, 33] [51, 45, 40, 39, 33, 33, 33, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [2, 3, 45, 30, 46, 39, 11, 33, 5, 15, 27, 19] [2, 3, 5, 11, 15, 19, 27, 30, 33, 39, 45, 46]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [50, 3, 45, 33, 7, 39, 33, 15, 38, 27, 19, 21, 19, 15, 19] [3, 7, 15, 15, 19, 19, 19, 21, 27, 33, 33, 38, 39, 45, 50]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 39, 27, 19, 21, 39, 33, 39] [3, 6, 7, 11, 15, 19, 21, 27, 33, 33, 33, 39, 39, 39, 39, 45, 51]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [2, 2, 27, 2, 3, 3, 3, 1, 0, 1, 3] [0, 1, 1, 2, 2, 2, 3, 3, 3, 3, 27]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 10, 14, 8, 4, 3, 1, 8, 5, 5, 2, 9, 3, 0] [0, 1, 1, 2, 3, 3, 4, 5, 5, 8, 8, 9, 10, 14]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [2, 3, 4, 5, 6, 7, 8, 9, 1, 0, 7] [0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 9]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [15, 20, 80, 30, 40, 50, 60, 70, 80, 90, 100, 110] [15, 20, 30, 40, 50, 60, 70, 80, 80, 90, 100, 110]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [20, 30, 40, 21, 60, 10, 60] [60, 60, 40, 30, 21, 20, 10]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [10, 7, 90, 4, 1, 8, 5, 2, 9, 6, 20, 0, 6, 9] [0, 1, 2, 4, 5, 6, 6, 7, 8, 9, 9, 10, 20, 90]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [5, 70, 50, 7, 40, 60] [5, 7, 40, 50, 60, 70]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 10]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [10, 20, 30, 0, 40, 50, 12, 60, 60] [60, 60, 50, 40, 30, 20, 12, 10, 0]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [10, 8, 4, 1, 8, 2, 9, 6, 3, 39, 6, 10] [39, 10, 10, 9, 8, 8, 6, 6, 4, 3, 2, 1]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [11, 15, 4, 1, 8, 9, 3, 0] [0, 1, 3, 4, 8, 9, 11, 15]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 18, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 18, 33]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [2, 110, 3, 45, 45, 7, 11, 39, 11, 33, 15, 27, 19, 39] [2, 3, 7, 11, 11, 15, 19, 27, 33, 39, 39, 45, 45, 110]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [50, 3, 45, 40, 7, 39, 28, 33, 38, 27, 19, 21, 19, 15] [3, 7, 15, 19, 19, 21, 27, 28, 33, 38, 39, 40, 45, 50]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [1, 0, 0, 0, 0, 90, 0, 0, 0, 0, 0, 0, 0, 19, 1, 0, 19, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 19, 90]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [1, 0, 0, 0, 0, 80, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 80]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [51, 3, 45, 7, 11, 33, 15, 27, 19, 27, 15, 3] [51, 45, 33, 27, 27, 19, 15, 15, 11, 7, 3, 3]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [10, 15, 4, 1, 3, 8, 2, 9, 3, 0, 2] [15, 10, 9, 8, 4, 3, 3, 2, 2, 1, 0]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [15, 20, 80, 30, 40, 50, 60, 70, 90, 100, 110] [15, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [5, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 20, 20] [5, 10, 20, 20, 20, 30, 40, 50, 60, 70, 80, 90, 100]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [2, 2, 2, 14, 3, 3, 1, 1] [1, 1, 2, 2, 2, 3, 3, 14]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [2, 2, 2, 14, 3, 3, 27, 1] [1, 2, 2, 2, 3, 3, 14, 27]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [5, 70, 50, 40, 3] [70, 50, 40, 5, 3]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [0, 5, 4, 7, 9, 8, 8, 1, 9, 0] [9, 9, 8, 8, 7, 5, 4, 1, 0, 0]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [30, 10, 40, 79, 30, 11, 10] [79, 40, 30, 30, 11, 10, 10]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [1, 10, 15, 8, 4, 3, 1, 8, 5, 9, 3, 0] [0, 1, 1, 3, 3, 4, 5, 8, 8, 9, 10, 15]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [10, 7, 5, 1, 8, 2, 9, 6, 3, 0] [10, 9, 8, 7, 6, 5, 3, 2, 1, 0]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 19, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 19]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [30, 40, 21, 50, 10, 60] [60, 50, 40, 30, 21, 10]
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [2, 51, 3, 45, 7, 39, 11, 5, 15, 27, 19] [2, 3, 5, 7, 11, 15, 19, 27, 39, 45, 51]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [14, 20, 80, 30, 40, 50, 60, 70, 90, 100, 110] [110, 100, 90, 80, 70, 60, 50, 40, 30, 20, 14]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [11, 30, 20, 40, 40, 40, 11, 30, 40] [11, 11, 20, 30, 30, 40, 40, 40, 40]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [15, 20, 80, 30, 40, 50, 60, 70, 90, 19, 100, 110] [15, 19, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [5, 4, 6, 9, 8, 8, 1, 9, 4] [1, 4, 4, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [11, 30, 20, 40, 50, 60, 40, 11] [60, 50, 40, 40, 30, 20, 11, 11]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [90, 1, 10, 15, 8, 4, 3, 1, 8, 5, 9, 3, 0] [90, 15, 10, 9, 8, 8, 5, 4, 3, 3, 1, 1, 0]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [1, 10, 14, 8, 4, 3, 5, 8, 5, 5, 2, 9, 3, 0] [0, 1, 2, 3, 3, 4, 5, 5, 5, 8, 8, 9, 10, 14]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [10, 20, 30, 40, 50, 60, 70, 80, 90, 100] [100, 90, 80, 70, 60, 50, 40, 30, 20, 10]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [51, 3, 40, 45, 7, 39, 11, 33, 15, 27, 27, 39] [51, 45, 40, 39, 39, 33, 27, 27, 15, 11, 7, 3]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [11, 30, 61, 20, 50, 40, 60, 20] [11, 20, 20, 30, 40, 50, 60, 61]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [51, 3, 45, 33, 7, 39, 11, 51, 33, 40, 27, 32, 19, 21, 19, 51] [51, 51, 51, 45, 40, 39, 33, 33, 32, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [2, 27, 2, 3, 3, 3, 1, 0, 1, 3, 3] [0, 1, 1, 2, 2, 3, 3, 3, 3, 3, 27]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [10, 70, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0, 10] [70, 20, 10, 10, 9, 8, 7, 6, 5, 4, 3, 1, 0]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [0, 5, 4, 6, 9, 8, 8, 1, 9, 9, 8, 5] [0, 1, 4, 5, 5, 6, 8, 8, 8, 9, 9, 9]
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [33, 0, 5, 3, 9, 8, 8, 1, 9, 3] [33, 9, 9, 8, 8, 5, 3, 3, 1, 0]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [28, 2, 51, 3, 45, 7, 39, 11, 33, 15, 27, 51] [2, 3, 7, 11, 15, 27, 28, 33, 39, 45, 51, 51]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [2, 3, 45, 30, 46, 28, 39, 11, 33, 5, 15, 27, 19] [2, 3, 5, 11, 15, 19, 27, 28, 30, 33, 39, 45, 46]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 19, 0, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 19]
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [7, 10, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0] [0, 1, 3, 4, 5, 6, 7, 7, 8, 9, 10, 20]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 10]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [10, 20, 29, 40, 50, 60, 15, 71, 80, 90, 100, 110, 80] [110, 100, 90, 80, 80, 71, 60, 50, 40, 29, 20, 15, 10]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [10, 6, 7, 4, 8, 5, 3, 6, 20, 0] [20, 10, 8, 7, 6, 6, 5, 4, 3, 0]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [51, 19, 3, 45, 33, 10, 7, 39, 33, 45, 33, 15, 27, 19, 21, 19] [51, 45, 45, 39, 33, 33, 33, 27, 21, 19, 19, 19, 15, 10, 7, 3]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [80, 45, 7, 90, 33, 27, 19, 11, 7, 27, 7] [7, 7, 7, 11, 19, 27, 27, 33, 45, 80, 90]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [10, 1, 20, 30, 40, 50, 60] [60, 50, 40, 30, 20, 10, 1]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [51, 21, 3, 45, 33, 7, 39, 14, 33, 15, 27, 19, 21, 19] [51, 45, 39, 33, 33, 27, 21, 21, 19, 19, 15, 14, 7, 3]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [11, 12, 30, 10, 40, 50, 30, 40, 40, 30] [10, 11, 12, 30, 30, 30, 40, 40, 40, 50]
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [6, 0, 4, 4, 6, 9, 8, 8, 1, 9, 9, 1, 9] [0, 1, 1, 4, 4, 6, 6, 8, 8, 9, 9, 9, 9]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [90, 2, 2, 3, 3, 3, 1, 1] [1, 1, 2, 2, 3, 3, 3, 90]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [21, 10, 20, 79, 0, 50, 40, 50, 12, 60, 10, 50] [0, 10, 10, 12, 20, 21, 40, 50, 50, 50, 60, 79]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [0, 5, 4, 6, 9, 8, 8, 1, 9, 1] [0, 1, 1, 4, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [61, 51, 3, 45, 8, 39, 11, 33, 15, 27, 40, 19, 51] [61, 51, 51, 45, 40, 39, 33, 27, 19, 15, 11, 8, 3]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [10, 15, 4, 5, 1, 15, 8, 5, 2, 9, 6, 3, 0] [15, 15, 10, 9, 8, 6, 5, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [0, 5, 4, 6, 9, 8, 8, 1, 9, 1, 8] [9, 9, 8, 8, 8, 6, 5, 4, 1, 1, 0]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [51, 3, 45, 33, 7, 21, 11, 51, 33, 40, 27, 32, 19, 21, 19, 33, 51, 3] [51, 51, 51, 45, 40, 33, 33, 33, 32, 27, 21, 21, 19, 19, 11, 7, 3, 3]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [10, 15, 4, 1, 15, 8, 16, 5, 2, 9, 6, 3, 0, 5] [0, 1, 2, 3, 4, 5, 5, 6, 8, 9, 10, 15, 15, 16]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [10, 15, 4, 3, 1, 8, 5, 2, 9, 3, 0, 10, 4] [15, 10, 10, 9, 8, 5, 4, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [51, 45, 7, 90, 11, 33, 15, 27, 19, 21, 15] [90, 51, 45, 33, 27, 21, 19, 15, 15, 11, 7]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [11, 7, 4, 1, 8, 5, 1, 9, 6, 20, 0] [0, 1, 1, 4, 5, 6, 7, 8, 9, 11, 20]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [11, 29, 20, 40, 30, 50, 60] [11, 20, 29, 30, 40, 50, 60]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [1, 51, 3, 45, 7, 39, 11, 33, 27, 19, 7] [51, 45, 39, 33, 27, 19, 11, 7, 7, 3, 1]
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [0, 5, 4, 6, 9, 8, 8, 1, 70, 9] [0, 1, 4, 5, 6, 8, 8, 9, 9, 70]
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [10, 7, 8, 4, 1, 8, 5, 2, 6, 3, 0] [10, 8, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [4, 51, 3, 45, 7, 39, 11, 33, 15, 27, 19, 21, 27] [3, 4, 7, 11, 15, 19, 21, 27, 27, 33, 39, 45, 51]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [21, 10, 21, 20, 30, 40, 49, 60] [10, 20, 21, 21, 30, 40, 49, 60]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [51, 3, 45, 7, 90, 19, 11, 33, 14, 51, 19, 21] [90, 51, 51, 45, 33, 21, 19, 19, 14, 11, 7, 3]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [0, 4, 6, 9, 8, 8, 2, 9, 5] [0, 2, 4, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [26, 30, 20, 50, 40, 60, 30] [60, 50, 40, 30, 30, 26, 20]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [2, 2, 2, 3, 3, 3, 1, 0, 0, 2] [3, 3, 3, 2, 2, 2, 2, 1, 0, 0]
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [0, 5, 4, 7, 9, 8, 8, 1, 9, 0, 1] [0, 0, 1, 1, 4, 5, 7, 8, 8, 9, 9]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [2, 11, 29, 20, 11] [2, 11, 11, 20, 29]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [2, 2, 2, 3, 3, 4, 1, 1, 4, 1] [1, 1, 1, 2, 2, 2, 3, 3, 4, 4]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [11, 29, 20, 10, 40, 3, 50] [3, 10, 11, 20, 29, 40, 50]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [0, 5, 3, 6, 9, 8, 8, 1, 9, 18] [18, 9, 9, 8, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [60, 2, 2, 3, 3, 1, 1, 1, 1, 2] [60, 3, 3, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [90, 2, 2, 3, 3, 3, 1] [1, 2, 2, 3, 3, 3, 90]
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [51, 3, 45, 7, 39, 11, 33, 15, 39, 27, 19, 100, 27, 27] [100, 51, 45, 39, 39, 33, 27, 27, 27, 19, 15, 11, 7, 3]
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [51, 3, 45, 33, 7, 39, 11, 33, 40, 27, 19, 21, 19, 33, 33, 33] [51, 45, 40, 39, 33, 33, 33, 33, 33, 27, 21, 19, 19, 11, 7, 3]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [51, 20, 90, 33, 27, 18, 11] [90, 51, 33, 27, 20, 18, 11]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [10, 7, 8, 4, 1, 8, 5, 2, 6, 3, 0, 8] [10, 8, 8, 8, 7, 6, 5, 4, 3, 2, 1, 0]
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [10, 20, 30, 0, 40, 50, 12, 60, 10, 10] [60, 50, 40, 30, 20, 12, 10, 10, 10, 0]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [10, 70, 7, 4, 1, 8, 5, 3, 9, 6, 20, 0, 33] [0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 20, 33, 70]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [11, 20, 10, 40, 50, 30, 11, 10, 20] [10, 10, 11, 11, 20, 20, 30, 40, 50]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [1, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [19, 8, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [11, 30, 20, 40, 50, 60, 41, 40, 40, 11] [60, 50, 41, 40, 40, 40, 30, 20, 11, 11]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [0, 52, 3, 6, 9, 8, 8, 9, 52] [52, 52, 9, 9, 8, 8, 6, 3, 0]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [11, 30, 20, 10, 40, 50, 12, 30, 11, 11] [50, 40, 30, 30, 20, 12, 11, 11, 11, 10]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [70, 3, 6, 9, 8, 1, 12] [70, 12, 9, 8, 6, 3, 1]
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [10, 30, 20, 40, 50, 60, 20] [60, 50, 40, 30, 20, 20, 10]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [51, 3, 45, 33, 7, 39, 14, 33, 15, 27, 19, 21, 20] [3, 7, 14, 15, 19, 20, 21, 27, 33, 33, 39, 45, 51]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [5, 4, 6, 9, 7, 8, 1, 9, 4] [1, 4, 4, 5, 6, 7, 8, 9, 9]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [51, 3, 45, 33, 90, 10, 7, 39, 11, 33, 15, 27, 19, 21, 19] [90, 51, 45, 39, 33, 33, 27, 21, 19, 19, 15, 11, 10, 7, 3]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [1, 10, 14, 8, 4, 14, 1, 8, 5, 5, 2, 9, 3, 0, 0] [0, 0, 1, 1, 2, 3, 4, 5, 5, 8, 8, 9, 10, 14, 14]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [10, 30, 21, 30, 40, 50, 60, 80, 90, 100, 110, 79, 100] [110, 100, 100, 90, 80, 79, 60, 50, 40, 30, 30, 21, 10]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [0, 5, 4, 7, 9, 8, 8, 1, 9, 0, 7] [0, 0, 1, 4, 5, 7, 7, 8, 8, 9, 9]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [10, 20, 5, 1, 8, 5, 2, 9, 6, 3, 0, 6] [20, 10, 9, 8, 6, 6, 5, 5, 3, 2, 1, 0]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [2, 110, 3, 45, 45, 7, 11, 39, 11, 15, 27, 19, 39] [2, 3, 7, 11, 11, 15, 19, 27, 39, 39, 45, 45, 110]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [11, 30, 20, 50, 40, 60, 50] [11, 20, 30, 40, 50, 50, 60]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [0, 5, 4, 5, 6, 9, 8, 8, 9, 4] [9, 9, 8, 8, 6, 5, 5, 4, 4, 0]
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [0, 5, 4, 6, 9, 8, 8, 1, 9, 10] [10, 9, 9, 8, 8, 6, 5, 4, 1, 0]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [15, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 90] [15, 20, 30, 40, 50, 60, 70, 80, 90, 90, 100, 110]
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [11, 30, 20, 40, 40, 40, 11, 30, 40, 30, 40] [11, 11, 20, 30, 30, 30, 40, 40, 40, 40, 40]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [30, 40, 21, 50, 60, 9, 60] [60, 60, 50, 40, 30, 21, 9]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [21, 10, 20, 31, 0, 40, 50, 12, 60, 60] [0, 10, 12, 20, 21, 31, 40, 50, 60, 60]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [0, 5, 52, 3, 6, 9, 8, 8, 2, 1, 9] [0, 1, 2, 3, 5, 6, 8, 8, 9, 9, 52]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [5, 3, 6, 9, 8, 1, 12, 5, 6, 10, 5] [12, 10, 9, 8, 6, 6, 5, 5, 5, 3, 1]
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [10, 15, 4, 1, 8, 2, 9, 3, 60, 0] [60, 15, 10, 9, 8, 4, 3, 2, 1, 0]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [2, 110, 3, 45, 7, 11, 39, 11, 33, 15, 27, 19, 39, 3] [2, 3, 3, 7, 11, 11, 15, 19, 27, 33, 39, 39, 45, 110]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [51, 3, 45, 7, 11, 33, 15, 27, 19, 27, 15, 3, 51] [51, 51, 45, 33, 27, 27, 19, 15, 15, 11, 7, 3, 3]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [51, 3, 45, 79, 7, 11, 33, 15, 14, 27, 19, 27, 15, 3, 27] [79, 51, 45, 33, 27, 27, 27, 19, 15, 15, 14, 11, 7, 3, 3]
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [11, 30, 41, 20, 40, 50, 60, 40, 40, 11, 60] [11, 11, 20, 30, 40, 40, 40, 41, 50, 60, 60]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [51, 3, 45, 50, 10, 20, 7, 39, 33, 15, 27, 19, 21, 19] [51, 50, 45, 39, 33, 27, 21, 20, 19, 19, 15, 10, 7, 3]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [10, 15, 4, 3, 1, 8, 5, 2, 28, 6, 3, 0] [28, 15, 10, 8, 6, 5, 4, 3, 3, 2, 1, 0]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [51, 45, 7, 90, 10, 33, 15, 27, 19, 21, 15] [90, 51, 45, 33, 27, 21, 19, 15, 15, 10, 7]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [29, 11, 50, 11, 30] [11, 11, 29, 30, 50]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 7, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 7, 10, 15]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [51, 3, 45, 33, 7, 39, 11, 33, 15, 27, 21, 19, 33, 21] [51, 45, 39, 33, 33, 33, 27, 21, 21, 19, 15, 11, 7, 3]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [11, 30, 20, 50, 15] [50, 30, 20, 15, 11]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [26, 30, 20, 50, 40, 60, 29, 30] [60, 50, 40, 30, 30, 29, 26, 20]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [0, 5, 5, 4, 6, 9, 8, 8, 1, 9, 1] [0, 1, 1, 4, 5, 5, 6, 8, 8, 9, 9]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [2, 11, 20, 39, 2] [39, 20, 11, 2, 2]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [1, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 19, 41]
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [2, 2, 2, 3, 2, 3, 3, 1, 1, 1] [1, 1, 1, 2, 2, 2, 2, 3, 3, 3]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [40, 11, 26, 20] [40, 26, 20, 11]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [0, 4, 9, 8, 8, 2, 9, 5] [0, 2, 4, 5, 8, 8, 9, 9]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [1, 0, 0, 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 1] [41, 19, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [51, 3, 45, 7, 39, 11, 33, 15, 26, 10, 27, 15] [51, 45, 39, 33, 27, 26, 15, 15, 11, 10, 7, 3]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [10, 21, 20, 30, 40, 50, 60] [60, 50, 40, 30, 21, 20, 10]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [19, 6, 51, 3, 45, 33, 7, 39, 11, 33, 15, 4, 27, 19, 79, 21, 39, 7, 79] [79, 79, 51, 45, 39, 39, 33, 33, 27, 21, 19, 19, 15, 11, 7, 7, 6, 4, 3]
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [2, 3, 4, 5, 6, 1, 7, 8, 9, 1, 0, 7] [0, 1, 1, 2, 3, 4, 5, 6, 7, 7, 8, 9]
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [0, 5, 4, 39, 7, 9, 8, 8, 1, 0, 7, 8] [39, 9, 8, 8, 8, 7, 7, 5, 4, 1, 0, 0]
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [30, 10, 40, 79, 30, 11, 10, 40] [79, 40, 40, 30, 30, 11, 10, 10]
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [0, 52, 80, 3, 6, 5, 19, 8, 1, 12, 8] [80, 52, 19, 12, 8, 8, 6, 5, 3, 1, 0]
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [52, 3, 45, 33, 7, 33, 4, 11, 33, 15, 27, 19, 21, 19, 33] [3, 4, 7, 11, 15, 19, 19, 21, 27, 33, 33, 33, 33, 45, 52]
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [11, 30, 20, 40, 60, 40, 11, 30, 40] [11, 11, 20, 30, 30, 40, 40, 40, 60]
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 19, 0, 1, 0, 1] [33, 33, 19, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [2, 2, 2, 14, 3, 3, 1, 14] [14, 14, 3, 3, 2, 2, 2, 1]
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [2, 15, 4, 3, 1, 8, 5, 2, 9, 6, 3, 0] [15, 9, 8, 6, 5, 4, 3, 3, 2, 2, 1, 0]
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [10, 20, 30, 40, 60, 70, 80, 90, 100, 110] [110, 100, 90, 80, 70, 60, 40, 30, 20, 10]
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [5, 4, 6, 9, 7, 8, 1, 9, 4, 8, 1] [9, 9, 8, 8, 7, 6, 5, 4, 4, 1, 1]
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [2, 3, 29, 5, 6, 7, 9, 0, 8] [29, 9, 8, 7, 6, 5, 3, 2, 0]
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [21, 10, 20, 30, 0, 40, 50, 12, 60, 33, 10, 10] [0, 10, 10, 10, 12, 20, 21, 30, 33, 40, 50, 60]
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [10, 7, 1, 8, 5, 2, 9, 6, 3, 0] [10, 9, 8, 7, 6, 5, 3, 2, 1, 0]
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [11, 30, 20, 40, 12, 40, 11, 30, 40] [11, 11, 12, 20, 30, 30, 40, 40, 40]
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [30, 10, 79, 30, 11, 10] [79, 30, 30, 11, 10, 10]
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [51, 3, 45, 33, 3, 7, 39, 11, 33, 40, 27, 19, 21, 19] [51, 45, 40, 39, 33, 33, 27, 21, 19, 19, 11, 7, 3, 3]
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [10, 20, 1, 8, 5, 41, 2, 9, 6, 3, 0, 6, 6] [41, 20, 10, 9, 8, 6, 6, 6, 5, 3, 2, 1, 0]
  putStrLn "ok 1004 HEP_OK_TOKEN"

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
