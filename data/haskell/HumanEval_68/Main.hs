module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> [Int] -> IO ()
check c nodes expected = do
  let result = pluck nodes
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [4, 2, 3] [2, 1]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 2, 3] [2, 1]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [] []
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [5, 0, 3, 0, 4, 2] [0, 1]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 2, 3, 0, 5, 3] [0, 3]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [5, 4, 8, 4, 8] [4, 1]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [7, 6, 7, 1] [6, 1]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [7, 9, 7, 1] []
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [1, 3, 5, 7, 9] []
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [2, 2, 2, 2, 2, 2] [2, 0]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [7, 15, 12, 21, 8, 13] [8, 4]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [2, 5, 7, 9, 11] [2, 0]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [0, 0, 0, 0, 0] [0, 0]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [6, 4, 2, 0, 8, 10] [0, 3]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [101, 202, 303] [202, 1]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [6, 4, 2, 0, 8, 10, 1, 3, 5, 7, 9, 11] [0, 3]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [2, 4, 6, 8] [2, 0]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [5, 10, 15, 20] [10, 1]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [2, 2, 2, 2, 2] [2, 0]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [2, 4, 7, 6, 8] [2, 0]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [101, 202] [202, 1]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [1, 3, 5, 9] []
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [5, 10, 15, 20, 15] [10, 1]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [2, 5, 7, 9, 20] [2, 0]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [6, 5, 2, 0, 8, 11, 1, 101, 5, 7, 9, 11] [0, 3]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [6, 4, 2, 0, 8, 10, 1, 3, 5, 7, 9, 11, 2] [0, 3]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [6, 4, 2, 0, 8, 10, 10] [0, 3]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [7, 15, 12, 21, 8, 14] [8, 4]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [6, 4, 2, 21, 9, 10, 1, 3, 5, 7, 9, 11, 2] [2, 2]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [5, 5, 10, 15] [10, 2]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, 3, 5, 9, 1] []
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [6, 5, 2, 0, 8, 11, 1, 101, 5, 7, 8, 11] [0, 3]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [2, 4, 7, 6, 8, 8, 8, 8] [2, 0]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [2, 5, 11, 7, 9, 11, 2] [2, 0]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [2, 4, 4, 8] [2, 0]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [101] []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [5, 10, 15, 20, 15, 10] [10, 1]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [100, 101] [100, 0]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [2, 4, 7, 6, 4] [2, 0]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [2, 4, 7, 4] [2, 0]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [2, 5, 7, 11] [2, 0]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 303, 5, 7, 9] []
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [5, 10, 15, 9, 20, 15, 10] [10, 1]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [7, 15, 12, 21, 8, 13, 7] [8, 4]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [2, 4, 6, 4] [2, 0]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [6, 6, 4, 2, 0, 8, 10] [0, 4]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 5, 11, 7, 9, 11, 2, 9] [2, 0]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [5, 10, 15, 9, 20, 10] [10, 1]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [202, 6, 4, 2, 9, 0, 8, 10] [0, 5]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [7, 15, 12, 21, 13, 8, 13, 7] [8, 5]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [7, 15, 21, 13, 8, 13, 7] [8, 4]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 303, 5, 7, 9, 5] []
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [6, 4, 2, 0, 8, 10, 2, 3, 5, 7, 9, 11, 2] [0, 3]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [2, 5, 11, 7, 9, 11, 2, 9, 9] [2, 0]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [2, 3, 6, 8] [2, 0]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [4, 6, 8, 8, 8, 8] [4, 0]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [2, 5, 4, 11, 7, 9, 11, 2, 9, 9] [2, 0]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [5, 10, 16, 9, 20, 10] [10, 1]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [2, 2, 2, 2, 2, 2, 2] [2, 0]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [7, 12, 15, 12, 21, 8, 13, 7] [8, 5]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [7, 15, 12, 21, 8, 13, 7, 15] [8, 4]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 3, 20, 7, 9] [20, 2]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [10, 15, 20] [10, 0]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [21, 2, 5, 7, 9, 20, 5] [2, 1]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [1, 303, 5, 9] []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [2, 4, 7, 5, 8, 8, 8, 8] [2, 0]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [2, 5, 11, 7, 16, 11, 2, 9, 9, 11] [2, 0]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [101, 20, 202] [20, 1]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [7, 15, 12, 21, 15, 8, 14] [8, 5]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [7, 12, 21, 13, 8, 13, 7] [8, 4]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [1, 304, 5, 9] [304, 1]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [5, 4, 11, 7, 9, 11, 2, 9, 9, 4] [2, 6]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [5, 11, 7, 9, 11, 2, 9, 9] [2, 5]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [4, 6, 8, 8, 8, 304, 8] [4, 0]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [5, 11, 7, 9, 11, 2, 9, 9, 11] [2, 5]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [5, 10, 9, 20, 10] [10, 1]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [2, 4, 7, 11, 6, 4] [2, 0]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [6, 2, 2, 21, 9, 10, 1, 3, 5, 7, 9, 11, 2] [2, 1]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [1, 3, 5] []
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [2, 20, 4, 8] [2, 0]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [2, 4, 7, 6, 8, 6] [2, 0]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [5, 10, 15, 9, 20, 21, 10] [10, 1]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [12, 15, 12, 21, 8, 14] [8, 4]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [10, 14, 20, 20] [10, 0]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [5, 100, 10, 15] [10, 2]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [2, 4, 6, 8, 4] [2, 0]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [202, 7, 12, 21, 13, 8, 13, 7] [8, 5]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [6, 6, 4, 0, 8, 10, 8] [0, 3]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [2, 5, 11, 7, 9, 2, 9, 9, 5] [2, 0]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [2, 5, 4, 7, 9, 11, 2, 9, 9] [2, 0]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [2, 3, 6, 4, 2] [2, 0]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [2, 5, 11, 7, 9, 2, 9, 3, 9, 5] [2, 0]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [5, 10, 5, 10, 15] [10, 1]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [6, 5, 2, 0, 8, 11, 1, 101, 5, 7, 8, 11, 8] [0, 3]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [6, 4, 2, 0, 8, 10, 6] [0, 3]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [6, 2, 0, 8, 10, 1, 3, 5, 7, 9, 11, 2] [0, 2]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [12, 21, 13, 8, 13, 7] [8, 3]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [6, 4, 2, 0, 8, 10, 4, 8] [0, 3]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [21, 2, 5, 7, 20, 5] [2, 1]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [2, 2, 5, 10, 7, 9, 11, 2, 9, 9] [2, 0]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [7, 6, 15, 2, 0, 8, 10, 8] [0, 4]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [202, 2, 5, 10, 7, 9, 11, 2, 9, 9] [2, 1]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [7, 1, 21, 13, 8, 13, 7] [8, 4]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [5, 10, 14, 9, 20, 15, 10] [10, 1]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 303, 5, 7, 8] [8, 4]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [10, 15] [10, 0]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [7, 15, 21, 7, 14] [14, 4]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [2, 4, 6, 8, 10] [2, 0]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [0, 1, 2, 5, 7, 9, 10] [0, 0]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9] [0, 0]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1] [2, 8]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0] [0, 63]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [3, 3, 3, 3, 3] []
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [2, 4, 6, 8, 2] [2, 0]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 34, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39] [0, 0]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37] [0, 0]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 3, 5, 7, 9, 1] []
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [31, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 6]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [0, 2, 4, 6, 8, 10, 1, 3, 5, 6, 9, 9] [0, 0]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [10, 9, 8, 8, 5, 4, 3, 2, 1, 8] [2, 7]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [2, 6, 7, 10] [2, 0]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [2, 4, 6, 8, 2, 3] [2, 0]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [3, 3, 3, 3, 3, 3] []
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [0, 3, 3] [0, 0]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [7, 2, 4, 6, 8, 10] [2, 1]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 10000, 35, 37, 39, 4, 2] [2, 23]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [7, 9, 1, 5, 3, 4, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9] [2, 23]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 1, 1, 1, 1, 2, 2, 27, 2, 2, 2] [2, 5]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39] [0, 0]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 22]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [2, 4, 6, 8, 10, 2] [2, 0]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 13, 29, 31, 33, 34, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [2, 2, 4, 6, 8, 10, 2] [2, 0]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 29] [2, 21]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 1] [2, 22]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [2, 4, 6, 8, 2, 3, 2] [2, 0]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 5, 7, 9, 1] []
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [2, 6, 15, 10] [2, 0]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [0, 2, 4, 6, 8, 10, 1, 3, 5, 6, 9, 6, 9] [0, 0]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [0, 2, 4, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39] [0, 0]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000] [0, 64]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [1, 4, 7, 9, 1, 4] [4, 1]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [0, 12]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [2, 2, 4, 6, 8, 7, 10, 2] [2, 0]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [2, 4, 7, 6, 8, 2, 3] [2, 0]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39] [0, 0]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [0, 2, 4, 6, 8, 10, 1, 3, 5, 33, 7, 9] [0, 0]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [0, 17, 2, 3, 6, 8, 10, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [2, 6, 8, 2, 39, 2] [2, 0]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [7, 9, 1, 5, 37, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 22]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [2, 2, 4, 5, 8, 10, 2, 2] [2, 0]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9] [2, 21]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [6, 8, 2, 39, 2] [2, 2]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [2, 6, 8, 10] [2, 0]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 21]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [31, 8, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 7]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [7, 9, 1, 5, 3, 11, 13, 15, 17, 39, 19, 21, 23, 11, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000] [0, 65]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 3, 5, 7, 9, 7] []
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [2, 6, 10] [2, 0]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [7, 9, 1, 5, 3, 11, 13, 15, 30, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 13] [2, 21]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [2, 4, 4, 8, 2, 3, 30, 2] [2, 0]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [7, 2, 4, 6, 8, 11, 11] [2, 1]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7, 4] [2, 8]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39, 31] [0, 0]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [0, 2, 4, 6, 8, 10, 1, 5, 6, 9, 9, 6] [0, 0]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 27, 29, 31, 9, 35, 39, 39] [0, 0]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [31, 8, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 6]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [0, 7, 2, 4, 6, 8, 10] [0, 0]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37, 9] [0, 0]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39, 7] [0, 0]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [0, 7, 2, 4, 6, 8, 10, 2] [0, 0]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [0, 7, 2, 4, 6, 8, 10, 2, 4] [0, 0]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [2, 6, 8, 2, 39, 3, 2] [2, 0]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 183 [2, 4, 7, 6, 8, 2, 3, 2] [2, 0]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [7, 9, 1, 5, 3, 11, 13, 15, 17, 39, 19, 21, 24, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 20, 21, 0, 25, 27, 29, 7, 9, 31, 35, 37, 39, 4, 2, 9] [0, 12]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [7, 9, 1, 5, 10000, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [0, 11]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [2, 6, 8, 2, 6] [2, 0]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 5, 7, 1] []
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7, 4, 7] [2, 8]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [7, 9, 1, 25, 3, 11, 12, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 29] [2, 21]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [0, 2, 4, 6, 8, 10, 1, 5, 8, 9, 9, 6, 6] [0, 0]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [0, 2, 4, 6, 8, 2, 3, 2] [0, 0]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39, 9] [0, 0]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9] [2, 21]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [2, 2, 34, 6, 8, 10, 2] [2, 0]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 4, 2] [2, 21]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [7, 9, 1, 25, 3, 11, 12, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 29, 25, 27, 4] [2, 21]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7, 4, 3] [2, 8]
  putStrLn "ok 199 HEP_OK_TOKEN"
  check 200 [2, 6, 8] [2, 0]
  putStrLn "ok 200 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 201 [0, 2, 3, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37] [0, 0]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [0, 7, 2, 4, 6, 4, 8, 10] [0, 0]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3] [2, 23]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [7, 9, 1, 5, 3, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 20]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [2, 2, 4, 10, 8, 10, 2, 2] [2, 0]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 65]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [0, 2, 4, 6, 8, 10, 1, 3, 34, 5, 6, 9, 9] [0, 0]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [10, 9, 8, 6, 5, 4, 19, 3, 2, 1, 7] [2, 8]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7] [2, 8]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [2, 2, 4, 8, 10, 2] [2, 0]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [7, 9, 1, 5, 10000, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9, 1] [0, 11]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [0, 3, 5, 8, 9, 7] [0, 0]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [1, 5, 7, 1, 1] []
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [1, 4, 7, 9, 1] [4, 1]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 27, 29, 31, 9, 35, 39, 34, 39] [0, 0]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [7, 9, 1, 5, 3, 4, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 4] [2, 22]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 20]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [2, 4, 6, 7, 22, 2] [2, 0]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [0] [0, 0]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 4, 2, 29] [2, 22]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [2, 4, 6, 8, 10, 8] [2, 0]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [1, 11, 5, 7, 9, 1] []
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [0, 2, 4, 6, 8, 10, 1, 3, 5, 5, 9, 9] [0, 0]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [2, 6, 8, 2, 39, 2, 2] [2, 0]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [31, 8, 1, 1, 1, 1, 1, 2, 2, 2, 2] [2, 7]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [7, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 20]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [2, 2, 6, 8, 10, 2] [2, 0]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [3, 3, 3, 3] []
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 5, 8, 1, 1, 1] [8, 2]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [7, 9, 1, 3, 4, 13, 15, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 4, 7] [2, 20]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [31, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 7]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 39, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 66]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [2, 6, 8, 10, 6] [2, 0]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 31, 33, 35, 37, 39, 4, 2, 9, 3, 5] [2, 23]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [31, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2] [2, 7]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [10, 8, 7, 6, 5, 4, 3, 2, 1] [2, 7]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [2, 4, 6, 8, 10, 1, 3, 5, 7, 9] [2, 0]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [0, 7, 2, 3, 4, 6, 8, 10] [0, 0]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [0, 1, 2, 5, 3, 7, 9, 10, 7] [0, 0]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [2, 4, 5, 10, 2, 2] [2, 0]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [7, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 9] [2, 25]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [1, 3, 8, 7, 6, 9] [6, 4]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [7, 9, 1, 5, 3, 6, 13, 15, 30, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 24, 2, 13, 5] [2, 21]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39, 25] [0, 0]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [9, 8, 7, 6, 2, 5, 4, 3, 2, 1] [2, 4]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [0, 7, 2, 7, 20, 4, 8, 10] [0, 0]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [2, 4, 6, 8, 10, 10, 2] [2, 0]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [2, 4, 5, 8, 10, 2, 2] [2, 0]
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [31, 8, 1, 1, 1, 1, 39, 1, 2, 2, 2, 2] [2, 8]
  putStrLn "ok 249 HEP_OK_TOKEN"
  check 250 [0, 7, 2, 3, 6, 8, 10, 2] [0, 0]
  putStrLn "ok 250 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 251 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 31, 33, 35, 37, 39, 4, 2, 9, 5] [2, 23]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [0, 7, 2, 4, 4, 8, 10, 8] [0, 0]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 39, 39, 31] [0, 0]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 25, 27, 29, 31, 9, 35, 34, 39] [0, 0]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 31] [2, 21]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [0, 7, 2, 4, 8, 10, 10, 2, 10] [0, 0]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 25] [2, 20]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [0, 17, 2, 3, 6, 8, 10, 38, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [7, 9, 1, 5, 3, 20, 13, 15, 17, 19, 21, 23, 25, 27, 21, 9, 31, 33, 10000, 35, 37, 39, 4, 2] [2, 23]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [0, 1, 5, 7, 1, 1] [0, 0]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 3, 5, 7, 9, 5] []
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [2, 1, 5, 7, 12, 9, 1] [2, 0]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [0, 2, 4, 7, 6, 10, 1, 3, 34, 5, 6, 9, 9] [0, 0]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37, 19] [0, 0]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 5, 7, 2, 0, 1] [0, 4]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [7, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 25]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 4, 2, 3] [2, 21]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [8, 7, 6, 5, 4, 3, 2, 1] [2, 6]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 34, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 31, 31] [2, 21]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [7, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 20, 37, 39, 4, 2, 9, 9, 23, 27] [2, 25]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [0, 2, 3, 6, 8, 10, 31, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37, 33] [0, 0]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [7, 9, 1, 5, 3, 4, 13, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 36, 39, 4, 2, 21] [2, 21]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 34, 37, 39, 4, 2, 1] [2, 21]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [2, 22, 8, 25, 10] [2, 0]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [0, 2, 4, 6, 8, 10, 3, 17, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 18, 27, 29, 31, 9, 35, 39, 34, 39, 17] [0, 0]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [1, 37, 7, 9, 1] []
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [2, 4, 1, 6, 8, 10, 8, 1] [2, 0]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 34, 1, 1, 1, 2, 2, 27, 2, 2, 2] [2, 5]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [0, 2, 4, 6, 8, 10, 1, 5, 6, 9, 9, 6, 9] [0, 0]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [10, 9, 8, 7, 7, 6, 5, 4, 3, 2, 1, 7, 4, 7] [2, 9]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [0, 7, 2, 4, 6, 8, 10, 8] [0, 0]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [7, 37, 9, 1, 5, 9, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 26]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 37, 39, 4, 2, 4] [2, 20]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 11, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 37, 39, 4, 2, 9, 3] [2, 22]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 25] [2, 23]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [2, 6, 2, 39, 2, 8] [2, 0]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [0, 17, 2, 3, 6, 8, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [2, 2, 4, 6, 8, 10, 8, 3, 10] [2, 0]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9, 35] [2, 21]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [2, 6, 3, 15, 10] [2, 0]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [0, 1, 5, 1, 7, 1, 1] [0, 0]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [0, 2, 4, 6, 8, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9] [0, 0]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 39, 39, 31, 3, 33] [0, 0]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [0, 3, 38] [0, 0]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 27, 31, 9, 34, 39, 34, 39] [0, 0]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [10, 9, 8, 7, 6, 7, 6, 5, 4, 3, 2, 1, 7, 4, 7] [2, 10]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [1, 5, 7, 2, 0, 1, 1] [0, 4]
  putStrLn "ok 299 HEP_OK_TOKEN"
  check 300 [31, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1] [2, 7]
  putStrLn "ok 300 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 301 [1, 3, 5, 31, 7, 9] []
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 17] [2, 21]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [0, 27, 2, 38, 6, 10, 1, 5, 6, 9, 9, 6, 9] [0, 0]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [1, 3, 5, 7, 5, 9] []
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [0, 7, 2, 10, 3, 4, 6, 8, 10] [0, 0]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [0, 17, 2, 3, 6, 9, 8, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 36, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [0, 3, 8, 9, 7, 7] [0, 0]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [7, 9, 1, 5, 3, 4, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 8, 37, 39, 4, 2] [2, 23]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39, 21] [0, 0]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [0, 2, 6, 8, 10, 1, 3, 5, 36, 5, 9, 9] [0, 0]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [2, 4, 7, 6, 8, 15, 3] [2, 0]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [0, 1, 2, 5, 3, 7, 9, 10, 7, 10] [0, 0]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [7, 9, 1, 5, 10000, 3, 13, 15, 20, 20, 21, 0, 25, 27, 29, 9, 35, 37, 39, 4, 2, 9, 1] [0, 11]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [4, 0, 7, 3, 2, 3, 6, 8, 10, 2] [0, 1]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [2, 6, 8, 2, 39, 2, 5, 2] [2, 0]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [0, 2, 4, 6, 8, 2, 3, 2, 8] [0, 0]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [0, 2, 4, 6, 8, 2, 3, 2, 2, 6] [0, 0]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [1, 1, 1, 1, 1, 2, 1, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [0, 17, 2, 3, 6, 8, 10, 38, 1, 3, 13, 7, 9, 11, 38, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [7, 35, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 26]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2] [2, 21]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7] [2, 21]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [0, 3, 9, 9, 7, 7] [0, 0]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [7, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 3, 31, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 38, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 4, 2] [2, 22]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [1, 1, 1, 1, 1, 2, 17, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [1, 3, 5, 7, 9, 1, 7] []
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [7, 35, 9, 1, 5, 9, 10001, 3, 11, 13, 15, 17, 19, 21, 23, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 24]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [10, 9, 27, 8, 7, 6, 5, 3, 2, 10001] [2, 8]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [7, 9, 1, 5, 11, 13, 15, 17, 19, 21, 23, 27, 29, 31, 31, 37, 39, 4, 2, 31, 31, 4] [2, 18]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [7, 9, 1, 5, 3, 11, 13, 15, 17, 30, 19, 21, 24, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [9, 2, 6, 8, 10] [2, 1]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [0, 34, 2, 4, 6, 8, 10, 1, 5, 6, 9, 9, 6, 9] [0, 0]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [0, 1, 2, 23, 5, 7, 9, 12, 9] [0, 0]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [10, 8, 7, 6, 5, 4, 3, 7, 2, 1] [2, 8]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [17, 3, 3, 3, 3, 3, 3] []
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [1, 3, 5, 7, 5] []
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 34, 37, 39, 4, 35, 1] [4, 20]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [7, 9, 1, 5, 3, 4, 36, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 8, 37, 39, 4, 2] [2, 24]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [0, 9, 2, 4, 6, 8, 2] [0, 0]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 31, 33, 35, 37, 39, 4, 2, 9, 3, 5, 10] [2, 23]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [7, 25, 1, 5, 3, 4, 13, 15, 17, 19, 21, 23, 25, 27, 29, 1, 31, 33, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 22, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39] [0, 0]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [3, 3] []
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 17, 17] [2, 21]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [7, 9, 1, 5, 3, 11, 13, 15, 17, 39, 19, 21, 24, 27, 29, 32, 31, 35, 37, 39, 4, 1] [4, 20]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 31, 33, 35, 37, 33, 39, 4, 2, 9, 3, 5, 17] [2, 24]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 30, 19, 21, 23, 25, 27, 29, 9, 31, 33, 37, 39, 4, 2, 9, 3] [2, 23]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [2, 22, 8, 25, 10, 25] [2, 0]
  putStrLn "ok 349 HEP_OK_TOKEN"
  check 350 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21] [2, 21]
  putStrLn "ok 350 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 351 [1, 0, 20, 3, 20] [0, 1]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [7, 9, 19, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 37, 39, 4, 2, 4] [2, 20]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 18, 23, 25, 27, 29, 31, 33, 9, 35, 39, 39, 25] [0, 0]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [7, 9, 1, 5, 3, 11, 13, 15, 17, 39, 19, 21, 24, 27, 29, 32, 31, 35, 37, 39, 4, 1, 21] [4, 20]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [2, 4, 5, 10, 2, 2, 2] [2, 0]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [7, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 9] [2, 24]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [0, 7, 2, 3, 4, 6, 1, 8, 10] [0, 0]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [0, 2, 4, 6, 8, 2, 3, 29, 2] [0, 0]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [0, 2, 4, 6, 8, 19, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 0]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 13, 31, 33, 40, 35, 37, 39, 4, 2, 9, 3, 5] [2, 25]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [10001, 22, 8, 25, 10] [8, 2]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [10, 9, 8, 7, 24, 5, 4, 3, 2, 1, 7, 4] [2, 8]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [1, 2, 5, 7, 2, 0, 1] [0, 5]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 3, 6, 5, 7, 9, 7] [6, 2]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [0, 2, 4, 0, 6, 8, 10, 1, 3, 5, 33, 7, 9] [0, 0]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [0, 2, 4, 5, 6, 8, 10, 1, 3, 5, 5, 9, 9] [0, 0]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 11, 34, 39, 39, 4, 2, 7, 21] [2, 23]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [7, 9, 1, 5, 10000, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 20, 2, 9] [0, 11]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [2, 2, 4, 10, 8, 10, 1, 2] [2, 0]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [2, 2, 9, 4, 6, 8, 7, 10, 2] [2, 0]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [0, 2, 4, 6, 8, 10, 1, 3, 5, 6, 9, 9, 2] [0, 0]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0] [0, 62]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [2, 22, 8, 25, 22, 10] [2, 0]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [0, 7, 2, 4, 6, 10, 4, 2] [0, 0]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [7, 9, 1, 5, 3, 11, 8, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [2, 4, 7, 27, 6, 8, 2, 3, 2] [2, 0]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 3, 5, 7, 3, 5, 9] []
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 4] [4, 21]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [2, 6, 15, 10, 6, 6] [2, 0]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 32, 31, 33, 9, 35, 9, 39, 39] [0, 0]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [36, 8, 7, 6, 5, 4, 3, 7, 2, 1] [2, 8]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [3, 3, 3] []
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [2, 4, 6, 8, 10, 1, 4, 5, 7, 9] [2, 0]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 9, 37, 19] [0, 0]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 1, 2] [2, 22]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [7, 9, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 25, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3] [2, 23]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [10, 9, 8, 6, 33, 4, 19, 3, 2, 1, 7] [2, 8]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [7, 9, 1, 5, 3, 4, 13, 39, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2] [2, 23]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [10, 2, 6, 8, 2, 39, 2, 2] [2, 1]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [8, 7, 6, 5, 4, 3, 2, 1, 6] [2, 6]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9, 35, 2] [2, 21]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 10, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 17] [2, 22]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 9, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 23]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 4, 2, 23] [2, 21]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [5, 3, 1, 5, 7, 2, 0, 1] [0, 6]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [0, 2, 4, 6, 8, 19, 15, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 0]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [0, 17, 2, 3, 6, 8, 10, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 19] [0, 0]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [2, 37, 4, 10, 8, 10, 2, 2, 37] [2, 0]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [0, 7, 2, 3, 4, 8, 10, 2] [0, 0]
  putStrLn "ok 399 HEP_OK_TOKEN"
  check 400 [8, 7, 6, 5, 4, 3, 2, 1, 6, 2, 1] [2, 6]
  putStrLn "ok 400 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 401 [0, 1, 5, 25, 7, 1, 1] [0, 0]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [7, 9, 0, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3] [0, 2]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [7, 9, 1, 5, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9] [2, 20]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [0, 7, 2, 3, 1, 6, 8, 10, 2] [0, 0]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 2, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 24, 1, 10000, 1, 10000, 0, 1, 10000] [0, 64]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [2, 22, 8, 23, 25, 10, 25] [2, 0]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 21] [2, 23]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 21, 21] [2, 23]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [0, 2, 4, 5, 8, 10, 1, 3, 19, 5, 0, 9, 9] [0, 0]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [0, 2, 4, 6, 8, 10, 1, 3, 10000, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39] [0, 0]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [10, 9, 8, 7, 6, 5, 4, 4, 3, 2, 1, 7, 4, 3] [2, 9]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 4, 31, 7, 9] [4, 1]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [17, 3, 3, 3, 3, 3, 3, 3] []
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [0, 2, 4, 6, 8, 10, 1, 3, 5, 9, 9] [0, 0]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [1, 5, 7, 23, 2, 0, 1, 5, 1] [0, 5]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [2, 4, 4, 8, 2, 3, 2, 2] [2, 0]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [0, 7, 2, 3, 4, 8, 10, 2, 8] [0, 0]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [7, 9, 23, 5, 4, 11, 13, 15, 17, 14, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21] [2, 22]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 23, 25, 25, 27, 9, 33, 35, 37, 39, 2, 9] [2, 20]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [2, 2, 4, 8, 10, 3, 2] [2, 0]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [7, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 20, 37, 39, 4, 2, 9, 9, 23, 27, 19] [2, 25]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [0, 2, 4, 5, 6, 8, 10, 3, 5, 5, 9, 9] [0, 0]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [7, 8, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [0, 13]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [4, 0, 7, 3, 2, 3, 2, 6, 8, 10, 2] [0, 1]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 15, 17, 19, 18, 25, 27, 29, 31, 33, 9, 35, 39, 39, 25] [0, 0]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [7, 9, 1, 5, 3, 4, 36, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 8, 37, 39, 4, 2, 29] [2, 23]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [2, 6, 8, 2, 6, 6] [2, 0]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [7, 1, 5, 3, 11, 37, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 3, 31, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [7, 1, 5, 3, 4, 13, 15, 17, 19, 21, 23, 27, 29, 1, 31, 33, 36, 37, 39, 4, 2, 5] [2, 20]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21] [2, 20]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [31, 1, 1, 2, 1, 1, 1, 2, 2, 2, 1, 2] [2, 3]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 25, 27, 29, 31, 34, 34, 39, 4, 2, 7, 21] [2, 20]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 7, 9, 1, 1] []
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [2, 5, 8, 10] [2, 0]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [1, 0, 20, 3, 20, 3] [0, 1]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 25, 27, 29, 31, 34, 34, 39, 4, 2, 7, 21, 39] [2, 20]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 5, 7, 11, 13, 15, 17, 39, 19, 21, 23, 25, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 0]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [7, 9, 1, 5, 10000, 3, 10, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 31, 33, 35, 37, 39, 4, 2, 9, 5] [2, 23]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [1, 4, 7, 31, 1, 4] [4, 1]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [3, 3, 3, 3, 3, 3, 3] []
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [10, 9, 1, 8, 7, 6, 5, 4, 3, 2, 1, 7, 4, 3] [2, 9]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [10, 9, 8, 7, 30, 7, 6, 5, 4, 3, 2, 1, 7, 4, 7] [2, 10]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [0, 7, 2, 4, 6, 4, 8, 10, 2] [0, 0]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [2, 4, 8, 32, 8] [2, 0]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [0, 1, 5, 25, 7, 1, 1, 1] [0, 0]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [7, 37, 9, 1, 5, 9, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 34, 5, 33, 35, 20, 37, 39, 4, 2, 9, 9, 23, 27] [2, 25]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [7, 37, 9, 1, 5, 9, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 34, 5, 33, 35, 20, 37, 39, 4, 2, 9, 23, 27] [2, 25]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [31, 0, 3, 8, 9, 7, 7] [0, 1]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [10, 9, 8, 6, 33, 4, 19, 3, 1, 7] [4, 5]
  putStrLn "ok 449 HEP_OK_TOKEN"
  check 450 [2, 6, 8, 2, 6, 8] [2, 0]
  putStrLn "ok 450 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 451 [7, 35, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23, 15] [2, 26]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [9, 2, 4, 7, 6, 9, 8, 2, 3, 2] [2, 1]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 23, 10000, 1, 10000, 1, 21, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 2, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 24, 1, 10000, 1, 10000, 0, 1, 10000] [0, 65]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 2, 9, 17, 17] [2, 20]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [4, 0, 7, 3, 3, 2, 3, 6, 8, 10, 2] [0, 1]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [2, 2, 4, 6, 15, 7, 10, 2] [2, 0]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 65]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21, 2, 11] [2, 21]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [7, 37, 9, 1, 5, 9, 9, 10000, 13, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 27]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [0, 2, 4, 6, 8, 10, 1, 3, 34, 5, 6, 9, 0, 9] [0, 0]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10001, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 10000, 25, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 66]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 2, 29] [2, 21]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [31, 8, 1, 1, 1, 1, 1, 2, 2, 2] [2, 7]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [3, 31, 3, 3] []
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [31, 1, 1, 2, 1, 1, 1, 2, 10001, 2, 2, 1, 2] [2, 3]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [31, 8, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2] [2, 7]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [2, 22, 8, 25, 8, 10, 22, 10] [2, 0]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [2, 2, 4, 10, 8, 10, 2, 2, 2] [2, 0]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [0, 2, 6, 8, 10, 1, 5, 12, 5, 9, 9] [0, 0]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [2, 33, 6, 1, 15, 21, 2] [2, 0]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [0, 7, 2, 10, 3, 4, 8, 10] [0, 0]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [7, 1, 5, 3, 11, 13, 15, 17, 19, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 21]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [7, 9, 1, 5, 3, 13, 4, 36, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 8, 37, 39, 4, 2, 29] [2, 24]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [2, 8, 2] [2, 0]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [1, 5, 7, 1, 5] []
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 5, 7, 11, 13, 15, 17, 39, 19, 21, 23, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 0]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [2, 6, 6, 1, 31, 21, 2] [2, 0]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [7, 9, 1, 5, 3, 13, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 38, 39, 4, 2, 9] [2, 19]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [1, 5, 7] []
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [0, 2, 4, 6, 34, 8, 10, 1, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 37, 39, 39] [0, 0]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [7, 9, 5, 10000, 3, 11, 13, 14, 19, 21, 23, 25, 27, 25, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 14] [2, 22]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 21, 37] [2, 23]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 39, 10000, 35, 37, 39, 4, 2, 31] [2, 24]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [2, 6, 2, 39, 2, 8, 2] [2, 0]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [7, 9, 19, 1, 5, 3, 11, 13, 15, 17, 19, 37, 23, 25, 27, 29, 31, 37, 39, 4, 2, 4] [2, 20]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [1, 5, 8, 1, 1, 1, 1, 1] [8, 2]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [0, 7, 2, 10, 3, 4, 6, 10001, 31, 8, 10] [0, 0]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [34, 1, 11, 5, 7, 9, 1] [34, 0]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [7, 37, 9, 1, 5, 9, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23, 2] [2, 26]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [22, 38, 5, 7, 9, 1] [22, 0]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [1, 11, 5, 9, 9, 1] []
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [1, 1, 5, 7, 23, 2, 0, 1, 5, 1] [0, 6]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [7, 35, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 40, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 35, 37, 39, 4, 2, 9, 9, 23, 15, 23] [2, 27]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [0, 7, 2, 4, 29, 8, 10, 21, 8, 8] [0, 0]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 5, 7, 11, 11, 15, 17, 39, 19, 21, 23, 25, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 0]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 27, 31, 9, 34, 35, 34, 39] [0, 0]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [0, 2, 4, 6, 8, 10, 1, 3, 34, 5, 9, 0, 9] [0, 0]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [0, 17, 2, 3, 6, 8, 1, 3, 13, 7, 9, 11, 1, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 21, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 21] [2, 22]
  putStrLn "ok 499 HEP_OK_TOKEN"
  check 500 [0, 2, 4, 25, 6, 8, 10, 3, 5, 7, 9, 24, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 39, 39, 31, 10] [0, 0]
  putStrLn "ok 500 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 501 [0, 7, 2, 4, 6, 10, 2] [0, 0]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 7, 9, 7, 1] []
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [1, 3, 4, 7, 9, 5, 3] [4, 2]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [13, 2, 6, 8, 3, 2, 39, 2, 2] [2, 1]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [7, 9, 1, 5, 10000, 3, 10, 13, 34, 15, 17, 19, 23, 25, 10, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 10] [2, 23]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [7, 9, 1, 5, 3, 11, 13, 15, 6, 17, 19, 21, 23, 25, 27, 29, 31, 31, 34, 37, 39, 4, 2, 1] [2, 22]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [2, 37, 4, 10, 8, 10, 2, 2, 37, 10] [2, 0]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [2, 4, 6, 7, 22, 2, 4] [2, 0]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [1, 5, 7, 0, 1] [0, 3]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [0, 17, 2, 3, 6, 8, 1, 3, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 5, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [17, 3, 2, 3, 3, 3, 3, 5] [2, 2]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 7, 4, 6] [2, 8]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [7, 37, 9, 1, 5, 9, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23, 7] [2, 26]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [36, 8, 7, 6, 5, 4, 31, 7, 2, 1] [2, 8]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [4, 0, 21, 7, 3, 2, 3, 2, 6, 32, 6, 8, 1, 10, 2] [0, 1]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 16, 3, 7, 11, 15, 17, 39, 19, 21, 23, 25, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19] [0, 0]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [0, 2, 4, 6, 8, 10, 1, 5, 6, 10, 9, 6] [0, 0]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [17, 3, 3, 3, 3, 3, 3, 3, 3] []
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [7, 9, 1, 5, 3, 4, 36, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 8, 5, 37, 39, 4, 2, 29, 36] [2, 24]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [2, 6, 8, 6] [2, 0]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [0, 7, 2, 10, 3, 4, 6, 10001, 31, 8, 10, 4] [0, 0]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9, 35, 2, 35] [2, 21]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [0, 4, 25, 6, 8, 10, 3, 5, 7, 9, 24, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 39, 31, 10] [0, 0]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 10, 12, 31, 33, 35, 37, 39, 4, 2, 9, 3, 5] [2, 24]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [0, 3, 3, 3] [0, 0]
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [7, 9, 1, 5, 10000, 3, 11, 13, 17, 19, 21, 23, 25, 27, 29, 9, 7, 10, 13, 31, 33, 40, 35, 37, 39, 4, 2, 2, 9, 3, 5] [2, 26]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1, 30, 19, 3, 8, 7, 6, 9] [6, 6]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 9, 35, 27, 39, 39] [0, 0]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 1, 2, 39, 31] [2, 22]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [10, 9, 9, 8, 8, 5, 4, 3, 2, 1, 8] [2, 8]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [2, 33, 6, 1, 15, 21, 2, 2] [2, 0]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [7, 9, 1, 5, 10000, 4, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 9, 37, 39, 4, 2, 9] [0, 12]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [1, 5, 6, 9, 1, 7] [6, 2]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [7, 9, 1, 5, 10000, 3, 10001, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [2, 23]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [10, 9, 8, 6, 33, 4, 19, 1, 7] [4, 5]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [7, 37, 9, 1, 5, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23, 10000] [2, 25]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [22, 8, 25, 10] [8, 1]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [7, 2, 4, 6, 38, 14] [2, 1]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [0, 3, 2, 4, 6, 8, 10, 3, 17, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 18, 27, 29, 31, 9, 35, 39, 34, 39, 17] [0, 0]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [1, 4, 7, 31, 0, 4] [0, 4]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [7, 9, 1, 5, 10000, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9, 10000] [0, 11]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21, 3] [2, 20]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [7, 9, 1, 5, 3, 10001, 13, 14, 15, 17, 19, 21, 23, 11, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 22]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [2, 5, 33, 6, 1, 15, 21, 2, 2, 2] [2, 0]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [7, 9, 1, 5, 10000, 3, 13, 15, 19, 20, 21, 0, 25, 27, 29, 21, 31, 35, 37, 39, 4, 2, 9] [0, 11]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [7, 9, 1, 5, 10000, 3, 10, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 2, 9, 17] [2, 20]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [7, 9, 23, 5, 3, 11, 13, 15, 17, 19, 21, 22, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 21, 25] [2, 20]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [7, 9, 1, 5, 10000, 3, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9] [2, 20]
  putStrLn "ok 549 HEP_OK_TOKEN"
  check 550 [0, 17, 2, 3, 6, 8, 1, 1, 3, 13, 7, 9, 11, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 550 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 551 [2, 6, 2, 39, 2, 2, 2] [2, 0]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [10, 10000, 6, 8, 2, 39, 2, 2] [2, 4]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [2, 3, 6, 8, 2, 3, 2] [2, 0]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10001, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 10000, 25, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 65]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [31, 0, 30, 3, 8, 9, 7, 7, 37] [0, 1]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2] [2, 20]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [2, 4, 2, 7, 6, 8, 2, 3, 2] [2, 0]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 9, 30, 33, 35, 37, 4, 4, 2] [2, 22]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [10, 9, 8, 33, 4, 19, 1, 7] [4, 4]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [0, 2, 6, 8, 10, 1, 5, 6, 10, 9, 6] [0, 0]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [7, 3, 4, 6, 8] [4, 2]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [10, 9, 8, 7, 6, 11, 5, 4, 3, 2, 1, 7, 4, 7] [2, 9]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [7, 2, 3, 4, 10, 2] [2, 1]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 16, 3, 16, 7, 11, 15, 17, 39, 19, 21, 23, 25, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19] [0, 0]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [0, 7, 2, 3, 4, 8, 10, 2, 2] [0, 0]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 27, 29, 31, 33, 34, 39, 4] [4, 19]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [7, 9, 1, 5, 3, 4, 36, 13, 15, 17, 19, 16, 21, 25, 27, 29, 9, 31, 33, 35, 8, 37, 39, 4, 2] [2, 24]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [7, 9, 1, 25, 3, 19, 11, 12, 15, 17, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 4, 2, 29] [2, 22]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 23, 25, 27, 29, 9, 31, 33, 37, 37, 39, 4, 2, 1] [2, 21]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [2, 15, 10] [2, 0]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [1, 5, 7, 1, 1, 5] []
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [10, 9, 8, 6, 32, 33, 4, 19, 1, 7] [4, 6]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [2, 6, 6, 1, 31, 5, 2] [2, 0]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [8, 2, 8] [2, 1]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [2, 4, 5, 1, 8, 10, 2, 2] [2, 0]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [1, 7, 1, 8, 1, 1] [8, 3]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [7, 9, 1, 5, 3, 11, 10, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 4, 2, 17] [2, 22]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [37, 0, 20, 3, 20] [0, 1]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [2, 4, 8, 7, 8, 10] [2, 0]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [1, 21, 7, 0, 1, 0] [0, 3]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [7, 9, 1, 5, 11, 13, 15, 17, 19, 21, 23, 26, 29, 31, 31, 37, 39, 4, 2, 31, 31, 4] [2, 18]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [2, 22, 8, 25, 22, 10, 2] [2, 0]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [1, 3, 5, 31, 7, 9, 1] []
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [0, 2, 4, 6, 8, 10, 3, 40, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 39, 39, 31] [0, 0]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 21, 23, 25, 27, 29, 9, 31, 33, 35, 37, 39, 4, 2, 9, 3, 21, 1, 2] [2, 22]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [2, 27, 22, 9, 25, 8, 10, 22, 10] [2, 0]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [2, 6, 2, 39, 2, 8, 2, 2] [2, 0]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [10001, 0, 2, 4, 6, 8, 19, 15, 10, 1, 9, 5, 7, 11, 13, 15, 17, 39, 19, 21, 23, 27, 29, 33, 35, 37, 39, 9, 37, 19, 19, 19] [0, 1]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [10, 29, 8, 7, 6, 11, 5, 4, 3, 2, 1, 7, 4, 7] [2, 9]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [10, 9, 8, 7, 6, 11, 5, 4, 3, 2, 1, 7, 4, 7, 7] [2, 9]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [10, 9, 8, 7, 6, 5, 3, 4, 4, 3, 2, 1, 7, 4, 3] [2, 10]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [17, 3, 2, 3, 3, 3, 5] [2, 2]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [10, 9, 8, 7, 4, 11, 5, 4, 3, 2, 7, 1, 7, 4, 7, 7] [2, 9]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [7, 8, 9, 1, 5, 10000, 3, 13, 15, 16, 19, 20, 21, 0, 25, 27, 29, 9, 31, 35, 37, 39, 4, 2, 9] [0, 13]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [1, 4, 7, 9, 1, 4, 4] [4, 1]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [2, 4, 7, 6, 8, 2, 3, 7] [2, 0]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [7, 37, 9, 1, 5, 9, 9, 10000, 3, 11, 13, 15, 17, 19, 21, 23, 25, 27, 9, 5, 33, 35, 37, 39, 4, 2, 9, 9, 23] [2, 25]
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [2, 4, 5, 8, 17, 2, 2] [2, 0]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [7, 1, 5, 3, 6, 13, 15, 30, 19, 21, 23, 25, 27, 29, 31, 31, 35, 37, 39, 24, 2, 13, 5] [2, 20]
  putStrLn "ok 599 HEP_OK_TOKEN"
  check 600 [9, 8, 7, 6, 2, 5, 4, 3, 2, 35] [2, 4]
  putStrLn "ok 600 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 601 [7, 9, 1, 5, 10000, 3, 11, 13, 15, 17, 19, 23, 25, 25, 27, 9, 31, 33, 35, 37, 39, 2, 9, 35] [2, 21]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [10, 9, 8, 7, 6, 5, 4, 3, 2, 7, 4, 6] [2, 8]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [1, 5, 7, 1, 1, 5, 1] []
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [7, 9, 23, 5, 5, 11, 13, 15, 17, 19, 21, 22, 25, 27, 29, 31, 34, 34, 39, 4, 2, 7, 21, 39] [2, 20]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [10000, 1, 1, 7, 1, 1] [10000, 0]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [7, 9, 1, 5, 3, 11, 13, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 39, 4, 2, 7, 3] [2, 21]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [7, 9, 1, 5, 3, 11, 10, 15, 17, 19, 21, 22, 31, 25, 27, 29, 31, 33, 34, 37, 39, 4, 2, 17, 2] [2, 22]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [0, 2, 3, 6, 11, 2, 3, 29, 2] [0, 0]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [0, 7, 2, 3, 4, 8, 10, 2, 8, 0] [0, 0]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [9, 8, 7, 6, 2, 5, 4, 3, 2, 35, 4] [2, 4]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [0, 2, 4, 6, 8, 10, 3, 5, 9, 11, 13, 20, 15, 17, 19, 21, 23, 25, 27, 31, 9, 34, 35, 34, 39, 0] [0, 0]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [2, 4, 6, 8, 10, 1, 4, 5, 7, 9, 4] [2, 0]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [0, 2, 6, 8, 10, 1, 3, 5, 6, 9, 9] [0, 0]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 21, 10000, 27, 1, 10000, 1, 10001, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 10000, 25, 10000, 1, 10000, 1, 10000, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 1, 10000, 10000] [0, 64]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [0, 17, 2, 3, 6, 8, 10, 38, 22, 1, 4, 13, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [2] [2, 0]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [3] []
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [1] []
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [0, 0, 0] [0, 0]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [1, 1, 1] []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [2, 2, 2] [2, 0]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] [0, 0]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0] [0, 10]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [3, 3, 3, 29, 3] []
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [2, 6, 4, 6, 8, 10] [2, 0]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [3, 3, 3, 3, 29] []
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [0, 8, 4, 6, 8, 10, 1, 5, 7, 9, 0] [0, 0]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [6, 3, 5, 7, 9, 5, 7] [6, 0]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] [2, 9]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [1, 2, 6, 3, 5, 7, 9, 5] [2, 1]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [1, 39, 3, 5, 7, 9] []
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [7, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [3, 29, 3, 3, 3, 29, 29] []
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [39, 3, 5, 7, 9] []
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [39, 3, 5, 9] []
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [0, 2, 11, 4, 6, 8, 10, 1, 3, 5, 7, 9] [0, 0]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [7, 9, 1, 5, 2, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 4, 2] [2, 4]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [3, 4, 3, 3, 3] [4, 1]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [29, 3, 3, 29, 28] [28, 4]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [0, 2, 4, 6, 8, 10, 1, 37, 3, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [1, 1, 1, 1, 1, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [0, 2, 4, 6, 8, 10, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 3, 39] [0, 0]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [29, 3, 29, 28] [28, 3]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [0, 8, 4, 6, 8, 10, 1, 5, 7, 9, 0, 0] [0, 0]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39] [0, 0]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [17, 3, 3, 29, 28] [28, 4]
  putStrLn "ok 649 HEP_OK_TOKEN"
  check 650 [0, 1, 2, 5, 7, 4, 10] [0, 0]
  putStrLn "ok 650 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 651 [2, 4, 8, 10] [2, 0]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [0, 2, 5, 7, 9, 10] [0, 0]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [0, 2, 4, 6, 8, 10, 1, 37, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [0, 1, 2, 5, 39, 4, 10] [0, 0]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 1, 1, 1, 1, 2, 2, 2] [2, 5]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [3, 4, 3, 3] [4, 1]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [39, 2, 5, 9] [2, 1]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 39, 0] [0, 0]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [0, 1, 2, 5, 7, 9, 27, 10, 2] [0, 0]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [3, 29, 3, 3, 3, 29] []
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [0, 2, 4, 6, 8, 10, 1, 37, 3, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 8, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [0, 8, 4, 6, 8, 10, 1, 5, 7, 0] [0, 0]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [2, 1, 3, 5, 7, 6] [2, 0]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [1, 39, 3, 38, 5, 7, 9] [38, 3]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [0, 8, 4, 8, 6, 8, 10, 1, 5, 7, 9, 0] [0, 0]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [39, 2, 9] [2, 1]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [0, 2, 4, 37, 8, 10, 1, 37, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [17, 3, 3, 29, 28, 3] [28, 4]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [3, 3, 3, 29, 3, 3] []
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [5, 6, 5, 7, 9, 5, 7] [6, 1]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [1, 1, 1, 1, 1, 2, 2, 2, 0, 2, 2] [0, 8]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [39, 3, 5, 7, 9, 7] []
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [6, 0, 1, 5, 39, 4, 10] [0, 1]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [1, 6, 8, 10] [6, 1]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [3, 4, 5, 3, 3] [4, 1]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1, 39, 11, 5, 7, 9, 9] []
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [5, 10, 5, 7, 9, 31, 5, 7, 7] [10, 1]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [0, 2, 4, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 37, 21, 1] [0, 0]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [0, 1, 1, 2, 5, 7, 9, 27, 10, 2, 5] [0, 0]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [0, 1, 0, 5, 7, 4, 7, 10] [0, 0]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [0, 2, 4, 6, 8, 10, 1, 37, 3, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 27, 29, 31, 33, 35, 2, 37, 39, 4] [0, 0]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 38, 21] [0, 0]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 33] [0, 0]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [1, 6, 25, 10000] [6, 1]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [1, 32, 1, 2, 5, 7, 9, 27, 10, 2, 5] [2, 3]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [0, 2, 4, 7, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [3, 29, 3, 3, 3, 29, 29, 9] []
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 0, 3, 5, 7, 9] [0, 1]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1] [2, 8]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [10, 22, 2, 4, 8] [2, 2]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [2, 9, 7, 4, 6, 8, 10] [2, 0]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [1, 32, 1, 2, 5, 7, 9, 27, 5] [2, 3]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 11, 25, 27, 29, 31, 33, 35, 37, 39, 2] [0, 0]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [2, 1, 3, 5, 7, 2, 6] [2, 0]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [29, 3, 28] [28, 2]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [0, 1, 2, 7, 10] [0, 0]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [0, 2, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21, 23] [0, 0]
  putStrLn "ok 699 HEP_OK_TOKEN"
  check 700 [31, 3, 28, 4, 28, 3] [4, 3]
  putStrLn "ok 700 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 701 [30, 3, 29, 28, 30] [28, 3]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [1, 2, 6, 5, 7, 5] [2, 1]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [1, 32, 1, 2, 6, 5, 7, 27, 10, 2, 5] [2, 3]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [33, 1, 1, 1, 1, 2, 2, 2] [2, 5]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 1] [0, 0]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [22, 31, 3, 28, 4, 28, 2] [2, 6]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [0, 2, 4, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 37, 21, 1] [0, 0]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [0, 1, 2, 5, 39, 4, 10, 10] [0, 0]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [0, 2, 4, 7, 8, 10, 1, 3, 5, 7, 9, 7, 11, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 10000, 11, 13, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 38, 21] [0, 0]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [28, 3, 28, 3, 28] [28, 0]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [5, 29, 3, 3, 3, 29, 29] []
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 11, 25, 27, 29, 31, 28, 33, 35, 37, 39, 2] [0, 0]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [1, 3, 5, 7, 9, 5, 7] []
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [0, 2, 4, 6, 21, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [0, 1, 2, 5, 7, 9, 27, 10, 2, 1] [0, 0]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [33, 13, 1, 1, 1, 2, 2, 2] [2, 5]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [1, 6, 25, 10000, 25] [6, 1]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [0, 8, 4, 6, 8, 10, 1, 5, 0, 6] [0, 0]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [0, 9, 2, 6, 7, 9, 10] [0, 0]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [0, 1, 2, 39, 4, 10, 10] [0, 0]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 4, 27, 29, 31, 32, 35, 37, 39] [0, 0]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [1, 1, 1, 1, 2, 2, 2] [2, 4]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [0, 2, 4, 6, 21, 8, 10, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 19, 21, 23, 25, 29, 2, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 21, 21] [0, 0]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [0, 2, 4, 6, 21, 8, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 5, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 23] [0, 0]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 22, 37, 21, 21, 21] [0, 0]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [3, 29, 3, 3, 3, 28, 29, 29, 3] [28, 5]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [29, 3, 28, 29] [28, 2]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [10, 39, 5, 9] [10, 0]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [0, 1, 2, 29, 7, 4, 10] [0, 0]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 37] [0, 0]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [5, 10, 7, 9, 5, 7, 7] [10, 1]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [1, 1, 1, 1, 1, 2, 2] [2, 5]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [0, 2, 4, 6, 8, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 11, 25, 27, 29, 31, 33, 35, 37, 39, 2] [0, 0]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [1, 32, 1, 2, 6, 38, 5, 7, 27, 10, 2, 5, 27] [2, 3]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [0, 1, 2, 39, 4, 10] [0, 0]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [0, 2, 4, 6, 8, 10, 1, 37, 5, 25, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 19, 21, 23, 25, 27, 29, 2, 35, 37, 39, 21, 39] [0, 0]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [1, 0, 3, 4, 5, 7, 9] [0, 1]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [2, 3, 5, 7, 2, 37, 6] [2, 0]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [0, 2, 4, 6, 21, 8, 10, 1, 3, 5, 7, 9, 11, 32, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [10, 5, 9] [10, 0]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [28, 8, 28, 3, 6, 3] [6, 4]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [1, 1, 1, 1, 1, 10000, 2, 2] [2, 6]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [3, 31, 3, 4, 28, 4, 28, 2] [2, 7]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [4, 3, 3] [4, 0]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [0, 2, 4, 7, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 29, 25, 27, 29, 31, 33, 13, 35, 37, 39] [0, 0]
  putStrLn "ok 749 HEP_OK_TOKEN"
  check 750 [0, 2, 4, 6, 21, 7, 10, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29] [0, 0]
  putStrLn "ok 750 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 751 [1, 1, 1, 1, 2, 2] [2, 4]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [1, 25, 13, 10000, 25] [10000, 3]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 21, 21, 37] [0, 0]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [2, 6, 5, 7, 5] [2, 0]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [1, 39, 3, 5, 4, 7, 38, 9, 3] [4, 4]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [0, 2, 4, 6, 8, 10, 7, 1, 3, 5, 7, 10000, 11, 13, 11, 17, 19, 21, 23, 27, 29, 2, 33, 35, 22, 37, 38, 21] [0, 0]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [17, 3, 32, 3, 29, 28] [28, 5]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [29, 3, 3, 29] []
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [2, 6, 4, 6, 8, 0] [0, 5]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [3, 5, 3, 3] []
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [1, 1, 1, 0, 2, 2] [0, 3]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [9, 10, 39, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5] [2, 10]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [2, 1, 3, 5, 8, 7, 6] [2, 0]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [29, 3, 28, 29, 29] [28, 2]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [29, 3, 29, 28, 28] [28, 3]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [0, 2, 4, 6, 1, 10, 1, 3, 5, 7, 9] [0, 0]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [0, 2, 6, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [0, 2, 4, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 37, 21, 1, 35] [0, 0]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [0, 2, 4, 3, 6, 8, 10, 3, 5, 7, 9, 11, 29, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 3, 39] [0, 0]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [0, 4, 6, 21, 8, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 5, 21, 23, 25, 27, 28, 31, 33, 35, 37, 39, 23, 15] [0, 0]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [1, 25, 26, 17, 25, 17] [26, 2]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [0, 2, 4, 3, 6, 8, 10, 3, 5, 7, 9, 11, 29, 15, 18, 19, 21, 23, 27, 29, 31, 33, 35, 37, 15, 3, 39] [0, 0]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [0, 1, 2, 19, 5, 7, 9, 10] [0, 0]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 21, 21, 18, 37] [0, 0]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [0, 9, 2, 6, 7, 18, 9, 10] [0, 0]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [3, 29, 3, 3, 29, 29] []
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 25, 10000, 25] [10000, 2]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [0, 2, 4, 6, 8, 10, 1, 37, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39, 19] [0, 0]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [0, 2, 4, 6, 8, 10, 1, 37, 3, 5, 7, 9, 11, 13, 10, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [0, 2, 5, 7, 9, 39, 10] [0, 0]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 1, 13] [0, 0]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [2, 9, 7, 4, 6, 6, 8, 10, 6, 6] [2, 0]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [6, 8, 10] [6, 0]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [0, 6, 8, 10] [0, 0]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [0, 2, 4, 7, 8, 10, 1, 3, 5, 7, 9, 7, 11, 11, 13, 15, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39] [0, 0]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [29, 3, 29, 1, 2, 28] [2, 4]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [2, 6, 4, 8, 0] [0, 4]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [0, 2, 4, 6, 21, 7, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21] [0, 0]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 4, 27, 29, 31, 32, 35, 37, 39, 5] [0, 0]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [3, 29, 3, 3, 29] []
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [0, 2, 4, 6, 21, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 26, 29, 31, 33, 35, 37, 9] [0, 0]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [0, 2, 4, 6, 21, 7, 1, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21] [0, 0]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [2, 7, 4, 6, 8, 10] [2, 0]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [33, 1, 1, 0, 1, 2, 2, 2] [0, 3]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 2] [2, 9]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [3, 29, 3, 3, 29, 3, 3] []
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [1, 2, 6, 5, 7, 9, 5] [2, 1]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [7, 9, 1, 5, 2, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 39, 2] [2, 4]
  putStrLn "ok 799 HEP_OK_TOKEN"
  check 800 [0, 2, 4, 7, 8, 10, 1, 3, 5, 7, 9, 7, 11, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 0] [0, 0]
  putStrLn "ok 800 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 801 [2, 1, 3, 3, 5, 8, 7, 6, 6] [2, 0]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [28, 28, 3, 6, 3] [6, 3]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [3, 29, 3, 3, 29, 29, 9] []
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [39, 3, 5, 9, 5] []
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [6, 1, 3, 5, 7, 9, 5] [6, 0]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [33, 1, 1, 0, 11, 1, 2, 2, 2] [0, 3]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [3, 29, 3, 3, 29, 29, 29] []
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [30, 0, 9, 2, 6, 7, 9, 10, 9] [0, 1]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [3, 29, 3, 29, 29, 9] []
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [2, 1, 3, 5, 8, 7, 6, 3] [2, 0]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [0, 6, 8, 9] [0, 0]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [2, 7, 4, 6, 8, 19, 10] [2, 0]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [0, 1, 2, 5, 7, 9] [0, 0]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [1, 2, 6, 6, 7, 5, 6] [2, 1]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [17, 3, 32, 3, 13, 28, 32] [28, 5]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 0] [0, 37]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [29, 3, 29] []
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [1, 1, 1, 1, 1, 2, 1, 2, 2] [2, 5]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [0, 8, 4, 8, 6, 8, 10, 1, 7, 5, 7, 9, 0, 7] [0, 0]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [38, 35, 1, 31, 25, 10000] [38, 0]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [1, 25, 13, 10, 25] [10, 3]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [29, 3, 29, 1] []
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [1, 1, 1, 1, 28, 1, 2, 2] [2, 6]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [29, 2, 3, 29] [2, 1]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [0, 1, 1, 2, 5, 7, 9, 27, 10, 2] [0, 0]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [1, 1, 1, 1, 1, 2, 2, 2, 0, 2, 2, 2] [0, 8]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [39, 8, 9] [8, 1]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [0, 2, 4, 6, 8, 10, 5, 3, 36, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 33] [0, 0]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [2, 4, 8, 10, 4, 4] [2, 0]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 23, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 38, 21] [0, 0]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [28, 28, 3, 3, 6, 3] [6, 4]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [3, 3, 3, 3, 29, 29] []
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [11, 0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 25, 27, 29, 2, 33, 35, 22, 37, 21, 36, 18, 37, 1] [0, 1]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [0, 2, 4, 6, 8, 10, 1, 16, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 21, 21] [0, 0]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 10000, 11, 13, 11, 17, 10000, 21, 23, 25, 27, 29, 2, 33, 1, 35, 22, 37, 38, 21] [0, 0]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [1, 1, 1, 28, 1, 2, 2] [2, 5]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [30, 0, 8, 2, 10, 6, 7, 9, 10, 9, 6] [0, 1]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [0, 6, 8] [0, 0]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [9, 7, 4, 6, 16, 10] [4, 2]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [0, 6, 8, 9, 9, 9] [0, 0]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [2, 8, 10, 4] [2, 0]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [0, 2, 4, 6, 8, 1, 3, 5, 7, 9, 11, 13, 29, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [0, 33, 2, 6, 7, 9, 10] [0, 0]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [2, 3, 29, 3, 3, 3, 28, 29, 29, 3, 3] [2, 0]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [1, 2, 7, 10, 2] [2, 1]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [0, 33, 1, 1, 11, 1, 2, 2, 2, 11] [0, 0]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [1, 3, 5, 7, 8] [8, 4]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [3, 5, 3, 2, 3, 5] [2, 3]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [2, 4, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 37, 21, 1] [2, 0]
  putStrLn "ok 849 HEP_OK_TOKEN"
  check 850 [0, 2, 4, 6, 8, 10, 1, 3, 5, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 39, 0] [0, 0]
  putStrLn "ok 850 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 851 [7, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2] [2, 6]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 2, 19, 21, 23, 11, 25, 27, 29, 31, 33, 35, 37, 39, 2] [0, 0]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [22, 31, 3, 28, 28, 2] [2, 5]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 1, 31] [0, 0]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [3, 31, 0, 4, 28, 4, 28] [0, 2]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [33, 13, 1, 1, 1, 2, 27, 2, 2] [2, 5]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [38, 35, 0, 31, 25, 10000] [0, 2]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [3, 29, 28] [28, 2]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [38, 36, 1, 31, 25, 10000] [36, 1]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [39, 9] []
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [0, 1, 2, 19, 7, 10, 0] [0, 0]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [0, 2, 5, 7, 9, 27, 10, 2, 1] [0, 0]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [0, 6, 5, 8, 9] [0, 0]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [28, 28, 3, 6, 5, 3] [6, 3]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [0, 1, 5, 39, 4, 10, 10] [0, 0]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [2, 1, 3, 5, 7, 2, 6, 2] [2, 0]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [0, 2, 4, 6, 8, 10, 1, 37, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 15, 19] [0, 0]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [22, 3, 29] [22, 0]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [3, 3, 29, 3, 3, 29, 29, 29] []
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [6, 8, 10, 8] [6, 0]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [0, 2, 4, 6, 21, 7, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21, 35] [0, 0]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [1, 3, 5, 3, 7, 9, 5] []
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [29, 28] [28, 1]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [0, 2, 4, 6, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 37] [0, 0]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [0, 2, 4, 37, 8, 10, 1, 37, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39, 31] [0, 0]
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [0, 10, 1, 5, 39, 4, 10, 10] [0, 0]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [0, 29, 1, 2, 5, 39, 4, 10] [0, 0]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [23, 3, 28] [28, 2]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [1, 6, 25, 35, 10000, 25] [6, 1]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [17, 3, 3, 29, 27, 28, 16, 3] [16, 6]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [2, 9, 7, 5, 6, 8, 10] [2, 0]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [0, 2, 4, 6, 8, 10, 5, 3, 36, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 29, 31, 33, 35, 37, 39, 33] [0, 0]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [1, 1, 1, 1, 1, 1, 2, 1, 2] [2, 6]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [3, 28, 28, 3, 3, 6] [6, 5]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [0, 33, 1, 1, 11, 1, 2, 2, 2, 0, 11] [0, 0]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [1, 38, 1, 0, 2, 2] [0, 3]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [1, 25, 14, 10, 25] [10, 3]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 2, 19, 21, 23, 11, 25, 27, 29, 31, 33, 35, 37, 39, 2, 3] [0, 0]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [1, 1, 1, 1, 2, 28, 2] [2, 4]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [2, 3, 8, 3, 4] [2, 0]
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [10, 9, 8, 16, 7, 6, 5, 4, 3, 2, 1] [2, 9]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [0, 2, 3, 6, 8, 10, 1, 5, 7, 9, 11, 13, 15, 11, 17, 21, 37, 23, 25, 27, 29, 2, 33, 35, 37, 21, 1] [0, 0]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [1, 29, 30, 6, 5, 7, 9, 5] [6, 3]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [3, 3, 3, 29, 29, 29] []
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [0, 2, 19, 4, 10, 0] [0, 0]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [3, 3, 3, 4, 3, 29] [4, 3]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [39, 39, 9] []
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [28, 25, 28, 6, 3, 3] [6, 3]
  putStrLn "ok 899 HEP_OK_TOKEN"
  check 900 [0, 2, 4, 6, 20, 8, 10, 1, 3, 5, 7, 9, 11, 13, 17, 19, 21, 23, 11, 25, 27, 29, 31, 28, 33, 35, 37, 39, 2] [0, 0]
  putStrLn "ok 900 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 901 [33, 1, 1, 0, 11, 1, 2, 2] [0, 3]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [8, 9] [8, 0]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 21, 21, 8] [0, 0]
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [0, 23, 1, 1, 11, 1, 2, 2, 2, 0, 11] [0, 0]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [0, 2, 4, 37, 19, 8, 10, 1, 37, 5, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39, 31] [0, 0]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [2, 10, 9] [2, 0]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [17, 4, 32, 3, 13, 32] [4, 1]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [3, 28, 28, 3, 3, 6, 6] [6, 5]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [11, 0, 14, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 25, 27, 29, 2, 33, 35, 22, 37, 21, 36, 18, 37, 1] [0, 1]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [0, 2, 4, 6, 21, 7, 1, 3, 5, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21] [0, 0]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [29, 3, 29, 0, 1, 2, 28] [0, 3]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [1, 2, 6, 3, 5, 7, 6, 5] [2, 1]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [1, 39, 3, 5, 18, 7, 9] [18, 4]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [10, 9, 8, 7, 1, 6, 5, 4, 3, 2, 1] [2, 9]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [0, 25, 2, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21, 23] [0, 0]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [2, 1, 3, 6, 7, 2, 6] [2, 0]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [2, 4, 38, 6, 8, 10] [2, 0]
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [3, 29, 3, 3, 29, 9, 9] []
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [0, 2, 38, 4, 6, 21, 7, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21, 11, 4] [0, 0]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [2, 3, 8, 7, 6, 3] [2, 0]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [0, 2, 5, 7, 9, 10, 7] [0, 0]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [39, 2, 2, 5, 9] [2, 1]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [39, 9, 39] []
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [1, 1, 1, 1, 2, 1, 31, 2] [2, 4]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [28, 3, 28, 15, 3] [28, 0]
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [0, 2, 4, 6, 20, 8, 10, 1, 3, 5, 7, 9, 11, 13, 17, 19, 21, 23, 11, 25, 27, 29, 31, 28, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [10, 10, 9, 8, 7, 1, 6, 5, 4, 3, 2, 1] [2, 10]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [0, 1, 2, 39, 10, 10] [0, 0]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [0, 6, 31, 5, 8, 9] [0, 0]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 4, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [0, 2, 4, 6, 21, 7, 1, 3, 5, 9, 4, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21, 5] [0, 0]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [1, 3, 3, 5, 7, 9] []
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 2, 19, 21, 23, 11, 25, 29, 31, 33, 35, 37, 39, 2, 3] [0, 0]
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [3, 4, 3, 3, 3, 3] [4, 1]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [0, 2, 4, 6, 8, 10, 37, 3, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 8, 27, 29, 31, 33, 35, 2, 37, 39, 3] [0, 0]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [3, 29, 3, 3, 29, 3, 29, 3] []
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 1, 1, 1, 2, 3, 2] [2, 4]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [0, 2, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21, 9] [0, 0]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [6, 2, 1, 3, 5, 7, 2, 6] [2, 1]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [6, 5, 9, 8] [6, 0]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [3, 2, 4, 3, 3, 3, 3] [2, 1]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [7, 8, 10] [8, 1]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [38, 1, 1, 1, 1, 2, 2, 2, 0, 2, 2] [0, 8]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [1, 1, 1, 16, 1, 1, 10000, 2, 2] [2, 7]
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [1, 3, 1, 32, 1, 2, 6, 5, 7, 27, 2, 5] [2, 5]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [1, 4, 39, 3, 5, 7, 9, 7] [4, 1]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 10, 11, 17, 19, 21, 23, 25, 27, 29, 2, 35, 37, 39, 21] [0, 0]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [10, 9, 8, 16, 6, 5, 4, 3, 2, 1, 7] [2, 8]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [1, 1, 1, 1, 2, 3, 2, 2] [2, 4]
  putStrLn "ok 949 HEP_OK_TOKEN"
  check 950 [1, 3, 5, 7, 7, 9, 5, 7] []
  putStrLn "ok 950 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 951 [1, 1, 1, 1, 1, 28, 1, 2, 2, 2] [2, 7]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [0, 5, 5, 8, 9] [0, 0]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [1, 1, 1, 1, 2, 3, 2, 1, 1] [2, 4]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [0, 4, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [1, 3, 5, 3, 7, 2, 6, 2, 3] [2, 5]
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [3, 3, 3, 4, 3, 29, 29] [4, 3]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [3, 39, 3] []
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [1, 1, 1, 0, 1, 28, 1, 2, 2] [0, 3]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [3, 4, 23, 3, 3] [4, 1]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 27] [0, 0]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [2, 8, 16, 10, 4] [2, 0]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [33, 1, 1, 4, 11, 1, 2, 1, 2] [2, 6]
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [0, 2, 4, 6, 21, 7, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 19, 21, 23, 25, 27, 29, 31, 35, 37, 39, 29, 21] [0, 0]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [1, 6, 0, 25, 10000, 25] [0, 2]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [0, 2, 6, 21, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [2, 6, 6, 7, 5, 7, 7] [2, 0]
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [0, 2, 4, 7, 10, 1, 3, 5, 7, 9, 7, 23, 11, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39, 3] [0, 0]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [11, 0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 15, 11, 17, 21, 25, 27, 29, 2, 33, 35, 22, 12, 37, 21, 36, 18, 37, 1, 8] [0, 1]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [0, 8, 4, 8, 6, 8, 10, 1, 5, 9, 0, 8, 8] [0, 0]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [9, 10, 9, 8, 7, 6, 5, 4, 3, 1, 17, 1, 5] [4, 7]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [3, 28, 28, 3, 3, 6, 3] [6, 5]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [0, 1, 0, 5, 7, 4, 7, 10, 0] [0, 0]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [33, 1, 1, 1, 1, 2, 2, 39, 2] [2, 5]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [5, 29, 2, 3, 3, 29, 29] [2, 2]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [0, 2, 5, 6, 8, 10, 0, 37, 3, 6, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 8, 27, 29, 31, 33, 35, 2, 37, 39] [0, 0]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [5, 29, 2, 16, 3, 3, 3, 4, 29, 29] [2, 2]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [10, 9, 8, 16, 6, 5, 3, 3, 2, 1, 7] [2, 8]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [1, 1, 1, 1, 2, 3, 1, 2, 1, 1, 1] [2, 4]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [3, 4, 23, 3, 3, 3] [4, 1]
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [0, 8, 4, 6, 10, 1, 5, 7, 9, 0, 0, 0] [0, 0]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [0, 2, 4, 6, 8, 10, 1, 3, 5, 7, 9, 11, 13, 1, 15, 11, 17, 19, 21, 23, 25, 27, 29, 2, 33, 35, 22, 37, 38, 21, 8] [0, 0]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [1, 2, 6, 5, 7, 6] [2, 1]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [7, 8, 10, 7] [8, 1]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [33, 13, 1, 1, 1, 2, 2, 2, 2, 2] [2, 5]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [0, 6, 5, 8, 9, 0, 6] [0, 0]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [2, 3, 5, 7, 2, 37, 6, 3] [2, 0]
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [1, 1, 1, 1, 1, 2, 2, 2, 0, 2, 2, 0] [0, 8]
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [3, 37, 3, 3, 29, 3, 3] []
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [0, 6, 8, 9, 0] [0, 0]
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [0, 2, 4, 8, 10, 1, 3, 5, 7, 9, 7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 37, 39] [0, 0]
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [0, 2, 19, 19, 10, 0] [0, 0]
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [1, 2, 5, 3, 7, 9, 5, 1] [2, 1]
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [29, 6, 3, 29, 5, 7, 9, 5, 7] [6, 1]
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [0, 2, 4, 6, 20, 8, 10, 1, 3, 5, 7, 9, 11, 13, 17, 19, 21, 23, 11, 25, 27, 29, 31, 28, 33, 35, 37, 39, 23] [0, 0]
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [1, 6, 10001, 25, 10000, 25, 10000] [6, 1]
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [3, 29, 3, 8, 3, 29, 29, 29] [8, 3]
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [0, 9, 0, 4, 8, 6, 2, 1, 5, 9, 0, 8, 8] [0, 0]
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [8, 4, 6, 8, 10, 1, 5, 0, 6] [0, 7]
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [5, 29, 3, 3, 3, 30] [30, 5]
  putStrLn "ok 999 HEP_OK_TOKEN"
  check 1000 [8, 4, 6, 8, 10, 1, 5, 0, 6, 6] [0, 7]
  putStrLn "ok 1000 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1001 [28, 0, 2, 4, 6, 8, 1, 3, 5, 7, 9, 11, 13, 29, 11, 17, 19, 21, 23, 25, 27, 29, 31, 32, 35, 37, 39, 21] [0, 1]
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [37, 3, 29, 3, 3, 3, 29] []
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [0, 2, 4, 6, 21, 7, 1, 3, 5, 7, 9, 4, 11, 13, 15, 11, 19, 21, 23, 6, 27, 39, 29, 31, 35, 39, 29, 21, 5] [0, 0]
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [3, 28, 28, 3, 3, 21, 6, 3] [6, 6]
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 [0, 2, 4, 6, 8, 10, 1, 37, 3, 5, 7, 9, 11, 13, 10, 17, 19, 21, 23, 25, 27, 29, 31, 33, 35, 2, 37, 39, 7] [0, 0]
  putStrLn "ok 1005 HEP_OK_TOKEN"
  check 1006 [0, 4, 6, 21, 8, 8, 10, 1, 3, 5, 7, 9, 11, 30, 15, 11, 17, 19, 5, 21, 23, 25, 27, 28, 31, 33, 35, 37, 39, 23, 15] [0, 0]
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
