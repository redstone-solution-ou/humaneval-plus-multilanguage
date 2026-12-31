module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> IO ()
check c lst expected = do
  let result = solution lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [5, 8, 7, 1] 12
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [3, 3, 3, 3, 3] 9
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [30, 13, 24, 321] 0
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [5, 9] 5
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [2, 4, 8] 0
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [30, 13, 23, 32] 23
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [3, 13, 2, 9] 3
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 2, 3, 4, 5, 6] 9
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [0, 1, 2, 3, 4, 5, 6, 7] 0
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [2, 5, 10, 11, 18] 0
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 3, 5, 7] 6
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [2, 3, 5, 8, 13] 18
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [2, 4, 6, 8, 10] 0
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [7] 7
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [2, 1, 2, 1, 2, 1] 0
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [0, 0, 0, 0, 1] 1
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [2, 5, 10, 11, 11] 11
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [2, 4, 0, 6, 8, 1] 0
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [2, 10, 11, 18] 11
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [2, 1, 2, 1, 2, 2, 1] 1
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [2, 7, 1, 2, 1, 2, 1] 3
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 2, 3, 4, 5] 9
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [2, 5, 10, 11, 2, 11, 11] 11
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 1, 1, 3, 4, 5, 5, 7] 7
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [4, 10, 11, 18] 11
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 2, 3, 13, 5, 6] 9
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [2, 1, 2, 1, 2, 2, 1, 2] 1
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [2, 3, 4, 5] 0
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [13, 5, 10, 11, 2, 11, 11] 24
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [2, 5, 11, 2, 11, 11] 22
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [2, 1, 2, 6, 2, 1] 0
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [0, 1, 3, 5, 7, 5] 10
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [2, 7, 1, 2, 3, 1, 2, 1, 2] 4
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 3, 2, 7] 1
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [2, 7, 1, 2, 3, 1, 2, 1, 2, 2] 4
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [2, 1, 2, 2, 1, 2] 1
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [2, 4, 8, 10] 0
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [0, 1, 2, 3, 5, 6, 7, 2] 12
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 2, 1, 2, 1, 2, 2, 1, 2] 3
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [2, 5, 10, 11, 2, 11] 0
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [2, 3, 5, 13, 5] 10
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [6, 10, 11, 18] 11
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [0, 0, 10, 0, 1] 1
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [2, 7, 4, 8, 10] 0
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [7, 2, 10, 11, 10, 18] 7
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 3, 5, 8, 12] 5
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [1, 1, 1, 1] 2
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [2, 7, 1, 2, 3, 1, 11, 13, 2, 1, 2, 2] 15
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [2, 3, 5, 13, 13] 18
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [2, 1, 2, 1, 2, 1, 1] 1
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [0, 1, 2, 3, 4, 5, 6, 7, 6] 0
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [4, 10, 11, 18, 18] 11
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [12, 13] 0
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [2, 5, 10, 11, 11, 2, 11] 22
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [2, 3, 5, 8, 13, 13] 18
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [2, 5, 6, 11, 2, 11, 11, 2] 11
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [2, 1, 3, 1, 2] 3
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [7, 1, 2, 3, 1, 2, 1, 2] 9
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [2, 5, 10, 11, 11, 2, 11, 2] 22
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [0, 3, 5, 7, 5, 7] 10
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [2, 1, 2, 6, 2, 1, 1, 1] 1
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [1, 2, 4, 5, 6] 1
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 3, 13, 14, 5, 6] 19
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [10, 2, 3, 13, 5, 6, 2] 8
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [10, 2, 14, 3, 13, 5, 6] 13
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [0, 5, 2, 7, 5, 7, 2] 5
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [2, 5, 10, 11, 11, 2, 11, 2, 11] 33
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [3, 2, 7] 10
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [2, 5, 10, 11, 2, 11, 11, 2] 11
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [0, 1, 0, 0, 0, 1] 0
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 3, 3, 13, 14, 5, 18] 4
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [0, 1, 3, 7, 5] 8
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [2, 4, 5, 13, 5, 5] 10
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [1, 1, 1, 10, 3, 4, 5, 5, 7] 17
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [4, 10, 11, 18, 10] 11
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [0, 3, 5, 7, 5] 10
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [2, 8, 10, 10] 0
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [0, 1, 2, 3, 11, 4, 5, 6, 7] 23
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [2, 2, 5, 10, 11, 11] 16
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 1, 1, 10, 3, 4, 5, 5, 7, 4] 17
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [2, 4, 7, 8, 10] 7
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [2, 1, 2, 0, 1, 2, 12, 1] 1
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, 1, 2, 2, 1, 2] 2
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 2, 10, 2, 2] 1
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [2, 7, 4, 8, 10, 10] 0
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [5, 3, 4, 5] 5
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [0, 1, 3, 2, 7] 10
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [5, 3, 5, 4, 5] 15
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [2, 6, 1, 2, 6, 2, 1, 1, 1, 1] 3
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [1, 2, 3, 4, 5, 6, 7, 6] 16
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [6, 12, 13] 13
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 4, 7, 8, 10] 8
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [2, 5, 10, 11, 11, 11] 11
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [5, 11, 10, 11, 2, 11] 5
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [2, 5, 10, 12, 11, 11, 11, 11] 22
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [0, 10, 0, 1, 0] 0
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [13, 5, 10, 11, 2, 11, 11, 10] 24
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [1, 2, 3, 4, 5, 6, 5] 14
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [0, 10, 0, 1, 0, 1] 0
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 3, 2, 1, 2, 2, 1, 2] 2
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [1, 2, 4, 5, 6, 1, 6] 1
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [2, 5, 10, 11, 2, 11, 11, 10, 5, 5] 16
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [2, 1, 3, 2] 3
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [2, 5, 10, 11, 11, 2] 11
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [0, 0, 0, 13] 0
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [2, 3, 4, 5, 6, 7, 8, 9, 10] 0
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 4, 1, 4, 1, 4, 1, 4] 4
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [2, 2, 2, 1, 1, 1, 5, 5, 5] 11
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [0, 0, 0, 0, 0, 0, 0, 0] 0
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [11, 22, 33, 44, 55, 66, 77, 88, 99] 275
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [1, 1, 1, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [0, 1, 2, 3, 4, 5, 6, 7, 8] 0
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [2, 3, 4, 5, 6, 9, 8, 11, 10] 0
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [31, 42, 53, 64, 75, 86, 97, 108, 119] 375
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 0
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [65, 11, 22, 33, 44, 55, 66, 77, 88, 99] 65
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [0, 2, 3, 4, 5, 6, 7, 8, 9, 10] 24
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1] 8
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [65, 22, 33, 44, 55, 66, 77, 88] 230
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [2, 2, 1, 1, 1, 5, 5, 5] 7
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [2, 3, 4, 6, 9, 8, 11, 10] 20
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [2, 2, 1, 1, 1, 5, 5, 5, 5] 12
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [0, 1, 2, 3, 4, 5, 6, 7, 9, 2] 9
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 2] 0
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [2, 3, 4, 5, 6, 7, 8, 9, 31, 10] 31
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [11, 22, 33, 44, 55, 66, 88, 99] 99
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [2, 1, 1, 1, 5, 5, 5] 11
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [2, 2, 2, 1, 1, 1, 5, 5] 6
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [2, 3, 4, 9, 8, 11, 10] 0
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [2, 3, 4, 4, 6, 9, 8, 11, 10] 0
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [2, 3, 4, 5, 6, 8, 9, 31, 10] 9
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [65, 22, 44, 55, 66, 77] 65
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 4, 1, 1, 4, 1, 4] 2
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [65, 11, 22, 33, 44, 55, 66, 77, 88, 77, 99] 164
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8] 8
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [2, 3, 4, 4, 6, 9, 8, 11, 10, 8] 0
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [12, 22, 33, 44, 55, 66, 77, 88, 99] 264
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [2, 3, 4, 9, 8, 11] 0
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [2, 11, 3, 4, 4, 6, 9, 8, 11, 10, 8] 23
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [0, 0, 0, 0, 0, 0, 0, 0, 0] 0
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [3, 3, 4, 4, 6, 9, 8, 11, 10, 8] 3
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2, 2, 1, 1, 1, 5, 5] 7
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [86, 2, 3, 4, 5, 6, 7, 8, 9, 10] 24
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [65, 22, 33, 55, 66, 77, 88] 98
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 11, 1, 1, 4, 1, 4, 1] 2
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8] 14
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [11, 22, 33, 44, 65, 55, 66, 88, 99, 22] 208
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [3, 1, 1, 1, 5, 5, 5] 14
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5] 13
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [75, 1, 2, 3, 4, 5, 6, 7, 9, 2] 84
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 55, 2, 2, 1, 1, 1, 5, 5, 1] 8
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [2, 2, 2, 44, 1, 1, 5, 5, 5] 11
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [99, 1, 4, 1, 4, 1, 4, 1, 4] 99
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [0, 0, 0, 0, 0, 0, 0] 0
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [86, 2, 3, 4, 4, 5, 6, 7, 8, 9, 10] 3
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [11, 12, 22, 33, 44, 55, 66, 77, 88, 99] 11
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8] 14
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [75, 1, 2, 3, 4, 5, 6, 7, 9, 2, 4] 84
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [86, 2, 3, 4, 4, 6, 7, 8, 9, 10] 19
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [75, 1, 2, 4, 4, 5, 6, 7, 9, 2, 4] 84
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [12, 22, 33, 44, 55, 44, 77, 88, 99, 77] 264
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [2, 11, 3, 4, 5, 88, 6, 9, 8, 55, 11, 10, 8, 8] 19
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [11, 22, 33, 56, 44, 65, 55, 66, 88, 99, 22, 22] 99
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [1, 1, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 2, 6, 1, 77, 1, 1, 5, 1, 5] 13
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9] 14
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1] 102
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [3, 4, 4, 6, 9, 12, 8, 11, 33, 8] 45
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 9, 8, 10] 23
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [1, 1, 1, 1, 1, 1, 1, 5, 1, 1] 5
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [11, 12, 22, 33, 44, 55, 66, 77, 0, 88, 99] 110
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [86, 2, 3, 4, 5, 6, 7, 8, 53, 9, 10] 68
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [2, 3, 4, 5, 6, 9, 9, 31, 10, 2] 9
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [33, 1, 1, 1, 1, 1, 1, 1, 5, 1, 1, 1] 42
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [0, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1] 5
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [2, 1, 4, 1, 4, 5, 1, 5] 1
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [2, 11, 3, 3, 4, 6, 9, 8, 11, 10, 8] 23
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [3, 3, 4, 4, 6, 9, 7, 11, 10, 44] 10
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [3, 4, 6, 9, 8, 11, 10] 3
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5, 5] 13
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [2, 2, 2, 1, 1, 55, 5] 6
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [0, 1, 2, 3, 5, 6, 7, 8, 9, 10] 21
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [2, 3, 4, 9, 9, 11, 2, 10] 9
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 22] 208
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [11, 22, 33, 55, 66, 88, 99] 143
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [3, 3, 4, 6, 9, 12, 8, 11, 10, 9, 8, 10] 12
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [1, 11, 1, 1, 4, 1, 4, 1, 1] 3
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [11, 12, 22, 33, 44, 55, 66, 77, 88, 99, 55] 66
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [75, 1, 2, 3, 4, 5, 6, 7, 9, 2, 4, 1] 84
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1] 103
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [0, 1, 2, 3, 3, 4, 5, 6, 7, 9, 2] 15
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [75, 1, 2, 3, 4, 6, 7, 9, 2, 4] 82
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [76, 1, 2, 4, 4, 5, 6, 7, 9, 2, 4] 9
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [2, 3, 4, 6, 8, 9, 31] 31
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 1, 1, 2, 1, 1, 1, 1, 97, 1, 1, 1] 102
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [2, 5, 6, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5] 12
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [3, 3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 11] 24
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [1, 55, 2, 2, 1, 1, 1, 5, 5, 33, 1] 9
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [75, 1, 2, 4, 5, 6, 7, 9, 2, 4] 87
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [2, 3, 4, 4, 6, 9, 8, 11, 10, 8, 4, 6] 0
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 1, 1, 2, 1, 1, 1, 1, 1, 97, 1, 1, 1] 7
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10] 0
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [2, 2, 1, 1, 1, 0, 5, 5, 5] 12
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [2, 11, 3, 4, 5, 88, 9, 8, 11, 10] 28
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1] 103
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [11, 22, 33, 44, 6, 65, 55, 66, 88, 99, 22, 22] 99
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [11, 22, 33, 6, 65, 55, 66, 88, 99, 22, 22, 65] 208
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 4, 9] 9
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [56, 11, 3, 4, 5, 88, 9, 8, 55, 11, 10, 8, 8] 72
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [0, 53, 2, 3, 5, 6, 7, 8, 9, 10] 21
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [3, 3, 3, 4, 4, 6, 9, 3, 12, 8, 11, 10, 8, 9, 11] 37
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [31, 42, 53, 64, 5, 76, 86, 97, 108, 119] 89
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12] 14
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [2, 11, 0, 4, 4, 6, 9, 8, 11, 10, 8] 20
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [11, 22, 33, 44, 55, 66, 88, 99, 22] 99
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [3, 3, 3, 4, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11] 24
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1] 7
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 55, 2, 2, 1, 1, 1, 5, 5, 1, 1] 9
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [2, 11, 3, 4, 5, 88, 5, 9, 8, 55, 11, 8, 8] 24
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [2, 2, 2, 1, 1, 1, 5, 5, 5, 1] 11
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [2, 3, 4, 4, 6, 9, 44, 11, 10] 0
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4, 9] 21
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [12, 22, 33, 44, 55, 44, 77, 88, 99, 77, 77] 341
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [75, 119, 2, 3, 64, 6, 7, 9, 2, 4] 82
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [0, 1, 2, 3, 0, 4, 5, 6, 7, 8, 0] 12
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [99, 1, 4, 1, 1, 4, 1, 4] 101
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [3, 3, 4, 4, 4, 12, 8, 33, 8] 3
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [2, 3, 4, 4, 6, 9, 11, 10, 8, 4, 6] 11
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [2, 1, 1, 1, 4, 5, 5, 5, 5] 11
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [2, 11, 3, 3, 88, 6, 9, 8, 11, 10, 8, 3] 23
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [2, 2, 2, 1, 1, 5, 5, 1, 5] 11
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [2, 3, 4, 6, 65, 8, 11, 10, 8, 4, 6] 76
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [1, 1, 1, 108, 1, 1, 1, 1, 1, 97, 1, 1, 1] 7
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [2, 10, 3, 4, 5, 6, 7, 8, 9, 31, 10] 24
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1] 6
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [3, 3, 4, 4, 4, 12, 8, 33, 9] 12
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [1, 1, 1, 77, 12, 1, 1, 1, 1, 97, 1, 1, 1] 6
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 22, 33] 208
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 6, 1, 5] 12
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [0, 2, 3, 4, 5, 6, 7, 8, 77, 10] 92
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [99, 1, 4, 1, 4, 1, 4, 22, 1, 4] 100
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [2, 1, 1, 1, 1, 4, 5, 5, 5, 5] 12
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 4, 1, 4, 1, 4, 1] 4
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [0, 1, 2, 3, 9, 5, 6, 7, 8, 9, 10] 9
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [2, 2, 2, 1, 1, 2, 5, 5, 5] 11
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [2, 11, 3, 4, 5, 88, 5, 9, 8, 11, 8, 66] 13
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [10, 12, 22, 33, 44, 55, 66, 77, 88, 99] 0
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [2, 4, 2, 4, 5, 1, 5] 10
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [3, 4, 4, 6, 9, 12, 8, 11, 32, 8, 8] 12
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [65, 56, 22, 33, 44, 55, 66, 77, 88] 65
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [65, 11, 65, 22, 33, 44, 55, 66, 77, 88, 77, 99, 10] 372
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [0, 1, 2, 3, 4, 6, 7, 8, 9, 10] 16
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [99, 1, 4, 1, 1, 4, 1, 4, 1] 102
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [2, 11, 3, 4, 5, 88, 5, 76, 55, 11, 8, 8] 68
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [2, 2, 1, 1, 1, 5, 5, 5, 5, 5] 12
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] 0
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [12, 22, 33, 86, 55, 44, 32, 76, 88, 99, 77, 77] 165
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 6] 14
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [0, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1] 101
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [11, 22, 33, 44, 65, 55, 66, 88, 99, 22, 65] 273
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [1, 55, 2, 2, 1, 1, 1, 1, 5, 5, 33, 1] 41
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [2, 1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1] 5
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 1, 5, 5] 45
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [2, 3, 4, 9, 9, 11, 2, 2, 10] 9
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0] 7
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [0, 0, 0, 0, 0, 0] 0
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [1, 4, 1, 1, 4, 1, 4, 1] 2
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 1, 1, 1, 1, 1, 1, 22, 1, 1, 1, 1] 6
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [2, 3, 4, 3, 6, 44, 11, 10, 44] 11
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [2, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5] 12
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 1, 44, 1, 44, 1, 1, 1, 1, 1, 97, 1, 1, 1] 101
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [11, 22, 33, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88] 208
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [2, 4, 2, 4, 5, 1, 5, 2] 10
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [1, 1, 1, 108, 1, 1, 1, 1, 1, 97, 1, 1, 119, 1] 125
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [0, 1, 2, 3, 6, 7, 8, 9, 10, 5, 2] 0
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [2, 4, 3, 4, 6, 1, 5, 2] 8
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [75, 119, 2, 3, 64, 6, 9, 7, 9, 2, 4] 93
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [65, 10, 22, 33, 44, 55, 76, 66, 77, 88, 22, 33] 142
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [11, 22, 32, 44, 6, 65, 55, 66, 88, 99, 64, 22, 22] 66
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [3, 3, 4, 4, 42, 7, 11, 10, 32, 44] 14
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1, 1] 104
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0] 7
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [86, 2, 3, 4, 5, 6, 6, 7, 8, 53, 10] 8
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [1, 1, 1, 1, 1, 1, 1, 1, 1, 32, 1] 6
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [11, 21, 33, 44, 65, 55, 89, 66, 88, 99, 22, 65] 198
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [31, 42, 53, 5, 76, 86, 97, 108, 119] 300
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [12, 11, 22, 33, 6, 65, 55, 66, 88, 99, 22, 22, 65, 88] 120
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [1, 1, 1, 1, 1, 1, 22, 1, 1, 1, 1] 5
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [2, 4, 5, 6, 7, 8, 9, 31, 10] 21
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [2, 4, 2, 4, 6, 1, 5, 2] 5
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [75, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1] 88
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [2, 5, 2, 2, 1, 1, 1, 5, 21, 5, 5, 1] 28
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [31, 42, 53, 5, 86, 97, 108] 84
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [3, 3, 4, 4, 42, 7, 10, 32, 44] 3
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [2, 11, 3, 4, 5, 88, 5, 76, 55, 11, 8, 8, 8] 68
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [1, 4, 1, 4, 2, 1, 4, 1, 4, 4, 4] 2
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [86, 2, 21, 4, 4, 6, 7, 8, 9, 10, 7] 44
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [3, 3, 4, 4, 6, 9, 12, 11, 10, 8, 9] 12
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9] 97
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [33, 11, 2, 33, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88] 121
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [11, 22, 33, 44, 65, 54, 66, 88, 99, 22, 22, 33, 22] 208
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [2, 3, 4, 6, 44, 11, 10, 44] 0
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [0, 1, 2, 3, 4, 5, 6, 7, 97, 9, 2] 97
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [0, 1, 1, 1, 1, 1, 1, 64, 97, 1, 1, 1, 1] 102
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [0, 53, 2, 3, 6, 5, 75, 7, 8, 9, 10] 75
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [11, 22, 33, 44, 65, 55, 66, 88, 99, 77, 22, 22, 99] 307
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [11, 22, 33, 44, 55, 32, 66, 77, 88, 99] 99
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [65, 11, 65, 22, 33, 44, 55, 66, 77, 88, 77, 99, 10, 77, 88] 372
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [76, 22, 33, 100, 44, 65, 55, 66, 88, 99, 0, 22, 33, 88] 121
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [1, 3, 4, 2, 4, 5, 1, 5] 2
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [22, 33, 100, 65, 55, 66, 56, 99, 21, 0, 22, 33, 88] 76
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2] 6
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [11, 22, 33, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88] 142
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [1, 1, 1, 1, 1, 1, 1, 5, 1, 1, 1] 6
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [0, 1, 2, 3, 5, 7, 7, 8, 9, 10] 21
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10, 9] 0
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [0, 53, 2, 3, 5, 6, 8, 9, 10] 5
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [1, 1, 1, 1, 1, 1, 1, 5, 1, 8, 108, 1, 1] 6
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [0, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1] 101
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [2, 2, 2, 1, 1, 1, 5, 5, 2] 6
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [0, 1, 2, 3, 100, 5, 6, 7, 8, 9, 10, 4, 9, 7] 9
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [31, 11, 53, 64, 5, 76, 86, 97, 108, 119] 89
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [1, 1, 1, 1, 1, 1, 1, 1, 98, 1, 1, 1, 1] 6
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1, 1] 103
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4] 21
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [100, 2, 3, 3, 6, 44, 11, 10, 44, 100] 14
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22] 77
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [2, 11, 3, 4, 9, 8, 11, 10] 23
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [86, 2, 3, 65, 5, 6, 42, 53, 77, 9, 10] 85
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [2, 11, 0, 4, 10, 4, 6, 9, 8, 11, 10, 8] 0
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [75, 75, 2, 3, 4, 5, 6, 7, 9, 2] 84
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [76, 3, 1, 2, 4, 4, 5, 6, 10, 9, 1, 4] 7
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [0, 1, 2, 54, 3, 4, 5, 6, 7, 9, 10] 15
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [2, 11, 0, 4, 10, 4, 4, 6, 9, 8, 11, 10, 8] 20
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [0, 2, 3, 4, 5, 6, 7, 8, 10] 15
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [2, 2, 44, 1, 1, 5, 5, 5] 6
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [0, 1, 2, 5, 6, 7, 8, 9, 10, 9] 0
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [2, 2, 1, 31, 2, 5, 5, 5] 6
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [86, 2, 2, 4, 4, 5, 6, 7, 8, 9, 10, 5] 0
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [99, 1, 4, 1, 4, 1, 4, 1, 4, 1] 99
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [2, 3, 4, 6, 6, 7, 8, 9, 10, 6] 0
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [3, 3, 4, 4, 6, 9, 8, 11, 10, 8, 9] 12
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 66, 33, 22, 22, 22, 33] 44
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [11, 22, 33, 44, 55, 66, 77, 88, 99, 77] 275
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [5, 3, 3, 4, 4, 4, 12, 8, 33, 8, 4] 41
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [2, 66, 3, 4, 6, 65, 8, 11, 10, 8, 4, 6, 8] 3
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [2, 3, 4, 4, 45, 6, 9, 44, 11, 10] 65
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [9, 3, 3, 4, 33, 4, 42, 7, 10, 32, 44] 45
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 100, 1, 56, 1, 1, 1, 1, 1, 99, 1] 6
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [11, 21, 33, 44, 65, 89, 66, 88, 86, 99, 22, 65] 109
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22, 22] 77
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [2, 11, 0, 4, 10, 4, 4, 6, 9, 8, 11, 10, 6, 10] 20
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [3, 1, 1, 1, 5, 100, 5, 5] 14
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 2] 0
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [3, 3, 4, 6, 9, 8, 11, 10, 8, 9] 23
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8, 4] 8
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [11, 22, 33, 44, 6, 65, 55, 66, 99, 22, 22, 22] 198
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [3, 4, 6, 9, 12, 8, 11, 33, 8, 8] 14
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8, 12] 14
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2, 1] 5
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [3, 4, 6, 21, 12, 8, 11, 100, 8, 8, 9] 23
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [2, 3, 4, 5, 4, 6, 8, 9, 31, 10] 31
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [1, 1, 1, 1, 1, 53, 1, 1, 1, 1, 32, 1] 5
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [99, 1, 4, 1, 4, 0, 1, 4, 22, 1, 4] 100
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [2, 3, 4, 11, 6, 44, 11, 10, 44] 11
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [2, 3, 4, 4, 6, 9, 8, 11, 10, 2] 0
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [3, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4, 2] 7
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 1] 100
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [86, 2, 3, 4, 4, 6, 7, 8, 9, 31, 10] 19
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [98, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1] 13
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [2, 1, 1, 1, 1, 4, 5, 5, 5, 5, 1] 13
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [0, 1, 2, 3, 3, 4, 5, 7, 9, 2, 7] 24
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [2, 11, 3, 3, 88, 6, 9, 8, 11, 10, 8, 3, 2, 2] 23
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 1, 1] 101
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [2, 11, 4, 10, 4, 6, 9, 8, 11, 10, 8, 8] 20
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [31, 11, 53, 64, 5, 76, 86, 97, 108, 119, 31] 120
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [1, 1, 1, 1, 1, 1, 1, 98, 0, 1, 1, 1, 1] 6
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [12, 22, 34, 86, 55, 44, 32, 76, 99, 77, 77] 231
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [3, 4, 4, 6, 9, 108, 8, 11, 33, 8] 45
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [75, 1, 2, 11, 5, 6, 7, 9, 2, 4, 1] 88
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [0, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1] 101
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [86, 2, 3, 4, 5, 6, 7, 9, 10] 15
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [2, 1, 3, 1, 1, 5, 5, 5] 9
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [2, 2, 2, 1, 1, 2, 5, 5, 6, 5] 6
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [65, 1, 4, 1, 4, 0, 1, 4, 22, 1, 4, 1] 66
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [3, 4, 6, 8, 9, 31] 12
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [2, 2, 1, 1, 5, 5, 5, 2] 11
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [11, 22, 32, 44, 6, 64, 55, 66, 88, 99, 64, 22, 22] 66
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [2, 2, 1, 31, 2, 6, 5, 5, 5] 11
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [1, 1, 1, 1, 1, 2, 1, 1, 1, 32, 1] 6
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [0, 1, 2, 3, 4, 4, 6, 7, 8] 0
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [1, 0, 1, 2, 54, 3, 4, 5, 6, 7, 9, 10] 11
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [74, 1, 2, 11, 5, 6, 7, 9, 2, 4, 1] 13
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [2, 10, 3, 4, 5, 6, 7, 8, 9, 31, 10, 2] 24
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [12, 11, 22, 33, 6, 65, 55, 98, 66, 88, 22, 22, 65, 88] 120
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [12, 22, 32, 44, 55, 66, 77, 88, 99] 231
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [10, 22, 34, 33, 44, 54, 66, 99, 22, 22, 66, 33, 22, 22, 22, 33] 0
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [2, 1, 2, 5, 5, 5, 2] 5
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [3, 3, 9, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12] 21
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [1, 0, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1] 10
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [0, 1, 2, 3, 4, 6, 7, 97, 9, 2] 16
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [45, 22, 33, 44, 65, 55, 66, 88, 99, 22, 65] 307
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [11, 33, 44, 55, 66, 88, 99, 0, 22, 33, 88] 110
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [0, 2, 3, 0, 6, 8, 9, 10] 12
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [3, 3, 4, 4, 6, 6, 9, 7, 11, 10, 44] 23
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 1] 6
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [2, 2, 2, 1, 1, 2, 5, 5, 6, 5, 2, 5] 6
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [3, 3, 3, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11] 17
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [9, 65, 22, 33, 44, 66, 77, 88] 86
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [2, 5, 2, 2, 1, 1, 1, 5, 5, 6, 1, 1, 5] 13
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [2, 2, 1, 1, 5, 5, 5, 2, 1] 12
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [12, 22, 33, 44, 55, 44, 77, 88, 99, 77, 77, 44] 341
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [2, 3, 4, 9, 9, 11, 2] 9
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [2, 11, 3, 4, 5, 88, 6, 9, 8, 11, 10, 8, 4, 8] 8
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [2, 11, 3, 4, 9, 8, 11, 10, 3] 26
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [11, 22, 33, 100, 55, 66, 77, 88, 99] 275
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [55, 0, 1, 2, 3, 4, 4, 5, 6, 7, 8, 9, 10, 4, 9] 68
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9, 4, 11] 108
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [2, 11, 3, 4, 5, 88, 6, 9, 77, 8, 55, 11, 10, 8, 9] 149
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 33, 9] 121
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [2, 4, 1, 4, 5, 1, 5, 2, 2] 11
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 32, 9] 9
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [31, 42, 53, 5, 86, 97] 84
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [2, 11, 0, 10, 4, 4, 6, 9, 8, 11, 10, 8] 0
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [12, 11, 22, 65, 6, 65, 55, 66, 88, 99, 22, 22, 65, 88] 120
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 4, 22, 22] 44
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [33, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 38
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [1, 1, 1, 2, 1, 1, 1, 1, 1, 97, 1, 97, 1, 1] 7
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [3, 3, 4, 10, 4, 42, 7, 11, 10, 32, 44] 10
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [22, 33, 44, 66, 88, 99] 0
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [3, 3, 4, 4, 6, 9, 12, 8, 11, 34, 8] 14
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [2, 4, 3, 4, 4, 6, 9, 8, 11, 10, 2, 11] 23
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 55, 2, 2, 1, 1, 1, 119, 5, 33, 1, 1] 9
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [2, 2, 2, 1, 1, 1, 5, 45, 2] 6
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [65, 67, 11, 23, 98, 33, 44, 55, 66, 77, 88, 77, 99] 175
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [11, 22, 33, 44, 65, 55, 66, 3, 88, 99, 22, 22] 109
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [31, 42, 53, 5, 87, 97] 171
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [2, 11, 0, 4, 10, 4, 4, 6, 9, 77, 11, 10, 6, 10] 20
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [45, 21, 33, 65, 55, 64, 88, 99, 22, 65] 133
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [2, 2, 31, 2, 5, 5, 5, 5] 41
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [75, 1, 2, 3, 4, 5, 22, 6, 7, 9, 2] 82
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [4, 1, 55, 2, 2, 1, 0, 1, 1, 5, 5, 33, 1] 62
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 1, 1, 1, 1] 104
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [65, 67, 11, 23, 98, 33, 44, 55, 66, 77, 88, 77, 99, 67] 175
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [4, 3, 4, 4, 6, 9, 12, 6, 8, 11, 10, 8, 9, 6] 9
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [2, 11, 0, 4, 10, 4, 4, 6, 9, 11, 10, 8] 9
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [12, 11, 22, 33, 6, 65, 55, 98, 66, 89, 88, 22, 23, 65, 88, 88] 78
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [99, 4, 1, 4, 1, 4, 1, 4] 102
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [4, 2, 4, 4, 6, 9, 12, 8, 11, 12, 10, 8] 11
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [11, 12, 32, 56, 44, 6, 64, 55, 66, 88, 99, 64, 22, 22] 110
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [2, 2, 2, 1, 22, 1, 5, 5] 5
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [1, 1, 1, 1, 2, 1, 1, 22, 1, 1, 1, 1, 22] 5
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [1, 11, 1, 1, 4, 1, 4, 1, 1, 1, 1] 4
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [3, 3, 4, 4, 119, 12, 33, 9] 155
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [1, 1, 1, 5, 1, 1, 1, 5, 1, 1] 5
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [3, 4, 4, 6, 9, 8, 11, 10, 8, 9] 23
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [1, 0, 1, 1, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1] 11
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [1, 1, 1, 1, 1, 1, 97, 1, 1, 1] 101
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [86, 2, 3, 65, 5, 6, 42, 53, 77, 2, 9, 10] 94
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [11, 12, 32, 56, 44, 6, 64, 55, 66, 88, 99, 22, 22, 22] 110
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [89, 2, 4, 2, 4, 5, 1, 6, 2] 90
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [2, 1, 3, 1, 119, 5, 5, 5] 127
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 1, 5, 5, 1, 2, 1] 45
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [11, 22, 33, 100, 55, 66, 77, 88, 99, 66] 275
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [2, 5, 2, 2, 33, 1, 5, 5, 5, 42, 1, 1, 5, 5] 49
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [2, 3, 5, 6, 9, 8, 11, 10] 25
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [1, 2, 3, 4, 5, 6, 7, 2] 16
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [2, 2, 1, 1, 1, 5, 5, 98, 2] 7
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [1, 1, 1, 2, 1, 1, 8, 1, 1, 22, 1, 1, 1, 2] 6
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [2, 5, 2, 2, 33, 1, 1, 5, 5, 5, 42, 1, 5, 5] 44
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [23, 2, 3, 65, 5, 6, 42, 53, 77, 2, 9, 10] 117
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [0, 1, 2, 3, 4, 5, 75, 6, 7, 8] 82
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [2, 3, 4, 5, 88, 6, 9, 8, 11, 10, 86] 20
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [11, 22, 9, 33, 100, 55, 66, 77, 88, 99, 66] 20
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [2, 4, 3, 4, 7, 1, 5, 2] 15
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [2, 4, 2, 4, 5, 1, 4, 2, 4] 5
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [0, 1, 2, 2, 3, 4, 5, 6, 7, 9, 2] 15
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [2, 2, 1, 1, 1, 5, 56, 2] 2
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [2, 2, 1, 30, 2, 5, 5, 5] 6
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [2, 2, 1, 1, 1, 5, 5, 98, 2, 2] 7
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [2, 2, 2, 1, 1, 5, 5, 1] 6
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [1, 1, 1, 2, 1, 1, 56, 1, 1, 22, 1, 1, 1, 1, 2] 6
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [2, 1, 3, 1, 119, 5, 5, 23, 5] 132
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [1, 1, 1, 1, 1, 1, 1, 1, 97, 1, 1, 0, 1, 1, 1, 1] 104
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [2, 1, 1, 1, 2, 1, 1, 1, 97, 1, 1, 97] 100
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [65, 11, 22, 33, 44, 65, 55, 66, 77, 88, 77, 99] 274
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [33, 1, 1, 1, 1, 1, 1, 1, 1, 1, 99, 1] 136
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [0, 2, 3, 77, 67, 6, 8, 9, 10] 70
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [11, 12, 32, 56, 6, 64, 55, 66, 88, 99, 64, 22, 22] 66
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [108, 0, 1, 2, 3, 3, 4, 5, 6, 7, 9, 2] 13
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [2, 2, 34, 1, 1, 1, 5, 5, 5, 5, 5, 5] 16
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [3, 3, 9, 4, 4, 6, 8, 9, 12, 8, 11, 10, 10, 8, 10, 12] 23
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [2, 11, 0, 4, 10, 56, 4, 6, 8, 11, 10, 8] 0
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [31, 42, 53, 64, 5, 76, 86, 97, 108, 119, 86] 89
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [2, 1, 1, 1, 1, 4, 6, 5, 5, 5, 5, 1] 12
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [1, 1, 1, 2, 1, 1, 1, 1, 1, 86, 1, 0, 1] 7
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [2, 2, 31, 2, 4, 5, 5, 5, 5] 41
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [2, 11, 0, 4, 4, 6, 9, 8, 11, 10, 8, 8, 0, 2] 20
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [2, 75, 56, 4, 11, 6, 44, 11, 10, 44] 11
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [2, 5, 2, 2, 1, 1, 5, 21, 5, 5, 1] 12
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [3, 3, 9, 4, 4, 6, 8, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3] 26
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [2, 1, 3, 1, 1, 5, 5, 5, 1] 10
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [11, 22, 44, 54, 66, 88, 99, 22, 22, 33, 22, 22] 110
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [4, 4, 77, 4, 6, 9, 12, 8, 11, 33, 8, 33, 9, 11] 97
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3] 69
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [22, 33, 100, 65, 55, 66, 56, 99, 21, 0, 22, 100, 33, 88] 109
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [2, 1, 3, 1, 77, 3, 5, 5] 85
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 0, 1, 108, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1, 1] 11
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [11, 12, 22, 33, 44, 55, 66, 77, 88, 99, 54, 55] 11
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [2, 10, 3, 5, 5, 6, 7, 8, 9, 31, 10] 24
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [33, 1, 1, 1, 1, 0, 1, 1, 1, 1, 99, 1] 136
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [65, 11, 22, 33, 44, 65, 55, 66, 76, 88, 78, 99] 120
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [11, 33, 44, 55, 66, 88, 99, 0, 22, 33, 88, 33] 110
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [12, 22, 34, 86, 55, 44, 32, 76, 99, 77, 77, 55] 231
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [11, 22, 33, 44, 6, 55, 66, 99, 22, 22, 22, 6] 44
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [2, 11, 3, 5, 88, 9, 8, 1, 10] 3
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [33, 1, 2, 3, 4, 5, 6, 7, 9, 2] 42
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [0, 1, 2, 0, 4, 5, 6, 7, 8, 0] 0
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 1, 10] 1
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [31, 42, 53, 86, 97, 108] 181
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [3, 3, 3, 4, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11, 9, 8] 33
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [11, 11, 22, 33, 44, 55, 66, 77, 88, 99] 11
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 1, 2, 1, 1, 1, 1, 22, 1, 1, 1, 1, 2, 1, 1] 6
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [75, 1, 2, 4, 6, 7, 9, 2, 4] 84
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [2, 65, 4, 6, 44, 11, 10, 44] 0
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [2, 7, 11, 4, 4, 6, 9, 7, 8, 11, 10, 8] 20
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [1, 1, 1, 44, 1, 1, 1, 1, 1] 5
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [1, 1, 1, 2, 1, 1, 1, 1, 55, 1, 97, 1, 1, 1] 157
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [3, 4, 6, 8, 11, 10] 14
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [3, 4, 6, 9, 108, 5, 8, 11, 33, 8] 36
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [65, 89, 11, 65, 22, 33, 44, 55, 66, 77, 77, 99, 10, 77, 88] 153
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [99, 1, 4, 1, 1, 5, 4, 99] 100
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [2, 2, 44, 1, 1, 5, 86, 5, 5] 6
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [11, 12, 22, 33, 44, 55, 66, 77, 88, 66, 99, 54, 55] 165
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [11, 53, 22, 33, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88] 165
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 10, 8, 10, 12, 3, 11] 69
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [3, 3, 4, 4, 4, 12, 8, 33, 33, 8] 36
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [2, 5, 2, 2, 1, 1, 1, 5, 5, 5, 1, 1, 5, 5, 5] 18
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [2, 4, 2, 4, 5, 1, 5, 30] 10
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [2, 2, 1, 1, 1, 5, 5, 98, 2, 98] 7
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [2, 4, 77, 76, 5, 5, 1, 4, 2, 4] 83
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 1, 1, 1, 1, 2, 1, 1, 1, 32, 1, 1] 6
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [22, 33, 44, 88, 99, 33] 99
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [22, 33, 88, 5, 33, 33] 33
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [11, 22, 33, 44, 54, 66, 88, 99, 22, 22, 66, 33, 22, 22, 22, 33, 99] 143
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [3, 3, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 9, 12] 24
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [2, 3, 4, 5, 6, 9, 8, 11] 0
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [2, 4, 3, 2, 4, 5, 1, 4, 2, 4] 4
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [1, 55, 2, 86, 1, 1, 1, 5, 5, 1, 1] 9
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [2, 2, 2, 1, 1, 5, 5, 5, 1, 1, 5, 1] 12
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [0, 1, 2, 0, 4, 5, 5, 7, 8, 0] 5
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [3, 3, 9, 4, 4, 6, 7, 9, 12, 8, 11, 10, 10, 10, 8, 10, 12, 8] 30
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [11, 22, 33, 44, 65, 55, 66, 88, 99, 0, 22, 31, 33, 88] 241
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [2, 1, 1, 1, 2, 1, 1, 1, 97, 87, 1, 1, 97] 197
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1] 6
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [86, 2, 21, 4, 65, 6, 7, 8, 9, 10, 7, 10] 109
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [65, 22, 33, 55, 66, 77, 88, 65] 98
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [2, 2, 1, 1, 1, 1, 5, 5, 98, 2] 7
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [1, 1, 1, 2, 2, 1, 1, 1, 97, 1, 1, 1] 101
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [65, 10, 22, 4, 33, 44, 55, 76, 66, 77, 88, 22, 33] 186
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [55, 3, 4, 4, 6, 9, 12, 8, 11, 10, 8, 10, 12, 3, 55] 121
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [1, 0, 0, 108, 1, 1, 1, 1, 5, 1, 8, 1, 1, 1, 1, 1] 10
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [11, 12, 22, 33, 44, 55, 66, 77, 89, 99, 55, 22] 155
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [2, 11, 0, 4, 10, 4, 6, 9, 8, 11, 10, 8, 8] 0
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [11, 22, 33, 1, 44, 65, 55, 66, 88, 56, 99, 0, 22, 33, 88] 198
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [2, 2, 1, 2, 1, 5, 5, 5, 5] 12
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [0, 1, 2, 3, 4, 5, 6, 8] 0
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [0, 1, 3, 4, 5, 6, 7, 8, 10, 1] 15
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [0, 1, 1, 4, 1, 4, 1, 1, 1, 1] 4
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 4, 1, 4, 2, 1, 4, 1, 4, 4, 4, 1] 2
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [31, 42, 53, 5, 87, 97, 87, 53] 258
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [99, 1, 4, 1, 4, 1, 4, 10, 1, 4] 100
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [3, 3, 3, 5, 4, 6, 9, 12, 8, 12, 10, 8, 9, 11] 24
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [1, 3, 4, 2, 4, 5, 1, 5, 4] 2
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [2, 64, 5, 2, 2, 1, 1, 1, 5, 21, 5, 5, 1] 17
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [12, 33, 1, 2, 4, 3, 5, 6, 7, 9, 2] 13
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [2, 1, 1, 5, 5, 5] 6
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [11, 22, 33, 44, 6, 65, 55, 66, 88, 99, 22] 99
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [31, 42, 53, 31, 76, 86, 97, 108, 119] 300
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [75, 1, 2, 4, 5, 6, 7, 9, 2, 4, 1, 2, 7] 95
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [1, 1, 3, 1, 2, 1, 1, 1, 1, 1, 97, 1, 1, 1] 104
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [1, 1, 1, 1, 1] 3
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [3, 1, 1, 1, 5, 5, 5, 1] 14
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [11, 22, 33, 100, 55, 66, 77, 88] 176
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [2, 10, 3, 5, 5, 6, 7, 8, 9, 31, 10, 31] 24
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [2, 3, 4, 6, 8, 9, 31, 9] 31
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [2, 2, 1, 1, 1, 5, 5, 5, 5, 5, 5, 5] 17
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [0, 74, 53, 2, 3, 5, 6, 8, 9, 10] 65
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [2, 2, 44, 1, 1, 5, 5] 6
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [2, 1, 4, 1, 4, 5, 1, 108] 1
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [3, 3, 4, 4, 6, 9, 75, 12, 8, 11, 34, 8, 3] 81
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [1, 1, 1, 1, 1, 1, 1, 97, 108, 1, 1, 0, 1, 1, 1] 7
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [3, 5, 4, 6, 9, 119, 8, 12, 10, 8, 11] 23
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [65, 11, 22, 33, 65, 44, 65, 55, 66, 77, 88, 77, 99, 77, 66] 294
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [2, 3, 4, 5, 6, 8, 9, 31, 98] 9
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [3, 4, 4, 6, 1, 9, 8, 11, 10, 8, 9] 13
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [33, 31, 42, 53, 5, 86, 97] 135
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [2, 1, 1, 1, 4, 6, 5, 5, 5, 5, 1] 12
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [11, 22, 32, 44, 65, 55, 66, 3, 88, 99, 22, 22] 76
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [12, 33, 44, 55, 66, 77, 88, 99] 0
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 32, 9, 9] 9
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [2, 3, 4, 5, 6, 8, 9, 31, 10, 31] 9
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [86, 2, 3, 119, 4, 4, 5, 6, 7, 8, 9, 10] 24
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [3, 3, 4, 4, 7, 6, 6, 9, 11, 10, 44, 44] 21
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [33, 1, 1, 1, 1, 0, 1, 1, 1, 1, 99, 1, 1] 137
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [2, 1, 4, 4, 5, 1, 108, 1] 5
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [86, 33, 1, 2, 4, 3, 5, 6, 7, 9, 2] 13
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [3, 3, 4, 4, 6, 9, 12, 8, 11, 33, 8, 12, 33] 47
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [22, 33, 44, 88, 99, 32] 99
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [3, 3, 3, 4, 6, 9, 12, 8, 12, 10, 8, 9, 9, 11] 15
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1] 1
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [2, 4, 6] 0
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [2, 4, 6, 1, 3, 5] 3
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [3, 5, 7, 9, 11] 21
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, (-2), 5, 0, (-3)] 3
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [2, 5, 4, 6, 8] 0
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [1, 2, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [11, 89, 22, 33, 44, 55, 66, 77, 88, 99] 11
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [11, 89, 22, 33, 44, 55, 66, 88, 99] 110
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [31, 42, 53, 75, 86, 97, 119, 75] 203
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [2, 3, 4, 5, 6, 7, 8, 9, 5] 5
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [31, 42, 53, 64, 76, 75, 86, 97, 108, 119] 84
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [1, 1, 2, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [2, 3, 4, 6, 9, 8, 11, 10, 11] 31
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [31, 42, 53, 75, 86, 97, 120, 75] 84
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 2, 1, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1, 2, 1, 1, 1, 1, 1] 4
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [2, 3, 5, 6, 6, 44, 8, 8, 5] 10
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [1, 2, 1, 1, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [31, 42, 53, 75, 97, 120, 75] 256
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 1, 1, 1, 1, 1, 2, 1, 1, 1] 4
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [1, 1, 1, 2, 1, 0, 1, 1, 1, 1] 5
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [31, 42, 53, 75, 86, 97, 120, 75, 75] 159
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [1, 2, 1, 2, 1, 0, 1, 1, 1, 1, 1] 6
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [1, 2, 1, 1, 1, 1, 1, 1, 1, 9, 1] 6
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2] 0
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [31, 42, 3, 64, 75, 86, 97, 108, 119] 325
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2] 4
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [1, 2, 1, 1, 1, 99, 1, 1, 1, 1, 1] 6
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [0, 1, 44, 3, 4, 5, 6, 7, 43, 8] 43
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [31, 42, 53, 86, 97, 118, 75] 256
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [31, 42, 53, 75, 86, 97, 52, 119, 75] 159
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [31, 42, 53, 87, 97, 118, 75] 256
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [31, 42, 53, 75, 86, 97, 52, 119, 75, 75] 159
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [0, 1, 44, 3, 4, 5, 6, 7, 43] 43
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 119] 210
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [31, 42, 53, 86, 97, 118] 181
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 2, 1, 1, 1, 99, 1, 1, 1, 0] 5
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0] 101
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [31, 42, 53, 87, 97, 118] 181
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [2, 3, 5, 6, 6, 44, 8, 5] 5
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [2, 3, 4, 5, 6, 9, 8, 11, 10, 11] 0
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75] 397
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0] 5
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 1] 6
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [3, 3, 5, 6, 6, 44, 8, 8, 5] 13
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75] 397
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [0, 1, 2, 3, 4, 5, 6, 7, 42, 1, 2] 0
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [31, 120, 42, 55, 53, 75, 86, 97, 52, 119, 75, 75] 159
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [31, 42, 53, 75, 86, 97, 120, 76, 75, 120] 159
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [31, 42, 42, 53, 75, 86, 97, 120, 75] 278
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [31, 42, 3, 64, 87, 75, 86, 97, 108, 119] 121
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88] 101
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [1, 2, 1, 1, 1, 99, 1, 66, 1, 0] 5
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [31, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 120, 53] 450
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [1, 1, 1, 2, 1, 0, 1, 1, 1] 5
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [31, 42, 53, 75, 86, 96, 120, 76, 75, 120, 75] 234
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88] 4
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [100, 52, 1, 2, 1, 1, 1, 99, 100, 1, 1, 0, 1] 5
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [0, 1, 3, 4, 5, 6, 7, 43, 8] 15
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 1] 103
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 1, 1, 2, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 2] 0
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [31, 4, 42, 42, 53, 75, 97, 120, 75] 256
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [1, 2, 1, 2, 1, 0, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [100, 2, 3, 5, 6, 6, 44, 8, 8, 5] 3
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [1, 2, 1, 89, 1, 99, 1, 1, 1, 1, 1] 6
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [31, 75, 42, 53, 87, 97, 118, 75] 118
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [31, 42, 75, 86, 32, 97, 120, 76, 75, 120] 181
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [4, 2, 3, 4, 6, 7, 8, 9, 5] 8
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [31, 42, 3, 64, 75, 86, 97, 108, 119, 97] 325
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [31, 43, 53, 75, 97, 120, 75] 256
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [31, 42, 53, 75, 97, 120, 75, 75] 256
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [3, 3, 5, 6, 6, 44, 8, 5] 8
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [31, 42, 87, 53, 75, 86, 97, 120, 75, 75] 365
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 2, 1, 1, 1, 88, 1, 1, 1] 5
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [1, 2, 1, 1, 1, 1, 1, 1, 1, 44, 1] 6
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [31, 42, 53, 64, 75, 86, 97, 108, 119, 53] 375
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [0, 1, 2, 2, 3, 4, 5, 6, 7, 8, 1, 2] 16
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [31, 96, 3, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75] 400
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [0, 0, 0, 0, 0, 75] 0
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [2, 4, 3, 4, 5, 7, 8, 9, 10] 8
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [2, 3, 4, 5, 6, 7, 7, 9, 5] 12
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [31, 42, 53, 75, 86, 97, 75] 159
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [31, 42, 42, 53, 75, 86, 97, 120, 75, 42] 278
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [0, 1, 118, 2, 3, 4, 5, 6, 7, 8] 15
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [2, 3, 5, 75, 32, 9, 8, 11, 10, 11] 5
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 6] 0
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [1, 1, 1, 119, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [1, 2, 1, 1, 119, 88, 1, 1] 122
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [31, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 75] 159
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [31, 120, 42, 55, 53, 75, 86, 52, 119, 75, 75] 278
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [100, 2, 3, 5, 6, 6, 53, 44, 8, 8, 53, 5, 44, 44] 109
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [89, 1, 2, 3, 4, 5, 6, 7] 89
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1] 6
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [31, 42, 53, 97, 120, 75, 75] 159
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [1, 2, 1, 0, 1, 1, 1, 1] 4
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [1, 1, 2, 1, (-1), 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [31, 42, 42, 53, 75, 86, 97, 97, 119, 75] 322
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [0, 0, 0, 0, (-1), 75] (-1)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [1, 2, 0, 1, 89, 1, 99, 1, 1, 1, 1, 1, 1] 192
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [1, 2, 1, 1, 119, 88, 1, 1, 119] 241
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [89, 3, 64, 75, 86, 97, 108, 119, 97] 186
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [2, 2, 2, 76, 1, 1, 1, 5, 5, 5, 5] 12
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [1, 1, 10, 1, 1, 1, 1, 1, 0] 3
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [31, 42, 3, 64, 75, 86, 97, 119, 86] 206
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [1, 1, 2, 1, 1, 1, 1, 0, 1] 4
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [0, 1, 2, 3, 10, 4, 5, 6, 7, 8, 1, 2, 2] 13
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1] 4
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1] 5
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [31, 42, 118, 53, 75, 86, 96, 120, 76, 75, 22, 120, 75, 120] 181
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [0, 1, 118, 2, 3, 4, 5, 10, 8] 8
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [11, 89, 22, 33, 44, 55, 66, 10, 77, 88, 99, 66] 187
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [1, 1, 2, 1, (-1), 1, 6, 1, 1, 1, 1] 2
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [0, 1, 118, 2, 3, 4, 5, 10, 8, 1] 8
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [30, 31, 54, 42, 53, 86, 97, 118, 75, 97] 225
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [2, 3, 4, 5, 6, 9, 8, 11, 10, 8] 0
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [31, 42, 53, 75, 86, 43, 97, 120, 75] 256
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [1, 2, 1, 1, 119, 2, 88, 1, 1] 122
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [1, 2, 1, 2, 1, 1, 1, 1, 1, 9, 1] 6
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [31, 42, 42, 53, 75, 86, 98, 120, 75, 42] 181
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [0, 1, 2, 3, 4, 5, 7, 7, 8, 9, 10] 7
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [1, 2, 1, 89, 1, 99, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [89, 1, 2, 3, 4, 6, 7] 96
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [31, 120, 42, 53, 75, 86, 97, 52, 89, 119, 75, 75] 367
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [0, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 0] 0
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [11, 32, 89, 22, 33, 44, 55, 66, 77, 77, 88, 99, 11] 276
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [86, 42, 3, 64, 75, 86, 97, 108, 66, 97] 175
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [0, 1, 3, 4, 5, 7, 7, 43, 8] 15
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [31, 4, 42, 42, 53, 75, 97, 120, 75, 75] 256
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [1, 1, 2, 1, 0, 1, 0] 1
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [1, 1, 96, 55, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1] 5
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [1, 1, 10, 1, 1, 1, 1, 1, 0, 1] 3
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [1, 1, 2, 1, 0, 1, 1, 1, 0, 1, 1] 3
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [31, 4, 42, 42, 22, 53, 75, 97, 120, 75, 22, 22] 106
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [31, 42, 3, 64, 87, 75, 86, 97, 108, 119, 31] 152
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [0, 1, 2, 3, 5, 6, 7] 12
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [1, 1, 1, 2, 1, 0, 22, 1, 1, 1, 1] 5
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [0, 1, 2, 3, 4, 5, 6, 10, 42, 1, 2] 0
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [1, 1, 2, 1, 0, 1, 89, 1, 1, 0, 1, 1] 92
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [1, 2, 1, 1, 120, 119, 88, 1, 1, 119] 3
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [1, 1, 119, 88, 1, 1] 121
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [31, 43, 7, 53, 75, 86, 97, 120, 75, 75] 285
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [100, 52, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 1, 1] 6
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [31, 75, 10, 53, 87, 97, 118, 75] 118
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [89, 1, 2, 4, 5, 6, 7] 101
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [31, 42, 3, 64, 87, 75, 97, 108, 119] 337
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [1, 2, 1, 1, 120, 119, 1, 1, 119] 122
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [31, 42, 53, 75, 86, 97, 120, 76, 75, 119] 159
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [3, 3, 5, 6, 7, 44, 8, 5] 15
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [1, 2, 1, 0, 1, 1, 1, 1, 1] 5
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [86, 2, 1, 1, 1, 1, 1, 1, 66, 1, 44, 1, 1] 4
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [0, 0, 0, 0, 0, 32, 0] 0
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [31, 120, 2, 42, 55, 54, 53, 75, 86, 52, 119, 75, 75] 333
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [31, 42, 53, 75, 86, 97, 76, 75, 120] 84
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [1, 1, 1, 1, 1, 2, 2, 75, 1, 1, 2] 4
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [2, 31, 42, 53, 75, 86, 97] 172
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [31, 4, 42, 42, 22, 53, 75, 97, 120, 75, 22, 22, 31] 137
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [30, 2, 4, 6, 7] 7
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [65, 89, 3, 64, 75, 86, 97, 108, 119, 98, 97, 75] 456
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [2, 44, 4, 3, 4, 5, 7, 8, 9, 10] 16
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 2, 1, 1, 120, 119, 1, 1, 119, 1] 122
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0] 4
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [76, 31, 42, 53, 75, 86, 97, 120, 76, 75, 120] 172
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [31, 42, 53, 86, 97, 87, 118] 181
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [89, 2, 3, 4, 5, 6, 7] 104
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [86, 2, 1, 1, 1, 1, 1, 1, 4, 1, 44, 1, 1] 4
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [1, 43, 1, 44, 2, 1, 0, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [31, 64, 42, 43, 53, 75, 97, 120, 75] 256
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [2, 2, 2, 1, 1, 0, 5, 5] 6
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [3, 3, 5, 6, 6, 44, 8, 8, 5, 3] 13
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [1, 99, 31, 2, 1, 1, 1, 99, 1, 1, 108, 1, 1] 36
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [89, 3, 33, 64, 75, 86, 97, 108, 119, 97, 75] 488
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [31, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 108, 42, 75] 159
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [1, 1, 1, 119, 0, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [30, 42, 3, 64, 87, 75, 86, 97, 108, 119] 90
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [0, 1, 2, 3, 10, 4, 5, 7, 8, 1, 2, 2] 5
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 119, 75] 210
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [31, 42, 53, 75, 86, 97, 76, 75, 120, 31] 84
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 119] 103
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [100, 2, 3, 5, 6, 6, 53, 44, 8, 53, 5, 44, 44] 61
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [0, 7, 1, 2, 4, 5, 6, 7, 8, 1, 2, 0] 1
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [2, 2, 2, 1, 1, 1, 77, 5, 5, 5] 83
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [31, 42, 53, 53, 87, 97, 118, 53] 171
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [89, 1, 1, 3, 4, 5, 6, 7] 90
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [76, 89, 31, 42, 53, 30, 75, 86, 97, 120, 76, 75, 120, 97] 256
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [31, 53, 64, 76, 75, 86, 97, 7, 107, 119, 75, 75] 385
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [1, 1, 1, 120, 119, 1, 1, 119] 122
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [0, 1, 118, 2, 3, 4, 5, 6, 7, 8, 7] 22
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [31, 42, 55, 75, 86, 97, 77, 120, 42] 163
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [86, 42, 118, 53, 75, 86, 96, 120, 76, 75, 22, 120, 75, 120] 150
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [31, 76, 42, 55, 75, 86, 97, 77, 120, 42, 86] 203
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1] 4
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [1, 1, 119, 88, 1, 0, 1] 122
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [1, 2, 0, 1, 89, 1, 99, 1, 2, 1, 1, 1, 1] 191
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [31, 43, 7, 53, 75, 75, 86, 6, 120, 75, 75] 188
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [31, 75, 10, 53, 87, 97, 118, 75, 31] 149
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [0, 1, 2, 3, 4, 5, 6, 31, 7, 8, 1, 2, 2] 8
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [2, 3, 65, 4, 6, 7, 7, 9, 5] 77
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [77, 52, 1, 2, 1, 1, 1, 99, 33, 1, 1, 1, 0, 1] 114
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [11, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0] 112
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [42, 53, 75, 86, 97, 76, 75, 120] 247
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [3, 3, 6, 44, 8, 22, 5, 3] 8
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [89, 1, 1, 3, 4, 5, 6, 7, 1, 7] 91
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [42, 96, 53, 97, 120, 75, 75, 120] 128
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [31, 120, 42, 53, 75, 86, 97, 76, 75, 75] 278
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [1, 2, 1, 1, 1, 1] 3
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [1, 1, 2, 1, (-1), 1, 6, 1, 1, 1, 1, 2] 2
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [100, 1, 2, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1, 2] 4
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [31, 66, 120, 42, 55, 53, 75, 86, 108, 52, 119, 75, 108, 42, 75] 355
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [1, 119, 88, 1, 1] 2
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [1, 1, 2, 1, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [2, 2, 2, 1, 1, 1, 5, 1] 6
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [1, 1, 1, 119, 1, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [1, 2, 1, 1, 119, 88, 1, 1, 119, 1] 241
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [31, 42, 3, 87, 31, 86, 97, 108, 119] 281
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [1, 1, 96, 55, 1, 1, 1, 22, 2, 1, 1, 1, 1, 1, 55] 60
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [31, 42, 75, 86, 32, 97, 120, 76, 99, 120] 205
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [31, 42, 3, 64, 87, 75, 86, 97, 119] 240
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [1, 2, 0, 1, 89, 1, 99, 1, 2, 1, 1, 1, 1, 98] 191
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [1, 1, 1, 119, 2, 1, 119] 121
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [119, 31, 42, 53, 64, 75, 86, 97, 108, 1, 119] 238
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [11, 32, 89, 22, 33, 44, 55, 66, 77, 77, 88, 11] 265
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [97, 52, 1, 2, 1, 0, 1, 0] 100
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [2, 4, 3, 4, 5, 7, 8, 9] 8
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [1, 1, 1, 120, 119, 1, 1, 119, 1] 123
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [1, 2, 1, 0, 1, 1, 1, 1, 1, 1] 5
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [2, 2, 2, 1, 1, 5, 5, 5] 6
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [1, 2, 9, 2, 1, 0, 1, 1, 1, 1, 1, 1] 14
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [0, 0, 0, 0, 0, 32, (-1), 0] (-1)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [2, 42, 2, 1, 1, 0, 5, 5] 6
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [0, 1, 2, 1, (-1), 1, 1, 1, 1, 1, 1, 1] 2
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 53, 1] 104
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [2, 31, 42, 22, 53, 75, 86, 97] 53
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [11, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 53, 1] 114
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [42, 53, 75, 86, 119, 97, 76, 75, 120, 120] 194
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [0, 4, 1, 118, 2, 3, 4, 5, 10, 8] 1
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [89, 1, 2, 3, 4, 6, 7, 4] 96
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [2, 42, 42, 1, 1, 0, 5, 5] 6
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [31, 42, 5, 97, 120, 75, 75, 97] 111
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [31, 41, 3, 87, 31, 86, 97, 108, 119] 281
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [100, 1, 2, 1, 1, 1, 1, 0] 2
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 1] 102
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [0, 1, 118, 2, 3, 4, 5, 6, 7, 8, 8, 118, 1] 16
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [31, 42, 42, 53, 75, 86, 97, 97, 119, 75, 97] 419
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [22, 42, 53, 75, 86, 97, 120, 75] 53
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [1, 2, 1, 1, 120, 64, 88, 1, 1, 119] 3
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [1, 2, 42, 1, 89, 66, 99, 1, 1, 1, 1, 1, 1] 192
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [2, 1, 1, 88, 1, 1, 1] 3
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [100, 2, 3, 5, 6, 6, 44, 8, 75, 5] 78
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [100, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 88, 99] 200
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 6] 9
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [89, 1, 2, 3, 4, 5, 7] 96
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [1, 1, 96, 55, 1, 1, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2] 60
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [1, 1, 2, 1, 86, 1, 1, 0, 77, 1, 1] 80
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [42, 53, 75, 86, 97, 120, 75, 75] 247
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [1, 1, 96, 55, 1, 0, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2] 60
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [4, 41, 2, 3, 4, 6, 7, 8, 9, 5] 16
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [30, 31, 54, 42, 53, 86, 97, 118, 75, 97, 118] 225
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [0, 1, 44, 3, 4, 5, 6, 7, 66, 3] 0
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [1, 1, 1, 1, 2, 2, 75, 0, 1, 2] 78
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [42, 3, 64, 75, 86, 97, 119, 86] 119
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [76, 31, 42, 53, 75, 53, 97, 120, 76, 75, 120] 172
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [31, 4, 42, 42, 53, 75, 5, 97, 120, 75, 75] 164
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [31, 75, 10, 52, 87, 97, 118, 3, 75] 193
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [3, 3, 5, 6, 6, 44, 8, 88, 5] 13
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 2, 1] 3
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [0, 1, 2, 3, 4, 5, 6, 1, 10, 42, 1, 2] 1
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [30, 31, 54, 42, 53, 86, 97, 118, 97] 247
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [30, 31, 54, 42, 53, 86, 97, 118, 75, 118] 225
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [31, 42, 32, 75, 86, 32, 97, 120, 76, 75, 120, 42, 76] 128
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [1, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1] 4
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [31, 120, 42, 55, 53, 75, 86, 52, 22, 30, 75, 75] 159
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [1, 1, 2, 1, (-1), 1, 6, 1, 1, 1] 1
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [11, 89, 22, 33, 44, 66, 88, 99] 11
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [31, 42, 87, 22, 53, 75, 86, 97] 171
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [42, 53, 75, 86, 119, 97, 76, 75, 120] 194
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [31, 42, 53, 86, 97, 87, 118, 42] 181
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [31, 120, 42, 55, 53, 75, 86, 52, 22, 30, 75, 87, 75] 234
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75] 234
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [0, 1, 118, 2, 117, 3, 4, 5, 10, 8, 1] 118
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [1, 2, 1, 2, 1, 1, 119, 1, 1, 1, 1, 1] 124
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [0, 1, 4, 5, 7, 7, 43, 8, 8] 50
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [1, 1, 10, 1, 2, 1, 1, 1, 1] 3
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [1, 2, 1, 44, 2, 1, 0, 1, 1, 1, 2, 1, 0] 3
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [11, 1, 2, 1, 1, 1, 99, 1, 1, 1, 0, 2] 112
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [31, 42, 42, 53, 75, 86, 97, 97, 119, 75, 97, 53] 419
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [31, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75] 234
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [31, 42, 3, 64, 88, 75, 97, 108, 119] 250
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [0, 43, 0, 0, 0, 43, 0, 75] 0
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [89, 1, 2, 4, 4, 6, 7, 1] 96
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [2, 4, 3, 44, 4, 5, 7, 8, 8] 10
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [31, 4, 41, 42, 22, 53, 75, 97, 120, 75, 22] 147
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [1, 2, 1, (-1), 1, 6, 1, 1, 1] 5
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [1, 1, 2, 1, 0, 1, 0, 1] 1
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [1, 2, 1, 89, 1, 2, 98, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [1, 31, 2, 1, 1, 1, 99, 1, 1, 41, 1, 1, 53, 1, 2] 156
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [0, 1, 8, 3, 4, 5, 6, 7, 43] 43
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [0, 7, 1, 2, 4, 5, 86, 7, 8, 1, 2, 0] 1
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [0, 1, 2, 2, 4, 5, 6, 7, 8, 1, 2, 0] 0
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [30, 42, 5, 97, 120, 75, 75, 97] 80
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [30, 31, 54, 42, 53, 97, 118, 97] 53
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [1, 1, 2, 1, 1, 0] 2
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [31, 120, 42, 55, 53, 75, 86, 52, 23, 30, 75, 75, 75] 257
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [1, 1, 1, 2, 1, (-1), 1, 6, 1, 1, 1, 1, 2, 2] 6
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [31, 42, 53, 75, 86, 97, 52, 119] 84
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [1, 1, 2, 1, (-1), 1, 1, 1, 1, 1, 1, 1] 3
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [65, 89, 3, 64, 75, 86, 97, 108, 119, 98, 97, 75, 3, 3] 459
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [1, 2, 1, 1, 1, 1, 1, 1, 1, 44, 1, 1] 6
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [31, 42, 87, 53, 75, 86, 97, 120, 75, 53] 365
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [1, 1, 1, 120, 119, 119, 1, 1, 119, 1] 241
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [1, 2, 1, 44, 2, 1, 0, 119, 1, 1, 9, 1, 1] 13
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [0, 1, 2, 2, 4, 5, 31, 7, 8, 1, 2, 0] 31
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [30, 65, 31, 54, 42, 53, 86, 97, 118, 75, 97] 128
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [1, 2, 1, 1, 0, 99, 1, 1, 1, 0] 4
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [1, 1, 119, 44, 1, 1] 121
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [42, 96, 97, 120, 75, 75, 120] 172
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [2, 3, 4, 5, 6, 9, 8, 11, 10, 8, 6] 0
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [1, 2, 42, 1, 100, 89, 66, 99, 1, 1, 1, 1, 1, 1, 1, 99] 5
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [1, 1, 96, 55, 1, 0, 1, 22, 2, 1, 1, 1, 1, 1, 55, 2, 1] 61
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 51, 75] 210
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 30, 1, 2, 1, 0, 22, 76, 1, 1, 1, 1] 5
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [0, 2, 3, 4, 6, 7, 8, 9, 10] 3
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [1, 31, 2, 1, 1, 1, 99, 1, 1, 1, 1, 119, 1] 104
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [3, 2, 2, 2, 1, 1, 1, 5, 1] 6
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [76, 89, 31, 42, 53, 30, 75, 86, 97, 120, 76, 75, 120, 97, 120] 256
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [75, 120, 42, 53, 75, 86, 97, 52, 119, 75, 75, 75] 441
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [100, 1, 2, 1, 1, 99, 1, 1, 1, 0, 88, 99, 1] 4
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [1, 1, 2, 1, (-1), 1, 1, 1, 1, 1, 1, 1, 1] 4
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [2, 42, 2, 1, 1, 0, 5] 6
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [2, 2, 1, 1, 1, 5, 2, 5] 2
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [1, 1, 1, 120, 119, 119, 1, 2, 1, 119, 1] 124
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [31, 42, 53, 64, 76, 75, 86, 97, 7, 108, 118, 119] 91
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [86, 42, 118, 53, 75, 86, 96, 31, 76, 75, 22, 120, 75, 120] 150
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [30, 2, 4, 6, 7, 4] 7
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [120, 31, 42, 53, 87, 97, 118, 87] 87
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [31, 120, 42, 55, 53, 75, 86, 52, 52, 30, 75, 87, 75, 87] 234
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [30, 65, 31, 54, 64, 42, 53, 86, 97, 118, 75, 97, 75] 331
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [1, 1, 1, 1, 1, 2, 2, 75, 1, 1, 2, 76, 1] 5
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [31, 42, 66, 53, 10, 87, 97, 118, 53] 181
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [1, 0, 2, 1, 1, 1, 99, 1, 1, 1, 0] 102
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [42, 3, 64, 87, 75, 86, 97, 108] 172
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [2, 2, 2, 1, 0, 1, 5, 5] 5
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1] 5
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [41, 1, 3, 4, 5, 7, 7, 43, 8] 56
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [1, 31, 2, 5, 1, 1, 99, 1, 1, 1, 1, 119, 1] 104
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [1, 2, 1, 1, 120, 119, 1, 1, 89, 1] 92
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [1, 1, 1, 44, 120, 119, 1, 1, 119, 1] 122
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [1, 2, 1, 22, 2, 1, 0, 119, 1, 1, 9, 1, 1] 13
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [31, 42, 5, 97, 120, 75, 75, 88] 111
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [31, 42, 3, 64, 88, 75, 97, 108, 31] 162
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [89, 2, 3, 119, 1, 5, 6, 7] 93
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [1, 1, 1, 1, 2, 2, 74, 75, 0, 1, 2] 2
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [118, 96, 53, 97, 120, 75, 75, 120] 128
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [1, 1, 2, 1, (-1), 1, 6, 1, 66, 1, 1, 1] 1
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [42, 53, 86, 119, 97, 76, 75, 120] 172
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [1, 1, 2, 1, 86, 1, 1, 0, 77, 1, 1, 86] 80
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [0, 1, 44, 4, 5, 6, 7, 66, 3] 15
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [1, 2, 1, 43, 1, 1, 88, 1, 1, 1, 1] 5
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [31, 120, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75, 53] 234
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [31, 120, 42, 53, 75, 86, 97, 52, 89, 119, 90, 75, 75] 367
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [31, 4, 42, 42, 53, 75, 97, 120, 75, 75, 53] 309
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [30, 42, 3, 64, 87, 75, 86, 97, 119] 209
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [1, 2, 42, 1, 6, 66, 99, 1, 1, 1, 1, 1, 1] 103
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [1, 2, 1, 1, 120, 76, 119, 1, 1, 119, 1] 123
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [0, 1, 2, 2, 3, 4, 5, 6, 7, 31, 8, 1, 2, 8] 15
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [89, 4, 5, 6, 7, 6] 101
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [89, 3, 52, 64, 75, 86, 97, 108, 119, 97, 75, 89] 455
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [30, 31, 54, 42, 53, 86, 97, 118, 75, 97, 118, 54] 225
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [100, 1, 2, 1, 1, 1, 1, 0, 0] 2
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [100, 52, 1, 2, 1, 1, 1, 99, 1, 2, 1, 1, 0, 1] 5
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [100, 52, 1, 2, 1, 1, 1, 31, 99, 1, 1, 1, 0, 1] 103
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1] 6
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [31, 42, 3, 64, 87, 75, 64, 86, 97, 108, 119, 31] 337
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [1, 2, 1, 1, 1, 88, 1, 1, 1, 1] 5
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [1, 1, 2, 1, 0, 1, 0, 97] 1
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [30, 42, 3, 64, 87, 2, 75, 86, 97, 119, 3] 265
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [1, 2, 1, 89, 1, 99, 10, 1, 1, 1, 1, 1] 5
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [31, 120, 2, 42, 55, 54, 53, 75, 119, 75, 75, 120] 333
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [1, 1, 119, 0, 1, 1, 1, 1, 1, 1] 123
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [4, 3, 4, 5, 7, 8, 9] 16
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [31, 120, 42, 75, 120, 41, 53, 75, 86, 97, 52, 119, 75, 75, 75, 53] 234
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [1, 2, 1, 43, 1, 1, 88, 1, 1, 1] 4
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [31, 42, 53, 75, 86, 97, 52, 75, 53] 137
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [4, 41, 2, 3, 4, 6, 7, 8, 9, 5, 9] 25
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [1, 119, 88, 1, 1, 1] 2
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [31, 120, 76, 42, 41, 53, 75, 86, 97, 52, 119, 75, 75, 51, 75] 513
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [30, 42, 3, 64, 87, 75, 86, 108, 119] 209
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [86, 2, 2, 1, 1, 1, 1, 1, 1, 4, 107, 44, 1, 1] 111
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
