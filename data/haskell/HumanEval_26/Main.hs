module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> [Int] -> IO ()
check c numbers expected = do
  let result = removeDuplicates numbers
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 2, 3, 4] [1, 2, 3, 4]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, 2, 3, 2, 4, 3, 5] [1, 4, 5]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 1, 2, 2, 3, 3, 4, 4] []
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 2, 3, 4, 5, 6, 7, 8, 9] [1, 2, 3, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [1, 1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4] []
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [2, 2, 2, 2] []
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 1, 1, 1] []
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [(-1), 0, 1, 0, (-1), 1] []
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1, 1, 1, 1, 1] []
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 2, 3, 4, 5, 6, 6, 7, 8] [1, 2, 3, 4, 5, 7, 8]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9, 9] [1, 2, 3, 4, 5, 6, 7, 8]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 2, 3, 4, 4, 6, 7, 8, 9] [1, 2, 3, 6, 7, 8, 9]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 2, 3, 4, 6, 7, 8, 9] [1, 2, 3, 4, 6, 7, 8, 9]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [1, 2, 3, 4, 4, 7, 8, 9] [1, 2, 3, 7, 8, 9]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [2, 2, 2, 2, 2] []
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [1, 2, 3, 4, 5, 6, 7, 8, 9, 8, 9, 9] [1, 2, 3, 4, 5, 6, 7]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [1, 2, 3, 4, 6, 8, 9] [1, 2, 3, 4, 6, 8, 9]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [2, 2, 4] [4]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [1, 2, 3, 4, 5, 6, (-1), 7, 8, 9, 8, 9, 9] [1, 2, 3, 4, 5, 6, (-1), 7]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [1, 2, 3, 4, 4, 6, 7, 8, 4, 9] [1, 2, 3, 6, 7, 8, 9]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [2, 3, 4, 6, 8, 9] [2, 3, 4, 6, 8, 9]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 2, 3, 4, 4, 7, 8, 9, 2] [1, 3, 7, 8, 9]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [1, 2, 3, 4, 5, 6, 7, 8, 9, 7, 9, 9, 9] [1, 2, 3, 4, 5, 6, 8]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 2, 3, 4, 4, 6, 7, 8, 9, 4] [1, 2, 3, 6, 7, 8, 9]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, 1, 1, 1, 1, 1] []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 1, 2, 2, 3, 3, 4, 4, 3] []
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [1, 2, 3, 4, 4, 6, 1, 7, 8, 9, 4] [2, 3, 6, 7, 8, 9]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [2, 2, 2] []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [1, 2, 4, 6, 7, 8, 2] [1, 4, 6, 7, 8]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, 1, 1] []
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [2, 1, 2, 1, 1, 1] []
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [1, 2, 3, 5, 6, 7, 8, 9, 8, 9, 9] [1, 2, 3, 5, 6, 7]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [1, 1, 1, 2, 2, 3, 4, 4, 4] [3]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 2, 3, 4, 4, 7, 8, 3, 9, 2] [1, 7, 8, 9]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 1, 3, 1] []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [2, 1, 2, 1, 1] []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 1] []
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 1] []
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 8, 9, 9] [1, 2, 3, 4, 5, 7]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9] [1, 2, 3, 4, 5, 6, 7, 8]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 2, 3, 4, 6, 7, 8, 9, 7, 9, 9, 9] [1, 2, 3, 4, 6, 8]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [1, 2, 3, 4, 5, 6, 7, 8, 9, 3] [1, 2, 4, 5, 6, 7, 8, 9]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [1, 2, 3, 4, 5, 6, 7, 8, 9, 7, 9, 9, 9, 9] [1, 2, 3, 4, 5, 6, 8]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [2, 1, 2, 3, 1, 1] [3]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [1, 2, 3, 4, 4, 6, 7, 8, 9, 7] [1, 2, 3, 6, 8, 9]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9, 9, 1] [2, 3, 4, 5, 6, 7, 8]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [1, 1, 2, 2, 3, 4, 4] [3]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 1, 6, 2, 2, 3, 4, 4] [6, 3]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [1, 3, 4, 5, 6, 7, 8, 9, 9, 4, 9] [1, 3, 5, 6, 7, 8]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [9, 1, 2, 9, 3, 8, 6, 8, 9] [1, 2, 3, 6]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 1, 1, 1, 3, 2, 2, 3, 3, 4, 4, 4, 1, 3, 1] []
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [1, 1, 1, 1, 2, 3, 3, 4, 4, 1] [2]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 2, 3, 4, 5, 6, 7, 8, 10, 6, 8, 9, 9] [1, 2, 3, 4, 5, 7, 10]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 8, 9, 9, 8] [1, 2, 3, 4, 5, 7]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [1, 2, 3, 4, 5, 6, 7, 8, 7, 9, 7, 9, 9, 9, 8] [1, 2, 3, 4, 5, 6]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1, 2, 4, 6, 7, 8] [1, 2, 4, 6, 7, 8]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [1, 3, 4, 5, 6, (-1), 7, 8, 9, 8, 9, 9] [1, 3, 4, 5, 6, (-1), 7]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [(-1), 0, 0, (-1), 1] [1]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [1, 2, 4, 3, 4, 5, 6, 7, 8, 9, 6, 8, 9, 9] [1, 2, 3, 5, 7]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [1, 1, 1, 1, 3, 2, 2, 3, 3, 4, 3, 4, 1, 3, 1, 3] []
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 2, 2, 3, 4, 4, 7, 8, 2] [1, 3, 7, 8]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [2, 1, 2, 2, 1, 1, 1] []
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 2, 4, 7, 8] [1, 2, 4, 7, 8]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [1, 2, 3, 4, 5, 6, 7, 8, 10, 6, 8, 9, 9, 9] [1, 2, 3, 4, 5, 7, 10]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [1, 2, 3, 4, 5, 6, 7, 4, 9, 9, 9, 9] [1, 2, 3, 5, 6, 7]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [1, 2, 3, 4, 5, 6, 7, 8, 6, 8, 9, 9, 9] [1, 2, 3, 4, 5, 7]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [1, 0, 2, 2, 3, 3, 4, 4] [1, 0]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [(-1), 0, 10, (-1), 1] [0, 10, 1]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [(-1), 0, 10, (-1), (-1)] [0, 10]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [2, 1, 3, 4, 5, 6, 3, 7, 8, 9, 9, 4, 9, 5] [2, 1, 6, 7, 8]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 2, 3, 4, 4, 0, 8, 9] [1, 2, 3, 0, 8, 9]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 1, 1, 1, 3, 2, 2, 3, 3, 4, 4, 4, 1, 3, 7, 1] [7]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9, 9, 5] [1, 2, 3, 4, 6, 7, 8]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [1, 2, 3, 4, 4, 7, 8, 9, 2, 9] [1, 3, 7, 8]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [2, 2, 3, 2, 10] [3, 10]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [2, 1, 1, 1, 1] [2]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [1, 2, 3, 4, 5, 6, 7, 8, 7, 9, 7, 9, 9, 9, 8, 5] [1, 2, 3, 4, 6]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [2, 9, 2, 3, 2, 10] [9, 3, 10]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [1, 2, 4, 3, 4, 5, 6, 7, 8, 9, 6, 8, 9, 9, 6, 3] [1, 2, 5, 7]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 2, 3, 4, 6, 8, 9, 8] [1, 2, 3, 4, 6, 9]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [1, 2, 3, 4, 4, 3, 6, 7, 8, 9, 4] [1, 2, 6, 7, 8, 9]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [1, 2, 4, 5, 6, 7, 8, 7, 9, 7, 9, 8, 9, 9, 8] [1, 2, 4, 5, 6]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, 3, 4, 6, 7, 9] [1, 2, 3, 4, 6, 7, 9]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 2, 3, 4, 4, 6, 1, 7, 8, 3, 4] [2, 6, 7, 8]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 2, 3, 4, 4, 6, 7, 8, 9, 8, 9, 9] [1, 2, 3, 6, 7]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [1, (-1), 3, 4, 5, 6, 7, 4, 9, 9, 9, 9] [1, (-1), 3, 5, 6, 7]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [2, 1, 1, 1, 3, 2, 2, 3, 3, 4, 3, 4, 1, 3, 1, 3] []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] [11, 12, 13, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30)] [2, 8, 1, 0, 9, (-30)]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [10, 10, 10, 10, 10, 10, 10] []
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [2, 2, 2, 2, 2, 2, 2, 1] [1]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [4, 5, 6, 8, 9]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3] [3]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [1, 3, 5, 7, 9, 11, 13, 15, 17, 19] [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [0, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 13] [0, 1, 3, 5, 7, 9, 11, 15, 17, 19]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [12, 1, 1, 2, 2, 3, 3, 4, 2, 4, 4, 5, 5, 5, 2, 5] [12]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 2] [4, 5, 6, 8, 9]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [1, 5, 7, 9, 11, 13, 15, 17, 19] [1, 5, 7, 9, 11, 13, 15, 17, 19]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12] [8, 1, 0, 9]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5] [12, 6]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [12, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4] [12, 3]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 1, 5, 2] [6]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2] [12, 3]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 3] []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [1, 5, 7, 9, 11, 13, 15, 17, 19, 7] [1, 5, 9, 11, 13, 15, 17, 19]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [12, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5] [12, 3]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [2, 2, 2, 2, 2, 2, 2, 1, 2] [1]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [5, 0, 1, 3, 5, 7, 9, 11, (-5), 15, 17, 19, 13] [0, 1, 3, 7, 9, 11, (-5), 15, 17, 19, 13]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [(-10), 4, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12] [4, 5, 8, 1, 0, 9]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 3] []
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [1, 5, 12, 9, 11, 13, 15, 17, 19, 7, 1] [5, 12, 9, 11, 13, 15, 17, 19, 7]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [(-10), 5, 2, 5, (-10), 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30)] [2, 1, 0, 9, (-30)]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 5, 5, 4, 2, 5, 4, 5] [(-30), 3, 14]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5] []
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [12, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 1, 5, 2] [6]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2] []
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4] [(-10)]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 1, 2, 2, 3, 4, 5, 4, 5, 5, 5] [3]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [12, 1, 1, 2, 5, 0, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2] [12, 0, 3]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [0, 1, 3, 5, 7, 9, 11, 13, 15, 1000, 19, 13] [0, 1, 3, 5, 7, 9, 11, 15, 1000, 19]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [12, 0, 1, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 5, 2] [0, 1, 6]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 2, 5, 4, 5] [12]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1, 1, 1, 2, 2, 3, 3, 1000, 4, 5, 4, 5, 5, 5, 2] [1000]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [1, 1, 1, 2, 2, 2, 15, 3, 3, 4, 4, 4, 5, 5, 5, 5] [15]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 2] [12, 3]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [12, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [12, 3, 7]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 5, 4, 5] [12]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [(-10), 5, 2, 11, 17, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30)] [5, 2, 11, 17, 8, 1, 0, 9, (-30)]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 2, 5, 4, 5, 1] [12]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, 13] [0, 1, 3, 5, 7, 9, 20, 11, 15, 17, 19]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4] [(-30), 3, 14]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [1, 1, 1, 2, 2, 3, 3, 1000, 4, 5, 4, 5, 5, 5, 2, 5] [1000]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [12, 1, 1, 2, 5, 2, 3, 4, 4, 4, 5, 4, 2, 5, 4, 2, 2] [12, 3]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [1, 0, 1, 1, 2, 2, 2, 15, 3, 3, 4, 4, 4, 5, 5, 5, 5] [0, 15]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [1, 5, 7, 9, 11, 13, 15, 17, 19, 7, 11] [1, 5, 9, 13, 15, 17, 19]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, (-10), 1, 1, 2, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4] [(-10)]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [4, 5, 6, 8, 9]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [12, 1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4] [12, 6, 3]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, (-10), 1, 1, 2, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 2] [(-10)]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [12, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4] [12, 3]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [12, 1, 1, 2, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2] [12, 3]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [12, 1, 1, 2, 2, 4, 2, 4, 3, 4, 5, 5, 4, 2, 5, 4, 5, 2] [12, 3]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2] [9, 3]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [0, 1, 19, 5, 7, 9, 11, 13, 15, 17, 8, 19, 13] [0, 1, 5, 7, 9, 11, 15, 17, 8]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 13, 4, 2, 5, 4, 5, 1] [12, 13]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [12, 1, 1, 2, 2, 3, 4, 2, 4, 5, 5, 5, 4, 2, 5, 4] [12, 3]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [1, 1, 1, 2, 4, 2, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 4, 5] [12]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12] [8, 1, 0, 9]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [12, 1, 1, 2, 2, 3, 3, 4, 2, 3, 4, 5, 5, 5, 2, 5] [12]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 14, 5, 4, 2, 5, 4, 5, 14] [(-30), 3]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5] [12, 3]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [1, 1, 1, 4, 2, 4, 2, 3, 3, 4, 4, 4, 5] [5]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [12, 1, 1, 2, 5, 2, 3, (-10), 4, 4, 5, 4, 2, 4, 4, 2, 2] [12, 3, (-10)]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [1, 5, 12, 9, 11, 13, 15, 17, 19, 7, 1, 19] [5, 12, 9, 11, 13, 15, 17, 7]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [12, 1, 2, 2, 3, 3, 4, 2, 5, 5, 4, 6, 5, 5, 2, 5, 12, 1, 5, 2] [6]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 1, 5, 3] [6]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [1, 5, 6, 9, 11, 13, 15, 17, 19, 7] [1, 5, 6, 9, 11, 13, 15, 17, 19, 7]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2] [4, 3]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [13, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5] [13, 6]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4] [3]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [2, 2, 2, 2, 2, 2, 3, 2, 1] [3, 1]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 4, 4, 2, 5, 4, 2] [12, 3]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [13, 1, 1, 2, 5, 2, 3, (-10), 4, 5, 4, 2, 4, 4, 2, 2] [13, 3, (-10)]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [(-10), 4, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, 2, (-30), 12] [4, 5, 8, 1, 0, 9, 2]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 2, 2] [12, 3]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 4, 2, 5, 4, 2, 12] [3]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [1, 1, 1, 2, 2, 15, 3, 3, 4, 4, 4, 5, 5, 5, 5] [15]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [1, 1, 1, 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [4, 5, 6, 9]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [12, 0, 2, 5, 0, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 5] [12, 3]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 5] [(-10)]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [12, 1, 2, 5, 2, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 2] [12, 1]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 1] [4, 5, 6, 8, 9]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 13] [1, 3, 5, 7, 9, 11, 15, 17, 19]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 12, 14, 15, 16, 17, 13, 18, 19, 20] [11, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [0, 1, 19, 5, 7, 9, 11, 13, 15, 17, 8, 19, 13, 19] [0, 1, 5, 7, 9, 11, 15, 17, 8]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2] [9, 3]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [1, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 5] []
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [12, 1, 15, 5, 2, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 2] [12, 1, 15]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 5, 4, 5] [12]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 5, 5, 4, 1, 5, 4, 5] [(-30), 3, 14]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 5] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 20] [8, 1, 0, 9]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [12, 1, 1, 2, 2, 3, 3, 4, 2, 2, 3, 20, 4, 5, 5, 2, 5, 2] [12, 20]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 12, 14, 15, 16, 17, 13, 18, 19, 20, 13] [11, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 11, 5, 5, 4, 2, 5, 4, 2, 6, 2, 2] [12, 3, 11, 6]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 3] [(-10)]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [1, 5, 7, 9, 11, 13, 12, 8, 15, 17, 19, 7, 11] [1, 5, 9, 13, 12, 8, 15, 17, 19]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [10, 10, 10, 10, 10, 10, 10, 10] []
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [2, 2, 2, 2, 3, 2, 3, 2, 1] [1]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 9, 9, 9, 9, 10, 11, 11, 12, 11, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 10, 15, 17, 19, 20]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, (-10), 1, 1, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 3] [(-10)]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 4, 2, 5, 4, 2, 12, 4, 4] [3]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [1, 5, 12, 9, 11, 13, 15, 15, 17, 19, 7, 1] [5, 12, 9, 11, 13, 17, 19, 7]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 6, 2] [6]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [1, 3, 5, 4, 7, 9, 11, 13, 15, 17, 19] [1, 3, 5, 4, 7, 9, 11, 13, 15, 17, 19]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 4, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5] []
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2] [1, 9, 3]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 16] [4, 5, 6, 9]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 10] [4, 5, 6, 8, 9]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 1, 1, 2, 4, 2, 15, 3, 3, 4, 4, 4, 5, 5, 5, 5] [15]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [11, 1, 5, 12, 7, 11, 13, 15, 17, 19, 7, 1, 19, 7] [5, 12, 13, 15, 17]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 4, 12, 14, 16, 18, 19, 20, 18, 10, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [5, 6, 8, 9, 12]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2] [1, 9, 3]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [12, 1, 1, 1, 4, 2, 3, 4, 4, 4, 5, 4, 2, 5, 4, 2] [12, 3]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [1, 5, 12, 9, 10, 11, 13, 15, 15, 17, 19, 7, 1] [5, 12, 9, 10, 11, 13, 17, 19, 7]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [12, 1, 1, 2, 2, 3, 3, 4, 3, 4, 5, 5, 5, 2, 5] [12]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5, 3] []
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [12, 0, 2, 5, 0, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 5, 5] [12, 3]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4] [12, 3]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 13, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 5] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [1, 5, 6, 9, 11, 13, 15, 17, 19, 7, 5] [1, 6, 9, 11, 13, 15, 17, 19, 7]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 2, 3, 3, 3, 4, 4, 19, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 5] [1, 2, 6, 7, 8, 10, 15, 16, 17, 20]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 12, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3] [1, 2, 6, 7, 8, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [1, 3, 5, 4, 1000, 7, 9, 11, 13, 15, 19] [1, 3, 5, 4, 1000, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 10, 11, 11, 12, 3, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 18, 4] [(-10), 18]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [12, 0, 1, 2, 3, 3, 4, 2, 5, 4, 4, 16, 5, 5, 2, 5, 12, 5, 2] [0, 1, 16]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [1, 5, 7, 9, 11, 13, 10, 15, 17, 19] [1, 5, 7, 9, 11, 13, 10, 15, 17, 19]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [12, 1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 3] [12, 6]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 18, 9, 11, 13, 15, 15, 17, 19, 7, 1] [18, 9, 11, 13, 17, 19, 7]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 2, 3, (-30), 1, 4, (-10), 5, 7, 6, 17, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [2, (-30), 4, (-10), 5, 6, 17, 8, 9]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 1, 2, 2, 3, 2, 4, 4, 4, 5, 5, 6, 2] [3, 6]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [12, 1, 1, 2, 5, 2, 4, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2] [12]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 14, 5, 4, 2, 5, 4, 5] [(-30), 3]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [12, 0, 2, 5, 0, 2, 3, 4, 4, 4, 5, 5, 11, 4, 2, 5, 4, 2, 5, 5] [12, 3, 11]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 8, 18] [4, 5, 6, 9]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [12, 4, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4] [12, 3]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [12, 1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 15, 2, 5, 4] [12, 6, 3, 15]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5] []
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [0, 1, 3, 5, 7, 9, 11, 13, 18, 15, 1000, 19, 13, 11] [0, 1, 3, 5, 7, 9, 18, 15, 1000, 19]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 0, 5, 5, 5, 2] [0]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [12, 1, 1, 2, 5, 2, 3, 4, 2, 2, 4, 4, 5, 4, 4, 2, 5, 4, 2] [12, 3]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [12, 1, 1, 2, 2, 3, 4, 3, 4, 5, 5, 5, 4, 2, 5, 4, 2] [12]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [1, 3, 3, 5, 7, 9, 11, 13, 15, 17, 19, 13, 15, 13] [1, 5, 7, 9, 11, 17, 19]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [12, 1, 1, 2, 4, 2, 3, 4, 0, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [12, 3, 0, 7]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [1, 1, 1, 2, 2, 3, 3, 1000, 4, 5, 5, 5, 5, 2, 5] [1000, 4]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [1, (-10), 1, 1, 2, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 2, 2] [(-10)]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 10, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5] [10]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [12, 1, 1, 2, 2, 3, 4, 3, 4, 5, 5, 5, 4, 2, 5, 4, 2, 1] [12]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [1, 1, 1, 2, 2, 2, 5, 3, 3, 4, 4, 4, 5, 5, 3] []
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 3, 5, 2, 5, 3] []
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 12, 20, 0] [8, 1, 9]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [1, 1, 1, 2, 2, 5, 3, 3, 4, 4, (-5), 5, 5, 3] [(-5)]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2, 2] [9, 3]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 3] []
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [1, 2, 3, (-30), 1, 4, (-10), 5, 7, 6, 17, 8, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [2, (-30), 4, (-10), 5, 6, 17, 8]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 20] [8, 0, 9]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [1, 5, 6, 9, 11, 17, 13, 15, 17, 19, 7, 5] [1, 6, 9, 11, 13, 15, 19, 7]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [12, 1, 1, 2, 4, 2, 3, 4, 0, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [12, 3, 0, 7]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 12, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3, 7] [2, 6, 8, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [(-10), 5, (-30), 5, (-10), 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 12, 20, 0] [1, 9]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 3, 2] [(-10)]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5, 4, 1] [3]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [1, 5, 6, 9, 11, 13, 15, 17, 7, 5, 1, 13] [6, 9, 11, 15, 17, 7]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [12, 1, 1, 2, 4, 3, 4, 4, 0, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [12, 3, 0, 7]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [12, 1, 2, 5, 2, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2] [12, 1]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [5, 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12] [(-10), 8, 1, 0, 9]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 13, 4, 5, 4, 5, 1] [12, 13]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [1, 18, 9, 11, 13, 12, 15, 15, 17, 0, 19, 7, 1] [18, 9, 11, 13, 12, 17, 0, 19, 7]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 5, 12, 9, 11, 13, 15, 15, 17, 19, 7, 1, 15] [5, 12, 9, 11, 13, 17, 19, 7]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [12, 1, 1, 2, 5, 2, 3, 3, 2, 3, 4, 3, 5, 5, 5, 2, 5] [12, 4]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, 1, 1, 1, 2, 2, 4, 3, 4, 4, 4, 5, 5, 5, 3] []
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [12, 4, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 20, 2, 5, 4, 5, 4] [12, 3, 20]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 4] [12, 3]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [1, 10, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 3] [10]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [1, 3, 5, 7, 9, 11, 13, 14, 1, 17, 19, 19] [3, 5, 7, 9, 11, 13, 14, 17]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 5, 3] []
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [1, 1, 1, 2, 2, 2, 5, 3, 3, 4, 4, 4, 5, 3] []
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [12, 0, 1, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 5, 2, 2] [0, 1, 6]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [12, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 1, 5, 2, 4] [6]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 17, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 19, 20]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2, 2] [1, 9, 3]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 8, 10, 12, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3, 7] [2, 6, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 5] [6]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [1, 3, 5, 7, 9, 13, 15, 17, 19, 13] [1, 3, 5, 7, 9, 15, 17, 19]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [12, 0, 1, 2, 3, 3, 4, 2, 5, 4, 4, 16, 5, 5, 2, 5, 12, 5, 2, 4] [0, 1, 16]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 5, 4, 5, 5] [12]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4, 3, 5, 1] [5]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [12, 1, 1, 2, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 1] [12, 3]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, 13, 7] [0, 1, 3, 5, 9, 20, 11, 15, 17, 19]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 4, 5, 4, 1] [3]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [1, 1, 4, 1, 2, 4, 2, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 18, 9, 11, 13, 12, 15, 15, 17, 0, 19, 7, 1, 18] [9, 11, 13, 12, 17, 0, 19, 7]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [2, 2, 2, 2, 2, 2, 2, 2, 1] [1]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 17, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 16, 4] [1, 2, 6, 7, 8, 10, 15, 19]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [12, 1, 1, 2, 4, 2, 3, 4, 0, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5, 1] [12, 3, 0, 7]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [12, 1, 1, 2, 2, 3, 4, 2, 4, 5, 5, 5, 4, 2, 5, (-30), 4] [12, 3, (-30)]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [1, 3, 3, 5, 7, 9, 11, 13, 15, 17, 19, 8, 15, 13] [1, 5, 7, 9, 11, 17, 19, 8]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [12, 0, 2, 5, 0, 2, 3, 9, 4, 4, 4, 5, 5, 11, 4, 2, 5, 5, 2, 5, 5] [12, 3, 9, 11]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 6, 5, 5, 2, 5] [12, 6]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [5, 1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 0, 5, 5, 5, 2] [0]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [1, 0, 1, 1, 2, 2, 2, 15, 3, 3, 4, 4, 4, 5, 5, 5] [0, 15]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [1, 2, 3, 3, 4, 4, 19, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 5, 12] [1, 2, 6, 7, 8, 10, 15, 16, 17, 20]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [12, 1, 2, 2, 3, 4, 2, 2, 4, 3, 4, 5, 5, 4, 4, 2, 5, 4, 5] [12, 1]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [(-10), 5, 1, 11, 17, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), (-9), 20, 20, (-30)] [5, 11, 17, 8, 0, 9, (-9), (-30)]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [1, 5, 12, 9, 11, 13, 15, 15, 17, 19, 7, 1, 13] [5, 12, 9, 11, 17, 19, 7]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [1, 3, 5, 7, 9, 11, 13, 15, 1, 17, 19, 19] [3, 5, 7, 9, 11, 13, 15, 17]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 12, 14, 15, 16, 17, 13, 18, 19, 20, 13, 2] [11, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 4, 5, 4, 2, 5, 4, 5, 1] [12]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [12, 1, 1, 2, 2, 3, 5, 2, 4, 5, 5, 5, 4, 2, 5, (-30), 4] [12, 3, (-30)]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 1, 1, 4, 2, 4, 2, 10, 3, 3, 4, 4, 4, 5] [10, 5]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4, 5, 5] []
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [1, 1, 1, 2, 2, 3, (-5), 3, 4, 4, 5, 5, 5] [(-5)]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [1, 1, 2, 3, 2, 3, 4, 2, 4, 3, 4, 4, 5, 4, 2, 5, 4, 5, 1] []
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 5, 4, 2] [12, 3]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 21, 20, (-30), 12, 12] [8, 1, 0, 9, 21, 20]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 2, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 8, 18] [4, 5, 6, 9]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 2, 3, 4, 5, 3, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 12, 14, 15, 16, 17, 13, 18, 19, 20, 13, 2] [6, 11, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, (-9), 13, 7] [0, 1, 3, 5, 9, 20, 11, 15, 17, 19, (-9)]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [12, 1, 1, 2, 4, 3, 5, 4, 4, 0, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [12, 3, 0, 7]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [12, 1, 1, 2, 6, 2, 16, 3, 4, 2, 4, 4, 5, 5, 10, 15, 2, 5, 4, 4] [12, 6, 16, 3, 10, 15]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [12, 1, 1, 5, 2, 3, 3, 2, 3, 4, 3, 5, 5, 2, 5, 5] [12, 4]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [(-10), 5, (-30), 5, (-10), 12, 12, 1, 0, (-5), 9, 5, 20, 20, (-30), 12, 12, 12, 20, 0] [1, (-5), 9]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 13, 4, 5, 4, 5, 1, 1] [12, 13]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [1, 5, 12, 9, 11, 13, 15, 15, 17, 19, 7, 1, 13, 13] [5, 12, 9, 11, 17, 19, 7]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [12, 0, 2, 5, 0, 2, 3, 15, 4, 2, 4, 4, 5, 5, 4, 2, 5, 14, 2, 5, 5] [12, 3, 15, 14]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 4, 5, 4, 1] [3]
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [12, 0, 2, 5, 0, 2, 3, 15, 4, 2, 4, 4, 5, 5, 4, 2, 5, 14, 2, 5, 5, 5, 5] [12, 3, 15, 14]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 19] [4, 5, 6, 8, 9]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 1, 11, 2, 2, 3, 3, 1000, 4, 5, 4, 5, 5, 5, 2, 5] [11, 1000]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [12, 1, 1, 2, 2, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 4, 5] [12, 3]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [0, 1, 3, 5, 7, 9, 11, 10, 18, 15, 1000, 19, 13, 11] [0, 1, 3, 5, 7, 9, 10, 18, 15, 1000, 19, 13]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [1, 5, 6, 11, 17, 13, (-9), 18, 19, 7, 5] [1, 6, 11, 17, 13, (-9), 18, 19, 7]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 19] [2, 4, 5, 6, 8, 9]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 9, 9, 9, 9, 10, 11, 11, 12, 11, 12, 13, 13, 13, 13, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 10, 14, 15, 17, 19, 20]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [2, 2, 2, 2, 3, 2, 2, 3, 2, 1] [1]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [1, 1, 1, 15, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 5, 3] [15]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 0, (-5), 9, 20, 20, (-30), 12, 12, 20] [8, 0, (-5), 9]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [12, 1, 1, 2, 5, 2, 3, 4, 2, 2, 4, 4, 5, 4, 4, 2, 4, 5, 4, 2] [12, 3]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 1, 1, 2, 2, 3, 4, 4, 5, 4, 5, (-10), 5, 5, 2, 5] [3, (-10)]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 5, 5, 5, 2, 5, 4, 4, 1] [12]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 5, 4, 5, 2] [12]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, 5, 6, 11, 17, 13, (-9), 18, 19, (-5), (-30), 7, 5] [1, 6, 11, 17, 13, (-9), 18, 19, (-5), (-30), 7]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [1, 1, 6, 2, 2, 3, 3, 4, 4, 5, 6, 2] [5]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [(-10), 5, (-30), 5, (-10), 8, 12, 12, 1, 0, 20, (-5), 9, (-5), 20, 20, (-30), 11, 12, 20] [8, 1, 0, 9, 11]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [1, 1, 4, 1, 2, 4, 2, 3, 3, 4, 4, 0, 4, 5, 5, 5] [0]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [12, 1, 1, 2, 2, 4, 2, 4, 3, 4, 5, 6, 4, 4, 4, 5] [12, 3, 6]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 5, 3, 5, 4] []
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [1, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 4] []
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [1, 1, 2, 2, 3, 4, 5, 4, 2, 5, 5, 5] [3]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [2, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 12, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3, 7] [2, 6, 8, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [1, 1, 1, 1, 2, 2, 4, 3, 4, 4, 4, 5, 5, 5, 3, 4] []
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [0, 1, 3, 5, 7, 9, 11, 21, 18, 15, 1000, 19, 13, 11] [0, 1, 3, 5, 7, 9, 21, 18, 15, 1000, 19, 13]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 5, 4] [12, 3]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 5, 7, 9, 11, 13, 12, 8, 15, 18, 19, 7, 11] [1, 5, 9, 13, 12, 8, 15, 18, 19]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 13, 4, 5, 5, 1, 1] [12, 13]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4, 5, 5] []
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 3] []
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [1, 1, 1, 1, 2, 3, 3, 4, 4, 4, 5, 5, 5] [2]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [7, 1, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 16] [2, 4, 5, 6, 9]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 5, 5, 5, 2, 7, 5, 4, 4, 1] [7]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, 1, 2, 2, 3, 4, 4, 3, 4, 5, 13, 4, 2, 5, 4, 5, 1] [13]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [12, 0, 2, 5, 0, 2, 3, 15, 4, 2, 3, 4, 5, 5, 4, 2, 5, 2, 5, 5, 5, 5, 2] [12, 15]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 1, 18, 16, 16] [4, 5, 6, 9]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [1, 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 5] []
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 9, 11, 13, 15, 15, 17, 19, 7, 1] [9, 11, 13, 17, 19, 7]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 12, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3, 7] [6, 8, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [12, 1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12] [6, 3, 15]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 999, 4, 5, 4] [12, 3, 999]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [5, 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 0, 12] [(-10), 8, 1, 9]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [12, 1, 2, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 5, 4, 5] [12, 1]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [0, 1, 14, 5, 7, 9, 11, 10, 18, 15, 1000, 19, 13, 11] [0, 1, 14, 5, 7, 9, 10, 18, 15, 1000, 19, 13]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [0, 1, 3, 7, 9, 20, 11, 13, 15, 17, 19, (-9), 13, 7] [0, 1, 3, 9, 20, 11, 15, 17, 19, (-9)]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [12, 1, 1, 2, 5, 2, 3, 4, 2, 2, 4, 4, 5, 4, 4, 2, 4, 5, 4, 2, 2] [12, 3]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 4, 14, 5, 4, 2, 5, 4, 5, 14, 14] [(-30), 3]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 14, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 9, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [12, 0, 1, 2, 3, 3, 4, 2, 4, 4, 6, 4, 5, 2, 5, 12, 2] [0, 1, 6]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [0, 1, 3, 5, 7, 9, 11, 13, 18, 15, 1000, 19, 13, 11, 13] [0, 1, 3, 5, 7, 9, 18, 15, 1000, 19]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 5, 6, 9, 1, 11, 13, 15, 17, 19, 7, 5] [6, 9, 11, 13, 15, 17, 19, 7]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [1, 3, 5, 4, 7, 9, 11, 13, 15, 17, 19, 5, 1] [3, 4, 7, 9, 11, 13, 15, 17, 19]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 1, 18, 16, 16] [4, 5, 6, 9]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 4, 4, 2, 4, 5] [12]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 4, 5, 2] [12]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [12, 1, 1, 2, 6, 2, 3, 4, 14, 2, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12] [6, 3, 14, 15]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 18, 4] [(-10), 18]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [1, 1, 2, 2, 3, 2, 4, 4, 8, 5, 5, 6, 2] [3, 8, 6]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 6, 13, 4, 2, 5, 4, 5, 4] [12, 6, 13]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [(-10), 5, (-30), 5, (-10), 12, 13, 1, 0, (-5), 9, 5, 20, 20, (-30), 12, 12, 12, 20, 0] [13, 1, (-5), 9]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [7, 0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, 13, 7] [0, 1, 3, 5, 9, 20, 11, 15, 17, 19]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 8, 5, 7, 9, 11, 8, 13, 15, 17, 19, 7, 11] [1, 5, 9, 13, 15, 17, 19]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [1, 1, 1, 1, 2, 3, 3, 4, 4, 19, 4, 5, 5] [2, 19]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [12, 1, 1, 2, 5, 2, 3, 4, 2, 2, 4, 4, 5, 4, 4, 5, 4, 2] [12, 3]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 14, 6, 7, 8, 9, 14, 9, 9, 9, 10, 11, 11, 9, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 2, 3, (-30), 1, 4, (-10), 5, 7, 6, 17, 8, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 3] [2, (-30), 4, (-10), 5, 6, 17, 8]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [17, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 5, 5, 5] [17, (-10)]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [1, 1, 1, 4, 2, 4, 2, 10, 3, 4, 4, 4, 4, 5] [10, 3, 5]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [12, 1, 1, 2, 1, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5, 4] [12, 3, 7]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [5, 5, (-30), 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 0] [(-10), 8, 1, 9]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 2, 4, 3, 2] [(-10)]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [12, 1, 1, 2, 2, 3, 3, 0, 3, 4, 5, 5, 5, 2, 5] [12, 0, 4]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 2, 4, 3, 2, 2] [(-10)]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 9, 9, 9, 9, 10, 11, 9, 11, 12, 11, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 10, 15, 17, 19, 20]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3] [3]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, 13, 13] [0, 1, 3, 5, 7, 9, 20, 11, 15, 17, 19]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 5, 4, 4] [12, 3]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, 1, 1, (-1), 2, 2, 3, 3, 4, 5, 4, 0, 5, 5, 5, 2] [(-1), 0]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [9, 10, 10, 10, 10, 10, 10, 10] [9]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2, 2] [1, 9, 3]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [3, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5] [1]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [12, 4, 1, 1, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 5, 4] [12, 3]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [1, 3, 5, 4, 1000, 3, 7, 9, 11, 13, 15, 19] [1, 5, 4, 1000, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [10, 10, 10, 10, 10, 10, 10, 1] [1]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 12, 7, 16, 10, 18, 19, 20, 7, 10, 20, 16, 1, 18, 16, 16] [4, 5, 6, 9, 14]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [12, 1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12, 4] [6, 3, 15]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [1, (-10), 1, 1, 2, 2, 2, 3, 4, 5, 4, 5, 5, 5, 2, 4, 2] [(-10), 3]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [1, 1, 4, 1, 2, 4, 2, 3, 3, 4, 4, 4, 0, 4, 5, 5, 5] [0]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 6, 2, 2] [6]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 3, 4] []
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [12, 0, 1, 2, 3, 3, 4, 1, 5, 4, 4, 16, 5, 5, 2, 5, 12, 5, 2, 4] [0, 16]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 3, 5, 2, 5, 3, 1] []
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [(-30), 1, (-10), 1, 1, 2, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 2, 2] [(-30), (-10)]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 5, 18, 4, 4] [(-10), 18]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 1, 1, 2, 2, 3, 3, (-5), 4, 4, 5, 5, 5] [(-5)]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 18, 10, 9, 10, 3, 12, 14, 16, 18, 19, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 19, 3] [2, 4, 5, 6, 8, 9]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 16, 3, 5, 3] [16]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 2, 3, (-30), 1, 4, (-10), 5, 6, 17, 8, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18] [2, (-30), 4, (-10), 5, 6, 17, 8]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [12, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 4, 5] [12, 1, 3]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [1, 3, 1, 4, 1, 2, 4, 2, 3, 3, 4, 4, 0, 4, 5, 5, 5, 2, 4] [0]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [12, 1, 1, 2, 2, 4, 2, 4, 3, 4, 5, 5, 4, 2, 5, 4, 5, 2, 4] [12, 3]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [(-30), 10, 10, 10, 10, 10, 10] [(-30)]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [17, 1, 5, 7, 9, 11, 13, 15, 17, 19, 7, 9] [1, 5, 11, 13, 15, 19]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 5, 5, 5, 2, 7, 5, 4, 4, 1, 1] [7]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [10, 10, 10, 10, 11, (-1), 10, 10, 10] [11, (-1)]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 5, 7, 9, 11, 13, 12, 8, 15, 17, 19, 7, 11, 8] [1, 5, 9, 13, 12, 15, 17, 19]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 20, 4, 5, 5] [12, 20]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [12, 1, 2, 2, 3, 3, 4, 2, 5, 5, 6, 5, 5, 2, 5, 12, 1, 5, 2] [4, 6]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [2, 2, 2, 2, 2, 2, 2, 2, 1, 1] []
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 17, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 16, 4] [1, 2, 6, 7, 8, 10, 15, 19]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [2, 2, 2, 2, 3, 2, 3, 2, 1, 1] []
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 19, 20, 7, 10, 20, 16, 18] [4, 5, 6, 8, 9]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [12, 1, 1, 2, 5, 2, 3, 4, 2, 4, 4, 5, 5, 4, 1, 2, 5, 4, 2, 2, 2] [12, 3]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 2, 3, 2, 1, 20, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 8, 18] [4, 5, 6, 9]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 1, 1, 12, 2, 2, 4, 3, 4, 4, 4, 5, 1, 4, 5, 3, 4] [12]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [1, 1, 2, 2, 3, 2, 4, 4, 5, 5, 6, 2] [3, 6]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [5, 0, 1, 3, 5, 7, 9, 11, 1, 15, 17, 19, 13] [0, 3, 7, 9, 11, 15, 17, 19, 13]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [12, 1, 1, 2, 6, 2, 3, 4, 14, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12, 4] [6, 3, 14, 15]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 16, 3, 5, 3, 4] [16]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 1, 5, 4, 5, 4] [12, 3]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 999, 4, 4, 4] [12, 3, 999]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [12, 1, 1, 2, 2, 2, 6, 4, 2, 4, 4, 5, 5, 4, 5, 4, 2] [12, 6]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [1, 1, 4, (-9), 2, 4, 2, 3, 3, 4, 4, 4, 0, 4, 5, 4, 5] [(-9), 0]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 13, 19] [1, 3, 5, 7, 9, 11, 15, 17]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [(-10), 5, 2, 5, (-10), 12, 12, 1, (-5), (-31), 9, (-5), 20, 20, (-30)] [2, 1, (-31), 9, (-30)]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [(-10), 5, (-30), (-10), 8, 12, 12, 1, 0, 0, (-5), 9, (-5), 20, 20, (-30), 12, 12, 12] [5, 8, 1, 9]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [3, 5, 4, 1000, 7, 9, 11, 13, 15, 19] [3, 5, 4, 1000, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [(-30), 1, 1, 2, 2, 3, 4, 14, 4, 999, 14, 5, 4, 2, 5, 4, 5, 14] [(-30), 3, 999]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [12, 1, 1, 1, 4, 2, 3, 4, 4, 4, 5, 4, 2, 5, 4, 2, 5] [12, 3]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [2, 2, 2, 2, 2, 2, 2, 2, (-31), 1, 1] [(-31)]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [12, 1, 1, 2, 2, 3, 999, 4, 2, 4, 3, 4, 5, 4, 4, 0, 4, (-10)] [12, 999, 5, 0, (-10)]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [12, 1, 1, 2, 2, 4, 4, 3, 4, 5, 13, 5, 4, 4, 2, 4, 5] [12, 3, 13]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [1, 2, 3, 3, 3, 4, 4, 5, 5, 10, 5, 5, 6, 7, 8, 3, 9, 9, 9, 10, 11, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 16, 4, 12] [1, 2, 6, 7, 8, 15, 17, 19]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 999, 5, 18, 4, 4, 1] [(-10), 999, 18]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [12, 1, 1, 2, 4, 2, 3, 4, 0, 4, 4, 5, 4, 2, 5, 4, 7, 5, 1] [12, 3, 0, 7]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 6] [1, 2, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 5, 999, 9, 4, 4] [12, 3, 999, 9]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [13, 1, 2, 2, 4, 3, 5, 4, 4, 0, 2, 4, 4, 5, 5, 4, 2, 5, 4, 7, 5] [13, 1, 3, 0, 7]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [1, 1, 1, 2, 2, 2, 3, 3, 3, 1000, 4, 4, 5, 5, 3, 4] [1000]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [1, 5, 12, 9, 11, 13, 15, 15, 8, 17, 19, 7, 1, 13] [5, 12, 9, 11, 8, 17, 19, 7]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [12, 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 3, 2, 5, 12, 1, 5, 2] [6]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [1, 1, 1, 1, 2, 3, 3, 2, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [12, 0, 2, 5, 0, 2, 3, 9, 4, 4, 4, 4, 5, 5, 11, 4, 2, 5, 5, 2, 5, 5] [12, 3, 9, 11]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [12, 2, 1, 1, 2, 2, 4, 2, 4, 3, 4, 5, 5, 4, 2, 5, 4, 5, 2, 4] [12, 3]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [2, 2, 2, 2, 2, 13, 3, 2, 1] [13, 3, 1]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [1, 1, 2, 6, 2, 3, 4, 2, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12, 4] [6, 3, 15]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [12, 1, 1, 2, 2, 2, 3, 4, 2, 4, 4, 5, 5, 4, 2, 1, 5, 4, 5] [12, 3]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [1, 1, 4, (-9), 2, 4, 2, 3, 3, 4, 4, 4, 0, 4, 5, 4, 1, 5] [(-9), 0]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [12, 1, 1, 5, 2, 3, 3, 2, 3, 4, 3, 5, 5, 2, 5, 15, 5] [12, 4, 15]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [12, 0, 2, 5, 0, 2, 3, 4, 4, 4, 5, 5, 5, 11, 4, 2, 5, 4, 1, 5, 5, 5] [12, 3, 11, 1]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [7, 1, 3, 2, 1, 4, 5, 7, 6, 7, 18, 9, 10, 3, (-31), 14, 16, 18, 19, 20, 18, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 16] [2, 4, 5, 6, 9, (-31), 12]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [2, 2, 2, 2, 8, 2, 2, 2, 2, 1] [8, 1]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [1, 18, 9, 11, 13, 12, 15, 17, 0, 19, 7, 1, 18] [9, 11, 13, 12, 15, 17, 0, 19, 7]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [12, 1, 1, 2, 4, 2, 3, 4, 0, 2, 4, 5, 5, 4, 2, 5, 4, 8, 5, 4] [12, 3, 0, 8]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [1, 5, 7, 9, 11, 13, 10, 15, 16, 19] [1, 5, 7, 9, 11, 13, 10, 15, 16, 19]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 16, 9] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 9, 2, 2, 3, 2, 2, 2] [1, 9, 3]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [1, (-10), 1, 1, 2, 2, 2, 3, 3, 5, 4, 5, 5, 5, 2, 4, 2, 2] [(-10)]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [1, 19, 5, 7, 9, 11, 13, 15, 17, 8, 6, 0, 19, 13] [1, 5, 7, 9, 11, 15, 17, 8, 6, 0]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [12, 1, 2, 2, 3, 3, 4, 2, 5, 5, 4, 6, 5, 5, 2, 5, 12, 1, 5, 2, 4] [6]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [1, 5, 12, 11, 13, 15, 15, 17, 19, 7, 1, 13, 13] [5, 12, 11, 17, 19, 7]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 13, 12, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 3] [1, 2, 6, 7, 8, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [1, 1, 1, 2, 2, 2, 3, 4, 4, 4, 3, 5, 2, 5, 3, 1] []
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [1, 2, 3, 3, 1, 20, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 12, 14, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, (-10), 16, 8, 18] [2, 4, 5, 6, 9, (-10)]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [1, 1, 1, 2, 2, 3, (-5), 3, 4, 4, 5, 5, 5, 1] [(-5)]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [1, 1, 1, 2, 2, 3, 1000, 4, 5, 4, 5, 5, 5, 2, 5] [3, 1000]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [1, 2, 6, 16, 3, 4, 2, 4, 4, 5, 5, 10, 15, 2, 5, 4, 4] [1, 6, 16, 3, 10, 15]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, (-5), 5, 5, 2, 4, 5] [(-10), (-5)]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 2, 3, 4, 5, 3, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 12, 14, 15, 16, 17, 13, 18, 19, 13, 2] [6, 11, 14, 15, 16, 17, 18, 19]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 5, 4, 5, 6, 5, 2, 4, 3] [(-10), 6]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [12, 1, 1, 7, 2, 2, 3, 3, 4, 2, 5, 4, 4, 6, 5, 5, 2, 5, 12, 1, 5, 3] [7, 6]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [1, 5, 6, 9, 11, 13, 9, 17, 7, 5, 1, 13] [6, 11, 17, 7]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [1, (-10), 1, 1, 2, 2, 3, 3, 4, 2, 5, 4, 5, 5, 18, 4] [(-10), 18]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 1, 4, 1, 1, 2, 3, 3, 4, 19, 4, 5, 5] [2, 19]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 2, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [12, 1, 1, 2, 2, 4, 2, 4, 3, 4, 6, 5, 4, 9, 2, 5, 4, 5, 2] [12, 3, 6, 9]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [(-10), (-6), 5, 5, (-10), 8, 12, 12, 0, (-5), 9, (-5), 20, 20, 20, 12, 12, 20] [(-6), 8, 0, 9]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [1, 2, 3, 2, 1, 20, 4, 5, 7, 6, 7, 8, 18, 9, 10, 3, 15, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 8, 18, 19] [4, 5, 6, 9, 15, 12]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [12, 0, 1, 2, 3, 3, 4, 1, 5, 4, 4, 16, 5, 5, 2, 5, 12, 5, 2, 4, 2] [0, 16]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 3, 5, 4, 7, 9, 11, 13, 11, 15, 17, 19, 5, 1] [3, 4, 7, 9, 13, 15, 17, 19]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [1, 1, 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 16, 3, 5, 3] [16]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [12, 1, 15, 5, 2, 9, 2, 4, 4, 5, 5, 4, 2, 5, 4, 2, 2] [12, 1, 15, 9]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [1, 1, 2, 2, 2, 3, 3, 3, 1000, 4, 4, 5, 5, 3, 4, 5] [1000]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 18, 10, 9, 10, 3, 12, 14, 16, 18, 19, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 19, 999] [2, 4, 5, 6, 8, 9, 999]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, (-10), 1, 1, 2, 2, 2, 3, 3, 4, 5, 4, 5, 5, 5, 2, 4, 2, 2, 5] [(-10)]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [1, 1, 1, 2, 2, 3, 3, 5, 4, 5, 5, 5, 3] [4]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [12, 1, 1, 2, 3, 4, 2, 4, 3, 4, 6, 5, 4, 9, 2, 5, 4, 5, 2, 2] [12, 6, 9]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 1, 4, 1, 1, 2, 3, 3, 4, 19, 4, 5, 5, 5, 1] [2, 19]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, (-10), 1, 1, 2, 2, 4, 4, 2, 5, 4, 5, 5, 18, 4, 4] [(-10), 18]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [(-30), 10, 10, 10, 10, 10] [(-30)]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [12, 1, 3, 1, 2, 5, 2, 3, (-10), 4, 4, 5, 4, 2, 4, 4, 2, 2] [12, (-10)]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [12, 1, 1, 2, 2, 3, 4, 2, 4, 3, 4, 5, 5, 4, 4, 2, 20, 4, 5, 5, 20] [12]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 3, 5, 4, 4, 1000, 3, 7, 9, 11, 13, 15, 19, 3] [1, 5, 1000, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [0, 1, 3, 5, 7, 9, 11, 1000, 13, 10, 1000, 19, 13, 1000] [0, 1, 3, 5, 7, 9, 11, 10, 19]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [1, 8, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 3, 5, 1] [8, 5]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [0, 1, 3, 5, 7, 9, 21, 18, 15, 19, 13, 11] [0, 1, 3, 5, 7, 9, 21, 18, 15, 19, 13, 11]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [1, 1, 2, 6, 11, 3, 5, 2, 4, 4, 5, 5, 15, 2, 5, 4, 12, 12, 4] [6, 11, 3, 15]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [2, 2, 2, 2, 3, 2, 3, 2, 1, 1, 2] []
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [0, 1, 3, 5, 7, 9, 20, 11, 13, 15, 17, 19, (-9), 13, 7, 11] [0, 1, 3, 5, 9, 20, 15, 17, 19, (-9)]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1] [1]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [1, 2, 3, 4, 5] [1, 2, 3, 4, 5]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [1, 2, 3, 2, 4, 3, 5, 5, 6, 6, 7, 8, 8, 8, 9, 9, 9, 9] [1, 4, 7]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [(-1), (-2), 3, 4, (-1), 0, (-2)] [3, 4, 0]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [1, (-1), 0, 1, (-1), 0] []
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [0, 0, 0, 0, 0, 0] []
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [1, 2, 2, 1, 4, 4, 4, 4] []
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [10, 10, 10, 10, 9, 9, 10, 11, 10] [11]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12] [2, 8, 1, 0, 9, (-30)]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [1, 2, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [10, 10, 10, 10, 10, 10] []
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [2, 2, 2, 2, 2, 2, 2, 7, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3] [7, 3]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [1, 3, 5, 7, 8, 11, 13, 15, 1000, 13] [1, 3, 5, 7, 8, 11, 15, 1000]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2] [1, 3]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 19, 20]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 18] [4, 5, 6, 8, 9]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 5] []
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20, 11] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 19, 20]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [2, 2, 2, 3, 2, 2, 2, 1] [3, 1]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [10, 11, 10, 10, 10, 10, 10, 10] [11]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 3, 5, 7, 9, 13, 15, 17, 19] [1, 3, 5, 7, 9, 13, 15, 17, 19]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [10, 10, 10, 9, 9, 10, 10, 10] []
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [10, 10, 10, 10, 10] []
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1] [3]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [10, 0, 10, 10, 9, 10, 10, 10, 9] [0]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [10, 11, 10, 13, 10, 10, 10, 10] [11, 13]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [1, 2, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [1, 3, 5, 7, 9, 11, 13, 15, 18, 19, 18] [1, 3, 5, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5] []
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 12, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [0, 10, 10, 9, 10, 8, 10, 10, 5, 10] [0, 9, 8, 5]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [0, 10, 10, 9, 10, 8, 10, 10, 5, 10, 10] [0, 9, 8, 5]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12] [6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [1, 2, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 0, 12] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 0]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, (-10)] [2, 8, 1, 0, 9, (-30)]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [1, 3, 7, 8, 11, 13, 15, 1000, 13] [1, 3, 7, 8, 11, 15, 1000]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [1, 2, 5, 7, 9, 11, 13, 15, 17, 19, 19] [1, 2, 5, 7, 9, 11, 13, 15, 17]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [10, 11, 10, 13, 10, 10, 10, 11] [13]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20] [1, 2, 6, 7, 8, 11, 15, 16, 17, 20]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [(-10), 5, 2, 3, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, (-10), 2] [3, 8, 1, 0, 9, (-30)]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2] [1000, 3]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [10, 11, 10, 10, 10] [11]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [2, 2, 2, 2, 2, 2, 2, 0, 1] [0, 1]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11] [6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11] [6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [1, 1, 2, 2, 9, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5] [9]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [1, 3, 5, 18, 7, 9, 11, 13, 15, 18, 19, 18] [1, 3, 5, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9, 15, 14]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 6] [4, 5, 8, 9]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, (-5), 0, (-5), 9, (-5), 20, 20, 7, 12] [2, 8, 1, 0, 9, 7]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 2] [4, 5, 6, 8, 9]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 2, 2, 3, 2, 2, 1, 2, 2] [1000, 0, 3]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [1, 1, 3, 3, 4, 4, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 18, 15, 16, 17, 18, 18, 19, 20, 12] [6, 7, 8, 10, 14, 15, 16, 17, 19, 20]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [0, 10, 10, 9, (-5), 11, 8, 10, 10, 5, 10, 10, 10] [0, 9, (-5), 11, 8, 5]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [10, 0, 10, 10, 9, 10, 10, 10, 10] [0, 9]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [2, 2, 2, 2, 2, 2, 18, 1] [18, 1]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [1, 3, 5, (-5), 7, 9, 11, 13, 15, 18, 19, 18] [1, 3, 5, (-5), 7, 9, 11, 13, 15, 19]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 18, 19]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [10, 11, 10, 10] [11]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [10, 11, 13, 10, 10, 10, 11, 13] []
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [20, 10, 10] [20]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 2, 3, 2, 1, 4, 5, 7, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 8, 9]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [10, 11, 10, 13, 10, 10, 10, 11, 10] [13]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2] [1, 3]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [10, 0, 10, 10, 9, 9, 10, 6, 10, 10] [0, 6]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [2, 2, 4, 3, 2, 2, 2, 1] [4, 3, 1]
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [10, 11, 10, 13, 10, 10, 11, 10, 11, 10] [13]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [10, 10, 10, 11, 10, 10, 10] [11]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [3, 5, (-5), 7, 9, 0, 11, 13, 15, 18, 19, 18] [3, 5, (-5), 7, 9, 0, 11, 13, 15, 19]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [7, 10, 10, 10, 10, 9, 9, 10, 11, 10] [7, 11]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 3, 2] [1, 3]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [10, 10, 10, 10, 9, 9, 11, 10, 10] [11]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [0, 10, 10, 9, 10, 8, 10, 10, 17, 0, 10, 10] [9, 8, 17]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [10, 0, 10, 10, 9, 9, 10, 10, 10] [0]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 10, 10, 11, 12, 12, 12, 10, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20] [1, 2, 6, 7, 8, 11, 15, 16, 17, 20]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 16, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3] [11, 12, 13, 14, 15, 17, 18, 19, 20]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [10, 0, 10, 10, 9, 10, 10, 10, 10, 10] [0, 9]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [10, 0, 10, 10, 9, 10, 10, 10, 10, 15, 10, 10] [0, 9, 15]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [1, 1, 3, 3, 4, 3, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 18, 16, 17, 18, 18, 19, 20] [4, 6, 7, 8, 10, 14, 16, 17, 19, 20]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [1, 1, 2, 2, 9, 2, 3, 3, 3, 3, 3, 4, 4, 5, 5, 5] [9]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [10, 11, 9, 13, 10, 10, 10, 11, 13] [9]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, 1, 3, 3, 10, 4, 3, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 18, 16, 17, 18, 18, 19, 20] [4, 6, 7, 8, 14, 16, 17, 19, 20]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [1, 1, 1, 3, 2, 2, 2, 3, 3, (-10), 4, 4, 4, 5, 5, 5] [(-10)]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1, 3, 5, 7, 8, 11, 13, 13] [1, 3, 5, 7, 8, 11]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [10, 0, 10, 10, 9, 9, 10, 10, 10, 10, 9] [0]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [10, 0, 10, 9, 9, 10, 10, 10, 10, 9, 10] [0]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [1, 3, 5, 18, 7, 9, 11, 13, 15, 18, 19, 16, 18] [1, 3, 5, 7, 9, 11, 13, 15, 19, 16]
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [10, 10, 10, 10, 13, 10] [13]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2] [3]
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 18] [1, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [0, 10, 10, 9, (-5), 11, 8, 10, 10, 5, 10, 10, 10, 10] [0, 9, (-5), 11, 8, 5]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 2, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 9] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [10, 0, 10, 9, 9, 10, 10, 10, 10, 15, 10, 10] [0, 15]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1, 3, 7, 8, 11, 13, 15, 1000, 10, 13] [1, 3, 7, 8, 11, 15, 1000, 10]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), (-10)] [2, 8, 1, 0, 9, (-30)]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), (-10)] [2, 1001, 8, 1, 0, 9, (-30)]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [1000, 10, 10, 10, 10, 9, 9, 11, 10, 10, 11, 10] [1000]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 20, 20] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 18]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 19, 20, 15] [1, 2, 6, 7, 8, 10, 16, 1000, 18, 19]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 19, 20, 18] [1, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [10, 10] []
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [0, (-30), 10, 9, 10, 8, 10, 10, 17, 0, 10, 10] [(-30), 9, 8, 17]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [10, 10, 10, 10, 9, 9, 11, 10, 11, 10, 11] []
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 3, 5, 7, 9, 13, 15, 16, 5, 19] [1, 3, 7, 9, 13, 15, 16, 19]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [0, 10, 9, 10, 9, 8, 10, 10, 5, 10, 10, 5] [0, 8]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [10, 0, 10, 9, 9, 10, 10, 10, 10, 15, 10, 10, 10] [0, 15]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [1, 2, 5, 13, 7, 9, 11, 13, 15, 17, 19, 19, 13] [1, 2, 5, 7, 9, 11, 15, 17]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [2, 2, 4, 3, 4, 2, 2, 2, 1] [3, 1]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [0, 10, 10, 9, 10, 8, 10, 10, 17, 0, 10, 10, 10] [9, 8, 17]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [1, 3, 7, 8, 11, 13, 10, 15, 1000, 10, 13, 10, 13] [1, 3, 7, 8, 11, 15, 1000]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [14, 10, 11, 10, 10] [14, 11]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [10, 0, 10, 9, 9, 10, 10, 10, 10, 10, 10, 10] [0]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2] [1000]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 20, 20, 10] [1, 2, 6, 7, 8, 15, 16, 1000, 18]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 20] [6, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [10, 0, 11, 10, 9, 9, 10, 6, 10, 10] [0, 11, 6]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [10, 11, 10, 13, 10, 9, 10, 11, 10, 10] [13, 9]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [10, 0, 11, 10, 9, 9, 10, 6, 10, 10, 0] [11, 6]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [1, 1, 1, 3, 2, 2, 2, 3, (-10), 4, 4, 4, 5, 5, 5] [(-10)]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 6, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 19, 20, 18] [1, 7, 8, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 3, 5, (-5), 7, 9, 11, 13, 15, 18, 18] [1, 3, 5, (-5), 7, 9, 11, 13, 15]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [2, 2, 2, 2, 2, 2, 2] []
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [1, 3, 5, 7, 9, 13, 15, 16, (-30), 5, 19] [1, 3, 7, 9, 13, 15, 16, (-30), 19]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 2, 3, 16, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 19, 10, 20, 18, 12] [2, 4, 5, 6, 8, 9, 15, 14]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12] [1, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [1, 1, 2, 2, 9, 2, 3, 3, 3, 3, 3, 4, 4, 5, 5, 5, 3, 2] [9]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [1, 3, 7, 8, 11, 15, 1000, 13] [1, 3, 7, 8, 11, 15, 1000, 13]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [1, 3, 5, 7, 8, 10, 13, 15, 1000, 13] [1, 3, 5, 7, 8, 10, 15, 1000]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [10, 11, 10, 13, 11, 10, 10, 11, 10, 11, 10, 10] [13]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 2, 3, 8, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 3, 15, 16, 17, 18, 18, 19, 20, 9] [1, 2, 6, 7, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2, 2] [1000]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [0, 10, 10, 9, (-10), 10, 10, 10, 9] [0, (-10)]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [1, 2, 3, 3, 3, 11, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 10, 11, 12, 12, 12, 13, 14, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20] [1, 2, 6, 7, 8, 15, 16, 17, 20]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [18, (-10), 5, 2, 7, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 1000, (-10)] [18, 2, 7, 8, 1, 0, 9, (-30), 1000]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 10, (-30), 12, (-10), 0] [2, 8, 1, 9, 20, 10, (-30)]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [1, 6, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5] [1, 6]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [10, 0, 10, 10, 9, 10, 10, 10, 10, 10, 10] [0, 9]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [1, 3, 5, 7, 12, 11, 13, 15, 18, 19, 18] [1, 3, 5, 7, 12, 11, 13, 15, 19]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 6, 12, 12, 12, 13, 13, 13, 14, 15, 16, 17, 18, 19, 20, 18, 13] [1, 7, 8, 10, 11, 14, 15, 16, 17, 19, 20]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [10, 0, 10, 9, 10, 10, 10, 10, 10, 9] [0]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [3, 5, (-5), 7, 9, 0, 11, (-30), 13, 15, 18, 19, 18, 9] [3, 5, (-5), 7, 0, 11, (-30), 13, 15, 19]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [10, 0, 9, 9, 10, 10, 10, 10, 15, 10, 10, 10] [0, 15]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [(-10), 5, 2, 7, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 0, 20, 20, (-30), 1000, (-10)] [2, 7, 8, 1, 9, (-30), 1000]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [3, 5, (-5), 7, 9, 0, 20, 11, 13, 15, 18, 19, 0, 18, 18] [3, 5, (-5), 7, 9, 20, 11, 13, 15, 19]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 2, 7] [4, 5, 6, 8, 9]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [1, 6, 2, (-5), 3, 16, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 19, 10, 20, 18, 12, 16, 18] [2, (-5), 4, 5, 8, 9, 15, 14]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [1, 9, 6, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 1] [9, 6]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 18, 19, 20, 7, 10, 20, 16, 18, 12, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2, 2] [1000, 3]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [1, 3, 5, 7, 9, 13, 15, 16, (-30), 5, 6] [1, 3, 7, 9, 13, 15, 16, (-30), 6]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [1, 2, 3, 16, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 9, 16, 18, 19, 20, 18, 10, 12, 7, 14, 16, 10, 18, 19, 3, 20, 7, 19, 10, 20, 18, 12] [2, 4, 5, 6, 8, 15, 14]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [1, 2, 19, 5, 7, 9, 11, 13, 15, (-5), 19, 19] [1, 2, 5, 7, 9, 11, 13, 15, (-5)]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [1, 3, 5, 18, 7, 9, 11, 13, 15, 18, 19, 18, 18] [1, 3, 5, 7, 9, 11, 13, 15, 19]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [10, 0, 10, 9, 8, 9, 10, 10, 10, 10, 15, 10, 10, 10] [0, 8, 15]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1] [3]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [1, 6, 2, 2, 2, 3, 3, 3, 4, 4, 9, 5, 5, 5] [1, 6, 9]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [1, 3, 4, 7, 1001, 13, 15, 16, (-30), 5, 19] [1, 3, 4, 7, 1001, 13, 15, 16, (-30), 5, 19]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 20, 15] [1, 2, 6, 7, 8, 10, 16, 1000, 18]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [10, 11, 13, 10, 10, 10, 11, 13, 13] []
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 15, 16, 17, 18, 18, 19, 20] [1, 6, 7, 8, 10, 14, 15, 16, 17, 19, 20]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 2, 3] [4, 5, 6, 8, 9]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [10, 11, 10, 10, 10, 10] [11]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [10, 11, 10, 13, 10, 10, 1, 11, 10, 11, 10, 10] [13, 1]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [10, 11, 10, 13, 10, 10, 10, 10, 10] [11, 13]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [1, 3, 5, 7, 13, 9, 13, 15, 16, (-30), 5, 6] [1, 3, 7, 9, 15, 16, (-30), 6]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [7, 10, 10, 10, 10, 9, 9, 10, 11, 10, 9] [7, 11]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [0, (-30), 11, 10, 9, 10, 8, 10, 10, 17, 0, 10, 10] [(-30), 11, 9, 8, 17]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [0, 10, 10, 9, 10, 10, 10, 10, 10, 10] [0, 9]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [1, 6, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20] [1, 2, 7, 8, 11, 15, 16, 17, 20]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [10, 0, 10, 9, 8, 9, 10, 15, 10, 10, 10, 15, 10, 10, 10] [0, 8]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2] [1000]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [8, 1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 6, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 19, 20, 18] [1, 7, 10, 11, 15, 16, 17, 19, 20]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [(-10), 5, 3, 5, (-10), 8, 12, 12, 1, (-5), 9, (-5), 19, 20, (-30), 12, (-10), 2] [3, 8, 1, 9, 19, 20, (-30), 2]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [10, 10, 10, 10, 6, 10] [6]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, (-30), (-10)] [2, 1001, 8, 1, 0, 9, 20, (-30)]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [2, 1, 2, 2, 2, 2, 2, 5, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 2, 2] [1, 5]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, (-4), 14, (-30), 12, (-10)] [2, 8, 1, 0, 9, 20, (-4), 14, (-30)]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 6] [2, 4, 5, 8, 9]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 20, 20, 10, 4] [1, 2, 6, 7, 8, 15, 16, 1000, 18]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), (-5), 20, 20, (-30)] [2, (-10), 8, 1, 0, (-30)]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [1, 1, 2, 2, 9, 2, 3, 3, 3, 3, 3, 4, 4, 5, 5, 5, 3, 2, 3, 1] [9]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [1, 3, 5, 7, 13, 15, 16, (-30), 5, 19] [1, 3, 7, 13, 15, 16, (-30), 19]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 16, 5, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3] [4, 9, 11, 12, 13, 14, 15, 17, 18, 19, 20]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [1, 1, 1, (-4), 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 5] [(-4)]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [10, 11, 13, 10, 10, 10, 11, 9, 13] [9]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [1, 6, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 1] [6]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [1, 2, 3, 16, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 19, 10, 20, 18, 12, 3] [2, 4, 5, 6, 8, 9, 15, 14]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [10, 0, 9, 9, 10, 10, 10, 10, 15, 10, 10] [0, 15]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [10, 10, 11, 10, 12, 10] [11, 12]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [3, 5, (-5), 7, 9, 0, 6, 11, (-30), 13, 15, 18, 19, 18, 9] [3, 5, (-5), 7, 0, 6, 11, (-30), 13, 15, 19]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [1, 2, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 19, 20, 15] [1, 2, 6, 7, 8, 10, 16, 1000, 18, 19]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [999, 5, 3, 5, (-10), 8, 12, 12, 1, (-5), 9, (-5), 19, 20, (-30), 12, (-10), 2] [999, 3, 8, 1, 9, 19, 20, (-30), 2]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [1, 3, 5, 18, 7, 9, 11, 11, 13, 15, 18, 19, 18, 18] [1, 3, 5, 7, 9, 13, 15, 19]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [10, 10, 10, 10, 9, 8, 11, 10, 10] [9, 8, 11]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [3, 5, (-5), 7, 9, 0, 20, 11, 13, 16, 18, 19, 0, 15, 18] [3, 5, (-5), 7, 9, 20, 11, 13, 16, 19, 15]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [1, 18, 3, 2, 1, 4, 5, 7, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 3, 14, 16, 10, 18, 20, 7, 10, 20, 16, 18, 12] [2, 4, 5, 8, 9, 19]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20, 11, 18] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 19, 20]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20, 5] [1, 2, 6, 7, 8, 11, 15, 16, 17, 20]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [10, 10, 10, 10, 9, 9, 10, 11, 10, 11] []
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 15, 16, 17, 18, 18, 19, 0, 12] [1, 6, 7, 8, 10, 14, 15, 16, 17, 19, 0]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [7, 10, 6] [7, 10, 6]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 6, 20, (-30), 12, (-10)] [2, 8, 1, 0, 9, 6, (-30)]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [7, 8, 5, 10, 6, 6] [7, 8, 5, 10]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [1, 2, 19, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 1000, 20]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [3, 5, (-5), 7, 9, 0, 6, 11, (-30), 13, 15, 18, 19, 18, 9, 13, 0] [3, 5, (-5), 7, 6, 11, (-30), 15, 19]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [11, 10, 3, 7, 8, 11, 13, 10, 15, 1000, 10, 13, 10, 13] [3, 7, 8, 15, 1000]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, (-4), 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 3, 2] [(-4), 1, 3]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2] [9]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [1, 9, 6, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 5, 1, 9] [6]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [(-10), 5, 2, 7, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 0, 20, 20, (-30), 14, (-10), 11, (-10)] [2, 7, 8, 1, 9, (-30), 14, 11]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [2, 2, 14, 2, 2, 2, 2] [14]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [3, 10, 0, 10, 9, 9, 10, 10, 10, 10, 9, 10] [3, 0]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [7, 10, 10, 10, 10, 9, 9, 10, 11, 10, 9, 10, 9] [7, 11]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, (-30), 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2] [1, (-30), 3]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [7, 10, 10, 10, 10, 9, 9, 10, 11, 10, 9, 10, 9, 10] [7, 11]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [0, (-30), 10, 9, 10, 8, 10, 10, 17, 0, 10, 10, 10] [(-30), 9, 8, 17]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [10, 10, 10, (-4), 6, 10, 10] [(-4), 6]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [1, 3, 4, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 11, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 19, 20, 18, 1] [6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [2, 1, 2, 2, 2, 2, 2, 5, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 2, 2, 3] [1, 5]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 4] [6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [1, 3, 5, 7, 8, 13, 10, 13, 15, 1000, 13] [1, 3, 5, 7, 8, 10, 15, 1000]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [10, 11, 10, 13, 10, 10, 0, 10, 11] [13, 0]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 13, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [1, 1, 2, 9, 2, 3, 3, 3, 3, 3, 4, 4, 5, 5, 5, 3, 2, 3] [9]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 4, 8] [6, 7, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 19] [6, 7, 8, 10, 15, 16, 17, 20]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [1, 3, 5, 7, 12, 11, 13, 15, 18, 19, 18, 18] [1, 3, 5, 7, 12, 11, 13, 15, 19]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 6, 12] [2, 4, 5, 8, 9]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [1, 2, 3, 2, 1, 3, 4, 6, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 2, 7] [4, 8, 9]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 18, 19, 20, 7, 10, 20, 16, 18, 12, 12, 20] [4, 5, 6, 8, 9]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [10, 0, 10, 10, 9, 9, 10, 10] [0]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [10, 10, 11, 10, 12, 10, 10, 12, 11] []
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [1, 2, 3, 2, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 14, 16, 18, 19, 20, 18, 10, 1000, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12] [4, 5, 6, 8, 9, 1000]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [1, 3, 5, 7, 13, 9, 13, 15, 16, (-30), 5, 6, 5] [1, 3, 7, 9, 15, 16, (-30), 6]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 10, 10, 11, 12, 12, 12, 10, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 20, 13] [1, 2, 6, 7, 8, 11, 15, 16, 17, 20]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [1, 2, 1, (-4), 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 5] [(-4)]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [3, 5, (-5), 7, 9, 0, 6, 11, (-30), 8, 13, 15, 18, 19, 18, 9] [3, 5, (-5), 7, 0, 6, 11, (-30), 8, 13, 15, 19]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [10, 10, 10, 6, 10] [6]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, (-5), 0, (-5), 9, (-5), 20, 20, 7, 12, (-10)] [2, 8, 1, 0, 9, 7]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 19, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 12, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 20]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [2, 1, 2, 2, 2, 2, 2, 5, 999, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 2, 2, 3] [1, 5, 999]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [999, 5, 3, 5, (-10), 8, 12, 12, 1, (-5), 5, (-5), 19, 20, (-30), 12, (-10), 2] [999, 3, 8, 1, 19, 20, (-30), 2]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 13, 18, 6, 12, 12, 12, 13, 13, 13, 14, 15, 16, 17, 18, 19, 20, 18, 13] [1, 7, 8, 10, 11, 14, 15, 16, 17, 19, 20]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [10, 0, 9, 9, 10, 10, 10, 10, 10, 10] [0]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [2, 1, 2, 1000, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 1, 2, 2, 3, 2, 2, 1, 2, 2, 3] [1000]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [10, 0, 11, 10, 9, 9, 10, 1001, 10, 10] [0, 11, 1001]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [7, 8, 5, 10, 6] [7, 8, 5, 10, 6]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [1, 3, 5, (-5), 7, 9, 11, 13, 15, 18, 19, 18, 13] [1, 3, 5, (-5), 7, 9, 11, 15, 19]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 6, 12, 12, 12, 13, 13, 13, 14, 15, 16, 17, 18, 19, 20, 18, 13, 5] [1, 7, 8, 10, 11, 14, 15, 16, 17, 19, 20]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), (-10), 8] [2, 1001, 1, 0, 9, (-30)]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [7, 10, 10, 10, 10, 9, 9, 9, 10, 11, 10, 9] [7, 11]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [1, 3, 5, 18, 7, 9, 11, 11, 13, 15, 18, 19, 20, 18, 18, 1] [3, 5, 7, 9, 13, 15, 19, 20]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 6, 10, 20, 16, 18, 12, 6, 12, 20, 7] [2, 4, 5, 8, 9]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [1, 3, 5, (-5), 7, 9, 3, 11, 13, 15, 18, 18, 18, 18] [1, 5, (-5), 7, 9, 11, 13, 15]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 3, 6, 7, 8, 11, 13, 13] [1, 3, 6, 7, 8, 11]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [10, 10, 10, 11, 9, 9, 10, 11, 10] []
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [10, 11, 10, 13, 10, 10, 10, 11, 10, 13] []
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [1, 2, 19, 5, 7, 9, 11, 13, 15, (-5), 19, 19, 13] [1, 2, 5, 7, 9, 11, 15, (-5)]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [999, 5, 3, 5, (-10), 8, 12, 12, 1, (-5), 5, (-5), 19, (-6), 20, (-30), 12, (-10), 2] [999, 3, 8, 1, 19, (-6), 20, (-30), 2]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [1, 2, 5, 13, 7, 9, 11, 13, 15, 17, 19, 19, 13, 11] [1, 2, 5, 7, 9, 15, 17]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [1, 2, 3, 2, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 6, 10, 10] [4, 5, 8, 9]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [10, 10, 10, 9, 9, 11, 10, 11, 10, 11] []
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [1, 3, 5, 7, 9, 13, 15, 16, (-30), 5, 6, 9, 6] [1, 3, 7, 13, 15, 16, (-30)]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [1, 3, 5, 7, 13, 15, 16, (-30), 5, 20] [1, 3, 7, 13, 15, 16, (-30), 20]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 6, 20, (-30), 12, (-10), 5] [2, 8, 1, 0, 9, 6, (-30)]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [1, 3, 5, 7, 8, 11, 13, 13, 13] [1, 3, 5, 7, 8, 11]
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [1, 2, 3, 2, 2, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 1, 7, 3, 14, 16, 18, 19, 20, 7, 10, 20, 16, 18, 12, 12] [4, 5, 6, 8, 9]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [3, 5, (-5), 7, 9, 0, 20, 11, 13, 15, 18, 19, 0, 18, 18, 13] [3, 5, (-5), 7, 9, 20, 11, 15, 19]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [(-11), 5, 2, 5, (-10), 8, 12, 12, 1, 0, 0, (-5), 20, 20, 9, (-30), 12] [(-11), 2, (-10), 8, 1, (-5), 9, (-30)]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [2, 2, 4, 3, 4, 2, 2, 2, 1, 2] [3, 1]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 4, 8] [6, 7, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [1, 2, 3, 16, 1, 3, 4, 5, 7, 6, 7, 8, 9, 10, 3, 12, 15, 16, 18, 19, 20, 18, 10, 12, 7, 14, 16, 10, 18, 19, 20, 7, 19, 10, 20, 18, 12] [2, 4, 5, 6, 8, 9, 15, 14]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [1, 2, 3, 3, 4, 16, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 17, 19, 20]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 2, 3, 18, 1, 4, 5, 7, 6, 7, 8, 9, 10, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 1001, 18, 16, 18, 19, 20, 7, 10, 20, 16, 18, 12, 12] [2, 4, 5, 6, 8, 9, 14, 1001]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 18, 6, 12, 12, 12, 13, 13, 13, 16, 14, 15, 16, 17, 18, 19, 20, 18, 13, 12] [1, 7, 8, 10, 11, 14, 15, 17, 19, 20]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [10, 11, 11, 10, 12, 10] [12]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [0, 10, 10, 9, 10, 8, 4, 10, 10, 5, 10, 10] [0, 9, 8, 4, 5]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [1, 3, 7, 8, 11, 13, 10, 15, 1000, 10, 13, 10, 13, 1] [3, 7, 8, 11, 15, 1000]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [3, 5, (-5), 7, 9, 21, 0, 20, 11, 13, 15, 18, 19, 0, 18, 18, 13] [3, 5, (-5), 7, 9, 21, 20, 11, 15, 19]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [1, 2, 5, 13, 7, 9, 11, 13, 17, 19, 19, 13] [1, 2, 5, 7, 9, 11, 17]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 9, 1001, 9, 9, 10, 11, 19, 6, 12, 12, 12, 13, 13, 13, 16, 14, 15, 16, 17, 18, 19, 20, 18, 13, 12] [1, 7, 8, 1001, 10, 11, 14, 15, 17, 20]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [(-10), 5, 2, 5, (-10), 8, 6, 13, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30)] [2, 8, 6, 13, 1, 0, 9, (-30)]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [1, 3, 5, 7, 12, 11, 13, 15, 19, 18, 5] [1, 3, 7, 12, 11, 13, 15, 19, 18]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [1, 2, 3, 1, 4, 5, 7, 6, 7, 8, 9, 12, 14, 16, 18, 19, 20, 18, 10, 12, 7, 3, 14, 16, 8, 10, 18, 19, 20, 7, 10, 20, 16, 18, 12, 6] [2, 4, 5, 9]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [1, 3, 5, 18, 7, 9, 11, 13, 15, 18, 19, 18, 15] [1, 3, 5, 7, 9, 11, 13, 19]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [1, 3, 5, 7, 9, 11, 13, 19, 15, 18, 19, 18] [1, 3, 5, 7, 9, 11, 13, 15]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [1, 2, 3, 3, 4, 16, 4, 5, 15, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 17, 11, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 19, 20]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [10, 10, 10, 10, 9, 9, 11, 10, 10, 9] [11]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 10, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] [6, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [7, 10, 10, 10, 10, 9, 9, 10, 11, 10, 9, 10, 10, 9, 10, 10] [7, 11]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 7, 7, 8, 9, 9, 9, 9, 10, 11, 18, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 18] [1, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, 9, (-5), 20, 20, (-30), (-10)] [2, 1001, 8, 1, 0, 9, (-5), (-30)]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [3, 5, (-5), 7, 9, 21, 0, 20, 11, 13, 15, 18, 19, 0, 11, 18, 18, 13] [3, 5, (-5), 7, 9, 21, 20, 15, 19]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [1, 13, 3, 5, 7, 8, 11, 13, 13, 13, 5, 5] [1, 3, 7, 8, 11]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [1, 2, 19, 3, 3, 3, 4, 4, 21, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20] [1, 2, 21, 6, 7, 8, 10, 15, 16, 1000, 20]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [0, 10, 10, 9, (-10), 10, 10, 19, 10, 9, (-10)] [0, 19]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [1, 2, 3, 3, 4, 4, 5, 5, 5, 6, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12] [1, 2, 6, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [1, 17, 5, (-5), 7, 9, 11, 13, 15, 18, 19, 18] [1, 17, 5, (-5), 7, 9, 11, 13, 15, 19]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [10, 10, 10, 10, 13, 999, 10] [13, 999]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [0, 10, (-6), 11, 10, 13, 10, 10, 0, 10, 11] [(-6), 13]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [10, 10, 10, 10, 10, 9, 10] [9]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [1, 9, 6, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 5, 1, 9, 5, 5] [6]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 12, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [1, 2, 3, 3, 4, 4, 5, 5, 5, 0, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12] [1, 2, 0, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, 9, (-5), 20, 20, (-30), 1, (-10), (-10)] [2, 1001, 8, 0, 9, (-5), (-30)]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [1, 3, 5, 7, 13, 15, 16, 5, 19] [1, 3, 7, 13, 15, 16, 19]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [1, 1, 3, 3, 4, 4, 5, 5, 5, 6, 7, 8, 9, 21, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 4, 8, 8] [6, 7, 21, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [1, 3, 5, 7, 8, 13, 10, 13, 15, 1000, 13, 15] [1, 3, 5, 7, 8, 10, 1000]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [2, 1, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, (-30), 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2] [1, (-30)]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [1, 1, 1, 3, 2, 2, 2, 3, (-10), 4, 4, 5, 5, 5] [(-10)]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [1, 1, 2, 2, 9, 2, 3, 3, 4, 4, 4, 5, 5, 5] [9]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [7, 10, 10, 10, 10, 9, 9, 9, 10, 11, 18, 10, 9] [7, 11, 18]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [1, 1, 3, 3, 4, 4, 5, 5, 5, 7, 8, 9, 9, 9, 9, 10, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20, 12, 11, 4] [7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [10, 0, 4, 10, 9, 9, 10, 6, 10, 10, 0] [4, 6]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [18, (-10), 5, 2, 7, 5, (-10), 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 1000, (-10), 1] [18, 2, 7, 0, 9, (-30), 1000]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [1, 3, 5, 7, 9, 13, 15, 17, 19, 17] [1, 3, 5, 7, 9, 13, 15, 19]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [(-10), 5, 2, 5, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 20, (-30), 12, 20] [2, 8, 1, 0, 9, (-30)]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [1, 3, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 15, 16, 17, (-11), 18, 18, 19, 20] [1, 6, 7, 8, 10, 14, 15, 16, 17, (-11), 19, 20]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 18, 13, 13, 14, 14, 15, 16, 17, 18, 18, 19, 20] [1, 2, 6, 7, 8, 10, 15, 16, 17, 19, 20]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [1, 2, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 8, 11, 20, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 4, 19, 20, 15] [1, 2, 6, 7, 10, 11, 16, 1000, 18, 19]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [10, 10, 10, 10, 19, 10, 15, 9, 10, 10] [19, 15, 9]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [1, 3, 5, (-5), 7, 9, 11, 13, 15, 18, 18, 15] [1, 3, 5, (-5), 7, 9, 11, 13]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 6] [9, 6]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [1, 2, 3, 3, 3, 4, 4, 5, 5, 5, 5, 6, 7, 8, 9, 9, 9, 9, 10, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 16, 1000, 18, 18, 19, 20, 11, 6] [1, 2, 7, 8, 10, 15, 16, 1000, 19, 20]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 1, 2] [3]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [1, 3, 5, 7, 12, 11, 13, 15, 20, 18, 5] [1, 3, 7, 12, 11, 13, 15, 20, 18]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [10, 10, 10, 9, 1000, 9, 11, 10, 11, 10, 11] [1000]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [1, 3, 5, 18, 13, 9, 11, 15, 18, 19, 18, 5] [1, 3, 13, 9, 11, 15, 19]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [10, 0, 10, 9, 10, 10, 10, 10, 10, 9, 9] [0]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 9, 2, 2, 2] [4, 9]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [(-10), 5, 2, 5, 1001, (-10), 8, 12, 12, 1, 0, (-5), 9, (-5), 20, 7, (-30), (-10)] [2, 1001, 8, 1, 0, 9, 20, 7, (-30)]
  putStrLn "ok 864 HEP_OK_TOKEN"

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
  putStrLn "OK"
