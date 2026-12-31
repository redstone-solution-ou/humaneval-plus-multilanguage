module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> IO ()
check c xs expected = do
  let result = smallestChange xs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [1, 2, 3, 5, 4, 7, 9, 6] 4
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 2, 3, 4, 3, 2, 2] 1
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, 4, 2] 1
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 4, 4, 2] 1
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 2, 3, 2, 1] 0
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [3, 1, 1, 3] 0
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [1] 0
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [0, 1] 1
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [1, 2, 3, 4, 5] 2
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1, 2, 2, 1] 0
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 1, 1, 1] 0
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [1, 2, 3, 4, 4, 3, 2, 1] 0
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 2, 3, 4, 2, 3, 2, 1] 1
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 2, 3, 3, 3, 3, 2, 1] 0
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [1, 2, 3, 2, 2, 2, 2, 1] 1
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 2, 2, 2, 2, 2, 3, 4] 2
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [1, 1, 2, 2, 3, 3, 4, 4] 4
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [5, 4, 3, 2, 1] 2
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [2, 2, 3, 4, 4, 3, 2, 1] 1
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [1, 2, 2, 1, 2] 2
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [1, 2, 2, 2, 1] 0
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [1, 1, 2, 2, 1, 1] 0
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 2, 2, 2, 1, 2] 2
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [1, 1, 2, 3, 4, 5] 3
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 2, 3, 2, 2, 2, 2, 1, 2] 3
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, 1, 3, 4, 5] 2
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 1, 5, 2, 1, 1] 1
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [1, 1, 2, 2, 2, 2, 3, 4] 2
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [1, 2, 2, 2, 1, 2, 2] 2
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [5, 4, 2, 1, 1] 2
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, 2, 3, 2, 2, 2, 2, 2, 1, 2] 3
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1, 1, 2, 2, 2, 2, 3, 4, 3] 3
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [5, 5, 3, 2, 1] 2
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [1, 2, 3, 3, 3, 3, 2, 1, 3] 3
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 2, 3, 4, 2, 3, 2, 1, 1] 3
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 3, 3, 4, 1, 5] 3
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [1, 2, 1] 0
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 1, 5, 2, 2, 1, 1] 1
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 2, 3, 2, 2, 2, 2, 2, 2, 1, 2, 2] 2
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [4, 2, 1, 1, 3] 2
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [5, 4, 3, 2, 1, 3] 3
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 1, 2, 2, 1, 2] 1
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [1, 2, 3, 3, 3, 3, 1, 3] 2
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [1, 1, 2, 3, 3, 4, 4] 3
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [1, 2, 3, 4, 4, 2, 3, 2, 1] 1
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [1, 1, 3, 4, 5, 3] 3
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 2, 3, 4, 4, 3, 2, 1, 2] 3
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [1, 2, 3, 2, 2, 2, 2, 1, 2, 2] 2
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 2, 2, 1, 1] 1
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [1, 2, 3, 4, 4] 2
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [1, 2, 3, 4, 4, 2, 3, 2, 1, 3] 5
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 2, 0, 2, 2, 1, 2] 3
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [2, 2, 3, 4, 4, 3, 2, 1, 3, 2] 4
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 1, 2, 3, 4, 5, 3] 3
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 2, 3, 2, 2, 2, 2, 2, 3] 2
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [1, 4, 1] 0
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1, 2, 3, 4, 4, 3, 2, 1, 1] 3
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [1, 1, 2, 1] 1
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [1, 2, 3, 5, 3, 4, 4] 2
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [1, 2, 2, 2, 2, 1, 2, 2] 2
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [1, 1, 2, 3, 3, 4, 4, 2] 3
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 2, 3, 4, 2, 3, 2, 1, 2] 4
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [1, 2, 3, 4] 2
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 2, 2, 2, 3, 2, 1, 2, 2, 1, 2] 3
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [1, 1, 2, 3, 0, 4, 4, 4, 2, 2] 5
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [1, 2, 3, 2, 2, 2, 2, 2, 1, 3] 3
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [1, 1, 2, 3, 3, 4, 4, 4, 2] 4
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [1, 2, 1, 1] 1
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [1, 1, 5, 2, 2, 1, 1, 5] 2
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [2, 1, 2, 3, 2, 2, 2, 2, 2, 1, 3, 1] 4
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [1, 2, 3, 3, 3, 1, 3] 2
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 2, 3, 4, 2, 4, 3, 2, 1, 2] 5
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 1, 2, 3, 3, 3, 1, 4, 4, 2] 4
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 2, 3, 2, 2, 2, 2, 1, 2, 2, 2] 3
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [1, 2, 3, 4, 2, 3, 1, 1, 2] 4
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 1, 2, 3, 4] 2
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [1, 3, 2, 3, 4, 1, 5] 3
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [3, 5, 5, 3, 3, 2, 1] 3
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [1, 1, 3, 0, 4, 5] 3
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [1, 2, 3, 4, 2, 2, 3, 1, 1, 2] 4
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 1, 2, 3, 3, 4, 4, 2, 4] 4
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [1, 2, 2, 2, 2, 2, 3, 4, 2] 3
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [1, 2, 3, 4, 5, 3, 2, 1, 3] 4
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [2, 2, 3, 4, 4, 3, 2, 1, 1] 4
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 2, 3, 4, 2, 3, 2, 1, 0, 2] 5
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 2, 5, 2, 2, 2, 2, 1, 2, 2, 2] 3
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [1, 2, 3, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2] 3
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [1, 2, 3, 2, 2, 2, 2, 1, 3] 3
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [1, 2, 3, 4, 4, 3, 2, 1, 3, 1] 4
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [5, 4, 2, 0, 2, 1] 3
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [1, 3, 3, 3, 3, 1, 3] 2
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [1, 2, 3, 4, 4, 2, 2, 2, 1] 2
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [4, 2, 1, 1, 3, 3] 2
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [1, 2, 2, 2, 0, 2, 2] 2
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [1, 2, 3, 4, 5, 3, 2, 1, 3, 5] 5
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [1, 1, 5, 2, 3, 1, 1] 1
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [1, 2, 2, 2, 3, 2, 1, 2, 1, 2] 4
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [5, 5, 3, 2, 0] 2
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [4, 2, 1, 1, 3, 2] 2
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [2, 1, 2, 3, 2, 2, 2, 2, 2, 1, 3, 1, 1] 3
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 1, 1, 2, 2, 2, 2, 3, 4, 3] 3
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 0
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10] 10
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 0
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 0
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 2, 3, 4, 5, 3, 2, 1, 1, 2, 3, 4, 5] 5
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 10
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 10
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4] 5
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1] 0
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [1, 1, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 1
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 2
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 1
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [1, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 3
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 1
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 11
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 6, 48, 49, 50, 2] 26
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 22, 2, 1, 5] 10
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 8] 5
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 5, 4, 3, 22, 2, 1, 5] 10
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 3
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 8
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1] 0
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [2, 3, 1, 5, 7, 9, 10, 8, 4, 8] 5
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10] 9
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1, 2, 3, 4, 5, 3, 2, 1, 1, 2, 4, 4, 5, 3] 6
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10] 11
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 8, 7, 6, 5, 4, 3, 22, 2, 1, 5] 10
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 42, 1, 1, 1] 2
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 6, 7, 8, (-7), 9, 10, 10] 11
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [1, 1, 25, 2, 1, 2, 2, 12, 2, 1, 1, 1, 1, 0] 4
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13] 25
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 4
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 2] 3
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 1, 25, 2, 2, 2, 12, 2, 2, 1, 1, 1, 1, 1] 4
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 30] 1
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [2, 2, 1, 5, 7, 9, 10, 8, 6, 4] 5
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 2, 46, 3, 4, 5, 6, 7, 8, 9, 7, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 10] 4
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2, 4, 6, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 7
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [1, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2, 2] 6
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-4), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, 10] 12
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3] 5
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 8, 9, 9, 10, 10] 9
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 5
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 44, 45, 46, 47, 48, 49, 50] 26
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [1, 2, 3, 34, 4, 5, 4, 25, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 7
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [1, 2, 4, 6, 7, 8, 10, 10, 9, 8, 7, 6, 9, 4, 3, 2, 1] 6
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13] 25
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1] 9
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8] 25
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [1, 2, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2] 3
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 2, 3, 4, 18, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 10
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [1, 2, 3, 4, 5, 2, 2, 1, 1, 2, 4, 4, 5, 3] 6
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [1, 2, 3, 34, 4, 18, 4, 25, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 7
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [1, 2, 3, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 5
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [26, 2, 3, 4, 5, 4, 3, 4, 5, (-8), 3, 4, 5, 4, 3, 2, 30] 2
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 2, 4, 6, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5] 9
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 11, 1, 1, 1] 2
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [2, 3, 1, 29, 7, 9, 10, 8, 4, 8] 5
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 44, 27, 28, 29, 30, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, (-5), 6] 13
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 4, 6, 6, 7, 8, 10, 10, 9, 7, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [3, 1, 5, 7, 10, 10, 8, 6, 4, 5] 4
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 11, 1, 1, 1, 1] 4
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [1, 2, 3, 4, 5, 3, 4, 5, 4, 3, 4, 5, 4, 3, 1, 30] 5
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 36, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8] 26
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 12] 10
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [(-10), (-9), 36, (-8), (-7), (-5), 17, (-4), 41, (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 24, 9, 10] 11
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 4
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [(-10), (-9), (-8), (-7), (-5), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, (-5), 6] 13
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [1, 2, 3, 4, 5, 6, 14, 7, 8, 18, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 44, 27, 28, 29, 30, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [1, 1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 0] 4
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [1, 2, 45, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 12] 10
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 4] 6
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 42, 1, 1, 1] 2
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 1, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 1, 1, 42, 1, 1, 1] 3
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 13, 35] 25
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [2, 3, 4, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4] 8
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4] 5
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [1, 2, 3, 4, 45, 6, 7, 8, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 4
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2, 1] 5
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 2, 3, 4, 5, 2, 2, 1, 1, 4, 4, 5, 3] 5
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [(-10), (-9), (-7), (-6), (-5), 17, (-4), (-3), 24, (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 8, 10] 10
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [1, 1, 1, 1, 2, 2, 2, 12, 2, 28, 1, 2, 1, 3, 1, 1, 1, 2, 2] 7
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [26, 2, 3, 4, 5, 4, 3, 4, 5, (-8), 3, 4, 5, 4, 3, 2, 30, 4] 9
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 4, 3, 2, 1, 2] 6
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 11, 8, 9, 9, 10, 10] 9
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [2, 13, 3, 4, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4, 4] 9
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 4
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 5, 4, 3, 2, 1] 3
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 1, 1, 1, 2, 2, 2, 29, 2, 1, 1, 1, 1, 1] 2
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 1, 1, 2, 3, 4, 5, 7, 40, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 25
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [(-10), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 50, 2, 3, 4, 5, 6, 6, 7, 8, (-7), 9, 10, 10] 12
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [2, 3, 4, 5, 4, 3, 4, 5, 3, 4, 3, 4, 5, 4, 3, 2, 1] 8
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [36, 1, 2, 4, 6, 6, 7, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 6
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 49, 13, 8] 25
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 1, 1, 43, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 3
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 2, 3, 4, 6, 7, 8, 9, 10, 25, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8] 26
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 7, 4, 3, 2, 1] 8
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 6
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [1, 2, 3, 4, 5, 3, 2, 1, 12, 2, 3, 4, 5] 5
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [2, 3, 1, 5, 7, 9, 10, 8, 6, 20] 5
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 44, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 27
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [1, 2, 4, 6, 7, 8, 10, 10, 9, 7, 7, 6, 5, 4, 3, 2, 22, 1] 8
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [3, 3, 1, 6, 7, 9, 10, 8, 6, 4, 8] 5
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [1, 2, 3, 34, 5, 25, 3, 4, 5, 4, 4, 4, 3, 4, 5, 4, 3, 2, 1] 3
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 44, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2, 34] 26
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 4, 3] 5
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [2, 13, 3, 4, 5, 41, 3, 40, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4, 4] 10
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, 12, 5, 3, 4, 5, 3, 4, 5, 4, 3, 3, 4, 5, 4, 3, 1, 30] 8
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, (-3), 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 41, 43, 44, 45, 46, 48, 49, 50, 13, 35, 6] 24
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 6, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2, 4] 26
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 2, 4, 6, 6, 7, 8, 5, 10, 10, 9, 7, 7, 6, 5, 4, 3, 2, 1, 1] 9
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [1, 1, 1, 1, 2, 2, 2, 12, 2, 28, 1, 2, 1, 3, 1, 1, 1, 2, 2, 2, 1] 9
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 5
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [0, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 22, 7, 8, 8, 9, 9, 10, 10] 9
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 3, 2, 4, 3, 4] 6
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8)] 11
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [3, 1, 5, 7, 10, 10, 8, 6, 5] 4
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 12, 5, 4, 5, 3, 4, 5, 4, 3, 3, 4, 5, 4, 3, 1, 30, 3] 8
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 2, 2, 1] 1
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 1] 3
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 3, 2, 4, 3, 4, 3] 9
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [1, 12, 5, 4, 5, 3, 33, 5, 4, 3, 3, 4, 5, 4, 3, 1, 30, 3] 9
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [1, 2, 3, 33, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 3, 2, 4, 7, 4, 3] 10
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 6, 5, 4, 3, 2, 1, 4, 10] 10
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 3, 2, 3, 4, 5, 12, 1, 1, 2, 4, 4, 5, 3] 7
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8)] 11
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [5, 1, 3, 2, 3, 4, 5, 12, 1, 1, 2, 4, 4, 5, 3] 7
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [1, 2, 45, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10] 10
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [3, 2, 1, 6, 7, 9, 10, 8, 6, 4, 8] 5
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [2, 3, 1, 7, 9, 10, 8, 6, 4] 4
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 5, 6, 7, 8, 9, 10, (-8)] 11
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 19, 20, 12] 11
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 1, 1, 42, 1, 1] 2
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [48, 1, 1, 44, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 4
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 9, 3, 6] 5
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, (-3), 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 41, 43, 44, 45, 46, 48, 49, 50, 13, 35, 6, 49] 25
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 3, 2, 4, 3, 4, 4] 9
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [1, 2, 3, 34, 4, 5, 4, 25, 3, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 6
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [2, 3, 1, 29, 15, 9, 10, 8, 4, 8] 5
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [48, 1, 1, 44, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 4
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 10, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2, 27] 25
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [1, 1, 25, 2, 2, 1, 2, 2, 12, 2, 1, 1, 1, 1, 0] 6
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-6), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, (-5), 6] 13
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [1, 2, 3, 34, 4, 5, 4, 25, 3, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 7
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, 18, 19, 20, 12] 10
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 44, 38, 39, 40, 41, 42, 43, 43, 45, 46, 47, 48, 49, 50, 2, 34] 26
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3, 4] 5
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [1, 3, 2, 3, 4, 6, 12, 1, 1, 2, 4, 4, 5, 3] 7
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [(-10), 42, (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 1, 25, 2, 1, 2, 37, 2, 2, 1, 1, 1, 1, 0] 4
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [1, 18, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 6, 48, 49, 50, 2] 26
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 0, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 3] 26
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [1, 1, 25, 2, 1, 2, 37, 2, 2, 1, 35, 1, 1, 1, 0] 6
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 1, 1, 1, 2, 2, 2, 29, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [30, 2, 3, 1, 29, 7, 9, 10, 8, 3, 4, 8] 5
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [1, 2, 4, 6, 5, 6, 7, 8, 10, 10, 8, 7, 7, 6, 5, 4, 3, 2, 1, 1] 9
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, 18, 19, 20, 12] 10
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [1, 2, 3, 4, 5, 4, (-7), 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 2
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [(-10), (-9), 36, (-8), (-7), (-5), 17, (-4), 41, (-2), (-1), 0, 41, 1, 2, 3, 4, 5, 6, 7, 24, 9, 10] 11
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [2, 13, 3, 4, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, (-5), 5, 4, 3, 2, 1, 4, 4] 8
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 21] 5
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [(-10), (-9), (-7), (-6), (-5), 17, (-4), (-3), 24, (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 8, 10, (-5)] 12
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [2, 3, 4, 5, 4, 3, 4, 5, 3, 4, 3, 4, 24, 20, 4, 3, 2, 1] 8
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 9, 7, 6, 5, 4, 3, 2, 1] 1
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 39, 2, 2, 1] 8
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 5, 3] 5
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 43, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 49, 13, 8] 26
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 5, 4, 4, 3, 4, 5, 3, 3, 2, 4, 3, 4, 3, 4, 3] 9
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 25
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 13, 49, 50] 25
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [1, 2, 3, 4, 5, 3, 1, 1, 1, 2, 4, 4, 5, 3] 5
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [(-10), (-9), 16, (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 1, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 12
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [1, 1, 2, 2, 4, 4, 5, 5, 6, 7, 7, 8, 8, 9, 9, 10, 10] 8
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 1, 2] 2
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [(-10), (-9), 17, (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 8, (-7), 9, 10, (-7), 3] 11
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 0, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 13, 3, 13] 26
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [0, 1, 26, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1] 4
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [2, 3, 1, 5, 7, 10, 8, 6, 20, 7] 5
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [37, 3, 4, 5, 4, 3, 4, 5, 3, 4, 3, 4, 5, 4, 3, 2, 1, 37] 6
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 2, 3, 4, 6, 7, 8, 10, 10, 9, 15, 7, 5, 4, 3, 22, 2, 1, 5, 3] 10
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [3, 2, 5, (-8), 1, 6, 7, 9, 10, 41, 6, 4, 8] 6
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [(-10), (-9), (-8), (-7), (-6), 0, (-5), 17, (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-3)] 11
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 1, 1, 42, 1] 2
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 1, 2, 1] 6
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [37, (-9), (-8), (-7), (-6), 0, (-5), 17, (-8), (-4), (-3), (-2), (-1), (-1), 49, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-3)] 12
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [1, 2, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 3, 2, 1, 2] 5
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [1, 2, 3, 4, 5, 2, 2, 1, 1, 4, (-2), 5, 3] 5
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [2, 2, 1, 5, 7, 9, 10, 8, 6, 4, 7] 5
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [2, 3, 4, 5, 4, 3, 40, 4, 5, 4, 3, 4, 5, 4, 3, 2, 2, 1, 4] 8
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [(-10), (-9), (-8), 43, (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8), 5] 12
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [1, 2, 4, 6, 0, 6, 7, 8, 37, 10, 10, 9, 8, 7, 6, 5, 7, 4, 3, 2, 1] 8
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [1, 2, 5, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 4, 3, 2, 1] 8
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [(-10), (-9), (-7), (-6), (-5), 17, (-4), (-3), 24, (-2), (-1), (-1), 1, 2, 3, 3, 4, 5, 6, 7, 8, (-7), 8, 10, (-7), 3] 13
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [1, 2, 4, 6, 0, 6, 7, 8, 10, 32, 10, 9, 8, 7, 6, 5, 4, 3, 2, 21] 6
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [1, 2, 3, 4, 5, 4, (-7), 4, 5, 4, 4, 3, 5, 4, 3, 2, 1] 2
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [1, 2, 46, 3, 4, 5, 6, 7, 49, 9, 7, 10, 10, 9, 8, 38, 7, 6, 5, 4, 3, 2, 1, 10, 6] 12
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 46, 47, 48, 49, 50] 24
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 0, 1, 1, 2, 0, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 5
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [1, 2, 3, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2] 3
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [1, 2, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 3, 2, 1, 2, 4] 7
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [1, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2, 12] 6
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 1, (-7)] 12
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [1, 0, 1, 2, 2, 5, 2, 12, 2, 1, 1, 1, 1, 1, 13, 1] 6
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 1, 1, 1, 2, 1, 2, 12, 2, 28, 1, 2, 1, 3, 1, 1, 1, 2, 2] 7
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 2, 46, 3, 4, 50, 6, 7, 8, 9, 7, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 10] 5
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 24
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [2, 3, 4, 5, 4, 6, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 7
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 7, 4, 3, 2, 1, 6] 10
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 1, 42, 1, 42] 3
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 1, 1, 42, 1, 1, 1, 2] 5
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [1, 2, 3, 4, 5, 2, 2, 1, 1, 4, (-2), 5, 3, 3, 1] 5
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [5, 26, 2, 3, 4, 5, 4, 3, 4, 5, (-8), 3, 4, 5, 4, 3, 2, 30] 9
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [1, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 12] 9
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 46, 47, 48, 49, 50, 1] 24
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [1, 1, 42, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 42, 1, 1, 1] 2
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [1, 2, 3, 4, 5, 34, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 2
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 2, 3, 34, 4, 5, 4, 3, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4, 1] 8
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [2, 3, 5, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 9
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [1, 2, 4, 6, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 3] 9
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), 17, (-1), (-1), 1, 2, 3, 4, 5, 6, 16, 7, 8, (-7), 9, 10, (-9)] 12
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 44, 27, 28, 29, 30, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2, 35] 25
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [2, 3, 1, 7, 9, 10, 8, 6, 4, 4] 5
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [2, 3, 1, 9, 10, 8, 6, 4, 4] 4
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [2, 1, 5, 7, 9, 10, 8, 6, 4, 41, 7] 5
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [1, 4, 6, 5, 6, 7, 8, 10, 10, 8, 7, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 14, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 44, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 27
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 23] 26
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [1, 1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 25] 6
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 0, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [5, 1, 3, 2, 3, 4, 5, 12, 1, 3, 1, 2, 4, 4, 5, 3, 4] 8
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 9, 6, 48, 49, 50, 2] 26
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [1, 2, 3, 34, 5, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 4] 5
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 27, 30, 31, 32, 33, 34, 35, 36, 37, 44, 38, 39, 40, 41, 42, 43, 44, 45, 47, 48, 49, 50, 2, 34] 25
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [3, 2, 5, (-8), 1, 6, 7, 9, 10, 41, 6, 4, 8, 10] 7
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [2, 3, 1, 5, 7, 9, 5, 10, 8, 6, 4, 9, 3, 6, 5] 7
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 38, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 23, 50] 27
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 21, 5, 6, 7, 8, 9, 10] 11
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [3, 1, 5, 7, 10, 10, 8, 6, 4, 32, 5, 5] 6
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3, 3] 5
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 19, 20, 12] 10
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [2, 3, 1, 9, 10, 8, 6, 4] 4
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [36, 1, 2, 4, 6, 6, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 6
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1] 9
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 1, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 1
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 9, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [36, 1, 2, 4, 6, 6, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 3] 7
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [3, 5, (-8), 1, 6, 7, 9, 10, 41, 6, 4, 8, 10] 6
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [1, 2, 3, 4, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 6, 48, 49, 50, 2] 24
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, 27, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 8, 9, 9, 10, 10] 9
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [1, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3, 3, 4] 5
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 21, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-5)] 11
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [2, 3, 1, 29, (-5), 10, 8, 4, 8] 4
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 9, 7, 18, 5, 4, 3, 2, 1] 2
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [1, 1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 6
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [1, 2, 3, 5, 6, 7, 8, 10, 10, 8, 7, 6, 5, 4, 45, 22, 2, 1, 5] 9
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [1, 1, 1, 1, 2, 2, 29, 2, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [1, 3, 4, 5, 6, 7, 8, 9, 11, 12, 6, 13, 14, 15, 16, 17, 43, 19, 20, 12] 10
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [37, (-9), (-8), (-7), (-6), 1, (-5), 17, (-8), (-4), (-3), (-2), (-1), (-1), 49, 1, 2, 3, 4, 5, 6, 6, 8, (-7), 9, 10, (-3)] 12
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [2, 3, 35, 1, 29, 15, 9, 10, 8, 4, 8, 15] 6
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [2, 3, 1, 15, 9, 10, 8, 4, 8] 4
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [(-10), 42, (-9), (-8), (-6), (-5), 17, (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [2, 4, 6, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5] 9
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 9
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [2, 13, 3, 4, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4, 4, 1] 9
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8), 5, (-8)] 12
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 2, 3, 4, 5, 6, 7, (-2), 8, 9, 10, 11, 12, 13, 14, 15, 16, 29, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 19, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 44, 45, 46, 47, 48, 49, 50] 27
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [3, 5, (-8), 1, 6, 7, 9, 41, 6, 4, 8, 10] 6
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-4), 31, (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, 10] 12
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [2, 3, 4, 5, 4, 3, 4, 5, 3, 4, 3, 4, 24, 20, 4, 3, 2, 1, 3] 7
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [1, 2, 3, 4, 5, 2, 2, 1, 1, 2, 5, 4, 5, 3] 7
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [1, 4, 6, 5, 6, 7, 8, 37, 10, 8, 7, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [2, 3, 4, 5, 4, 19, 6, 3, 4, 4, 4, 3, 4, 5, 4, 3, 2, 1] 8
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [1, 12, 5, 4, 5, 3, 4, 5, 4, 3, 3, 4, 4, 3, 1, 30, 3] 8
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [2, 3, 1, 5, 7, 9, 10, 8, 6, 8] 5
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [1, 1, 25, 49, 2, 2, 2, 1, 1, 1, 1, 1] 3
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 7, 6, 5, 7, 4, 3, 2, 1, 6] 10
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 1, 25, 2, 2, 2, 13, 2, 1, 1, 1, 1, 0] 4
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [2, 3, 1, 5, 7, 9, 10, 8, 6, 8, 3] 5
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [1, 2, 4, 6, 6, 7, 8, 10, 10, 9, 7, 7, 6, 5, 4, 3, 2, 1, 11, 1, 1, 1] 9
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [3, 2, 5, 1, 4, 6, 7, 9, 10, 41, 6, 4, 8, 10, 1, 6] 6
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1, 9] 10
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [1, 3, 4, 5, 6, 7, 8, 11, 12, 13, (-10), 14, 15, 16, 17, 18, 19, 20, 12, 19] 10
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 1, 2] 3
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 3] 5
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [1, 2, 30, 4, 5, 6, 7, 8, 9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1, 9] 10
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [1, 4, 6, 5, 6, 7, 8, 37, 10, 8, 7, 7, 6, 5, 4, 3, 2, 1, 1, 37] 10
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [1, 2, 3, 4, 5, 6, 8, 10, 10, 8, 7, 6, 5, 4, 3, 22, 2, 1, 5, 5] 10
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8] 25
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 21, 4] 10
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 36, 20, 21, 22, 23, 24, 25, 20, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8] 26
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 12, 10] 11
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [34, 36, 1, 2, 4, 6, 6, 10, 10, 9, 8, 7, 16, 5, 4, 3, 2, 1] 9
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [2, 3, 1, 7, 9, 10, (-10), 6, 4] 4
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, 1, 25, 2, 2, 2, 13, 2, 1, 1, 1, 1, 0, 25] 7
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [1, 2, 3, 4, 5, 6, 7, (-4), 9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1] 9
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [2, 3, 1, 9, 10, 8, 6, 3, 2] 2
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, 2, 4, 5, 1, 2, 4, 5, 3, 4] 5
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [3, 2, 5, (-9), 1, 6, 7, 9, 10, 41, 6, 4, 8, 1] 7
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10] 12
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 6, 7, 8, (-7), 9, 10, 26] 11
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [2, 3, 35, 1, 29, 15, 11, 9, 10, 8, 8, 15] 6
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5, 2] 8
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [1, 2, 3, 4, 5, 4, 3, 42, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 2
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [2, 4, 6, 6, 7, 8, 10, 10, 9, 8, 6, 5, 4, 3, 2, 1, 5] 8
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [1, 1, 2, 4, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10] 10
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [1, 12, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 1, 2, 1] 6
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [1, 2, 3, 34, 3, 5, 4, 3, 5, 5, 4, 4, 3, 4, 5, 2, 4, 3, 4] 9
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [2, 3, 4, 5, 4, 6, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 2] 6
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [1, 2, 3, 4, 5, 6, 14, 7, 8, 43, 10, 11, 12, 13, 15, 15, 16, 17, 18, 19, 20, 3, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, 18, 18, 20, 12, 15] 10
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 2, 4, 3, 34, 4, 18, 4, 25, 3, 4, 5, 4, 3, 5, 4, 3, 2] 6
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 23] 25
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [1, 2, 3, 4, 5, 2, 1, 1, 4, 4, 45, 5, 3] 5
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 2, 3, 4, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 24, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 6, 48, 49, 50, 2] 25
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [3, 1, 5, 7, 6, 10, 10, 8, 6] 4
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 13, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [1, 1, 1, 1, 2, 2, 2, 2, 2, 42, 17, 1, 42, 1, 1, 1, 1, 1] 5
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [2, 3, 4, 5, 4, 3, 21, 5, 3, 4, 3, 4, 5, 4, 3, 2, 1] 8
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 36, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 38, 44, 45, 46, 47, 48, 49, 50, 13, 8] 26
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [1, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 11, 8, 9, 9, 10, 10, 10] 10
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [1, 2, 3, 4, 5, 2, 3, 1, 1, 2, 5, 4, 5, 3, 1] 3
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-9)] 11
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, 1, 1, 1, 2, 7, 2, 2, 2, 42, 1, 42, 1, 1, 1, 1, 1] 4
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-7), (-1), 0, 1, 2, 3, 4, 5, 6, 8, (-7), 9, 10, (-8), 10] 12
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [37, 3, 4, 5, 4, 3, 4, 5, 3, 3, 4, 5, 4, 2, 1, 37] 7
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [2, 3, 1, 29, 7, 9, 10, 8, 4, 26] 5
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [1, 2, 3, 4, 5, 3, 4, 5, 4, 3, 4, 5, 4, 4, 0, 0, 30, 1] 8
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 8, (-7), 9, 10] 11
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [2, 13, 3, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, (-5), 5, 4, 3, 2, 1, 4, 4] 10
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 22, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 12, 39, 40, 41, 42, 43, 45, 44, 45, 46, 47, 48, 49, 50, 44] 27
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 6, 8, (-7), 10, 10, 26] 11
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 10] 25
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [1, 2, 3, 4, 5, 3, 1, 2, 4, 4, 5, 5, 3] 5
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 30, 2] 9
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [1, 2, 3, 4, 6, 7, (-8), 9, 10, 11, 12, 13, 14, 15, 16, 8, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 43, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 13, 8] 26
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 36, 20, 21, 22, 23, 24, 25, 20, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8, 19] 26
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 3, 4, 3, 4, 4] 4
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 2, 3, 4, 5, 6, 8, 9, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [3, 1, 10, 5, 7, 6, 9, 10, 8, 1, 6] 4
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [(-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 21, 5, 6, 7, 8, 9, 10] 11
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 44, 45, 46, 47, 48, 49, 50, 8] 26
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [2, 3, 1, 29, 15, 11, 9, 10, 8, 8, 15] 5
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 1, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 49, 13, 8] 26
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 7, 8, 9, 9, 10, 10] 8
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [1, 8, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 11, 8, 9, (-1), 10, 10] 10
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [1, 12, 5, 4, 5, 3, 4, 5, 4, 3, 3, 4, 4, 3, 1, 30, 3, 1] 7
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [(-10), (-9), 17, (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-7), (-1), (-1), 1, 2, 3, 4, 5, 6, 8, (-7), 9, 10, (-7), 3] 11
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), 44, (-2), 17, (-1), (-1), 1, 10, 3, 3, 4, 5, 6, 16, 7, 8, (-7), 9, 10, (-9)] 13
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [(-5), 1, 2, 46, 3, 4, 5, 6, 7, 49, 9, 7, 10, 10, 9, 8, 38, 7, 6, 5, 4, 3, 2, 1, 10, 6] 7
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [1, 2, 30, 4, 5, 6, 7, 8, 9, 10, 8, 8, 7, 6, 5, 4, 3, 2, 1, 1, 9] 10
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [2, 3, 1, 5, 7, 9, 10, 8, 6, 8, 3, 1] 5
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 2, 3, 4, 5, 6, 7, 1, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 46, 47, 48, 49, 50, 1] 24
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 37, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 6, 5, 4, 3, 2, 1, 4, 10, 5, 9] 10
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [1, 2, 3, 4, 5, 6, 7, 8, 10, 9, 8, 7, 5, 4, 3, 2, 1, 4, 5] 9
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [1, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 10, 17, 18, 19, 20, 25, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 23, 45, 33, 46, 47, 48, 49, 50, 2, 27] 27
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [1, 2, 3, 4, 5, 6, 14, 7, 8, 18, 9, 10, 11, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 44, 27, 28, 29, 30, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 26
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8), 5, (-8), (-6)] 13
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [2, 3, 8, 1, 5, 7, 9, 20, 5, 10, 8, 6, 4, 9, 3, 6, 5] 8
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [1, 2, 3, 4, 5, 4, 3, 42, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 9
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [1, 2, 3, 34, 4, 39, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 4, 3, 4] 7
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 13, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 24, 36] 26
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [36, 1, 2, 4, 6, 6, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 3] 6
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [2, 3, 35, 38, 1, 29, 15, 11, 9, 10, 8, 8, 15] 6
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 26, 2, 3, 4, 6, 7, 8, (-8), 9, 10] 10
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 2, 3, 34, 4, 4, 5, 4, 9, 25, 3, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5] 10
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 2, 1] 6
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 26, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-5)] 11
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [1, 2, 46, 3, 4, 50, 6, 7, 8, 9, 7, 10, 10, 9, 7, 6, 5, 4, 3, 2, 1, 10] 7
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [1, 1, 25, 2, 1, 2, 37, 2, 2, 35, 1, 1, 1, 0, 35] 6
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [1, 2, 1, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 2] 3
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, (-5), 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 13, 49, 50] 25
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [1, 2, 3, 4, 5, 2, 1, 1, 2, 4, 4, 5, 3] 5
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 13, 37] 25
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [2, 5, 37, (-8), 1, 6, 7, 9, 10, 41, 6, 4, 8, 10] 7
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [(-10), (-9), (-8), (-7), (-6), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 21, 5, 6, 7, 8, 9, 10] 11
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [(-10), (-9), (-7), (-6), (-5), (-4), (-3), 24, (-2), (-1), (-1), 1, 2, 3, 3, 4, 5, 6, 7, 8, (-7), 8, 10, (-7), 3] 12
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 6
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [2, 3, 5, 1, 7, 9, 10, 8, 6, 4, 3, 7] 5
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [1, 2, 3, 4, 5, 2, 1, 1, 2, 5, 4, 5, 3, 1] 2
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [2, 3, 2, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1] 8
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [2, 3, 4, 5, 4, 3, 4, 5, 3, 5, 4, 3, 4, 24, 20, 4, 3, 2, 1, 4] 8
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 2, 3, 4, 5, 6, 10, 7, 8, 9, 7, 10, 10, 9, 8, 6, 5, 4, 3, 2, 1, 4, 10] 9
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 2, 3, 4, 5, 4, 6, (-7), 4, 5, 4, 4, 3, 40, 4, 3, 2, 1] 5
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [1, 1, 1, 1, 2, 2, 2, 29, 1, 1, 1, 1, 1, 1, 1, 2, 1] 5
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, (-3), 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 41, 43, 44, 45, 46, 48, 49, 50, 13, (-7), 35, 6] 25
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 21, 10, 1, (-7)] 13
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [3, 5, (-8), 1, 6, 7, 9, 10, 41, 6, 34, 4, 8, 10] 6
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [2, 3, 1, 22, 5, 7, 9, 10, 8, 6, 8, 3, 1] 5
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 1, 1, 43, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 12] 4
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 15, 16, 18, 18, 20, 12, 15] 10
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [1, 2, 3, 4, 5, 3, 4, 5, 4, 3, 4, 5, 4, 1, 30, 4] 6
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [1, 5, 5, 7, 10, 10, 8, 6, 5] 4
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [2, 3, 35, 38, 1, 29, 15, 11, 9, 10, 8, 8, (-6), 15] 7
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 0, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 1, 2, 1] 5
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [1, 2, 3, 4, 5, 2, 2, 1, 1, 4, 5, 3] 5
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [2, 13, 3, 4, 5, 4, 3, 40, 4, 5, 4, 4, 3, 4, 5, 4, 29, 2, 1, 4, 4] 9
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [1, 2, 3, 4, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 10] 10
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [1, 2, 3, 4, 5, 6, 10, 10, 8, 7, 5, 4, 3, 22, 2, 1, 5, 5] 9
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [2, 3, 35, 38, 1, 15, 11, 9, 10, 8, 8, 33, 15] 6
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 2, 3, 4, 5, 3, 1, 2, 48, 4, 5, 5, 3] 5
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [1, 0, 1, 1, 2, 2, 2, 12, 2, (-5), 1, 1, 1, 1, 2, 1] 5
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [37, (-9), (-8), (-7), (-6), 0, (-5), (-8), (-4), (-3), (-2), (-1), (-1), 49, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-3)] 12
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 25, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 2] 6
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, 0, 1, 1, 2, 0, 2, 2, 12, 2, 1, 1, 1, 2] 3
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 21, 2, 3, 4, 48, 6, 7, 8, 9, 10, (-5)] 11
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 4, 5] 6
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [1, 2, 4, 6, 0, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 21, 4, 0] 10
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 2, 3, 4, 6, 7, 8, 9, 10, 25, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 8, 40, 45] 27
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [1, 0, 1, 2, 2, 5, 2, 2, 1, 1, 1, 1, 1, 13, 1] 5
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3, 4, 3] 6
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [1, 18, 2, 3, 4, 5, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 6, 48, 49, 50, 2, 19, 8] 25
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 3, 8, (-7), 9, 10, 6] 12
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 2, 4, 6, 6, 7, 8, 10, 32, 9, 9, 8, 7, 6, 5, 4, 3, 2, 21] 8
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 2, 3, (-9), 4, 5, 6, 7, 8, 10, 9, 8, 7, 5, 4, 3, 2, 1, 7, 5] 8
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1, 2, 46, 3, 4, 5, 6, 7, 49, 9, 7, 10, 10, 9, 8, 38, 7, 6, 5, 4, 3, 2, 32, 1, 10, 6, 9] 12
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [2, 13, 3, 4, 5, 4, 3, 39, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4, 4] 9
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [3, 21, (-8), 1, 6, 7, 9, 41, 6, 4, 8, 10] 6
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [3, 1, 5, 7, 8, 10, 10, 8, 6, 4, 5] 5
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 38, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 23, 50, 7] 27
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [1, 1, 1, 1, 2, 2, 2, 2, 42, 1, 1, 42, 1] 2
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [1, 2, 4, 6, 7, 8, 9, 10, 25, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 3, 40, 45] 26
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [2, 3, 5, 1, 9, 10, 8, 6, 4, 3, 7] 4
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [32, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13] 25
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [3, (-8), 1, 6, 7, 9, 41, 6, 4, 8, 10] 4
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [2, 3, 3, 35, 38, 1, 29, 15, 11, 9, 10, 8, 8, (-6), 15] 7
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [1, 2, 3, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 2
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [2, 3, 1, 5, 7, 9, 10, 8, 4, 8, 8] 5
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [3, 2, 5, 7, 6, 10, 10, 8, 6] 4
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [1, 1, 2, 3, 4, 5, 3, 1, 1, 2, 4, 4, 5, 3] 7
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [3, 2, 1, 6, 7, 9, 10, 8, 6, 4, 8, 10, 6] 6
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [37, (-9), (-8), (-7), (-6), 0, (-5), (-8), (-4), (-3), (-2), (-1), (-1), 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-3)] 11
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [1, 2, (-7), 3, 4, 5, 2, 2, 1, 1, 2, 5, 4, 5, 3] 7
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8), 7] 11
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [1, 2, 3, 34, 4, 5, 8, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 4] 7
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 2, 3, 4, 5, 6, 8, 10, 8, 7, 6, 5, 4, 3, 22, 2, 1, 5, 5] 9
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 39, 2, 2, 1, 9] 11
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [1, 2, 4, 6, 0, 6, 7, 8, 10, 32, 10, 9, 8, 7, 6, 5, 32, 3, 2, 21] 6
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 13, 26, (-3), 28, 29, 30, 31, 28, 32, 33, 34, 35, 36, 37, 38, 39, 41, 43, 44, 45, 46, 48, 49, 50, 13, 35, 6] 24
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-9), 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 13, 37] 25
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [37, (-9), (-8), (-7), (-6), 0, 41, (-5), (-8), (-4), (-3), (-2), (-1), (-1), 49, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, (-3)] 12
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [1, 2, 3, 4, 6, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 24, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 2, 45, 46, 47, 6, 48, 49, 50, 2] 25
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [(-10), (-9), (-8), (-7), 13, (-6), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 21, 5, 6, 7, 8, 9, 10, (-4)] 12
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [2, 2, 1, 5, 7, 9, 10, 6, 4, 7] 5
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [2, 3, 4, 4, 6, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 30, 2, 1] 7
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [1, 2, 3, 4, 5, 13, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 2] 25
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 6, 7, 8, (-7), 9, 10, 26, 7, 7] 13
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [2, 3, 1, 29, 15, 9, 10, 8, 10, 4, 8] 5
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [1, 8, 1, 2, 2, 3, 4, 4, 5, 5, 6, 7, 7, 8, 11, 8, 9, (-1), 10] 9
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [2, 3, 1, 5, 7, 9, 10, 8, 4, 8, 1] 5
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [1, 2, 3, 34, 5, 25, 3, 4, 5, 4, 4, 4, 37, 4, 5, 5, 3, 2, 1] 4
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [3, 5, (-8), 1, 6, 9, 41, 6, 4, 8, 10] 5
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, 10, 9] 12
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 1, 1, 2, 3, 4, 5, 7, 40, 7, 8, (-7), 9, 10, 10] 11
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 40, 1, 2, 3, 4, 5, 6, 8, (-7), 9, 10] 11
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [36, 1, 2, 3, 6, 6, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 3, 2] 7
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, (-6), 4, 3, 2, 1, 3] 6
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [1, 4, 6, 5, 6, 7, 8, 10, 10, 8, 7, 6, 5, 4, 3, 2, 1, 1] 8
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [1, 2, 3, 4, 5, 6, 6, 8, 9, 10, 10, 9, 7, 18, 5, 4, 3, 2, 1] 4
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 40, 4, 5, 4, 3, 2, 1] 3
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [2, 3, 2, 5, 4, 3, 4, 5, 4, 4, 3, 5, 4, 3, 2, 1] 6
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 0, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 3, 3] 26
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [2, 3, 1, 29, 15, 11, 9, 30, 10, 8, 15] 5
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 5, 6, 7, 8, (-6), 9, 10, (-8)] 11
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [1, 1, 2, 1, 43, 2, 2, 12, 2, 1, 1, 1, 1, 1] 3
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 5, 6, 7, 8, (-6), 9, 10, (-8), (-4)] 11
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [1, 12, 5, 4, 5, 3, 33, 5, 4, 3, 3, 4, 5, 4, 3, 1, 30, 6, 3] 9
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [37, (-9), (-8), (-7), (-6), 0, (-5), (-8), (-4), (-3), (-2), (-1), (-1), 49, 1, 27, 2, 3, 4, 5, 6, 7, 8, (-7), 9, 10, (-3)] 12
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-4), 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 32, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 13, 49, 50] 25
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [3, 1, 10, 5, 7, 6, 9, 10, 6] 4
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [(-10), (-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), (-1), 1, 1, 2, 3, 4, 5, 9, 6, 7, 8, (-7), 9, 10] 11
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [1, 2, 3, 5, 6, 7, 8, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1, 2] 9
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [2, 3, 4, 5, 4, 3, 4, 5, 4, 4, 3, 4, 5, 4, 3, 2, 1, 5, 2, 3] 6
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [1, 2, 4, 6, 6, 7, 8, 37, 10, 10, 9, 7, 6, 4, 7, 4, 3, 2, 1, 1] 8
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [1, 2, 3, 4, 6, 7, 8, 9, 41, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 13, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 0, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 13, 3] 26
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [1, 2, 3, 34, 4, 5, 4, 3, 4, 5, 5, 4, 4, 3, 4, 5, 3, 3, 2, 4, 3, 4, 3, 4, 3, 4] 9
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [1, 12, 1, 1, 2, 2, 2, 12, 2, 1, 1, 1, 1, 2, 1, 49, 1] 6
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [1, 2, 3, 4, 5, 13, 14, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 2, 13] 24
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [1, 2, 3, 4, 5, 6, 7, 34, 8, 9, 10, 10, 9, 9, 7, 6, 5, 4, 3, 2, 1, 6] 9
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [(-9), (-8), (-7), (-6), (-5), 17, (-4), (-3), (-2), 43, 0, 1, 2, 3, 4, 21, 5, 7, (-3), 8, 9, 10] 11
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 0, 1, 2, 2, 2, 2, 12, 2, 1, 1, 1, 1, 1, 1, 2, 1] 6
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [] 0
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [1, 2, 3, (-3), (-2), (-1)] 3
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [1, 2, 1, 2, 1, 2, 1] 0
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [1, 1, 1, 1, 1, 1] 0
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [2, 2, 2, 2, 2] 0
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [1, 2] 1
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 0
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 10
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 1, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [2, 36, 3, 1, 5, 7, 9, 10, 8, 6, 4] 5
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 10, 10] 9
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6] 5
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6, 3] 6
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, (-3)] 11
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 9, 10] 10
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 2] 4
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [2, 3, 1, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2] 5
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [2, 3, 1, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5] 7
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, 2, 3, 3, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 9
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [2, 3, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5] 6
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1, 2, 3, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 1
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 50, (-3)] 11
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 24
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, (-3), (-7)] 11
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 27, 1, 1, 1, 1, 1, 1] 2
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 10] 9
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [2, 3, 1, 5, 7, 9, 10, 8, 6, 4, 2, 1] 6
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 23, 6, 7, 7, 8, 8, 9, 9, 10, 10] 10
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 20] 9
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [2, 3, 1, 5, 0, 7, 9, 10, 8, 6, 4] 5
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, (-8)] 10
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [(-10), (-9), (-8), (-7), (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7)] 11
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [(-10), (-9), (-8), (-7), (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7), (-8)] 12
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [(-10), (-9), (-8), (-7), 18, (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 11
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10] 9
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [2, 3, 1, 5, 7, 4, 9, 8, 3, 36, 6, 4, 2, 5, 8] 7
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [(-10), (-9), (-8), (-7), 7, (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7)] 11
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [1, 2, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 3, 2, 1] 5
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, (-8)] 10
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1] 1
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 2, 1] 7
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 39, 19, (-8), 9] 11
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 24
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3)] 10
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, (-8)] 10
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [2, 3, 1, 5, 7, 9, 10, 8, 36, 6, 4, 2, 5] 6
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, 19, (-8)] 10
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [2, 13, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5] 6
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, (-9), 8, 9, 10, (-3)] 11
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [(-10), (-9), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 10
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-9), 1, 2, 3, 3, 5, 6, (-9), 8, 9, 10, (-3)] 10
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [2, 3, 7, 9, 10, 8, 6, 4, 2, 1] 5
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 10
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [1, 2, 3, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2] 9
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [(-10), (-9), (-8), (-7), (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7), 9] 12
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8)] 9
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 10, (-9), (-9)] 9
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [1, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8)] 9
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 2, 3, 4, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 5
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [3, 1, 5, 7, 46, 9, 10, 8, 6, 4, 6, 9] 6
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10] 9
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [(-10), (-9), (-8), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 31, 8, 9, 10, (-3), (-7), 8] 12
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 23, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0] 10
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 2, 3, 4, 5, 6, 7, 32, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [3, 2, 13, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 9] 7
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [1, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6, 4] 6
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [39, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8)] 9
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 3, 4, 5, 6, 7, (-3), 8, 9, 10] 10
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [1, 2, 3, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 5, 1] 8
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [1, 2, 3, 4, 5, 4, 3, 3, 4, 5, 4, 3, 4, 5, 3, 2, 23, 1] 5
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 21, 5, 6, 7, 8, 9, 10, 0, 2, (-3)] 11
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 3, 5, 7, 8, 9, 10] 10
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [1, 2, 3, 42, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 7
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 0] 10
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 7, 6, 5, 4, 3, 2, 1] 10
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-8), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 10] 10
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [(-10), 3, (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, (-7)] 11
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), 0, 1, 3, 4, 5, 6, 7, (-3), 8, 9, 10, (-5)] 10
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3] 10
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 39, 40, 41, 1, 42, 43, 44, 45, 46, 47, 48, 49, 50] 26
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 50, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6] 11
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [(-10), (-9), (-8), 33, (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 33, 1, 2, 3, 3, 5, 6, (-3), 7, 9, 10, 50, (-3)] 12
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-10), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 1] 11
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [1, 2, 3, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 2, 2, 10] 3
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1] 2
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [2, 3, 1, 5, 7, 9, 10, 8, 6, (-8), 6] 5
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 2, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6] 11
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [1, 2, 3, 4, 5, 6, 7, 32, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 11] 25
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10] 10
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [(-10), (-9), (-8), 33, (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 33, 1, 2, 3, 3, 5, 6, (-3), 7, 9, 10, 50, (-3), (-3)] 13
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [2, 3, 5, 7, 4, 3, 9, 10, 8, 36, 6, 4, 2, 5, 36] 7
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 1, 3, 1] 3
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [1, 3, 1, 5, 7, 24, 10, 8, 6, 4, 6, 4, 10] 6
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [1, 2, 3, 4, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 50, 1, 3] 10
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 18, 14] 26
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [1, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 15, 15, 16, 17, (-8)] 8
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10, 4] 10
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 23, 10, 6, 7, 7, 8, 8, 9, 9, 10, 10, 2] 11
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [(-10), (-9), (-8), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, (-9), 6, 7, (-6), 31, 8, 9, 10, (-3), (-7), 8] 12
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-1), (-9), 6, 8, 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, (-3), (-7)] 12
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [(-10), (-9), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, (-9), 6, 7, (-6), 31, 8, 9, 10, (-3), (-7), 8, (-6)] 12
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [1, 2, 3, 3, 5, 6, 49, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11] 11
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [1, 2, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2] 3
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 35, 9, 10, 50, (-3)] 12
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [1, 2, 3, 3, 5, 6, 7, 8, 10, 1, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 6] 10
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [1, 2, 38, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 7
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 34, 1] 8
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 13, 15, 16, 17, 18, 20] 9
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 35, 16, 17, 18, 19, 20, 15] 11
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 3, 1] 2
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3] 10
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, (-3), (-7), (-7)] 11
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 4, 10, 10] 10
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [(-10), (-9), (-8), 35, (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 9, 10] 10
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [39, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, (-8)] 9
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 6, 5, 4, 3, 2, 1] 10
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [1, 2, 1, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 7
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [1, 2, 3, 4, 6, 7, 8, 10, 10, 9, 8, 7, 6, 49, 4, 3, 2, 50, 1, 3] 10
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [(-10), (-9), (-8), (-7), (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7), (-9)] 12
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 39, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 46] 25
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [0, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-10), (-9), (-8), (-7), 18, (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 7, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8)] 12
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 20, 16] 9
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [1, 2, 3, 3, 5, 6, 49, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 24, 19, 20, 11] 11
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1, 2, 3, 5, 6, 7, 8, 9, 10, 9, 9, 8, 7, 6, 5, 4, 2, 1] 2
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 19, (-8)] 9
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [1, 2, 3, 4, 5, 6, 7, 43, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] 1
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3, 3] 9
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), 17, (-1), 0, 1, 2, 3, 4, 5, 8, 10, 4, (-7)] 10
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 2, 38, 3, 4, 5, 4, 4, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1, 38] 4
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [1, 1, 1, (-1), 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 3, 1, 2] 5
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [1, 2, 3, 4, 5, 3, 2, 1, 1, 2, 3, 4, 5, 2] 7
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [1, 3, 2, 38, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 6
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [(-10), (-9), (-8), (-7), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7)] 11
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [39, 2, 40, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8)] 10
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [1, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 22, 17, (-8)] 9
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 5, 9, 9, 10, 10, 3] 10
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [2, 3, 1, 5, 7, 9, 10, 8, 6, 23] 5
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [(-10), (-8), (-8), (-7), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7)] 12
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [4, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 4, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10] 11
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [1, 2, 3, 3, 5, 6, 7, 8, 28, 9, 10, 11, 12, 13, 14, 15, 35, 16, 17, 40, 18, 19, 20, 15] 12
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), 19, (-1), 0, 1, 2, 3, 4, 5, 7, 8, 9, 10] 10
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 7, 6, 5, 4, 2, 1, 8] 5
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [1, 2, 3, 3, 5, 6, 7, 8, 28, 9, 10, 11, 13, 14, 15, 35, 16, 17, 40, 18, 19, 20, 15] 11
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 29, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 24
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 3, 3, 4, 5, 6, 7, 8, 9, 10, 0] 10
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [1, 2, 4, 5, 6, 7, 7, 9, 10, 10, 9, 4, 8, 7, 6, 5, 4, 3, 2] 5
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [(-10), (-8), (-8), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), (-5)] 12
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 20, 18] 9
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [1, 2, 3, 5, 6, 8, 9, 10, 9, 9, 8, 7, 34, 5, 5, 4, 2, 1] 5
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 3, 4, 5, 6, 7, 8, 9, 10] 10
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [1, 2, 3, 3, 5, 6, 7, 8, 9, 36, 10, 11, 12, 13, 14, 15, 35, 16, 17, 20, 18, 19, 20, 15] 12
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 39, (-8), 9] 10
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 29, 31, 32, 33, 34, 35, 37, 38, 39, 40, 23, 41, 42, 43, 45, 46, 47, 48, 49, 50] 24
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [1, 9, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 13, 15, 16, 17, 18, 20] 9
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [1, 1, 2, 2, 3, 3, 4, 5, 5, 23, 6, 7, 7, 8, 9, 9, 10, 10, 10] 9
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 24, 40, 27] 27
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [1, 3, 1, 5, 7, 9, 10, 8, 6, 46, 6, 4] 6
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [(-10), (-9), (-8), (-7), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, (-6), 45, 8, 9, 10, (-3), (-7)] 11
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 9] 10
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [2, 7, 3, 5, 7, 3, 4, 9, 10, 8, 36, 6, 4, 2, 5, 10] 8
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [1, 0, 1, 1, 1, 3, 2, 2, 2, 2, 2, 27, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [1, 2, 3, 4, 5, 6, 7, 7, 10, 10, 9, 8, 7, 6, 5, 4, 2, 2, 10] 4
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [(-10), (-9), (-8), (-7), 18, (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 10] 11
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [2, 3, 5, 7, 4, 3, 9, 8, 36, 6, 4, 2, 5, 36] 7
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 19, (-8), 11] 10
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [2, 3, 1, 5, 7, 9, 10, 8, 6, (-8), 5] 5
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [2, 36, 3, 1, 5, 7, 9, 10, 6, 4] 5
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [1, 2, 3, 4, 7, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1] 1
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [1, 2, 4, 5, 6, 7, 7, 9, 10, 8, 10, 9, 4, 8, 7, 6, 5, 4, 3, 2] 6
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [(-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 50, (-3)] 11
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 2, 3, 4, 5, 6, 7, 8, 9, 10] 9
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, (-3), (-7), (-7), (-3), 9] 11
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [39, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 17, (-8)] 8
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [1, 2, 3, 46, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 17, 19, (-8), 14] 10
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [1, 1, 1, 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 1, 3, 1] 4
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [1, 2, 3, 4, 5, 6, 7, 7, 9, 10, (-3), 10, 9, 8, 7, 3, 6, 5, 4, 2, 2, 10] 6
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 0, 1, 1, 1, 2, 2, 2, 2, 2, 27, 1, 47, 1, 1, 1, 1, 1] 4
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 8, 49, 50, 18, 14] 26
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [(-10), (-8), (-8), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), (-5)] 11
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [1, 1, 1, 1, 2, 2, 44, 2, 2, 1, 2, 1, 1, 1, 1, 3, 1] 5
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 9, 15, 16, 17, 30, 18, 19, 20, 3] 10
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [6, 1, 2, 3, 4, 2, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 6, 5, 4, 3, 2, 1] 10
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [1, 2, 22, 3, 4, 7, 4, 3, 4, 5, 4, 7, 3, 4, 5, 4, 3, 2, 1] 6
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 13, 15, 16, 17, 18, 20, 7] 9
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [1, 2, 3, 46, 5, 6, (-3), 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 17, 19, (-8), 14] 10
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [2, 36, 3, 1, 7, 9, 10, 6, 4] 4
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [39, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8), 3] 10
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 2, 3, 4, 5, 5, 7, 7, (-2), 9, 10, (-3), 10, 9, 8, 7, 3, 6, 5, 4, 2, 2, 10] 5
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5] 10
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 5
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [1, 2, 3, 4, 5, 6, 7, 43, 12, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 8] 10
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [2, 36, 3, 25, 5, 7, 9, 10, 8, 6] 5
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, (-8), 2, 3, 3, 5, 6, 7, 8, 35, 9, 10, 50, (-3), (-8)] 13
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 3, 4, 5, 6, 7, (-3), 8, 9, 10, 5] 11
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [(-10), (-9), (-8), (-7), (-6), (-5), 27, (-3), (-1), (-9), 1, 2, 3, 3, 6, 5, 6, 7, (-6), 8, 9, 10, (-3), (-7), (-8)] 12
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 14, 15, 16, 17, 18, 20, 7] 9
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [0, 6, 1, 2, 3, 4, 2, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 6, 5, 4, 3, 2, 1] 11
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-4), (-2), (-1), 0, 1, 2, 3, 4, 43, 5, 8, 9, 10, 4] 10
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [(-10), (-8), (-8), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), (-5), (-8)] 12
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [(-10), (-9), (-8), (-7), (-6), (-5), 45, (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 10, (-9), (-9), (-1)] 10
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-10), 1, 2, 3, 3, 5, 7, 7, 9, 10, (-3), 1] 11
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [39, 2, 3, 15, 3, 5, 49, 47, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8), 41, 3] 11
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [1, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 13, 15, 15, 16, 17, (-8)] 8
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [1, 0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 27, 1, 47, 1, 1, 1, 1, 1] 4
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [1, 17, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 19, 20, 3] 11
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, (-2), 20, 9] 10
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [2, 3, 1, 8, 5, 7, 9, 10, 8, 6, (-8), 6] 5
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [(-10), (-9), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, (-9), 6, 7, (-6), 31, 8, 9, 10, (-3), (-7), 8, (-6), (-7)] 13
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 18, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 16, 12, 13, 15, 16, 17, 18, 20, 16, 15] 10
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [(-10), (-9), (-8), (-7), (-5), (-4), (-3), (-5), 17, (-1), 0, 1, 2, 3, 4, 5, 8, 10, 4, (-7), 4] 10
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [2, 3, 1, 5, 7, 9, 10, 30, 8, 6, 4, 6] 6
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [(-10), (-8), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), (-5), (-8)] 10
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 6, 5, 4, 3, 2, 1, 9] 4
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [(-10), (-10), (-8), (-7), (-6), (-5), (-4), (-2), (-1), 0, 1, 3, 4, 5, 6, 7, (-3), 8, 9, 10] 10
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [1, 1, 1, 1, 2, 2, 44, 2, 2, 1, 2, 1, 1, 1, 1, 21, 3, 1] 6
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 13, 16, 17, 18, 20] 8
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [3, 2, 13, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 10] 7
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [31, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 3, 3, 1, 3, 3] 7
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), 17, (-1), 0, 1, 2, 3, 4, 5, 8, 10, 4, (-7), (-9)] 11
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [1, 2, 4, 5, 6, 7, 7, 9, 10, 8, 10, 9, 4, 8, 7, 6, 5, 4, 3, 2, 4] 8
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 18, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 1, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 26
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [2, 3, 1, 5, 7, 4, 9, 20, 8, (-9), 36, 6, 4, 2, 5, 6] 8
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [2, 8, 1, 5, 7, 9, 10, 8, 6, (-8), 5] 5
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [2, 7, 3, 5, 7, 3, 4, 9, 10, 8, 36, 6, 4, 2, 5, 10, 7] 8
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [2, 8, 1, 5, 7, 9, 10, 8, 6, (-8), 5, 1] 6
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [31, 1, 1, 1, 1, 20, 2, 2, 2, 2, 1, 2, 1, 1, 1, 3, 1, 3, 3] 6
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [1, 2, 4, 5, 6, (-1), 7, 9, 10, 10, 9, 8, 7, 6, 5, 2, 3, 2] 5
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 3, 2, 1] 6
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [(-10), (-9), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, (-9), 6, 7, (-6), 31, 8, 9, 10, (-3), (-7), 8, (-6), (-7), (-9)] 14
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [2, 3, 1, 5, 7, 9, 18, 8, 6, 4, 2] 4
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [1, 2, 3, 4, 5, 6, 7, 8, 2, 11, 12, 38, 13, 15, 16, 17, 18, 20] 9
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [(-10), (-8), 2, (-5), (-3), (-2), 39, (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 1, (-7), (-5), (-8)] 9
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10] 9
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [1, 2, 12, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5] 10
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [1, 37, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 37, 2] 4
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [1, 1, 1, (-1), 1, 2, 2, 2, 2, 1, 46, 2, 1, 1, 1, 3, 1, 2, (-1)] 6
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [7, 2, 36, 3, 1, 5, 7, 10, 6, 4] 5
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [(-10), (-9), (-8), (-7), (-6), 32, 27, (-3), (-1), (-9), 1, 2, 3, 3, 5, (-9), 6, (-8), 7, (-6), 31, 8, 9, 10, (-3), (-7), 8] 13
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [1, 2, 3, 3, 5, 7, 7, 8, 10, 1, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 6] 10
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [2, 3, 5, 7, 4, 3, 9, 8, 36, 4, 2, 5, 36] 6
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [1, 2, 3, 3, 5, 6, 7, 8, 9, 36, 10, 11, 12, 13, 14, 15, 35, 16, 17, 20, 18, 19, 20, 15, 20] 12
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [(-10), (-9), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 5, 2, 3, 4, 5, 6, 7, 8, 9, 10] 10
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [1, 2, 1, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 1, 4, 5] 9
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [1, 2, 3, 3, 5, 6, 7, 8, 28, 9, 10, 11, 12, 13, 14, 15, 35, 16, 17, 40, 18, 19, 20, 15, 18] 12
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [1, 2, 22, 0, 3, 4, 7, 3, 4, 5, 4, 7, 3, 4, 5, 4, 3, 2, 1] 5
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [1, 2, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, (-6), 5, 4, 3, 2, 7] 9
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 23, 10, 6, 7, 8, 8, 9, 9, 10, 10, 2] 10
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10, 4, (-1)] 11
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [2, 3, 1, 5, 7, 9, 10, 8, 7, 6, 23] 5
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [1, 2, 1, 3, 4, 5, 4, 3, 4, 5, 4, 3, 4, 5, 4, 3, 2, 4, 1, 4, 5] 7
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [1, 2, 4, 5, 6, 7, 7, 9, 10, 8, 10, 9, 4, 8, 7, 6, 4, 3, 2] 6
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 23, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 39] 25
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [1, 2, 3, 4, 5, 6, 44, 7, 8, 9, 2, 11, 12, 13, 15, 16, 17, 18, 20, 7] 10
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [12, 1, 2, 22, 0, 3, 4, 7, 3, 4, 5, 4, 7, 3, 4, 5, 4, 3, 2, 1, 4] 6
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [2, 13, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 4, 2] 4
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [2, 3, 1, 5, 0, 7, 9, 10, 8, 6, 4, 10] 6
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 29, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 39] 24
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [1, 2, 3, 4, 5, 4, 3, 4, 3, 4, 5, 4, 3, 2, 1] 0
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [1, 2, 4, 5, 6, 7, 7, 9, 10, 0, 10, 9, 4, 8, 7, 6, 5, 4, 3, 2, 4] 8
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [(-10), (-8), (-8), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), (-5), 1] 12
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [2, 3, 3, 5, 21, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 11, 19, 20, 3, 3] 10
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [2, 3, 1, 5, 7, 9, 25, 8, 6, 4] 5
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [(-10), (-9), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 3, 4, 5, 6, 7, 8, 9, 10] 9
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [1, 2, 3, 3, 5, 7, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 39, (-8), 9] 10
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 24
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 6, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-8), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 10, (-8)] 10
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 7, 6, 5, 4, 3, 2, 1, 7] 2
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [2, 34, 1, 5, 0, 7, 9, 10, 8, 6, 4, 0] 6
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [2, 13, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 4] 7
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [1, 2, 4, 5, 6, 7, 6, 9, 10, 10, 9, 10, 4, 8, 7, 6, 5, 4, 3, 2] 5
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [1, 37, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 37, 2, 1] 6
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [1, 17, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 19, 20, 3, 10] 12
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [1, 5, 4, 3, 4, 5, 6, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 8] 10
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [2, 1, 5, 7, 9, 10, 8, 6, 23, 9] 5
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [(-10), (-9), (-8), (-7), 18, (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 7, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8), 3, (-10)] 11
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [1, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6] 5
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [1, 2, 3, 3, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 9
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [1, 2, 3, 4, 6, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1] 4
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [2, 3, 30, 1, 5, 7, 9, 10, 8, 6, 9, 4, 2, 1] 7
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [2, 1, 5, 0, 7, 9, 10, 8, 6, 4, 10, 10] 6
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 6, 5, 3, 2, 1] 6
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 7] 25
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 8, 9, 10, 50, (-3), (-3)] 12
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [2, 7, 3, 5, 7, 3, 4, 10, 8, 36, 6, 4, 2, 5, 10, 7] 8
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [1, 3, 1, 5, 7, 9, 10, 8, 6, 4, 4] 5
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [(-10), (-9), (-8), 33, (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 33, 1, 2, 3, 3, 5, 6, (-3), 7, 9, 10, 50, (-3), (-1)] 13
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [1, 2, 4, 5, 6, 7, 6, 11, 9, 10, 10, 9, 10, 4, 8, 7, 6, 5, 4, 3, 2] 6
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [(-10), (-9), (-8), 33, (-7), 49, (-5), (-4), (-3), (-2), (-1), (-9), 33, 1, 2, 3, 3, 5, 6, (-3), 7, 9, 10, 50, (-3), (-1)] 13
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [2, 3, 5, 7, 4, 3, 9, 10, 8, 6, 4, 2, 5, 36] 7
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [6, 1, 2, 4, 5, 6, 7, 8, 9, 10, (-1), 9, 8, 7, 6, 5, 4, 3, 2, 1, 7] 8
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [2, 3, 1, 5, 7, 4, 9, 8, 36, 6, 4, 2] 5
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [(-10), (-9), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 3, 6] 11
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [0, 6, 1, 2, 3, 21, 4, 2, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 6, 5, 4, 3, 2, 1] 11
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [2, 47, 36, 3, 1, 5, 7, 9, 10, 8, 6, 4] 6
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 1] 9
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 2, 23, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [1, 2, 3, 4, 5, 6, 7, 7, 21, 10, 10, 9, 8, 7, 6, 5, 4, 2, 2, 10] 4
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [1, 2, 3, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 9
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 6, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 6] 25
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 29, 23, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 39] 25
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [3, 2, 5, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 1, 9] 5
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [6, 1, 2, 4, 6, 6, 7, 8, 9, 10, (-1), 9, 8, 7, 6, 5, 4, 3, 2, 1, 7] 8
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 5, 7, 7, 8, 8, 9, 9, 10, 10] 9
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [1, 2, 3, 4, 5, 6, 7, 32, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 14, 13] 26
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [1, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8), 3] 9
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [1, 3, 4, 5, 23, 7, 7, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2] 3
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 10, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 31] 26
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [1, 2, 3, 4, 5, 6, 7, 8, 40, 9, 2, 11, 12, 13, 15, 16, 17, 18, 20] 9
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 49] 25
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [1, 1, 1, 0, 1, 2, 38, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [1, 3, 1, 5, 7, 9, 10, 8, 6, 45, 6, 4, 4] 6
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3, 15] 11
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [1, 2, 4, 5, 6, 7, 6, 11, 9, 10, 10, 9, 24, 4, 8, 7, 6, 5, (-6), 3, 2] 7
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [1, 1, 1, 1, 2, 2, 44, 3, 2, 1, 2, 1, 1, 1, 1, 3, 1] 5
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [4, 1, 1, 2, 2, 3, 4, 4, 5, 5, 4, 6, 6, 7, 7, 8, 8, 9, 10, 10, 10] 10
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2, 1, 1, 1, 1, 3, 1, 1] 4
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [1, 2, 3, 4, 5, 6, 7, 32, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, (-5), 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [3, 1, 5, 9, 10, 8, 36, 6, 4, 2, 5] 5
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 8, 7, 6, 5, 4, 3, 2, 1, 7] 2
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 23, 7, 6, 7, 7, 8, 8, 9, 9, 10, 10] 10
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 5, 4, 1] 10
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [1, 2, 3, 5, 29, 7, 8, 9, 10, 9, 9, 7, 6, 5, 4, 2, 1] 3
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 1, 7, 8, 9, 10] 11
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [1, 1, 1, 1, 1, 2, 2, 44, 2, 2, 1, 2, 1, 1, 1, 1, 21, 3, 1] 6
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [(-6), 1, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6] 6
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 5, 7, 7, 8, 8, 9, 9, 10, 10, 2] 9
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [1, 1, 1, 1, 2, 2, 44, 2, 2, 0, 2, 1, 1, 1, 1, 21, 3, 1] 6
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [2, 3, 30, 1, 5, 7, 9, 10, 8, 6, 9, 4, 2, 2] 6
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [6, 2, 3, 4, 5, 6, 7, 8, 2, 11, 12, 14, 15, 16, 17, 18, 20, 7] 9
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [(-10), (-9), (-8), (-7), (-6), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 1, 7, 8, 9, 10] 10
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [39, 2, 3, 3, 5, 7, 17, 8, 9, 10, 11, 12, 13, 15, 15, 16, 17, (-8), 3] 9
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 2, 3, 4, 18, 6, 7, 8, 29, 9, 10] 10
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 9, 8, 7, 6, 5, 3, 2, 1] 6
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 2, 3, 4, 7, 4, 3, 4, 5, 4, 40, 3, 4, 5, 4, 3, 2, 1] 3
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 18, 29, 31, 32, 33, 34, 35, 37, 38, 39, 40, 23, 41, 42, 43, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 1, (-8), 2, 3, 3, 5, 6, 7, 8, 35, 9, 10, 50, (-3), (-8), 6] 13
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 23, 26, 27, 28, 13, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 45, 46, 40, 47, 48, 49, 50, 46] 26
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 33, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 7] 25
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 11, 12, 13, 16, 17, 12, 18, 20] 9
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [1, 3, 1, 5, 7, 9, 10, 8, 6, 4, 6, 1] 5
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [(-10), (-9), (-8), 33, (-7), (-6), (-5), (-4), (-3), (-2), (-1), (-9), 33, 1, 2, 3, 3, 1, 6, (-3), 7, 9, 10, 50, (-3), (-3)] 13
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [(-10), (-8), (-8), (-7), 2, (-5), (-4), (-3), (-2), (-1), (-9), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-3), 6, 1, (-7), 3] 12
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-8), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10, 4, (-1), (-10)] 10
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [1, 2, 3, 4, 6, 7, 8, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 50, 1, 3, 4] 10
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [6, 8, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-2), 9, 8, 7, 6, 5, 4, 3, 2, 1, 7] 11
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [49, 3, 1, 5, 0, 7, 9, 10, 8, 6, 4, 10, 5] 6
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [(-10), (-9), (-8), (-7), 18, (-6), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 10] 10
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [(-10), (-9), (-8), (-7), 18, (-6), (-5), (-4), (-3), (-2), (-1), 10, 0, 1, 7, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-8)] 12
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [1, 1, 1, 1, 2, 2, 44, 3, 2, 1, 2, 1, 1, 1, 0, 1, 3, 1] 7
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-1), (-9), 6, 8, 1, 2, 3, 7, 5, 6, 7, 8, 9, 10, (-3), (-7)] 12
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [1, 2, 3, 4, 5, 6, 7, 32, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 45, 45, 46, 47, 48, 49, 50, 14, 13, 5] 26
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 23, 10, 6, 7, 7, 8, 8, 9, 9, 10, 9, 10, 2] 11
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [(-10), (-9), (-8), (-7), (-6), (-5), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 7, 8, 9, 10, (-3), (-7)] 10
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [1, 1, 2, 6, 2, 3, 3, 4, 4, 5, 5, 23, 6, 7, 7, 8, 8, 9, 9, 10, 10, 7] 11
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 25
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 2, 8, 6, 5, 3, 2, 1, 5] 7
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 14, 15, 15, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 18, 29, 31, 32, 33, 34, 35, 37, 38, 40, 23, 41, 42, 43, 45, 46, 47, 48, 19, 49, 50] 25
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 6, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 15, 45, 46, 47, 4, 49, 50] 25
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 25, 11, 12, 13, 14, 15, 16, 17, 18, 18, 20, 21, 22, 23, 24, 25, 26, 27, 28, 13, 29, 30, 31, 32, 33, 1, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] 26
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [2, 13, 5, 7, 7, 4, 9, 10, 8, 36, 6, 4, 2, 5, 4, 9] 7
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [(-10), (-10), 23, (-7), (-6), (-5), (-4), (-2), 0, 1, 3, 4, 5, 6, 7, (-3), 8, 9, 10, 10] 10
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [1, 2, 3, 5, 6, 8, 9, 10, 9, 9, 8, 7, 34, 5, 5, 9, 2, 1] 5
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [1, 2, 3, 4, 6, 6, 7, 8, 9, 10, 10, 9, 8, 7, 6, 4, 3, 2, 1, 2] 5
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [2, 3, 5, 7, 4, 3, 9, 10, 8, 36, 6, 2, 5, 36, 5, 5] 8
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [(-10), (-9), (-8), (-7), (-6), (-5), (-4), (-3), (-2), (-1), 0, 1, 2, 3, 4, 5, 8, 9, 10, 3] 10
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [2, 13, 5, 7, 7, 4, 9, 10, 8, (-9), 36, 6, 4, 2, 5, 4, 9] 7
  putStrLn "ok 969 HEP_OK_TOKEN"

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
