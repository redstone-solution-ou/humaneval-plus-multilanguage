module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> [Int] -> [Int] -> IO ()
check c game guess expected = do
  let result = Solution.compare game guess
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [1, 2, 3, 4, 5, 1] [1, 2, 3, 4, 2, (-2)] [0, 0, 0, 0, 3, 3]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, 2, 3] [(-1), (-2), (-3)] [2, 4, 6]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 2, 3, 5] [(-1), 2, 3, 4] [2, 0, 0, 1]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 1, 1, 1, 1] [0, 0, 0, 0, 0] [1, 1, 1, 1, 1]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [10, 20, 30, 40, 50] [12, 22, 32, 42, 52] [2, 2, 2, 2, 2]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [2, 4, 6, 8] [3, 5, 7, 9] [1, 1, 1, 1]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [(-1), (-5), 0, 5] [(-2), (-4), 3, 4] [1, 1, 3, 1]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [100, 200, 300, 400] [100, 202, 301, 400] [0, 2, 1, 0]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [0, 0, 0, 0] [1, 1, 1, 1] [1, 1, 1, 1]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [2, 4, 6, 8] [(-2), 2, 6, 8] [4, 2, 0, 0]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [10, 20, 30] [20, 10, 40] [10, 10, 10]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [10, 20, 30] [11, 19, 35] [1, 1, 5]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [(-10), 0, 10, 20] [(-12), 1, 8, 19] [2, 1, 2, 1]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [10, 100, 30] [10, 100, 30] [0, 0, 0]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [(-2), 2, 6, 8] [(-2), 2, 6, 8] [0, 0, 0, 0]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [(-2), 2, 6, 30, 8] [(-2), 2, 6, 30, 8] [0, 0, 0, 0, 0]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [12, 22, 32, 42, 52] [12, 22, 32, 42, 52] [0, 0, 0, 0, 0]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [1, 1, 1, 1, 1] [1, 1, 1, 1, 1] [0, 0, 0, 0, 0]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [2, 4, 6, 8] [2, 4, 6, 8] [0, 0, 0, 0]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [10, 20, 30] [10, 20, 30] [0, 0, 0]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [10] [10] [0]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [9, 20, 30] [19, 19, 35] [10, 1, 5]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [12, 22, 32, 52] [12, 22, 32, 52] [0, 0, 0, 0]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [10, 20, 30, 40, 50, 50] [10, 20, 30, 40, 50, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [(-2), 6, 30, 8] [(-2), 6, 30, 8] [0, 0, 0, 0]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [12, 22, 32, 42, 52, 12, 42, 42] [12, 22, 32, 42, 52, 12, 42, 42] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [9, 100, 30] [9, 100, 30] [0, 0, 0]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [4, 20, 30, 29] [4, 20, 30, 29] [0, 0, 0, 0]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [20, 30] [20, 30] [0, 0]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [4, 30, 12, 29, 30] [4, 30, 12, 29, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [100, 202, 301, 400, 301] [100, 202, 301, 400, 301] [0, 0, 0, 0, 0]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [99, 202, 301, 400, 301] [99, 202, 301, 400, 301] [0, 0, 0, 0, 0]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [(-1), (-5), 0, 5, 5] [(-1), (-5), 0, 5, 5] [0, 0, 0, 0, 0]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [(-12), 1, 1, 19] [(-12), 1, 1, 19] [0, 0, 0, 0]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [(-2), 6, 30, 7] [(-2), 6, 30, 7] [0, 0, 0, 0]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [(-2), 6, 30] [(-2), 6, 30] [0, 0, 0]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [4, 20, 30] [4, 20, 30] [0, 0, 0]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [2, 4, 6, 8, 6] [2, 4, 6, 8, 6] [0, 0, 0, 0, 0]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 1, 1, 1] [0, 0, 0, 0] [1, 1, 1, 1]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [(-10), 0, 10, 20] [(-10), 0, 10, 20] [0, 0, 0, 0]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [0, (-1), 0, 0, 0] [0, (-1), 0, 0, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [(-2), 6, 30, 8, 8] [(-2), 6, 30, 8, 8] [0, 0, 0, 0, 0]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [9, 100, 30, 30] [9, 100, 30, 30] [0, 0, 0, 0]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [(-2), 4, 30, 7] [(-2), 4, 30, 7] [0, 0, 0, 0]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [100, 201, 301, 400, 301, 202, 202] [100, 201, 301, 400, 301, 202, 202] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [6, 8, 7] [6, 8, 7] [0, 0, 0]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [11, 19, 35, 11] [11, 19, 35, 11] [0, 0, 0, 0]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [(-1), 0, 5] [(-1), 0, 5] [0, 0, 0]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [(-1), (-5), 0, 5] [(-2), (-3), 3, 4] [1, 2, 3, 1]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [19, 19, 35, 19, 19] [19, 19, 35, 19, 19] [0, 0, 0, 0, 0]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [(-5), 0, 5, 1, 6] [(-5), 0, 5, 1, 6] [0, 0, 0, 0, 0]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [12, 22, 32, 42, 52, 42] [12, 22, 32, 42, 52, 42] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [(-2), 6, 30, 30] [(-2), 6, 30, 30] [0, 0, 0, 0]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [2, 4, 11, 8] [2, 4, 11, 8] [0, 0, 0, 0]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [100, 201, 301, 400, 301, 202, 202, 201] [100, 201, 301, 400, 301, 202, 202, 201] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [(-2), 6, 30, 8, (-2)] [(-2), 6, 30, 8, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [11, 19, 35, 35] [11, 19, 35, 35] [0, 0, 0, 0]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [(-1), 6, 0, 5, 5, (-1)] [(-1), 6, 0, 5, 5, (-1)] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [(-4), 4, 6, 8] [(-4), 4, 6, 8] [0, 0, 0, 0]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [0, 202, 0, 0, 0, 0, 0] [0, 202, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [0, 20, 30] [0, 20, 30] [0, 0, 0]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [8, 19, 19, 35] [8, 19, 19, 35] [0, 0, 0, 0]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [4, 30, 29, 30] [4, 30, 29, 30] [0, 0, 0, 0]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [3, 0, 0, 0, 0, 0] [3, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [19, 19, 19, 19, 19] [19, 19, 19, 19, 19] [0, 0, 0, 0, 0]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [12, 32, 42, 52, 12, 42, 42] [12, 32, 42, 52, 12, 42, 42] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [19, 4, 19, 19, 19, 19] [19, 4, 19, 19, 19, 19] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [2, 4, 11, 8, 2, 2] [2, 4, 11, 8, 2, 2] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [(-1), 6, 30, 8, (-2)] [(-1), 6, 30, 8, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [0, 0, 0, 0] [0, 0, 0, 0] [0, 0, 0, 0]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 1, 1, 0, 1] [0, 0, 0, 0, 0] [1, 1, 1, 0, 1]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [20, 30, 20] [20, 30, 20] [0, 0, 0]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [19, 19, 19, 19, 20, 19] [19, 19, 19, 19, 20, 19] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [(-2), 4, 42, 31, 4, 4] [(-2), 4, 42, 31, 4, 4] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [(-2), 4, 30, 7, 4] [(-2), 4, 30, 7, 4] [0, 0, 0, 0, 0]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [(-4), 100, 30] [(-4), 100, 30] [0, 0, 0]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [2, 30, 11, 8, 2, 2, 30] [2, 30, 11, 8, 2, 2, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [20, 35, 11] [20, 35, 11] [0, 0, 0]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [6, 8, 7, 8] [6, 8, 7, 8] [0, 0, 0, 0]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [10, 10] [10, 10] [0, 0]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [(-1), 6, 0, 5, 5, (-1), 0] [(-1), 6, 0, 5, 5, (-1), 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [12, 22, 32, 42, 52, 12, 42] [12, 22, 32, 42, 52, 12, 42] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [4, 20, 30, (-2)] [4, 20, 30, (-2)] [0, 0, 0, 0]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [20, 30, 20, 20] [20, 30, 20, 20] [0, 0, 0, 0]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [100, 202, 301, 300, 301] [100, 202, 301, 300, 301] [0, 0, 0, 0, 0]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [200, 3, 6, 8] [200, 3, 6, 8] [0, 0, 0, 0]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [10, 100] [10, 100] [0, 0]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [0, (-1), (-3), 0, 0] [0, (-1), (-3), 0, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [2, 4, 30, 6, 8, 4] [2, 4, 30, 6, 8, 4] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [1, 1, 1, 1, 0] [1, 1, 1, 1, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [4, 6, 201, 8, 6] [4, 6, 201, 8, 6] [0, 0, 0, 0, 0]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [0, 5] [0, 5] [0, 0]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [0, 202, 0, 0, 1, 0, (-1)] [0, 202, 0, 0, 1, 0, (-1)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [20, 30, 20, 30, 20] [20, 30, 20, 30, 20] [0, 0, 0, 0, 0]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [19, 19] [19, 19] [0, 0]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [12, 22, 32, 42] [12, 22, 32, 42] [0, 0, 0, 0]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [4, 6, 8] [4, 6, 8] [0, 0, 0]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [(-12), 0, 8] [(-12), 0, 8] [0, 0, 0]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [12, (-1), 0, 5] [12, (-1), 0, 5] [0, 0, 0, 0]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [12, 22, 32, 42, 52, 13, 12, 42, 52] [12, 22, 32, 42, 52, 13, 12, 42, 52] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [11, 10, 100] [11, 10, 100] [0, 0, 0]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [(-1), 1, 1, 1, 1, 0] [(-1), 1, 1, 1, 1, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [7, 8, 9, 10, 11] [7, 8, 9, 10, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 1, 1, 1, 1, 1] [0, 2, 3, 4, 5, 6] [1, 1, 2, 3, 4, 5]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [13, 23, 9, 17, 25] [11, 20, 10, 14, 23] [2, 3, 1, 3, 2]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [54, 60, 72, 48] [56, 59, 70, 45] [2, 1, 2, 3]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [100, 200, 300, 400, 500] [10, 20, 30, 40, 50] [90, 180, 270, 360, 450]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [10, 20, 30, 40, 50] [11, 20, 30, 40, 50] [1, 0, 0, 0, 0]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [0, 0, 0, 0, 0, 0] [(-1), (-2), 1, (-1), (-2), 1] [1, 2, 1, 1, 2, 1]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [5, 10, 15, 20, 30] [4, 9, 15, 21, 29] [1, 1, 0, 1, 1]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [25, 35, 15, 45, 20] [18, 39, 10, 47, 15] [7, 4, 5, 2, 5]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [100, 200, 300, 400, 500] [90, 180, 310, 420, 600] [10, 20, 10, 20, 100]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [25, 35, 15, 45, 20] [18, 39, 14, 47, 15] [7, 4, 1, 2, 5]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [10, 20, 30, 40, 50] [11, 20, 35, 40, 50] [1, 0, 5, 0, 0]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [10, 20, 30, 40, 8] [11, 20, 35, 40, 50] [1, 0, 5, 0, 42]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [(-1), (-2), 1, (-2), (-2), 1, (-2), (-1)] [(-1), (-2), 1, (-2), (-2), 1, (-2), (-1)] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [10, 20, 30, 40, 50] [10, 20, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [13, 23, 9, 25] [11, 20, 10, 14] [2, 3, 1, 11]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [25, 35, 15, 45, 20] [25, 35, 15, 45, 20] [0, 0, 0, 0, 0]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [7, 8, 6, 10, 11] [7, 8, 9, 10, 11] [0, 0, 3, 0, 0]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [300, (-1), (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [300, (-1), (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [100, 200, 300, 400, 500] [100, 200, 300, 400, 500] [0, 0, 0, 0, 0]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [60, 10, 20, 30, 40, 50] [60, 10, 20, 30, 40, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [0, 20, 10, 14] [0, 20, 10, 14] [0, 0, 0, 0]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [600, 7, 10] [600, 7, 10] [0, 0, 0]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [10, 20, 30, 40, 49] [10, 20, 30, 40, 49] [0, 0, 0, 0, 0]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [60, 10, 20, 30, 40, 40] [60, 10, 20, 30, 40, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [10, 20, 30, 40, 49, 40] [10, 20, 30, 40, 49, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [20, 30, 11, 49] [20, 30, 11, 49] [0, 0, 0, 0]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [0, 2, 3, 4, 5, 6] [0, 2, 3, 4, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [20, 30, 11, 49, 30] [20, 30, 11, 49, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [11, 20, 35, 50] [11, 20, 35, 50] [0, 0, 0, 0]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 1, 1, 1, 1, 1] [(-1), 2, 3, 4, 5, 6] [2, 1, 2, 3, 4, 5]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [10, 20, 30, 40, 50, 10] [10, 20, 30, 40, 50, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [10, 20, 30, 40, 49, 50, 40] [10, 20, 30, 40, 49, 50, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [54, (-2), 72, 48] [56, 59, 70, 49] [2, 61, 2, 1]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [11, 20, 47, 50] [11, 20, 47, 50] [0, 0, 0, 0]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [10, 20, 19, 30, 40, 50, 10] [10, 20, 19, 30, 40, 50, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [7, 8, 9, 11, 10, 11] [7, 8, 9, 11, 10, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [10, 41, 20, 30, 40, 49, 41] [10, 41, 20, 30, 40, 49, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [41, 20, 30, 40, 49, 41] [41, 20, 30, 40, 49, 41] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [18, 39, 10, 47, 15, 18] [25, 35, 15, 45, 20, 45] [7, 4, 5, 2, 5, 27]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [56, 100, 70, 45] [56, 100, 70, 45] [0, 0, 0, 0]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [20, 30, 11] [20, 30, 11] [0, 0, 0]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [10, 20, 30, 40, 49, 50, 40, 50] [10, 20, 30, 40, 49, 50, 40, 50] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [(-1), 2, 3, 4, 5, 6, 6] [(-1), 2, 3, 4, 5, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [0, (-2), 10, 14] [0, (-2), 10, 14] [0, 0, 0, 0]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [56, 0, 0, 0, 0, 0] [56, 0, 0, 0, 0, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [0, 0, 0, 0, 0, (-1)] [(-1), (-2), 1, (-1), (-2), 1] [1, 2, 1, 1, 2, 2]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [20, 30, 11, 30] [20, 30, 11, 30] [0, 0, 0, 0]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [600, 7, 54] [600, 7, 54] [0, 0, 0]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [100, 200, 11, 400, 500] [100, 200, 11, 400, 500] [0, 0, 0, 0, 0]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [2, 20, 10, 14, 10] [2, 20, 10, 14, 10] [0, 0, 0, 0, 0]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [500, 100, 200, 300, 400, 500] [500, 100, 200, 300, 400, 500] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [25, 45, 20, 35] [25, 45, 20, 35] [0, 0, 0, 0]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [41, 20, 30, 40, 59, 49, 42] [41, 20, 30, 40, 59, 49, 42] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [0, 2, 3, 90, 4, 5, 6, 4] [0, 2, 3, 90, 4, 5, 6, 4] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [25, 35, 14, 45, 20, 49, 14] [25, 35, 14, 45, 20, 49, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [0, 2, 3, 500, 5, 6] [0, 2, 3, 500, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [(-1), (-2), 1, (-2), (-2), (-2), 1, (-2), (-1)] [(-1), (-2), 1, (-2), (-2), (-2), 1, (-2), (-1)] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [90, 10, 30, 40, 50] [90, 10, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [41, 11, 20, 47] [41, 11, 20, 47] [0, 0, 0, 0]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [60, 10, 20, 40, 50] [60, 10, 20, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 20, 1, 1, 1, 1] [(-1), 2, 3, 4, 5, 6] [2, 18, 2, 3, 4, 5]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [10, 20, 30, 40] [10, 20, 30, 40] [0, 0, 0, 0]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [300, 0, (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [300, 0, (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [10, 20, 30, 40, 49, 40, 30] [10, 20, 30, 40, 49, 40, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [60, 10, 20, 30, 40] [60, 10, 20, 30, 40] [0, 0, 0, 0, 0]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [60, 10, 20, 3, 30, 40, 50, 20] [60, 10, 20, 3, 30, 40, 50, 20] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [1, 20, 1, 1, 1, 19, 600, 1, 1] [1, 20, 1, 1, 1, 19, 600, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [25, 35, 14, 45, 20, 90, 49, 14] [25, 35, 14, 45, 20, 90, 49, 14] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [7, 8, 9, 45, 11, 10, 11, 8] [7, 8, 9, 45, 11, 10, 11, 8] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [11, 20, 30, 40, 50] [11, 20, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [41, 20, 30, 13, 49, 13, 41] [41, 20, 30, 13, 49, 13, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [2, 20, 10, 14, 10, 2] [2, 20, 10, 14, 10, 2] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [10, 20, 30, 42, 40, 49, 49, 50, 40, 50, 40] [10, 20, 30, 42, 40, 49, 49, 50, 40, 50, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [10, 20, 3, 11, 40] [10, 20, 3, 11, 40] [0, 0, 0, 0, 0]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [7, 8, 9, 11, 10, 23] [7, 8, 9, 11, 10, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [20, 30, 40] [20, 30, 40] [0, 0, 0]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [20, 11, 30] [20, 11, 30] [0, 0, 0]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [7, 10, 10] [7, 10, 10] [0, 0, 0]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [20, 21, 49, 11] [20, 21, 49, 11] [0, 0, 0, 0]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [47, 2, 20, 10, 15, 14, 10] [47, 2, 20, 10, 15, 14, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [10, 20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40] [10, 20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [11, 20, 30, 40, 50, 30] [11, 20, 30, 40, 50, 30] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [60, 10, 20, 30, 40, 50, 20] [60, 10, 20, 30, 40, 50, 20] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [10, 20, 30, 40, 50, 40, 50] [10, 20, 30, 40, 50, 40, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [47, 2, 20, 10, 15, 14, 10, 10] [47, 2, 20, 10, 15, 14, 10, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [13, 2, 20, 10, 15, 14, 10] [13, 2, 20, 10, 15, 14, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [7, 9, 9, 11, 10, 23, 23] [7, 9, 9, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [30, 11, 49] [30, 11, 49] [0, 0, 0]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [7, 8, 9, 11, 8] [7, 8, 9, 11, 8] [0, 0, 0, 0, 0]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [500, 100, 200, 300, 400, 500, 400] [500, 100, 200, 300, 400, 500, 400] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [11, 10, 20, 30, 40, 49, 40] [11, 10, 20, 30, 40, 49, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [41, 30, 40, 49, 41] [41, 30, 40, 49, 41] [0, 0, 0, 0, 0]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 1, 1, 1, 19, 200, 1, 1] [1, 1, 1, 1, 19, 200, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [47, 2, 20, 15, 14, 10] [47, 2, 20, 15, 14, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [300, 0, (-2), 1, (-2), (-2), (-2), 1, (-2), (-2)] [300, 0, (-2), 1, (-2), (-2), (-2), 1, (-2), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [0, 2, 5, 3, 4, 5, 6] [0, 2, 5, 3, 4, 5, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [7, 8, 9, 11, 10] [7, 8, 9, 11, 10] [0, 0, 0, 0, 0]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [7, 9, 9, 11, 10, 23, 23, 11] [7, 9, 9, 11, 10, 23, 23, 11] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [90, 56, 310, 420, 600] [90, 56, 310, 420, 600] [0, 0, 0, 0, 0]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [47, 2, 20, 20, 15, 14, 10] [47, 2, 20, 20, 15, 14, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 0, 2, 3, 90, 4, 5, 6, 4] [1, 0, 2, 3, 90, 4, 5, 6, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [0, 2, 3, 500, 5, 6, 6] [0, 2, 3, 500, 5, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [56, 50, 70, 49, 49] [56, 50, 70, 49, 49] [0, 0, 0, 0, 0]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [(-1), 90, 3, 4, 5, 6, 6] [(-1), 90, 3, 4, 5, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [90, 30, 21, 50] [90, 30, 21, 50] [0, 0, 0, 0]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [41, 19, 30, 59, 42] [41, 19, 30, 59, 42] [0, 0, 0, 0, 0]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [8, 11, 11, 9] [8, 11, 11, 9] [0, 0, 0, 0]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [60, 10, 20, 30, 40, 40, 40] [60, 10, 20, 30, 40, 40, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [0, 600, 2, 5, 3, 4, 5, 6] [0, 600, 2, 5, 3, 4, 5, 6] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [501, 0, 2, 3, 500, 5, 6] [501, 0, 2, 3, 500, 5, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [20, 20, 310, 11, 30] [20, 20, 310, 11, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [10, 19, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40] [10, 19, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [18, 10, 16, 47, 15, 18] [18, 10, 16, 47, 15, 18] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [20, 11] [20, 11] [0, 0]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [90, 180, 56, 310, 420, 600] [90, 180, 56, 310, 420, 600] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [11, 20, 30, 6, 40, 50] [11, 20, 30, 6, 40, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [(-1), 2, 3, 4, 5, 6] [(-1), 2, 3, 4, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [10, 48, 20, 30, 40, 49, 40] [10, 48, 20, 30, 40, 49, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [(-1), 2, 3, 5, 6, 6, 6] [(-1), 2, 3, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [(-1), 3, 5, 6, 6, 6] [(-1), 3, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [8, 11, 11, 9, 8] [8, 11, 11, 9, 8] [0, 0, 0, 0, 0]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [25, 15, 45, 20] [25, 15, 45, 20] [0, 0, 0, 0]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [100, 200, 11, 400, 500, 11] [100, 200, 11, 400, 500, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [10, 19, 41, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40] [10, 19, 41, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [11, 35, 420, 420] [11, 35, 420, 420] [0, 0, 0, 0]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [10, 13, 20, 3, 11, 40] [10, 13, 20, 3, 11, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [47, 2, 20, 20, 15, 15, 14] [47, 2, 20, 20, 15, 15, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [30, 40, 49, 41] [30, 40, 49, 41] [0, 0, 0, 0]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [0, (-2), 10, 14, 14] [0, (-2), 10, 14, 14] [0, 0, 0, 0, 0]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [10, 20, 19, 40, 50, 10] [10, 20, 19, 40, 50, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [20, 30, 11, 30, 30] [20, 30, 11, 30, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [20, (-1), 100] [20, (-1), 100] [0, 0, 0]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [41, 39, 30, 13, 49, 13] [41, 39, 30, 13, 49, 13] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [10, 48, 20, 30, 40, 49, 40, 49] [10, 48, 20, 30, 40, 49, 40, 49] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [10, 30, 40, 50, 10, 10] [10, 30, 40, 50, 10, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [25, 35, 14, 45, 20, 14, 35] [25, 35, 14, 45, 20, 14, 35] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [41, 20, 30, 40, 49, 41, 41] [41, 20, 30, 40, 49, 41, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [10, 48, 9, 20, 30, 40, 49, 40] [10, 48, 9, 20, 30, 40, 49, 40] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [(-1), 2, 3, 4, 5, 4] [(-1), 2, 3, 4, 5, 4] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [1, 1, 1, 1, 1, 1] [(-1), 2, 3, 45, 5, 6] [2, 1, 2, 44, 4, 5]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [11, 20, 30, 40, 29, 49] [11, 20, 30, 40, 29, 49] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [(-1), 90, 3, 4, 5, 6] [(-1), 90, 3, 4, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [8, 90, 310, 420, 600] [8, 90, 310, 420, 600] [0, 0, 0, 0, 0]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [300, 0, (-2), 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2)] [300, 0, (-2), 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [(-1), 3, 2, 3, 6, 4, 5, 4] [(-1), 3, 2, 3, 6, 4, 5, 4] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [0, 0, 0, 0, 17, 0] [0, 0, 0, 0, 17, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [49, 60, 10, 20, 40, 50] [49, 60, 10, 20, 40, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [180, 90, 30, 21, 50] [180, 90, 30, 21, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [41, 19, 30, 59, 19, 42] [41, 19, 30, 59, 19, 42] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [47, 2, 20, 15, 14, 10, 20] [47, 2, 20, 15, 14, 10, 20] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [600, 7, 54, 54] [600, 7, 54, 54] [0, 0, 0, 0]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [10, 30, 40] [10, 30, 40] [0, 0, 0]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [300, 0, (-2), 29, 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [300, 0, (-2), 29, 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [0, 2, 3, 41, 5, 6, 6, 500] [0, 2, 3, 41, 5, 6, 6, 500] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [8, 11, 9, 8, 9] [8, 11, 9, 8, 9] [0, 0, 0, 0, 0]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [500, 600, 7, 54] [500, 600, 7, 54] [0, 0, 0, 0]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [0, 0, 0, 420, 0, 0, 0] [0, 0, 0, 420, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [41, 11, 17, 47] [41, 11, 17, 47] [0, 0, 0, 0]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [20, 30, 19] [20, 30, 19] [0, 0, 0]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [90, 56, 310, 600, 90] [90, 56, 310, 600, 90] [0, 0, 0, 0, 0]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [(-1), 3, 6, 5, 6, 6, 6, 5] [(-1), 3, 6, 5, 6, 6, 6, 5] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [7, 8, 9, 11, 8, 11] [7, 8, 9, 11, 8, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [10, 20, 30, 40, 8] [10, 20, 30, 40, 8] [0, 0, 0, 0, 0]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [10, 13, 20, 3, 11, 11, 40] [10, 13, 20, 3, 11, 11, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [47, 2, 20, 15, 14] [47, 2, 20, 15, 14] [0, 0, 0, 0, 0]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [41, 20, 30, 40, 59, 49, 42, 49] [41, 20, 30, 40, 59, 49, 42, 49] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [3, 11, 49, 9] [3, 11, 49, 9] [0, 0, 0, 0]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [10, 20, 19, 40, 50] [10, 20, 19, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [56, 100, 70] [56, 100, 70] [0, 0, 0]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [10, 30, 40, 50, 500, 10] [10, 30, 40, 50, 500, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [60, 10, 20, 3, 30, 31, 40, 50, 20, 30] [60, 10, 20, 3, 30, 31, 40, 50, 20, 30] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [4, 30, 11, 49] [4, 30, 11, 49] [0, 0, 0, 0]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [49, 60, 10, 20, 40, 51, 50] [49, 60, 10, 20, 40, 51, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [47, 11, 36, 420, 420, 36] [47, 11, 36, 420, 420, 36] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [60, 11, 17, 47] [60, 11, 17, 47] [0, 0, 0, 0]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [20, 11, 21, 11, 11] [20, 11, 21, 11, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [10, 9, 20, 30, 40, 49, 25, 30] [10, 9, 20, 30, 40, 49, 25, 30] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [20, 30, 40, 49, 50, 40] [20, 30, 40, 49, 50, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [56, 50, 49, 70, 49, 49, 70] [56, 50, 49, 70, 49, 49, 70] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [60, 10, 20, 30, 40, 40, 40, 10, 40] [60, 10, 20, 30, 40, 40, 40, 10, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [11, 20, 47, 50, 47, 47] [11, 20, 47, 50, 47, 47] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [41, 20, 30, 13, 49, 13, 41, 13] [41, 20, 30, 13, 49, 13, 41, 13] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [12, 20, 30, 6, 6, 40, 50] [12, 20, 30, 6, 6, 40, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [11, 20, 30, 40, 29, 49, 30] [11, 20, 30, 40, 29, 49, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [10, 9, 20, 30, 40, 25, 30] [10, 9, 20, 30, 40, 25, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [41, 19, 30, 59] [41, 19, 30, 59] [0, 0, 0, 0]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [300, 0, (-2), 11, 1, (-2), (-2), 23, 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [300, 0, (-2), 11, 1, (-2), (-2), 23, 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [10, 20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40, 40] [10, 20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [12, 9, 20, 30, 40, 49, 25, 30, 9] [12, 9, 20, 30, 40, 49, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [41, 60, 17, 47, 41] [41, 60, 17, 47, 41] [0, 0, 0, 0, 0]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [40] [40] [0]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [0, 600, 60, 5, 3, 18, 600, 4, 5, 6] [0, 600, 60, 5, 3, 18, 600, 4, 5, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [39, 54, 55, 54] [39, 54, 55, 54] [0, 0, 0, 0]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [16, 41, 60, 17, 47, 41] [16, 41, 60, 17, 47, 41] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [(-1), 3, 1, 4, 5, 6] [(-1), 3, 1, 4, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [41, 20, 30, 13, 49, 13, 41, 13, 13] [41, 20, 30, 13, 49, 13, 41, 13, 13] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [10, 30, 40, 50, 10, 11] [10, 30, 40, 50, 10, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [10, 20, 30, 40, 49, 40, 30, 49] [10, 20, 30, 40, 49, 40, 30, 49] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [10, 48, 9, 20, 30, 55, 49] [10, 48, 9, 20, 30, 55, 49] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [11, 36, 420, 41, 13, 36] [11, 36, 420, 41, 13, 36] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [20, 12, 11, 20] [20, 12, 11, 20] [0, 0, 0, 0]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [41, 30, 13, 49, 13, 41, 13] [41, 30, 13, 49, 13, 41, 13] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [60, 42, 20, 41, 30, 40, 40] [60, 42, 20, 41, 30, 40, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [20, 30, 40, 49, 50, 41] [20, 30, 40, 49, 50, 41] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [20, 20, 11, 30] [20, 20, 11, 30] [0, 0, 0, 0]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [49, 60, 51, 10, 20, 40, 51, 50] [49, 60, 51, 10, 20, 40, 51, 50] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [16, 47, 11, 36, 420, 18, 36, 16] [16, 47, 11, 36, 420, 18, 36, 16] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [11, 20, 47, 50, 47, 47, 47] [11, 20, 47, 50, 47, 47, 47] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [500, 100, 200, 300, 400, 500, 400, 500] [500, 100, 200, 300, 400, 500, 400, 500] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [10, 20, 30, 42, 40, 49, 14, 50, 40, 50, 40] [10, 20, 30, 42, 40, 49, 14, 50, 40, 50, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [(-1), 2, 3, 5, 0] [(-1), 2, 3, 5, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [25, 35, 14, 45, 20, 14, 35, 35] [25, 35, 14, 45, 20, 14, 35, 35] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [(-1), 3, 6, 5, 6, 6, 6] [(-1), 3, 6, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [47, 2, 20, 20, 15, 14, 42, 10, 15] [47, 2, 20, 20, 15, 14, 42, 10, 15] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [20, 40, 59, 49, 42] [20, 40, 59, 49, 42] [0, 0, 0, 0, 0]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [12, 9, 55, 20, 30, 40, 25, 30, 9] [12, 9, 55, 20, 30, 40, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [20, 90, 21, 11, 11] [20, 90, 21, 11, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [0, 10, 14] [0, 10, 14] [0, 0, 0]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [56, 0, 0, 0, 0, 0, 56] [56, 0, 0, 0, 0, 0, 56] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [41, 20, 30, 13, 49, 13, 41, 14, 13] [41, 20, 30, 13, 49, 13, 41, 14, 13] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [60, 20, 40, 50] [60, 20, 40, 50] [0, 0, 0, 0]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [100, 0, 200, 300, 400, 500] [100, 0, 200, 300, 400, 500] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [3, 2, 20, 20, 15, 3, 14, 42, 9, 10, 15] [3, 2, 20, 20, 15, 3, 14, 42, 9, 10, 15] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [(-1), (-2), (-2), 1, (-2), (-2), 200, 1, (-2), (-1)] [(-1), (-2), (-2), 1, (-2), (-2), 200, 1, (-2), (-1)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [60, 10, 20, 30, 40, 40, 40, 60, 40] [60, 10, 20, 30, 40, 40, 40, 60, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [20, 20, 11, 19, 30] [20, 20, 11, 19, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [60, 10, 20, 30, 39, 40, 30] [60, 10, 20, 30, 39, 40, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [12, 9, 39, 20, 30, 40, 25, 30, 9] [12, 9, 39, 20, 30, 40, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [20, 10] [20, 10] [0, 0]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [11, 11, 9, 8] [11, 11, 9, 8] [0, 0, 0, 0]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [54, (-2), 72, 48, (-2)] [54, (-2), 72, 48, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [47, 11, 419, 36, 420, 420, 36] [47, 11, 419, 36, 420, 420, 36] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [90, 9, 30, 40, 50] [90, 9, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [90, 30, 14, 50, 50] [90, 30, 14, 50, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [10, 3, 30, 40, 49, 40, 30, 40] [10, 3, 30, 40, 49, 40, 30, 40] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [7, 9, 9, 11, 90, 10, 23, 23, 12, 11] [7, 9, 9, 11, 90, 10, 23, 23, 12, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [30, 11, 49, 30] [30, 11, 49, 30] [0, 0, 0, 0]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [11, 30, 40, 20, 50, 29] [11, 30, 40, 20, 50, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [11, 20, 40, 50, 30] [11, 20, 40, 50, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [(-2), 10, 14] [(-2), 10, 14] [0, 0, 0]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [19, 10, 13, 20, 3, 11, 40] [19, 10, 13, 20, 3, 11, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [41, 20, 30, 13, 49, 40, 13, 41] [41, 20, 30, 13, 49, 40, 13, 41] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [9, 55, 20, 30, 40, 25, 30, 9] [9, 55, 20, 30, 40, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [7, 300, 9, 10, 11, 10, 23, 23] [7, 300, 9, 10, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [8, 9, 11, 10, 10] [8, 9, 11, 10, 10] [0, 0, 0, 0, 0]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [13, 23, 9, 16, 25] [11, 20, 10, 14, 23] [2, 3, 1, 2, 2]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [90, 10, 30, 40] [90, 10, 30, 40] [0, 0, 0, 0]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [0, 0, 0, 0, 0] [0, 0, 0, 0, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [13, 23, 9, 16, 35, 25] [13, 23, 9, 16, 35, 25] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [47, 2, 20, 15, 14, 14] [47, 2, 20, 15, 14, 14] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [10, 30, 40, 12, 50, 10, 11] [10, 30, 40, 12, 50, 10, 11] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [100, 200, 300, 400, 500, 500] [10, 20, 29, 40, 50, 20] [90, 180, 271, 360, 450, 480]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [4, 9, 300, 21, 29] [4, 9, 300, 21, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [40, 49, 41, 30] [40, 49, 41, 30] [0, 0, 0, 0]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [12, 9, 39, 9, 20, 30, 40, 40, 25, 30, 9] [12, 9, 39, 9, 20, 30, 40, 40, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [5, 10, 15, 20, 30, 30] [4, 9, 15, 21, 29, 9] [1, 1, 0, 1, 1, 21]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [7, 9, 9, 11, 90, 10, 23, 11, 11] [7, 9, 9, 11, 90, 10, 23, 11, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [0, 2, 90, 4, 5, 6, 4] [0, 2, 90, 4, 5, 6, 4] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [(-1), 5, 6, 6, 6, 6] [(-1), 5, 6, 6, 6, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [90, 56, 420, 600] [90, 56, 420, 600] [0, 0, 0, 0]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [41, 21, 20, 30, 14, 49, 13, 41] [41, 21, 20, 30, 14, 49, 13, 41] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [100, 200, 54, 500] [100, 200, 54, 500] [0, 0, 0, 0]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [10, 20, 30, 42, 40, 49, 49, 50, 40, 400, 40] [10, 20, 30, 42, 40, 49, 49, 50, 40, 400, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [101, 200, 11, 400, 600, 11] [101, 200, 11, 400, 600, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [10, 48, 9, 20, 49, 30, 55, 49] [10, 48, 9, 20, 49, 30, 55, 49] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [0, 50, 10, 14, 0] [0, 50, 10, 14, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [(-1), 2, 4, 5, 0] [(-1), 2, 4, 5, 0] [0, 0, 0, 0, 0]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [10, 20, 30, 40, 50, 50, 40, 50, 40] [10, 20, 30, 40, 50, 50, 40, 50, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [31, 10, 48, 9, 20, 30, 55, 49, 20] [31, 10, 48, 9, 20, 30, 55, 49, 20] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [47, 2, 20, 15, 14, 42, 10, 15] [47, 2, 20, 15, 14, 42, 10, 15] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [0, 2, 3, 90, 3, 5, 6, 4, 2] [0, 2, 3, 90, 3, 5, 6, 4, 2] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [9, 55, 20, 30, 40, 48, 30, 9] [9, 55, 20, 30, 40, 48, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [56, 0, 0, 0, 29, 0] [56, 0, 0, 0, 29, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [47, 2, 20, 501, 10, 15, 14, 10, 10] [47, 2, 20, 501, 10, 15, 14, 10, 10] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [10, 30, 40, 50, 10] [10, 30, 40, 50, 10] [0, 0, 0, 0, 0]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [101, 599, (-1), 200, 11, 400, 600, 11] [101, 599, (-1), 200, 11, 400, 600, 11] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [7, 11, 10, 10] [7, 11, 10, 10] [0, 0, 0, 0]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [(-1), 90, 3, 4, 5, 6, (-1)] [(-1), 90, 3, 4, 5, 6, (-1)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [7, 300, 9, 10, 35, 11, 10, 23, 23] [7, 300, 9, 10, 35, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [13, 23, 9, 25, 9] [13, 23, 9, 25, 9] [0, 0, 0, 0, 0]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [10, 20, 30, 40, 40, 40, 40] [10, 20, 30, 40, 40, 40, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [12, 9, 20, 40, 49, 25, 30, 9] [12, 9, 20, 40, 49, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [100, 200, 300, 399, 500] [10, 20, 30, 40, 50] [90, 180, 270, 359, 450]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 0, 2, 3, 90, 4, 6, 4] [1, 0, 2, 3, 90, 4, 6, 4] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [9, 11, 20] [9, 11, 20] [0, 0, 0]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [13, 20, 12, 20] [13, 20, 12, 20] [0, 0, 0, 0]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [54, 55, 54] [54, 55, 54] [0, 0, 0]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [10, 30, 40, 40] [10, 30, 40, 40] [0, 0, 0, 0]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [(-1), 2, 3, 4, 5, 400, 6] [(-1), 2, 3, 4, 5, 400, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [25, 35, 45, 20] [25, 35, 45, 20] [0, 0, 0, 0]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [(-1), 3, 6, 7, 5, 6, 6, 6] [(-1), 3, 6, 7, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [41, 20, 30, 40, 49, 17, 41] [41, 20, 30, 40, 49, 17, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [10, 41, 20, 30, 42, 40, 49, 41] [10, 41, 20, 30, 42, 40, 49, 41] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [10, 30, 40, 42, 10, 11] [10, 30, 40, 42, 10, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [(-1), 2, 3, 4, 5, 4, (-1)] [(-1), 2, 3, 4, 5, 4, (-1)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [0, 0, 0, 48, 0, 17, 0] [0, 0, 0, 48, 0, 17, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [0, 0, 0, 0, 42, 0, 0, 0] [0, 0, 0, 0, 42, 0, 0, 0] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [500, 100, 300, 60, 400, 500] [500, 100, 300, 60, 400, 500] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [10, 30, 12, 50, 10, 11] [10, 30, 12, 50, 10, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [41, 30, 13, 49, 13, 12, 41] [41, 30, 13, 49, 13, 12, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [47, 17, 20, 20, 15, 15, 14] [47, 17, 20, 20, 15, 15, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [300, (-1), (-2), 1, (-1), (-2), 1, (-2), (-1), (-1), 1, (-2)] [300, (-1), (-2), 1, (-1), (-2), 1, (-2), (-1), (-1), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [56, 50, 49, 70, 49, 49, 70, 70] [56, 50, 49, 70, 49, 49, 70, 70] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [25, 35, 51, 15, 45, 20] [25, 35, 51, 15, 45, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [7, 9, 11, 90, 10, 23, 23, 12, 11] [7, 9, 11, 90, 10, 23, 23, 12, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [20, 20, 30] [20, 20, 30] [0, 0, 0]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [47, 20, 10, 15, 14, 10] [47, 20, 10, 15, 14, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [41, 41, 20, 30, 40, 49, 41, 30, 40] [41, 41, 20, 30, 40, 49, 41, 30, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [4, 9, 15, 21, 29] [4, 9, 15, 21, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [11, 20, 10, 11, 14, 11] [11, 20, 10, 11, 14, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [7, 8, 59, 12, 10, 23, 7] [7, 8, 59, 12, 10, 23, 7] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [12, 9, 39, 20, 30, 40, 25, 30, 9, 39] [12, 9, 39, 20, 30, 40, 25, 30, 9, 39] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [0, 600, 60, 5, 3, 419, 18, 600, 4, 5, 6] [0, 600, 60, 5, 3, 419, 18, 600, 4, 5, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [60, 20, 30, 40, 50, 20] [60, 20, 30, 40, 50, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [16, 41, 60, 17, 47, 41, 41] [16, 41, 60, 17, 47, 41, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [7, 8, 36, 11, 10, 23] [7, 8, 36, 11, 10, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [56, 0, 0, 0, 29, 399] [56, 0, 0, 0, 29, 399] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [56, 0, 0, 0, 29, 399, 29] [56, 0, 0, 0, 29, 399, 29] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [60, 10, 20, 40, 51, 50] [60, 10, 20, 40, 51, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [20, 30, 180, 40] [20, 30, 180, 40] [0, 0, 0, 0]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [10, 20, 54, 40, 49, 40] [10, 20, 54, 40, 49, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [21, 10] [21, 10] [0, 0]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [(-1), 5, 6, 6, 6] [(-1), 5, 6, 6, 6] [0, 0, 0, 0, 0]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [1, 0, 2, 2, 90, 4, 5, 6, 4, 1] [1, 0, 2, 2, 90, 4, 5, 6, 4, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [41, 45, 17, 47] [41, 45, 17, 47] [0, 0, 0, 0]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [54, (-2), 48, (-2)] [54, (-2), 48, (-2)] [0, 0, 0, 0]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [(-1), 90, 3, 4, 5, 6, 6, 4] [(-1), 90, 3, 4, 5, 6, 6, 4] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [300, (-1), (-2), 1, 51, (-1), (-2), 1, (-2), (-1), (-1), 1, (-2)] [300, (-1), (-2), 1, 51, (-1), (-2), 1, (-2), (-1), (-1), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [20, (-2), 10, 14] [20, (-2), 10, 14] [0, 0, 0, 0]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [(-1), (-1), 90, 3, 5, 6] [(-1), (-1), 90, 3, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [12, 9, 39, 30, 40, 25, 30, 9] [12, 9, 39, 30, 40, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [(-1), (-2), (-1), (-2), 1, (-2), (-2), 200, 1, (-2), (-1), (-2)] [(-1), (-2), (-1), (-2), 1, (-2), (-2), 200, 1, (-2), (-1), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [7, 8, 9, 11, 23] [7, 8, 9, 11, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [20, 35, 51] [20, 35, 51] [0, 0, 0]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [0, 10, 13] [0, 10, 13] [0, 0, 0]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [90, 310, 420, 600] [90, 310, 420, 600] [0, 0, 0, 0]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [10, 11, 20, 40, 8, 20, 10] [10, 11, 20, 40, 8, 20, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [24, 10, 20, 30, 40, 49, 40, 30] [24, 10, 20, 30, 40, 49, 40, 30] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [2, 20, 1, 14, 0, 2] [2, 20, 1, 14, 0, 2] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [12, 9, 600, 40, 599, 49, 25, 30, 11] [12, 9, 600, 40, 599, 49, 25, 30, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [16, 41, 60, 17, 41, 17] [16, 41, 60, 17, 41, 17] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [31, 10, 48, 9, 20, 30, 41, 49, 20] [31, 10, 48, 9, 20, 30, 41, 49, 20] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [20, 20, 20, 310, 11, 30] [20, 20, 20, 310, 11, 30] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [60, 11, 17, 47, 11] [60, 11, 17, 47, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [0, (-2), 14, 14] [0, (-2), 14, 14] [0, 0, 0, 0]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [22, 21, (-1), 5, 6, 6, 0, 6, 6] [22, 21, (-1), 5, 6, 6, 0, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [100, 5, 200, 11, 400, 500, 42] [100, 5, 200, 11, 400, 500, 42] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [1, 0, 30, 2, 3, 90, 4, 5, 6, 4] [1, 0, 30, 2, 3, 90, 4, 5, 6, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [10, 11, 20, 40, 39, 8, 20, 10] [10, 11, 20, 40, 39, 8, 20, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [7, 8, 9, 10, 11, 11] [7, 8, 9, 10, 11, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [19, 10, 20, 13, 20, 3, 11, 40] [19, 10, 20, 13, 20, 3, 11, 40] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [18, 19, 10, 13, 20, 11, 40, 18] [18, 19, 10, 13, 20, 11, 40, 18] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [22, 21, (-1), 5, 6, (-1), 14, 0, 6, 6] [22, 21, (-1), 5, 6, (-1), 14, 0, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [59, 11, 9, 40, 50] [59, 11, 9, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [47, 2, 20, 15, 13, 14, 10, 20] [47, 2, 20, 15, 13, 14, 10, 20] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [12, 20, 30, 5, 6, 40, 50] [12, 20, 30, 5, 6, 40, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [41, 30, 22, 40, 49, 41] [41, 30, 22, 40, 49, 41] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [47, 2, 20, 20, 15, 10] [47, 2, 20, 20, 15, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [20, 20, 30, 40, 51, 50] [20, 20, 30, 40, 51, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [2, 20, 1, 14, 0, 41, 2] [2, 20, 1, 14, 0, 41, 2] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [41, 400, 19, 30, 70, 42, 41, 19] [41, 400, 19, 30, 70, 42, 41, 19] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [30, 40, 599, 10] [30, 40, 599, 10] [0, 0, 0, 0]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [300, 0, (-2), 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [300, 0, (-2), 1, (-2), (-2), 29, (-2), 1, (-2), (-2), (-2), (-2), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [(-1), 3, 6, 7, 5, 6, 6, 6, 6] [(-1), 3, 6, 7, 5, 6, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [60, 40, 10, 20, 30, 39, 30] [60, 40, 10, 20, 30, 39, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [11, 10, 20, 30, 40, 49, 40, 30, 49] [11, 10, 20, 30, 40, 49, 40, 30, 49] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [41, 30, 49, 13, 41, 13] [41, 30, 49, 13, 41, 13] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [(-1), 3, 6, 70, 5, 6, 6, 5, 6, 6, 6] [(-1), 3, 6, 70, 5, 6, 6, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [20, 30, 180] [20, 30, 180] [0, 0, 0]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [12, 9, 20, 9, 40, 49, 25, 30, 9, 9] [12, 9, 20, 9, 40, 49, 25, 30, 9, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [0, 10, 42] [0, 10, 42] [0, 0, 0]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [31, 10, (-1), 30, 40, 50] [31, 10, (-1), 30, 40, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [90, 56, 420, 600, 600, 56, 90] [90, 56, 420, 600, 600, 56, 90] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [20, 20, 8, 30] [20, 20, 8, 30] [0, 0, 0, 0]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [(-1), 2, 3, 4, 5, 6, 6, 2, 2] [(-1), 2, 3, 4, 5, 6, 6, 2, 2] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [25, (-1), 15, 45, 20] [25, (-1), 15, 45, 20] [0, 0, 0, 0, 0]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [59, 11, 500, 40, 58, 50] [59, 11, 500, 40, 58, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [41, 41, 20, 30, 40, 49, 41, 30, 41, 40] [41, 41, 20, 30, 40, 49, 41, 30, 41, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [34, 11, 14, 12, 420, 420, 420] [34, 11, 14, 12, 420, 420, 420] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [300, 0, 300, (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [300, 0, 300, (-2), 1, (-2), (-2), 1, (-2), (-1), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [90, 30, 22, 50] [90, 30, 22, 50] [0, 0, 0, 0]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [7, 8, 19, 11, 10, 23, 23] [7, 8, 19, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [20, 20, 20, 311, 11] [20, 20, 20, 311, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40, 40, 30] [20, 30, 42, 40, 49, 49, 50, 40, 40, 50, 40, 40, 30] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [90, 30, 420, 40] [90, 30, 420, 40] [0, 0, 0, 0]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [25, 35, 15, 24, 45, 20] [25, 35, 15, 24, 45, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [54, (-2), 72, 48, (-2), (-2)] [54, (-2), 72, 48, (-2), (-2)] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [501, 0, 2, 3, 500, 6] [501, 0, 2, 3, 500, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [45, 20, 30, 40, 50, 50, 40, 50, 40] [45, 20, 30, 40, 50, 50, 40, 50, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [11, 25, 36, 40, 41, 13, 25, 36] [11, 25, 36, 40, 41, 13, 25, 36] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [10, 11, 20, 40, 8, 20, 10, 10] [10, 11, 20, 40, 8, 20, 10, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [(-1), 90, 3, 4, 400, 5, 6] [(-1), 90, 3, 4, 400, 5, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [(-1), 11, 101, 4, 5, 6] [(-1), 11, 101, 4, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [60, 11, 10, 20, 30, 40, 49, 40] [60, 11, 10, 20, 30, 40, 49, 40] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [7, 8, 19, 11, 10, 23] [7, 8, 19, 11, 10, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [(-1), 90, 3, 4, 400, 6, 4, 5] [(-1), 90, 3, 4, 400, 6, 4, 5] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [54, (-1), 3, 6, 40, 7, 5, 6, 6, 6] [54, (-1), 3, 6, 40, 7, 5, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [0, 50, 9, 10, 14, 0] [0, 50, 9, 10, 14, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [18, 19, 10, 13, 21, 11, 40, 18] [18, 19, 10, 13, 21, 11, 40, 18] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [10, 20, 30, 40, 48, 50, 40, 50, 20] [10, 20, 30, 40, 48, 50, 40, 50, 20] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [22, 21, (-1), 5, 6, (-1), 15, 0, 6, 6] [22, 21, (-1), 5, 6, (-1), 15, 0, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [1, 0, 2, 3, 90, 4, 5, 6, 5, 4, 3] [1, 0, 2, 3, 90, 4, 5, 6, 5, 4, 3] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [(-1), 3, 6, 5, 6, 6, 19, 5] [(-1), 3, 6, 5, 6, 6, 19, 5] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [100, 56, 101, 70, 44] [100, 56, 101, 70, 44] [0, 0, 0, 0, 0]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [47, 2, 10, 15, 14, 10, 10] [47, 2, 10, 15, 14, 10, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [100, 19, 56, 200, 300, 400, 500] [100, 19, 56, 200, 300, 400, 500] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [12, 9, 40, 49, 25, 30, 9] [12, 9, 40, 49, 25, 30, 9] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [54, (-1), 3, 6, 40, 8, 4, 6, 6, 6] [54, (-1), 3, 6, 40, 8, 4, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [56, 50, 48, 70, 49, 49, 70, 70] [56, 50, 48, 70, 49, 49, 70, 70] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [10, 30, 40, 50, 10, 11, 40] [10, 30, 40, 50, 10, 11, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [56, 0, 0, 0, 29, 0, 0] [56, 0, 0, 0, 29, 0, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [90, 21, 56, 420, 600, 600, 56, 90] [90, 21, 56, 420, 600, 600, 56, 90] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [100, 5, 200, 11, 400, 500, 42, 500] [100, 5, 200, 11, 400, 500, 42, 500] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [(-2), 2, 3, 5, 5, 6] [(-2), 2, 3, 5, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [399, 20, 30, 40, 50, 20] [399, 20, 30, 40, 50, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [34, 7, 9, 599, 10, 600] [34, 7, 9, 599, 10, 600] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [(-2), 1, (-2), (-2), (-2), (-2), 1, (-2), (-1)] [(-2), 1, (-2), (-2), (-2), (-2), 1, (-2), (-1)] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [7, 300, 9, 14, 10, 11, 10, 20, 23, 23] [7, 300, 9, 14, 10, 11, 10, 20, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [54, (-2), 20, 48, (-2)] [54, (-2), 20, 48, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [56, 0, 0, 0, 0, 0, 56, 56] [56, 0, 0, 0, 0, 0, 56, 56] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [(-1), 600, 5, 6, 6, 6, 6] [(-1), 600, 5, 6, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [7, 2, 9, 10, 11, 10, 20, 23, 23] [7, 2, 9, 10, 11, 10, 20, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [47, 20, 1, 1, 1, 1] [(-1), 2, 3, 4, 5, 6] [48, 18, 2, 3, 4, 5]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [34, 11, 14, 12, 420, 420, 420, 420] [34, 11, 14, 12, 420, 420, 420, 420] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [(-1), 5, 5, 6, 6, 6, 6] [(-1), 5, 5, 6, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [10, 20, 54, 40] [10, 20, 54, 40] [0, 0, 0, 0]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [20, 13, 12, 11] [20, 13, 12, 11] [0, 0, 0, 0]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [10, 20, 30, 40, 50, 50, 50] [10, 20, 30, 40, 50, 50, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [24, 10, 19, 30, 40, 18, 49, 40, 30] [24, 10, 19, 30, 40, 18, 49, 40, 30] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [(-1), (-1), 1, (-2), (-2), 1, (-2), (-1), (-2)] [(-1), (-1), 1, (-2), (-2), 1, (-2), (-1), (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [(-1), 2, 3, 5, 6, 6, 6, 6] [(-1), 2, 3, 5, 6, 6, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [600, 7, 54, 7, 54] [600, 7, 54, 7, 54] [0, 0, 0, 0, 0]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [18, 10, 16, 0, 47, 15, (-1)] [18, 10, 16, 0, 47, 15, (-1)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [0, 2, 42, 5, 3, 4, 5, 6, 5] [0, 2, 42, 5, 3, 4, 5, 6, 5] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [60, 10, 20, 19, 54, 40] [60, 10, 20, 19, 54, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [12, 9, 55, 20, 70, 30, 40, 25, 30, 9, 30] [12, 9, 55, 20, 70, 30, 40, 25, 30, 9, 30] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [10, 13, 3, 20, 3, 11, 11, 40] [10, 13, 3, 20, 3, 11, 11, 40] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [7, 9, 10, 35, 11, 10, 23, 23] [7, 9, 10, 35, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [300, (-1), (-2), 1, (-2), (-2), 1, (-2), (-1), 1] [300, (-1), (-2), 1, (-2), (-2), 1, (-2), (-1), 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [1, 20, 1, 1, 1, 19, 200, 1, 1] [1, 20, 1, 1, 1, 19, 200, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [55, 10, 300, 21] [55, 10, 300, 21] [0, 0, 0, 0]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [11, 20, 30, 40, 20, 50, 30] [11, 20, 30, 40, 20, 50, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [0, (-2), 10, 14, 14, 14] [0, (-2), 10, 14, 14, 14] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [10, 30, 40, 40, 40, 40] [10, 30, 40, 40, 40, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [(-1), 90, 3, 0, 5, 6] [(-1), 90, 3, 0, 5, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [47, 2, 20, 10, 15, 14, 60, 10] [47, 2, 20, 10, 15, 14, 60, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [41, 20, 30, 49, 40, 13, 41, 41] [41, 20, 30, 49, 40, 13, 41, 41] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [56, 20, 30, 40] [56, 20, 30, 40] [0, 0, 0, 0]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [9, 55, 20, 30, 40, 48, 30, 9, 55] [9, 55, 20, 30, 40, 48, 30, 9, 55] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [36, 41, 20, 30, 40, 49, 17, 41, 41] [36, 41, 20, 30, 40, 49, 17, 41, 41] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [0, 0, 25, 0, 0, 0] [0, 0, 25, 0, 0, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [12, 300, 9, 10, 11, 10, 23, 23] [12, 300, 9, 10, 11, 10, 23, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [300, (-1), (-2), 1, (-1), (-2), 1, (-2), (-1), 1, 0, (-2)] [300, (-1), (-2), 1, (-1), (-2), 1, (-2), (-1), 1, 0, (-2)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [12, 9, 39, 40, 25, 30, 10] [12, 9, 39, 40, 25, 30, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [12, 20, 30, 180] [12, 20, 30, 180] [0, 0, 0, 0]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [12, 9, 20, (-1), 40, 49, 25, 30, 9, 9] [12, 9, 20, (-1), 40, 49, 25, 30, 9, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [56, 0, 0, 0, 29, 0, (-1)] [56, 0, 0, 0, 29, 0, (-1)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [22, 21, (-1), 5, 6, (-1), 15, 0, 6, 6, (-1)] [22, 21, (-1), 5, 6, (-1), 15, 0, 6, 6, (-1)] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [2, 20, 15, 13, 14, 10, 20, 13] [2, 20, 15, 13, 14, 10, 20, 13] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [10, 30, 40, 50, 10, 11, 11] [10, 30, 40, 50, 10, 11, 11] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [34, 11, 15, 12, 14, 399, 420, 420] [34, 11, 15, 12, 14, 399, 420, 420] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [47, 2, 20, 501, 10, 15, 14, 10] [47, 2, 20, 501, 10, 15, 14, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [7, 8, 8, 9, 11] [7, 8, 8, 9, 11] [0, 0, 0, 0, 0]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [(-2), 72, 311, 48, (-2)] [(-2), 72, 311, 48, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [41, 60, 17, 41, 41] [41, 60, 17, 41, 41] [0, 0, 0, 0, 0]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [13, 23, 18, 16, 35, 25] [13, 23, 18, 16, 35, 25] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [56, 59, 70, 50] [56, 59, 70, 50] [0, 0, 0, 0]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [3, 2, 20, 20, 15, 3, 14, 42, 9, 10, 15, 15, 3] [3, 2, 20, 20, 15, 3, 14, 42, 9, 10, 15, 15, 3] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [599, 20, 20, 10] [599, 20, 20, 10] [0, 0, 0, 0]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [16, 41, 16, 17, 41, 17] [16, 41, 16, 17, 41, 17] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [6, 11, 10, 10] [6, 11, 10, 10] [0, 0, 0, 0]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [12, 9, 20, 40, 49, 25, 30, 9, 20] [12, 9, 20, 40, 49, 25, 30, 9, 20] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [13, 23, 9, 16, 35, 49, 25] [13, 23, 9, 16, 35, 49, 25] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [47, 20, 1, 1, 1, 1] [47, 20, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [41, 30, 13, 49, 13, 39, 12, 41] [41, 30, 13, 49, 13, 39, 12, 41] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [11, 36, 420, 72] [11, 36, 420, 72] [0, 0, 0, 0]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [0, 0, 0, 0, 48, 0, 17, 0] [0, 0, 0, 0, 48, 0, 17, 0] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [10, 30, 59, 40, 10, 11] [10, 30, 59, 40, 10, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [11, 49, 25, 36, 40, 41, 13, 25, 36, 13] [11, 49, 25, 36, 40, 41, 13, 25, 36, 13] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [18, 39, 10, 47, 15, 18] [18, 39, 10, 47, 15, 18] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [1, 1, 1, 1, 1, 19, 200, 1, 1] [1, 1, 1, 1, 1, 19, 200, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [10, 30, 1, 40, 50, 500, 10, 10] [10, 30, 1, 40, 50, 500, 10, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [7, 9, 11, 90, 10, 23, 23, 12, 599] [7, 9, 11, 90, 10, 23, 23, 12, 599] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [12, 9, 60, 39, 40, 25, 30, 10] [12, 9, 60, 39, 40, 25, 30, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [0, 2, 599, 3, 500, 5, 6] [0, 2, 599, 3, 500, 5, 6] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [11, 20, 30, 40, 29, 49, 11, 11, 11] [11, 20, 30, 40, 29, 49, 11, 11, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [(-1), 90, 11, 4, 5, 6, 6, 5] [(-1), 90, 11, 4, 5, 6, 6, 5] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [10, 30, 70, 50, 10, 10] [10, 30, 70, 50, 10, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [7, 9, 11, 51, 23] [7, 9, 11, 51, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [9, 20] [9, 20] [0, 0]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [60, 10, 20, 30, 59, 59] [60, 10, 20, 30, 59, 59] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [56, 29, 0, 0, 29, 0] [56, 29, 0, 0, 29, 0] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [180, (-1), 3, 6, 5, 10, 6, 6] [180, (-1), 3, 6, 5, 10, 6, 6] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [34, 30, 41] [34, 30, 41] [0, 0, 0]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [10, 19, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40, 40] [10, 19, 30, 42, 40, 49, 49, 50, 40, 50, 40, 40, 40] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [41, 19, 30, 59, 42, 59] [41, 19, 30, 59, 42, 59] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [7, 8, 36, 11, 599, 10, 23] [7, 8, 36, 11, 599, 10, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [(-1), 90, 3, 4, 400, 6] [(-1), 90, 3, 4, 400, 6] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [0, 2, 3, 90, 4, 5, 6, 4, 4] [0, 2, 3, 90, 4, 5, 6, 4, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [34, 11, 15, 12, 14, 420, 420] [34, 11, 15, 12, 14, 420, 420] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [30, 40, 599, 10, 599] [30, 40, 599, 10, 599] [0, 0, 0, 0, 0]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [10, 20, 23, 40] [10, 20, 23, 40] [0, 0, 0, 0]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [60, 11, 17] [60, 11, 17] [0, 0, 0]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [41, 20, 30, (-2), 40, 49, 41] [41, 20, 30, (-2), 40, 49, 41] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [] [] []
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [(-2), (-3), (-4), (-5)] [(-1), (-2), (-3), (-4)] [1, 1, 1, 1]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [0] [0] [0]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [0, 0, 0, 0, 0, 0] [1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [0, 5, 0, 0, 0, 4] [4, 1, 1, 0, 0, (-2)] [4, 4, 1, 0, 0, 6]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [1] [1] [0]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [(-1)] [(-5)] [4]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [0] [1] [1]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [(-1), (-3), (-2), 0, 4] [(-2), (-4), (-1), 1, 0] [1, 1, 1, 1, 4]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [0, 10000000] [10000000, 0] [10000000, 10000000]
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [56, 59, 70, 45, 45] [56, 59, 70, 45, 45] [0, 0, 0, 0, 0]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [54, 60, 72, 48] [54, 60, 72, 48] [0, 0, 0, 0]
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [0, 2, 3, 4, 5] [0, 2, 3, 4, 5] [0, 0, 0, 0, 0]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [20, 30, 40, 50] [20, 30, 40, 50] [0, 0, 0, 0]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [54, 72, 48] [54, 72, 48] [0, 0, 0]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [54, 60, 71, 48] [54, 60, 71, 48] [0, 0, 0, 0]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [4, 9, 15, 21, 28, 29] [4, 9, 15, 21, 28, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [56, 46, 70, 45, 45] [56, 46, 70, 45, 45] [0, 0, 0, 0, 0]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [7, 8, 9, 10] [7, 8, 9, 10] [0, 0, 0, 0]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [25, 35, 15, 45, 20, 35] [25, 35, 15, 45, 20, 35] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [54, 60, 71, 48, 54] [54, 60, 71, 48, 54] [0, 0, 0, 0, 0]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [13, 23, 9, 17, 25, 23] [11, 20, 10, 13, 14, 23] [2, 3, 1, 4, 11, 0]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [4, 9, 16, 21, 28, 29] [4, 9, 16, 21, 28, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [54, 61, 71, 48] [54, 61, 71, 48] [0, 0, 0, 0]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [55, 60, 71, 48, 48] [55, 60, 71, 48, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [56, 46, 70, 45, 45, 70] [56, 46, 70, 45, 45, 70] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [60, 46, 70, 17, 70] [60, 46, 70, 17, 70] [0, 0, 0, 0, 0]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [0, 2, 3, 4, 5, 3] [0, 2, 3, 4, 5, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [54, 0, 71, 72, 48] [54, 0, 71, 72, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [0, 2, 3, (-1), 4, 5, 3] [0, 2, 3, (-1), 4, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [54, 61, 71, 48, 61] [54, 61, 71, 48, 61] [0, 0, 0, 0, 0]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [10, 30, 40, 50] [10, 30, 40, 50] [0, 0, 0, 0]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [4, 9, 16, 28, 29] [4, 9, 16, 28, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [25, 35, 15, 45, 20, 35, 45, 15, 35] [25, 35, 15, 45, 20, 35, 45, 15, 35] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [(-1), (-2), 1, (-1), (-2), 1] [0, 0, 0, 0, 0, 0] [1, 2, 1, 1, 2, 1]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [11, 20, 10, 14, 23] [11, 20, 10, 14, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [10, 30, 31, 40, 13] [10, 30, 31, 40, 13] [0, 0, 0, 0, 0]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [72, 48] [72, 48] [0, 0]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [11, 20, 10, 14, 23, 14] [11, 20, 10, 14, 23, 14] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [10, 30, 39, 39, 50, 50] [10, 30, 39, 39, 50, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [10, 30, 32, 40, 13] [10, 30, 32, 40, 13] [0, 0, 0, 0, 0]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [10, 70, 20, 30, 40, 50] [10, 70, 20, 30, 40, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [20, 49, 30, 40, 50] [20, 49, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [55, 60, 71, 48] [55, 60, 71, 48] [0, 0, 0, 0]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [71, 48] [71, 48] [0, 0]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [71, 25, 35, 15, 45, 20] [71, 25, 35, 15, 45, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [4, 9, 15, 40, 28, 29] [4, 9, 15, 40, 28, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [54, 60, 72] [54, 60, 72] [0, 0, 0]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [10, 20, 30, 40, 30] [10, 20, 30, 40, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [10, 30, 72, 40, 13] [10, 30, 72, 40, 13] [0, 0, 0, 0, 0]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [100, 15, 21, 28, 29] [100, 15, 21, 28, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [11, 20, 10, 14, 19, 23] [11, 20, 10, 14, 19, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [1, 3, 1, 1, 1, 1, 1] [1, 3, 1, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [20, 10, 14, 19, 23] [20, 10, 14, 19, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [(-1), (-2), 1, (-1), (-2), 1] [(-1), (-2), 1, (-1), (-2), 1] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [2, 3, 59, 4, 5, 3] [2, 3, 59, 4, 5, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [300, (-1), 1, (-1), (-2), 1, (-2)] [300, (-1), 1, (-1), (-2), 1, (-2)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [0, 2, 31, 4, 5, 3] [0, 2, 31, 4, 5, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [11, 20, 10, 19, 23] [11, 20, 10, 19, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [2, 3, 5, 3] [2, 3, 5, 3] [0, 0, 0, 0]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [10, 30, 50] [10, 30, 50] [0, 0, 0]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [13, 24, 9, 17, 25, 23] [11, 20, 10, 13, 14, 23] [2, 4, 1, 4, 11, 0]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [20, 49, 11, 50, 20] [20, 49, 11, 50, 20] [0, 0, 0, 0, 0]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [60, 72, 48] [60, 72, 48] [0, 0, 0]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [20, 49, 30, 50] [20, 49, 30, 50] [0, 0, 0, 0]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [11, 19, 10, 14, 19, 23] [11, 19, 10, 14, 19, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [55, 60, 48, 48] [55, 60, 48, 48] [0, 0, 0, 0]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [9, 10, 20, 30, 35] [9, 10, 20, 30, 35] [0, 0, 0, 0, 0]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [10, 30] [10, 30] [0, 0]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [20, 21, 14, 19, 23, 20] [20, 21, 14, 19, 23, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [70, 70, 30, 40, 50, 70] [70, 70, 30, 40, 50, 70] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [10, 30, 39, 50, 50] [10, 30, 39, 50, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [0, 2, 3, 4, 6] [0, 2, 3, 4, 6] [0, 0, 0, 0, 0]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [4, 9, 15, 40, 28, 9, 29, 9] [4, 9, 15, 40, 28, 9, 29, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [10, 30, 71, 40, 13] [10, 30, 71, 40, 13] [0, 0, 0, 0, 0]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [20, 30, 50] [20, 30, 50] [0, 0, 0]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [11, 20, 10, 14, 23, 14, 10, 20] [11, 20, 10, 14, 23, 14, 10, 20] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [20, 21, 14, 19, 23] [20, 21, 14, 19, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [54, 60] [54, 60] [0, 0]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [54, 60, 71, 48, 54, 60] [54, 60, 71, 48, 54, 60] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [10, 6, 8, 9, 10, 7, 28, 11] [10, 6, 8, 9, 10, 7, 28, 11] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [6, 54, 60] [6, 54, 60] [0, 0, 0]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [60, 48] [60, 48] [0, 0]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [2, 3, 3, 5, 3] [2, 3, 3, 5, 3] [0, 0, 0, 0, 0]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [4, 9, 15, 40, 200, 29] [4, 9, 15, 40, 200, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [48, 48, 48] [48, 48, 48] [0, 0, 0]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [20, 30, 500] [20, 30, 500] [0, 0, 0]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [10, 20, 30, 40, 20] [10, 20, 30, 40, 20] [0, 0, 0, 0, 0]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [54, 60, 71, 48, 60] [54, 60, 71, 48, 60] [0, 0, 0, 0, 0]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [54, 60, 71, 48, 54, 60, 60, 60] [54, 60, 71, 48, 54, 60, 60, 60] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [60, 45, 70, 17, 70, 70] [60, 45, 70, 17, 70, 70] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [9, 10, 20, 35] [9, 10, 20, 35] [0, 0, 0, 0]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [60, 48, 48] [60, 48, 48] [0, 0, 0]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [20, 49, 11, 12, 50] [20, 49, 11, 12, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [9, 30, 20, 30, 500] [9, 30, 20, 30, 500] [0, 0, 0, 0, 0]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [60, 71, 48] [60, 71, 48] [0, 0, 0]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [71, 48, 48] [71, 48, 48] [0, 0, 0]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [54, 0, 71, 72, 72, 48] [54, 0, 71, 72, 72, 48] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [4, 9, 15, 40, 28, 29, 28] [4, 9, 15, 40, 28, 29, 28] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [0, 2, 4, 3, 4, 5, 3] [0, 2, 4, 3, 4, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [180, 0, 2, 3, (-1), 4, 5, 3] [180, 0, 2, 3, (-1), 4, 5, 3] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [54, 0, 71, 72, 0, 48, 0] [54, 0, 71, 72, 0, 48, 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [25, 35, 15, 45, 20, 35, 45, 15, 49, 35] [25, 35, 15, 45, 20, 35, 45, 15, 49, 35] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [0, 2, 31, 4, 5, 600, 3] [0, 2, 31, 4, 5, 600, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [11, 20, 10, 56, 23] [11, 20, 10, 56, 23] [0, 0, 0, 0, 0]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [18, 10, 47, 15] [18, 10, 47, 15] [0, 0, 0, 0]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [18, 10, 47, 15, 18, 18] [18, 10, 47, 15, 18, 18] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [54, 0, 71, 72, 0, 48, 71, 0] [54, 0, 71, 72, 0, 48, 71, 0] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [11, 20, 10, 14, 420, 23, 14] [11, 20, 10, 14, 420, 23, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [48, 48, 48, 48] [48, 48, 48, 48] [0, 0, 0, 0]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [10, 70, 30, 30, 30, 40, 50] [10, 70, 30, 30, 30, 40, 50] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [10, 11, 20, 19, 10, 19, 23] [10, 11, 20, 19, 10, 19, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [7, 8, 9, 8] [7, 8, 9, 8] [0, 0, 0, 0]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [4, 9, 15, 40, 28, 9, 29, 9, 4] [4, 9, 15, 40, 28, 9, 29, 9, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [10, 30, 40, 15] [10, 30, 40, 15] [0, 0, 0, 0]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [4, 9, 15, 40, 28, 9, 70, 9] [4, 9, 15, 40, 28, 9, 70, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [0, 2, 3, 4, 5, 4, 2] [0, 2, 3, 4, 5, 4, 2] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [20, 49, 30] [20, 49, 30] [0, 0, 0]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [4, 9, 21, 10, 29] [4, 9, 21, 10, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [2, 3, 5, 3, 3] [2, 3, 5, 3, 3] [0, 0, 0, 0, 0]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [54, 0, 71, 72, 0, 48, 0, 72, 0] [54, 0, 71, 72, 0, 48, 0, 72, 0] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [(-1), 20, 30, 40] [(-1), 20, 30, 40] [0, 0, 0, 0]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [0, 3, 3, 4, 5] [0, 3, 3, 4, 5] [0, 0, 0, 0, 0]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [30, 71, 40, 13, 13, 30] [30, 71, 40, 13, 13, 30] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [11, 20, 10, 59, 23, 11] [11, 20, 10, 59, 23, 11] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [4, 9, 40, 28, 29, 180] [4, 9, 40, 28, 29, 180] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [0, 2, 3, 4] [0, 2, 3, 4] [0, 0, 0, 0]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [25, 35, 15, 45, 20, 35, 45, 15, 49, 35, 25] [25, 35, 15, 45, 20, 35, 45, 15, 49, 35, 25] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [48] [48] [0]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [1, 1, 1, 1, 29, 1, 1, 1] [1, 1, 1, 1, 29, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [4, 9, 15, 21, (-2)] [4, 9, 15, 21, (-2)] [0, 0, 0, 0, 0]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [9, 30] [9, 30] [0, 0]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [10, 30, 30] [10, 30, 30] [0, 0, 0]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [4, 9, 15, 29] [4, 9, 15, 29] [0, 0, 0, 0]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [60, 71, 48, 54, 54] [60, 71, 48, 54, 54] [0, 0, 0, 0, 0]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [4, 9, 28, 29, 180] [4, 9, 28, 29, 180] [0, 0, 0, 0, 0]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [20, 49, 11, 55, 50] [20, 49, 11, 55, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [25, 10, 30, 31, 40, 13] [25, 10, 30, 31, 40, 13] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [18, 10, 47, 3, 16, 15] [18, 10, 47, 3, 16, 15] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [13, 23, 9, 17, 25] [13, 23, 9, 17, 25] [0, 0, 0, 0, 0]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [70, 70, 30, 40, 70] [70, 70, 30, 40, 70] [0, 0, 0, 0, 0]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [71, 48, 49] [71, 48, 49] [0, 0, 0]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [0, 3, 4, 5, 3, 5] [0, 3, 4, 5, 3, 5] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [54, 60, 71, 71] [54, 60, 71, 71] [0, 0, 0, 0]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [11, 20, 10, 59, 22, 23, 11, 11] [11, 20, 10, 59, 22, 23, 11, 11] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [56, 46, 70, 69, 45, 45] [56, 46, 70, 69, 45, 45] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [10, 70, 30, 30, 30, 50] [10, 70, 30, 30, 30, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [2, 46, 3, 3, 5, 3] [2, 46, 3, 3, 5, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [56, 59, 70, 45, 59] [56, 59, 70, 45, 59] [0, 0, 0, 0, 0]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [9, 9, 10, 20, 35] [9, 9, 10, 20, 35] [0, 0, 0, 0, 0]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [4, 9, 15, 40, 29, 9, 29, 9] [4, 9, 15, 40, 29, 9, 29, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [4, 9, 16, 40, 200, 29] [4, 9, 16, 40, 200, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [8, 30, 40] [8, 30, 40] [0, 0, 0]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [10, 11, 20, 19, 10, 19, 23, 10] [10, 11, 20, 19, 10, 19, 23, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [12, 11, 20, 22, 9, 19, 23] [12, 11, 20, 22, 9, 19, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [11, 13, 20, 10, 14, 420, 23, 14] [11, 13, 20, 10, 14, 420, 23, 14] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [4, 9, 40, 28, 29, 180, 9] [4, 9, 40, 28, 29, 180, 9] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [18, 10, 47, 15, 47, 47] [18, 10, 47, 15, 47, 47] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [54, 71, 73, 72, 48, 54] [54, 71, 73, 72, 48, 54] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [2, 3, 5] [2, 3, 5] [0, 0, 0]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [4, 9, 15, 40, 200, 29, 40] [4, 9, 15, 40, 200, 29, 40] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [4, 9, 15, 21, 29, 29] [4, 9, 15, 21, 29, 29] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [20, 21, 14, 19, 23, 21] [20, 21, 14, 19, 23, 21] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [30] [30] [0]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [9, 40, 28, 29, 9] [9, 40, 28, 29, 9] [0, 0, 0, 0, 0]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [20, 21, 14, 19, 420, 23, 20, 19, 21] [20, 21, 14, 19, 420, 23, 20, 19, 21] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [60, 45, 17, 70, 70] [60, 45, 17, 70, 70] [0, 0, 0, 0, 0]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [24, 10, 30, 31, 40, 13] [24, 10, 30, 31, 40, 13] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [2, 3, 59, 4, 5, 3, 5] [2, 3, 59, 4, 5, 3, 5] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [5, 2, 5, 3, 3] [5, 2, 5, 3, 3] [0, 0, 0, 0, 0]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [20, 30, 50, 20] [20, 30, 50, 20] [0, 0, 0, 0]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [11, 20, 10, 14, 23, 23] [11, 20, 10, 14, 23, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [20, 10, 14, 19, 23, 23] [20, 10, 14, 19, 23, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [10, 30, 39, 50, 50, 39] [10, 30, 39, 50, 50, 39] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [(-1), (-2), (-2), 1, (-1), (-2), 1] [(-1), (-2), (-2), 1, (-1), (-2), 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [1, 1, 1, 15, 1, 1, 1] [1, 1, 1, 15, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [30, 30] [30, 30] [0, 0]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [54, 60, 71, 46, 48, 60, 60] [54, 60, 71, 46, 48, 60, 60] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [9, 10, 40, 28, 29, 9] [9, 10, 40, 28, 29, 9] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [54, 71, 72, 72, 48] [54, 71, 72, 72, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [1, 1, 1, 29, 1, 1, 1] [1, 1, 1, 29, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [0, 2, 4, 3, 4, 5] [0, 2, 4, 3, 4, 5] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [54, 60, 72, 54] [54, 60, 72, 54] [0, 0, 0, 0]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [4, 9, 60, 40, 14, 28, 9, 29, 9, 4] [4, 9, 60, 40, 14, 28, 9, 29, 9, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [10, 20, 30, 40, 20, 30] [10, 20, 30, 40, 20, 30] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [10, 20, 30, 23] [10, 20, 30, 23] [0, 0, 0, 0]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [4, 41, 9, 40, 28, 29, 180, 9, 4] [4, 41, 9, 40, 28, 29, 180, 9, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [10, 10, 6, 8, 10, 7, 28, 11] [10, 10, 6, 8, 10, 7, 28, 11] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [0, 2, 31, 4, 5, 600, 3, 3, 5, 3] [0, 2, 31, 4, 5, 600, 3, 3, 5, 3] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [10, 11, 20, 19, 10, 19, 41, 10] [10, 11, 20, 19, 10, 19, 41, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [13, 11, 20, 10, 14, 23, 14] [13, 11, 20, 10, 14, 23, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [18, 10, 48, 47, 15, 47, 47] [18, 10, 48, 47, 15, 47, 47] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [54, 72, 48, 48, 72] [54, 72, 48, 48, 72] [0, 0, 0, 0, 0]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [19, 10, 14, 19, 23, 23] [19, 10, 14, 19, 23, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [20, 21, 14, 19, 420, 23, 20, 19, 21, 19] [20, 21, 14, 19, 420, 23, 20, 19, 21, 19] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [18, 10, 47, 3, 16, 54, 15] [18, 10, 47, 3, 16, 54, 15] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [72, 47, 48] [72, 47, 48] [0, 0, 0]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [0, 61, 3, 4, 400] [0, 61, 3, 4, 400] [0, 0, 0, 0, 0]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [18, 10, 47, 3, 16, 18] [18, 10, 47, 3, 16, 18] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [10, 10, 20, 19, 10, 19, 41, 10, 41] [10, 10, 20, 19, 10, 19, 41, 10, 41] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [56, 59, 70, 45, 58] [56, 59, 70, 45, 58] [0, 0, 0, 0, 0]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [18, 10, 47, 59, 10, 10] [18, 10, 47, 59, 10, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [13, 11, 20, 400, 10, 14, 23, 14, 14, 14] [13, 11, 20, 400, 10, 14, 23, 14, 14, 14] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [4, 9, 15, 40, 28, 71, 29, 28] [4, 9, 15, 40, 28, 71, 29, 28] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [54, 71, 48, 61] [54, 71, 48, 61] [0, 0, 0, 0]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [300, (-1), 1, (-2), 1, (-2)] [300, (-1), 1, (-2), 1, (-2)] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [56, 46, 70, 69, 45, 45, 69] [56, 46, 70, 69, 45, 45, 69] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [0, 61, 3, 4] [0, 61, 3, 4] [0, 0, 0, 0]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [18, 10, 47, 15, 0, 47] [18, 10, 47, 15, 0, 47] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [53, 54, 60] [53, 54, 60] [0, 0, 0]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [51, 53, 54, 60] [51, 53, 54, 60] [0, 0, 0, 0]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [25, 35, 15, 45, 20] [18, 10, 47, 15, 47] [7, 25, 32, 30, 27]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [71] [71] [0]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [60, 72, 61, 48] [60, 72, 61, 48] [0, 0, 0, 0]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [10, 30, 71, 40, 13, 30] [10, 30, 71, 40, 13, 30] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [54, 6, 71, 72, 72, 48] [54, 6, 71, 72, 72, 48] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [4, 9, 15, 40, 28, 9, 70, 3, 9] [4, 9, 15, 40, 28, 9, 70, 3, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [10, 69, 30, 40, 50] [10, 69, 30, 40, 50] [0, 0, 0, 0, 0]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [4, 2, 3, 3, 5, 3, 3] [4, 2, 3, 3, 5, 3, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [55, 4, 48, 48] [55, 4, 48, 48] [0, 0, 0, 0]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [300, (-1), 1, (-2), 1, (-2), 1] [300, (-1), 1, (-2), 1, (-2), 1] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [18, 10, 47, 15, 47, 10] [18, 10, 47, 15, 47, 10] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [41, 11, 10, 20, 10, 59, 23, 11, 11] [41, 11, 10, 20, 10, 59, 23, 11, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [100, 200, 300, 400, 500, 500] [100, 200, 300, 400, 500, 500] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [54, 61, 48, 61] [54, 61, 48, 61] [0, 0, 0, 0]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [11, 20, 21, 10, 14, 19, 23] [11, 20, 21, 10, 14, 19, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [11, 20, 10, 59, 22, 23, 11, 11, 11] [11, 20, 10, 59, 22, 23, 11, 11, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [2, 46, 3, 35, 3, 5, 3] [2, 46, 3, 35, 3, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [10, 20, 41, 20] [10, 20, 41, 20] [0, 0, 0, 0]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [24, 50, 9, 15, 40, 28, 29] [24, 50, 9, 15, 40, 28, 29] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [10, 30, 39, 39, 50, 50, 39] [10, 30, 39, 39, 50, 50, 39] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [4, 9, 28, 29, 180, 9] [4, 9, 28, 29, 180, 9] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [30, 51] [30, 51] [0, 0]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [54, 50, 60, 71, 48, 60] [54, 50, 60, 71, 48, 60] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [200, 72] [200, 72] [0, 0]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [60, 71, 48, 60] [60, 71, 48, 60] [0, 0, 0, 0]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [18, 39, 10, 47, 15] [18, 39, 10, 47, 15] [0, 0, 0, 0, 0]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [11, 13, 20, 10, 14, 420, 23, 15] [11, 13, 20, 10, 14, 420, 23, 15] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [1, 11, 1, 1, 14, 15, 20, 1, 1, 1] [1, 11, 1, 1, 14, 15, 20, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [0, 2, 3, 4, 5, 4, 2, 0] [0, 2, 3, 4, 5, 4, 2, 0] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [25, 34, 15, 45, 20, 35, 45, 15, 49, 35, 25] [25, 34, 15, 45, 20, 35, 45, 15, 49, 35, 25] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [4, 90, 3, 28, 28, 29, 29, 180, 9] [4, 90, 3, 28, 28, 29, 29, 180, 9] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [310, 10, 20, 35] [310, 10, 20, 35] [0, 0, 0, 0]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [30, 40] [30, 40] [0, 0]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [30, 40, 40, 40] [30, 40, 40, 40] [0, 0, 0, 0]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [10, 30, 39, 39, 35, 50, 39] [10, 30, 39, 39, 35, 50, 39] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [48, 48] [48, 48] [0, 0]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [18, 10, 14, 47, 15, 24, 10] [18, 10, 14, 47, 15, 24, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [30, 20, 30, 500] [30, 20, 30, 500] [0, 0, 0, 0]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [(-1), 2, 4, 3, 4, 5, 3] [(-1), 2, 4, 3, 4, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [2, 46, 3, 3, 2, 5, 3, 3] [2, 46, 3, 3, 2, 5, 3, 3] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [(-1), 2, 4, 3, 4, 5, 0, 3] [(-1), 2, 4, 3, 4, 5, 0, 3] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [11, 20, 11, 10, 19, 23] [11, 20, 11, 10, 19, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [11, 20, 21, 10, 14, 19, 23, 19] [11, 20, 21, 10, 14, 19, 23, 19] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [35, 4, 16, 40, 200, 29, 9] [35, 4, 16, 40, 200, 29, 9] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [20, 49, 50, 30] [20, 49, 50, 30] [0, 0, 0, 0]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [54, 45, 71, 48, 62] [54, 45, 71, 48, 62] [0, 0, 0, 0, 0]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [71, 48, 70, 49] [71, 48, 70, 49] [0, 0, 0, 0]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [49, 47, 48] [49, 47, 48] [0, 0, 0]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [11, 24, 19, 10, 14, 19, 23] [11, 24, 19, 10, 14, 19, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [420, 60] [420, 60] [0, 0]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [18, 10, 47, 59, 10] [18, 10, 47, 59, 10] [0, 0, 0, 0, 0]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [10, 30, 39, 39, 35, 50] [10, 30, 39, 39, 35, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [24, 19, 10, 14, 19, 23] [24, 19, 10, 14, 19, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [20, 49, 30, 30] [20, 49, 30, 30] [0, 0, 0, 0]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [1, 11, 1, 1, 14, 15, 20, 1, 11, 1, 1, 20, 15] [1, 11, 1, 1, 14, 15, 20, 1, 11, 1, 1, 20, 15] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [10, 69, 30, 47, 50, 50] [10, 69, 30, 47, 50, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [13, 48, 11, 20, 41, 400, 10, 14, 23, 14, 14, 14] [13, 48, 11, 20, 41, 400, 10, 14, 23, 14, 14, 14] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [55, 60, 61, (-2), 71, 48] [55, 60, 61, (-2), 71, 48] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [2, 4, 3, 4, 5, 3] [2, 4, 3, 4, 5, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [10, 30, 39, 39, 50, 39] [10, 30, 39, 39, 50, 39] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [7, 8, 9, 18, 10, 7] [7, 8, 9, 18, 10, 7] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [20, 49, 70, 30, 49, 50] [20, 49, 70, 30, 49, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [70, 25, 35, 15, 45, 20] [70, 25, 35, 15, 45, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [12, 11, 20, 22, 9, 10, 19, 23, 11] [12, 11, 20, 22, 9, 10, 19, 23, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [11, 20, 10, 13, 14, 23] [11, 20, 10, 13, 14, 23] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [20, 20, 14, 18, 23, 21] [20, 20, 14, 18, 23, 21] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [100, 21, 28, 29] [100, 21, 28, 29] [0, 0, 0, 0]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [11, 20, 10, 14, 23, 13] [11, 20, 10, 14, 23, 13] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [11, 24, 19, 10, 50, 14, 19, 23] [11, 24, 19, 10, 50, 14, 19, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [70, 25, 35, 45, 70] [70, 25, 35, 45, 70] [0, 0, 0, 0, 0]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [(-2), 1, (-1), (-2), 1] [(-2), 1, (-1), (-2), 1] [0, 0, 0, 0, 0]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [32, 49, 11, 55, 55, 50] [32, 49, 11, 55, 55, 50] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [400, 30, 40] [400, 30, 40] [0, 0, 0]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [17, 0, 2, 4, 3, 4, 5, 3] [17, 0, 2, 4, 3, 4, 5, 3] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [20, 49, 11, 12, 51, 12] [20, 49, 11, 12, 51, 12] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [56, 59, 70, 45, 59, 56] [56, 59, 70, 45, 59, 56] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [11, 13, 20, 10, 14, 23, 14] [11, 13, 20, 10, 14, 23, 14] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [0, 2, 3, 4, 5, 4, 2, 2] [0, 2, 3, 4, 5, 4, 2, 2] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [11, 19, 10, 14, 19, 62] [11, 19, 10, 14, 19, 62] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [4, 9, 39, 180, 28, 29, 180] [4, 9, 39, 180, 28, 29, 180] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [420, 60, 60] [420, 60, 60] [0, 0, 0]
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [1, 54, 60, 72, 72, 54] [1, 54, 60, 72, 72, 54] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [70, 49] [70, 49] [0, 0]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [0, 2, 4, 6, 4] [0, 2, 4, 6, 4] [0, 0, 0, 0, 0]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [8, 46, 10, 40, 29, 9] [8, 46, 10, 40, 29, 9] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [20, 49, 49, 50, 30] [20, 49, 49, 50, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [300, (-1), 1, (-2), 2, 45, (-2)] [300, (-1), 1, (-2), 2, 45, (-2)] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [20, 14, 14, 19, 22, 23, 23] [20, 14, 14, 19, 22, 23, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [100, 200, 300, 400, 500, 500, 500] [100, 200, 300, 400, 500, 500, 500] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [4, 9, 16, 15, 40, 29, 29, 40, 4] [4, 9, 16, 15, 40, 29, 29, 40, 4] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [72, 1, 47, 48] [72, 1, 47, 48] [0, 0, 0, 0]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [11, 20, 10, 14, 23, 13, 10] [11, 20, 10, 14, 23, 13, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [39, 30, 70, 40, 13, 13, 30] [39, 30, 70, 40, 13, 13, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [4, 9, 16, 46, 21, 28, 29, 4] [4, 9, 16, 46, 21, 28, 29, 4] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [25, 35, 15, 45, 35] [25, 35, 15, 45, 35] [0, 0, 0, 0, 0]
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [27, 100, 21, 28, 29] [27, 100, 21, 28, 29] [0, 0, 0, 0, 0]
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [1, 1, 29, 1, 1, 1] [1, 1, 29, 1, 1, 1] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [10, 71, 40, 13] [10, 71, 40, 13] [0, 0, 0, 0]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [(-1), 4, 3, 4, 5, 18, 0, 3, 3] [(-1), 4, 3, 4, 5, 18, 0, 3, 3] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [180, 10, 6, 8, 9, 10, 7, 28, 11] [180, 10, 6, 8, 9, 10, 7, 28, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [41, 11, 10, 20, 59, 11, 11, 10] [41, 11, 10, 20, 59, 11, 11, 10] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [12, 11, 20, 22, 9, 19, 23, 9] [12, 11, 20, 22, 9, 19, 23, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [20, 10, 14, 19, 23, 14] [20, 10, 14, 19, 23, 14] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [25, 35, 15, 47, 45, 20] [25, 35, 15, 47, 45, 20] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [18, 10, 47, 15, 1, 47] [18, 10, 47, 15, 1, 47] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [4, 9, 16, 21, 28, 29, 9, 9] [4, 9, 16, 21, 28, 29, 9, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [6, 8, 54] [6, 8, 54] [0, 0, 0]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [4, 9, 15, 40, 28, 9, 70, 3, 9, 70] [4, 9, 15, 40, 28, 9, 70, 3, 9, 70] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [4, 8, 15, 40, 28, 9, 29, 9] [4, 8, 15, 40, 28, 9, 29, 9] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [11, 20, 10, 14, 420, 23, 32] [11, 20, 10, 14, 420, 23, 32] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [11, 20, 10, 56] [11, 20, 10, 56] [0, 0, 0, 0]
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [(-1), 27, (-2), 1, (-1), (-2), 0] [(-1), 27, (-2), 1, (-1), (-2), 0] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [1, 1, 30, 1, 29, 1, 1, 1] [1, 1, 30, 1, 29, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [30, 51, 12] [30, 51, 12] [0, 0, 0]
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [10, 20, 20, 40, 30] [10, 20, 20, 40, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [54, 53, 72, 48, 54] [54, 53, 72, 48, 54] [0, 0, 0, 0, 0]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [20, 10, 14, 19, 23, 22] [20, 10, 14, 19, 23, 22] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [25, 35, 15, 45, 20, 35, 45, 15, 49, 35, 35] [25, 35, 15, 45, 20, 35, 45, 15, 49, 35, 35] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [(-1), (-2), (-2), 1, (-1), (-2), 1, (-2)] [(-1), (-2), (-2), 1, (-1), (-2), 1, (-2)] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [69, 30, 40, 50] [69, 30, 40, 50] [0, 0, 0, 0]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [56, 46, 70, 45, 45, 56] [56, 46, 70, 45, 45, 56] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [4, 9, 40, 28, 9, 70, 3, 9, 70] [4, 9, 40, 28, 9, 70, 3, 9, 70] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [10, 20, 30, 40, 20, 10, 10] [10, 20, 30, 40, 20, 10, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [32, 8, 10] [32, 8, 10] [0, 0, 0]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [70, 69, 70, 40, 50, 72] [70, 69, 70, 40, 50, 72] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [54, 60, 71, 48, 21, 60] [54, 60, 71, 48, 21, 60] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [25, 35, 15, 45] [25, 35, 15, 45] [0, 0, 0, 0]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [60, 45, 17, 70, 70, 70] [60, 45, 17, 70, 70, 70] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [1, 1, 1, 1, 1, 1, 1, 1, 1] [1, 1, 1, 1, 1, 1, 1, 1, 1] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [11, 20, 10, 59, 22, 23, 16, 11, 11, 59] [11, 20, 10, 59, 22, 23, 16, 11, 11, 59] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [55, 4, 48, 48, 48] [55, 4, 48, 48, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [54, 73, 49] [54, 73, 49] [0, 0, 0]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [10, 10, 20, 19, 10, 19, 41, 41, 10, 41] [10, 10, 20, 19, 10, 19, 41, 41, 10, 41] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [11, 20, 21, 14, 56, 19, 23] [11, 20, 21, 14, 56, 19, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [10, 30, 39, 39, 35, 49, 39, 30] [10, 30, 39, 39, 35, 49, 39, 30] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [4, 9, 15, 3, 29, 9] [4, 9, 15, 3, 29, 9] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [11, 13, 20, 10, 14, 420, 23] [11, 13, 20, 10, 14, 420, 23] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [18, 10, 47, 15, 0, 47, 10] [18, 10, 47, 15, 0, 47, 10] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [1, 11, 9, 1, 14, 15, 20, 1, 1, 1, 20, 15] [1, 11, 9, 1, 14, 15, 20, 1, 1, 1, 20, 15] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [54, 0, 71, 72, 48, 73] [54, 0, 71, 72, 48, 73] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [50, 4, 16, 40, 0, 9] [50, 4, 16, 40, 0, 9] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [420, 59, 60] [420, 59, 60] [0, 0, 0]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [54, 60, 71, 47] [54, 60, 71, 47] [0, 0, 0, 0]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [0, 31, 4, 5, 600, 3] [0, 31, 4, 5, 600, 3] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [54, 72, 48, 48, 45, 72] [54, 72, 48, 48, 45, 72] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [10, 9, 20, 19, 10, 19, 41, 10, 41] [10, 9, 20, 19, 10, 19, 41, 10, 41] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [4, 9, 16, 21, 28, 61, 29] [4, 9, 16, 21, 28, 61, 29] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [2, 46, 35, 3, 5, 3, 35] [2, 46, 35, 3, 5, 3, 35] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [0, 2, 3, 4, 5, 4, 200, 2] [0, 2, 3, 4, 5, 4, 200, 2] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [20, 20, 49, 49, 34, 50, 30] [20, 20, 49, 49, 34, 50, 30] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [2, 0, 2, 3, 4, 5, 4, 2] [2, 0, 2, 3, 4, 5, 4, 2] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [54, 71, 48, 21, 60] [54, 71, 48, 21, 60] [0, 0, 0, 0, 0]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [60, 91, 17, 70, 70, 70] [60, 91, 17, 70, 70, 70] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [4, 9, 16, 46, 21, 19, 28, 29, 5] [4, 9, 16, 46, 21, 19, 28, 29, 5] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [(-1), (-2), 1, (-1), (-2), 41] [(-1), (-2), 1, (-1), (-2), 41] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [20, 14, 14, 19, 22, 23, 20, 23] [20, 14, 14, 19, 22, 23, 20, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [48, 48, 48, 47, 48] [48, 48, 48, 47, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [23, 11, 20, 10, 14, 23, 20] [23, 11, 20, 10, 14, 23, 20] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [400, 30, 40, 40] [400, 30, 40, 40] [0, 0, 0, 0]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [0, 2, 31, 4, 3, 5, 3] [0, 2, 31, 4, 3, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [4, 15, 40, 200, 29, 40] [4, 15, 40, 200, 29, 40] [0, 0, 0, 0, 0, 0]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [18, 10, 47, 3] [18, 10, 47, 3] [0, 0, 0, 0]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [25, 10, 30, 31] [25, 10, 30, 31] [0, 0, 0, 0]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [10, 11, 20, 20, 19, 10, 19, 23] [10, 11, 20, 20, 19, 10, 19, 23] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [32, 49, 11, 59, 55, 55, 50, 50, 49] [32, 49, 11, 59, 55, 55, 50, 50, 49] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [34, 18, 10, 47, 15, 47, 46, 47] [34, 18, 10, 47, 15, 47, 46, 47] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [54, 0, 71, 48, 54, 60, 60, 60] [54, 0, 71, 48, 54, 60, 60, 60] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [10, 11, 20, 19, 10, 19, 23, 10, 10] [10, 11, 20, 19, 10, 19, 23, 10, 10] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [20, 30, 50, 20, 30] [20, 30, 50, 20, 30] [0, 0, 0, 0, 0]
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [27, 45, 71, 48, 62] [27, 45, 71, 48, 62] [0, 0, 0, 0, 0]
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [11, 20, 10, 59, 14, 420, 23, 14, 14] [11, 20, 10, 59, 14, 420, 23, 14, 14] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [29, 20, 30, 20] [29, 20, 30, 20] [0, 0, 0, 0]
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [10, 6, 8, 9, 10, 7, 28, 11, 28, 8] [10, 6, 8, 9, 10, 7, 28, 11, 28, 8] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [0, 2, 45, 4, 3, 5, 3] [0, 2, 45, 4, 3, 5, 3] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [12, 11, 19, 22, 9, 34, 10, 19, 23, 11] [12, 11, 19, 22, 9, 34, 10, 19, 23, 11] [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [0, 2, 35, 3, (-1), 34, 4, 5, 3] [0, 2, 35, 3, (-1), 34, 4, 5, 3] [0, 0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [18, 10, 47, 15, 0, 47, 10, 15] [18, 10, 47, 15, 0, 47, 10, 15] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [13, 11, 20, 10, 14, 23, 4, 14] [13, 11, 20, 10, 14, 23, 4, 14] [0, 0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [72, 1, 47, 48, 48] [72, 1, 47, 48, 48] [0, 0, 0, 0, 0]
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [4, 9, 28, 9, 29, 14, 180] [4, 9, 28, 9, 29, 14, 180] [0, 0, 0, 0, 0, 0, 0]
  putStrLn "ok 1002 HEP_OK_TOKEN"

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
