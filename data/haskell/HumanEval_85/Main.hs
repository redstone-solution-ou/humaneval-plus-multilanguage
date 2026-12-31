module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> IO ()
check c xs expected = do
  let result = add xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [4, 88] 88
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [4, 5, 6, 7, 2, 122] 122
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [4, 0, 6, 7] 0
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [4, 4, 6, 8] 12
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [3, 5, 7, 9] 0
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [2, 4, 6, 8] 12
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [1, 2, 3, 4] 6
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [5, 4, 7, 2, 1] 6
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [0, 0, 0, 0, 0] 0
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1, 3, 5, 7] 0
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [2, 3, 4, 5] 0
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [0] 0
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 2, 3, 4, 5, 6] 12
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [2, 4, 6, 8, 10] 12
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [2, 4, 0, 8] 12
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [2, 3, 6, 8] 8
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [2, 3, 5, 4] 4
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [2, 3, 4, 5, 2] 0
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [8] 0
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [10, 2, 3, 5, 4] 2
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [10, 4, 3, 5, 4] 4
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [9, 9, 5, 7] 0
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 3, 4] 0
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [1, 2, 3, 4, 2] 6
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [6, 2, 3, 5, 4] 2
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [5, 3, 21, 64, 3, 1, 1] 64
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [2, 3, 5, 2] 2
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [2, 3, 2, 6, 8] 6
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [2, 3, 4, 5, 5] 0
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [10, 4, 3, 3, 5, 4] 8
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [0, 0, 0, 0] 0
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1, 2, 3, 4, 2, 1, 3] 6
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [8, 3, 5, 2] 2
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [0, 0, 0, 0, 21, 0] 0
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [21, 3, 64, 5, 2] 0
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [2, 4, 5, 2] 6
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [5, 3, 21, 64, 3, 2, 64, 1, 1] 66
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 3, 4, 4] 4
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [2, 4, 6, 8, 10, 10] 22
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 3, 4, 5] 0
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [3, 2, 3, 5, 4] 2
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 3, 4, 4, 3] 4
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [1, 2, 3, 4, 2, 1, 3, 3] 6
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [1, 2, 2, 4, 3, 2, 1, 3] 8
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [1, 2, 3, 4, 3, 2, 1, 3, 1] 8
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [2, 4, 6, 8, 64, 10, 10] 22
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [4, 4, 7, 2, 1] 6
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [1, 21, 2, 3, 4] 0
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 2, 3, 4, 3, 2, 1, 2] 10
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [2, 0, 2, 5, 2] 0
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [0, 0, 0, 6, 0] 6
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 2, 2, 4, 3, 5, 2, 1, 3] 6
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [5, 21, 64, 3, 1, 1, 3] 0
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 2, 2, 4, 3, 5, 2, 1, 3, 2] 8
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [6, 2, 3, 5, 4, 4, 4] 6
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [21, 5, 3, 64, 5, 2] 66
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [2, 3, 4] 0
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [4, 2, 3, 5, 2] 2
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [1, 3, 3, 4] 4
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [2, 3, 4, 5, 2, 4] 4
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [21, 5, 3, 6, 64, 5, 2] 6
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 2, 3, 4, 2, 1, 3, 2] 8
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [2, 4, 6, 8, 64, 3, 10, 3] 12
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 2, 3, 7, 4, 2, 1, 3, 1] 4
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [0, 0] 0
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [21, 3, 64, 2] 2
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [1, 3, 4, 4, 1] 4
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [6, 2, 3, 5, 4, 4, 4, 2] 8
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [1, 2, 2, 4, 3, 3, 2, 1, 3] 6
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [8, 3, 5, 2, 8, 2] 4
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [8, 1, 2, 3, 3, 2] 2
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [2, 3, 4, 5, 2, 4, 4] 4
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [7, 2, 3, 5, 4, 4, 9, 4, 2] 10
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [5, 21, 64, 3, 1, 1, 3, 21] 0
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [3, 4] 4
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [5, 3, 21, 64, 3, 1, 1, 1] 64
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [1, 3, 4, 4, 3, 4] 8
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [21, 5, 3, 6, 20, 64, 5, 2] 72
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [2, 3, 4, 8, 2] 8
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [8, 3, 5, 2, 8, 3] 2
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 3, 5, 7, 1] 0
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [8, 8] 8
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [6, 2, 3, 5, 5] 2
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [9, 9, 5, 64] 64
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [2, 21, 3, 64, 2, 21] 64
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 3, 5] 0
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [1, 3, 5, 7, 1, 7] 0
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [5, 3, 21, 64, 3, 1, 2, 1] 64
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [0, 8, 5, 2, 8, 2] 12
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [0, 8, 5, 2, 2, 8, 2] 18
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [21, 3, 64, 8, 2] 8
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [2, 4, 6, 64, 10, 10] 78
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 2, 3, 4, 3, 2, 1, 3, 1, 3] 8
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [20, 21, 64, 3, 1, 1, 3, 21] 0
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [21, 3, 10, 64, 5, 2] 66
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [2, 3, 2, 6, 8, 8] 14
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [2, 3, 2, 6, 8, 1, 8] 6
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [0, 0, 0, 21, 0] 0
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [6, 2, 3, 5] 2
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [(-64), (-4), 5, (-78)] (-82)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 5, 3, 8, 7, 10, 6, 9, 23, 2] 20
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30] 112
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [3, 6, 2, 7, 4, 8, 1, 9, 10, 5] 14
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [11, 22, 33, 44, 55, 66, 77, 88, 99, 100] 320
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 110
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 3, 5, 7, 9, 12, 15, 18] 30
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [2, 4, 6, 8, 10, 11, 13, 15] 12
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 4, 3, 8, 7, 10, 14] 22
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29] 728
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 10, 12, 14] 32
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10] 110
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [9, 4, 6, 10, 11, 13, 15] 14
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [122, 9, 4, 6, 10, 11, 13, 15] 6
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [122, 9, 4, 6, 10, 11, 13, 15, 13] 6
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [11, 22, 33, 44, 55, 66, 77, 88, 99, 100, 99] 320
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10] 98
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10] 52
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20] 18
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 4, 3, 8, 7, 10] 22
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 99, 18, 19, 20, 10] 98
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [3, 6, 7, 4, 8, 1, 9, 10, 5] 20
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, 5, 3, 8, 7, 1, 10, 6, 9, 23, 2] 14
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 9, 17, 18, 19, 20] 68
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [3, 6, 7, 4, 8, 1, 9, 10, 5, 10] 30
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8] 1036
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [122, 9, 4, 6, 10, 11, 13, 15, 13, 10] 16
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17] 110
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [3, 6, 7, 4, 8, 1, 9, 10, 5, 8] 28
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [11, 22, 33, 44, 55, 66, 77, 88, 99, 100, 100, 55] 320
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [3, 920, 7, 4, 8, 0, 9, 10, 5] 934
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [16, 15, 4, 6, 26, 10, 11, 13, 15] 16
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [16, 15, 4, 6, 26, 10, 11, 13, 15, 13] 16
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 187] 1036
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8] 620
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 5, 8, 7, 10, 6, 9, 23, 2, 7] 6
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100] 1042
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [3, 5, 7, 9, 2, 6, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100] 720
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 3, 5, 7, 9, 920, 12, 15, 18] 920
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [3, 5, 7, 9, 2, 6, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187] 936
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8] 570
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 3, 5, 7, 16, 9, 0, 12, 15, 18] 30
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [11, 22, 33, 44, 55, 66, 77, 88, 99, 55, 99] 220
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 5, 3, 8, 1, 1, 26, 10, 44, 9, 2] 18
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8, 187] 570
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16] 18
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [1, 5, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2] 80
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9] 20
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 10] 42
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [1, 5, 3, 8, 7, 6, 9, 23, 2] 14
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 7, 8, 187] 1036
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9] 1042
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [16, 44, 15, 4, 6, 26, 11, 13, 15] 74
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20] 56
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [2, 4, 8, 10, 11, 13, 15] 14
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3] 98
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 5, 11, 3, 8, 7, 10, 6, 9, 23, 2, 9] 6
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [1, 29, 5, 8, 7, 10, 6, 9, 23, 2] 20
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20] 80
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [12, 22, 33, 44, 55, 66, 77, 88, 99, 100, 100] 320
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [1, 3, 5, 7, 9, 12, 15, 18, 15, 15] 30
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [11, 22, 33, 44, 55, 66, 77, 88, 66, 99, 100] 220
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [3, 6, 4, 8, 1, 9, 10, 5] 14
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 17, 18, 19, 10] 76
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [2, 4, 6, 13, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30] 124
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10] 140
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14] 28
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [3, 5, 7, 9, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7] 620
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [2, 8, 10, 11, 13, 2] 10
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10] 106
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 42, 37, 29] 686
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [1, 3, 7, 10, 1, 1] 10
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10] 78
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37] 1672
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 7, 8] 578
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16] 114
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44] 242
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 555, 7, 8] 612
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [16, 15, 4, 6, 26, 10, 26, 13, 15, 13] 16
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [1, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2] 18
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 3, 5, 7, 16, 9, 29, 12, 15, 18] 30
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [3, 6, 4, 8, 1, 9, 10, 5, 3] 14
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [1, 3, 5, 7, 9, 12, 15, 15, 1] 12
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15] 80
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [9, 4, 5, 10, 11, 555, 13, 15] 14
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 1, 14, 15, 16, 99, 18, 19, 20, 3, 3, 10] 98
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [19, 1, 4, 3, 8, 7, 10] 0
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [16, 6, 15, 4, 6, 26, 10, 11, 13, 15] 36
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [3, 3, 6, 7, 4, 8, 1, 9, 10, 5, 8] 8
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 7, 10, 1, 1] 0
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5] 950
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44] 186
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [16, 3, 5, 7, 187, 11, 13, 2, 4, 6, 8, 10, 12, 14] 32
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 5, 3, 8, 7, 6, 9, 2] 16
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [11, 67, 22, 33, 44, 55, 66, 88, 99, 100, 100, 55] 188
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [1, 5, 3, 8, 7, 6, 9, 2, 8] 16
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [16, 15, 6, 26, 10, 11, 13, 15, 11] 26
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [3, 6, 7, 4, 8, 1, 8, 3, 10, 5, 10, 5] 10
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 48
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [122, 9, 4, 6, 10, 11, 13, 15, 13, 10, 13] 16
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [1, 7, 10, 2, 1] 2
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [6, 4, 5, 10, 11, 555, 15] 14
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100] 722
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2] 6
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [8, 1, 5, 3, 8, 7, 6, 9, 2, 8] 8
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [122, 9, 4, 6, 10, 11, 13, 15, 13, 13] 6
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 28, 7, 8, 187, 37] 194
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 66] 186
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [16, 1, 15, 6, 26, 10, 11, 13, 11, 15] 16
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 5, 7, 10, 6, 9, 23, 2, 7] 12
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [2, 8, 10, 11, 13, 7, 2] 8
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [1, 3, 5, 7, 9, 920, 12, 15, 18, 1] 920
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [3, 556, 6, 7, 4, 8, 1, 9, 10, 5] 564
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 7, 8] 1042
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [3, 6, 5, 7, 920, 9, 920, 12, 15, 18] 36
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [9, 4, 5, 6, 10, 11, 555, 13, 15] 10
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [3, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15] 50
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37, 66] 1672
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [1, 5, 8, 7, 10, 6, 100, 9, 23, 2, 7] 8
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 48
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [16, 6, 26, 10, 11, 13, 15, 11] 16
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 3, 8, 7, 6, 9, 2] 0
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 5, 3, 8, 7, 10, 20, 9, 23, 2, 9] 20
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [9, 4, 5, 187, 10, 11, 555, 37, 13, 15] 4
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [1, 5, 3, 8, 1, 1, 26, 10, 44, 9, 556, 2] 20
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10] 48
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 14, 15, 16, 7, 17, 18, 19, 20, 10] 70
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [1, 2, 3, 3, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 20, 10] 92
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [1, 3, 5, 7, 9, 12, 15, 15, 1, 15] 12
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [3, 3, 6, 7, 4, 8, 1, 9, 10, 6, 5, 8, 8] 22
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 5, 8, 7, 10, 8, 6, 100, 9, 23, 2, 7] 108
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 5, 2, 3, 8, 7, 17, 6, 9, 23, 2, 9, 17, 2] 8
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [3, 22, 1, 6, 7, 4, 8, 1, 9, 10, 5, 8, 8, 1] 50
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [122, 9, 4, 6, 10, 11, 13, 15, 13, 13, 6] 6
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [16, 122, 5, 7, 187, 11, 13, 2, 4, 6, 8, 10, 12, 14] 154
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [6, 4, 5, 10, 11, 15] 14
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [9, 4, 5, 5, 10, 11, 555, 13, 15] 4
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556] 1506
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 3, 5, 7, 9, 12, 14, 15, 15] 12
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [1, 3, 5, 7, 9, 10, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14] 46
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2] 100
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [3, 6, 2, 7, 6, 4, 8, 1, 9, 10, 5] 20
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [2, 4, 6, 13, 187, 8, 10, 12, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30] 126
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 66, 187, 920, 42, 37, 66, 10, 9] 1682
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 99, 29] 272
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [11, 22, 33, 54, 44, 55, 66, 77, 66, 100, 44, 54] 230
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [11, 67, 22, 33, 44, 55, 66, 88, 99, 100, 100, 55, 88] 188
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 33, 100] 286
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 19, 18, 19, 10, 4] 80
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15] 80
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [3, 4, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 10, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15] 72
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9] 80
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [16, 15, 4, 26, 10, 11, 13, 15] 26
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [16, 6, 15, 4, 7, 26, 10, 11, 13, 15] 36
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [16, 15, 4, 6, 26, 10, 11, 13, 15, 11, 13] 16
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [1, 2, 4, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10] 78
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 99, 29, 5] 272
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [11, 67, 22, 33, 44, 55, 66, 88, 8, 100, 100, 55, 88] 188
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [1, 3, 5, 12, 7, 9, 920, 12, 15, 18, 920, 920] 962
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [3, 5, 7, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 6, 100, 8, 5, 556] 1178
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [122, 67, 4, 6, 10, 11, 13, 15, 13, 13, 4] 6
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7] 110
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 5, 3, 8, 7, 10, 6, 9, 24, 2] 20
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [2, 6, 13, 187, 8, 10, 12, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30] 122
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [122, 9, 4, 10, 11, 13, 15, 13, 10, 122] 132
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [3, 1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10] 40
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 94
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 2] 722
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [3, 6, 7, 8, 1, 9, 10, 5, 10] 14
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [3, 1, 2, 3, 4, 5, 6, 1, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2] 18
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [11, 22, 33, 44, 98, 66, 88, 99, 99] 132
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [2, 8, 10, 12, 11, 13, 7, 2] 22
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [9, 4, 5, 10, 11, 555, 13, 15, 10] 14
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [2, 8, 10, 11, 7, 2] 10
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [4, 6, 4, 5, 10, 11, 15] 6
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [122, 9, 4, 6, 10, 11, 15, 13] 6
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 3, 5, 7, 19, 9, 12, 15, 18, 15, 15] 0
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [3, 1, 2, 3, 4, 5, 6, 54, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15] 74
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [1, 5, 3, 8, 8, 1, 1, 26, 10, 44, 9, 2, 8] 80
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [2, 8, 10, 11, 7, 1, 2, 2] 10
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 54, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 90
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 1, 100, 66, 187, 920, 42, 37] 828
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [122, 9, 6, 10, 11, 13, 15, 13, 10] 10
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16] 114
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [16, 0, 1, 15, 6, 26, 10, 11, 13, 11, 15] 26
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 16] 128
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [1, 5, 3, 8, 6, 9, 2] 8
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [6, 4, 5, 10, 11, 15, 6] 14
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [4, 6, 5, 10, 11, 5, 15] 16
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [2, 8, 10, 2, 11, 13, 2] 10
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2] 16
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [9, 4, 6, 10, 11, 13, 15, 13, 13] 14
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9] 80
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44] 242
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [55, 3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3, 99] 22
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 100] 342
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [4, 5, 10, 11, 15] 0
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [122, 9, 5, 6, 10, 11, 13, 15, 13, 13, 6] 6
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [3, 920, 7, 8, 0, 9, 10, 5] 928
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [19, 1, 4, 8, 7, 10] 18
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 42, 13, 14, 15, 17, 19, 10] 12
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [9, 4, 6, 10, 11, 13, 15, 13, 4] 14
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17] 48
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 1] 32
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [11, 22, 33, 44, 55, 14, 66, 77, 88, 99, 100, 99] 80
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9] 68
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [3, 6, 7, 4, 8, 1, 8, 10, 5, 10, 5, 3] 30
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [11, 33, 54, 44, 55, 66, 77, 88, 66, 100, 44, 33, 100] 298
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [122, 4, 6, 10, 11, 13, 15, 13, 13, 6] 20
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [2, 4, 6, 13, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30] 102
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 5, 8, 7, 8, 6, 100, 9, 23, 2, 7] 8
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [3, 1, 3, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9] 80
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [3, 1, 3, 3, 4, 10, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9] 36
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [2, 4, 5, 8, 13, 15] 12
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 8, 13] 114
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [9, 4, 5, 5, 11, 555, 12, 13, 15] 4
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 3, 5, 7, 16, 9, 29, 12, 15, 12] 24
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [3, 1, 2, 3, 3, 5, 6, 98, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 5, 19, 20, 10] 134
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [1, 4, 5, 2, 3, 8, 7, 17, 6, 9, 23, 2, 9, 17, 2, 2] 18
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [1, 3, 5, 7, 9, 920, 12, 15, 18, 9] 920
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [3, 1, 2, 3, 3, 5, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 20, 18, 19, 20, 10] 60
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [6, 3, 6, 4, 8, 1, 9, 10, 5, 3] 14
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 28, 7, 28, 187, 37] 214
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [1, 5, 3, 8, 1, 5, 555, 26, 10, 44, 9, 1] 78
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [122, 9, 4, 6, 10, 11, 13, 15, 10] 6
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [6, 4, 5, 10, 15, 6, 6, 6] 26
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [0, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 2, 13, 14, 15, 16, 17, 18, 19, 20, 10] 48
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 1, 3] 32
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [11, 22, 33, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 55] 242
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 3, 5, 7, 9, 920, 12, 4, 14, 18, 9] 942
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [3, 1, 2, 3, 4, 5, 6, 7, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20] 38
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [122, 9, 4, 6, 10, 11, 32, 15, 13, 10, 9] 16
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [3, 7, 9, 3, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29] 1036
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [3, 5, 7, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7] 932
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556] 716
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [1, 3, 5, 9, 12, 15, 15, 1, 15] 0
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [0, 2, 4, 5, 6, 7, 2, 9, 6, 10, 11, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10, 17] 34
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [10, 2, 8, 10, 11, 13, 7, 2, 11] 14
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [16, 15, 6, 26, 10, 11, 13, 15, 11, 67, 13] 26
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 9, 17, 18, 20, 20, 9] 32
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 27, 7, 8, 187, 37] 166
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [3, 5, 7, 8, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9] 1050
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [3, 5, 7, 9, 2, 6, 187, 10, 556, 3, 187, 920, 42, 37, 30, 7, 8, 187, 7, 3] 936
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [0, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5] 950
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [3, 5, 7, 9, 2, 6, 187, 10, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7, 67] 28
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [8, 1, 5, 3, 8, 7, 6, 9, 12, 8] 8
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [9, 4, 6, 11, 11, 13, 15, 10] 14
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20] 80
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20] 30
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [3, 5, 4, 8, 1, 9, 10, 5, 10] 8
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [3, 5, 7, 9, 2, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9] 642
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [2, 4, 6, 13, 23, 187, 8, 10, 0, 14, 17, 18, 20, 22, 26, 24, 26, 28, 30, 8] 128
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [122, 9, 5, 6, 10, 11, 13, 15, 13, 13, 6, 13] 6
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [11, 22, 33, 54, 32, 44, 55, 66, 77, 66, 100, 44, 54] 296
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [3, 1, 2, 3, 3, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10] 60
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [3, 1, 2, 3, 4, 5, 6, 7, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 9, 17, 187, 20, 20] 36
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [3, 5, 4, 8, 8, 1, 9, 10, 5, 10] 28
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 555, 7, 8, 100] 712
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [52, 87, 31, 67, 556, 33, 3, 5, 99, 7, 52] 0
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [9, 4, 5, 7, 10, 11, 555, 13, 15] 4
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [3, 7, 8, 0, 9, 10, 5, 6, 8] 16
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [2, 8, 10, 11, 7, 1, 2, 9, 2] 8
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [1, 5, 3, 556, 8, 8, 1, 1, 26, 10, 44, 9, 2, 8] 582
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [3, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 9, 17, 18, 20, 20, 15] 48
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [3, 7, 9, 3, 101, 122, 6, 8, 10, 556, 100, 187, 920, 42, 29, 101] 728
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [3, 6, 4, 8, 1, 9, 5] 14
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [6, 4, 5, 10, 11, 555, 554, 15] 14
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16] 80
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [31, 8, 10, 11, 13, 2, 31] 10
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [4, 5, 4, 5, 10, 11, 15] 0
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 22] 264
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [11, 24, 32, 54, 44, 55, 66, 77, 88, 66, 28, 89, 100, 44, 22] 188
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [3, 5, 7, 2, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7, 7] 932
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [3, 5, 7, 9, 2, 6, 187, 10, 20, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7] 652
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [3, 5, 7, 9, 2, 6, 187, 10, 187, 20, 556, 3, 187, 12, 42, 37, 30, 7, 8, 187, 7] 48
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 3, 5, 7, 19, 9, 12, 15, 54, 15, 15, 7] 0
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [11, 33, 54, 44, 55, 66, 77, 26, 66, 100, 44, 33, 100, 100] 336
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [1, 3, 3, 7, 10, 1, 1] 0
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [3, 6, 4, 1, 9, 10, 5, 3] 16
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [6, 15, 4, 7, 26, 10, 11, 13, 15] 10
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [11, 22, 33, 44, 55, 77, 88, 66, 99, 100] 232
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 18, 29, 7, 8, 6, 100, 8, 5, 556] 716
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [3, 5, 7, 7, 16, 9, 0, 12, 15, 18] 30
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 42] 620
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [122, 9, 4, 6, 10, 123, 11, 13, 15, 13, 13] 6
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [16, 15, 6, 26, 10, 11, 13, 15, 10] 26
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 28, 6, 8, 187, 9] 1072
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [1, 5, 8, 7, 10, 6, 100, 9, 23, 2, 7, 7] 8
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [9, 4, 6, 11, 23, 13, 15, 10, 15] 14
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [3, 1, 2, 3, 100, 4, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 7] 84
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [2, 8, 10, 2, 11, 13, 2, 8] 18
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [3, 66, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20] 146
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 2] 108
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [3, 2, 8, 10, 11, 7, 1, 2, 2] 14
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [1, 7, 10, 1] 0
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [1, 3, 8, 1, 1, 26, 10, 44, 9, 2, 3] 72
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [122, 4, 6, 10, 11, 13, 15, 13, 6, 15] 14
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [6, 4, 5, 10, 11, 555, 14, 555] 14
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [9, 4, 5, 6, 9, 10, 11, 555, 13, 15] 20
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [2, 920, 7, 4, 8, 0, 9, 10, 5] 934
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [9, 4, 6, 11, 23, 13, 15, 10, 15, 11] 14
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [3, 5, 7, 9, 2, 8, 10, 556, 100, 187, 920, 42, 37, 28, 6, 8, 187, 9, 556, 2] 644
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [2, 10, 2, 11, 13, 2, 6] 12
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [4, 5, 10, 11, 15, 10] 10
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [9, 4, 5, 187, 10, 11, 555, 37, 13] 4
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [2, 8, 7, 10, 11, 7, 1, 2, 9, 2] 22
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [3, 5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8] 1032
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4] 144
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [55, 1, 7, 10, 10, 1, 1, 7] 10
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [9, 4, 6, 11, 23, 13, 15, 15] 4
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [2, 8, 10, 7, 52, 7] 8
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [16, 6, 26, 42, 11, 13, 15, 11] 48
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [1, 3, 5, 7, 9, 12, 15, 15, 1, 15, 9] 12
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [9, 4, 6, 10, 11, 13, 15, 10] 24
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 87, 14, 15, 16, 17, 18, 19, 20, 10] 98
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [3, 22, 1, 6, 7, 8, 1, 9, 9, 6, 23, 8, 1] 50
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 3, 13, 14, 15, 16, 17, 19, 20, 10, 17] 66
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [11, 22, 33, 54, 44, 55, 66, 77, 42, 66, 99, 100, 44, 55] 242
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [6, 4, 5, 11, 10, 11, 15] 4
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4] 110
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 54, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 3] 90
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1] 68
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, 3, 5, 12, 7, 9, 920, 12, 919, 15, 18, 920, 920] 944
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [3, 55, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1] 44
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14, 8] 36
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [1, 7, 10, 9, 1, 1] 0
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 7, 10, 7] 0
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [52, 87, 31, 67, 556, 33, 5, 99, 7, 52] 52
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [66, 3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 920, 42, 37, 27, 7, 8, 187, 37] 1486
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 16, 28] 128
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [11, 22, 33, 54, 44, 55, 66, 77, 66, 100, 44, 54, 55] 230
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 16, 12] 114
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 920, 9, 42, 37, 29, 7, 8] 570
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [5, 7, 9, 2, 6, 8, 10, 556, 102, 187, 920, 42, 18, 29, 7, 8, 6, 100, 8, 5, 556, 5] 716
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 6, 42, 13, 14, 15, 17, 18, 19, 10] 54
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [16, 15, 6, 26, 11, 13, 15, 10, 10] 36
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [12, 22, 33, 44, 55, 66, 87, 99, 100, 100] 232
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [3, 5, 7, 12, 9, 2, 6, 187, 10, 556, 3, 187, 23, 920, 42, 37, 30, 7, 8, 187, 7, 3] 1490
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [3, 5, 7, 9, 2, 6, 6, 8, 10, 556, 99, 187, 920, 42, 37, 29, 7, 8, 6, 100] 720
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [3, 5, 7, 9, 2, 122, 6, 8, 10, 100, 1, 187, 42, 37, 29] 230
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [3, 5, 7, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 6, 100, 8, 5, 556, 29] 1178
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [3, 5, 7, 9, 2, 122, 6, 8, 10, 88, 100, 187, 42, 37, 29, 29] 218
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [6, 15, 4, 7, 26, 10, 11, 15, 4] 10
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [2, 4, 6, 13, 23, 187, 8, 10, 0, 14, 17, 18, 20, 22, 26, 23, 26, 28, 30, 8] 104
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [3, 1, 2, 3, 4, 5, 6, 7, 122, 17, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20] 68
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [16, 6, 26, 10, 11, 13, 25, 15, 11] 16
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [9, 3, 6, 7, 4, 8, 1, 9, 5, 8, 6] 16
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16] 54
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [3, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 15] 50
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [11, 22, 32, 54, 44, 55, 66, 77, 88, 66, 99, 100, 44, 66] 308
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 5, 3, 8, 1, 26, 10, 44, 9, 2, 44] 80
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [4, 5, 10, 11, 10] 0
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [1, 3, 3, 7, 10, 1, 1, 3] 0
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7, 2] 112
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8] 716
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [122, 9, 4, 6, 10, 13, 15, 9] 6
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [55, 3, 1, 2, 3, 55, 4, 5, 7, 17, 8, 18, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 8, 3, 3, 99] 38
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [11, 22, 33, 54, 44, 55, 66, 66, 44, 54, 55, 66] 262
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [3, 1, 2, 3, 4, 5, 6, 1, 7, 17, 8, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 187, 10, 2] 18
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [2, 4, 8, 10, 11, 13, 15, 4] 18
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [1, 2, 3, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10] 34
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [3, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 19, 42, 37, 29, 7, 8, 6, 100, 2] 144
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 7, 8, 6] 1048
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [122, 9, 4, 6, 557, 13, 15, 13, 10] 6
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 42, 13, 14, 15, 17, 18, 19, 10, 17] 76
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [3, 6, 557, 4, 8, 1, 9, 10, 5, 10] 30
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [122, 9, 5, 6, 557, 13, 15, 13, 10] 6
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [11, 22, 33, 44, 55, 77, 88, 66, 99, 100, 44] 232
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [3, 5, 7, 11, 8, 2, 6, 8, 10, 556, 100, 187, 920, 37, 28, 6, 8, 187, 9] 572
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [122, 9, 4, 6, 10, 11, 15, 10] 16
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [3, 556, 6, 7, 4, 8, 1, 9, 10, 5, 7] 564
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [2, 4, 6, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4] 136
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 17] 80
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [16, 15, 4, 6, 26, 11, 13, 15, 11, 13] 6
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 30, 920, 42, 37, 29, 555, 23, 8, 100] 742
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [16, 122, 5, 7, 187, 11, 13, 2, 4, 6, 8, 12, 14, 12] 154
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [1, 3, 5, 7, 9, 12, 14, 15, 15, 14] 26
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7] 570
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [3, 1, 2, 3, 4, 5, 6, 7, 28, 17, 8, 9, 10, 23, 11, 13, 14, 15, 17, 18, 19, 20] 38
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [3, 3, 123, 7, 4, 8, 1, 9, 10, 5, 8, 4] 12
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [55, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 94
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [9, 4, 5, 6, 10, 11, 555, 13, 15, 9] 10
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [1, 10, 9, 1, 37] 10
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [3, 5, 7, 9, 2, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 920, 67, 920] 2882
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [3, 22, 1, 6, 7, 4, 8, 9, 9, 5, 23, 8, 1, 3] 40
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 13, 17, 18, 20] 78
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9] 6
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 42, 37, 29, 5, 42] 314
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [16, 44, 15, 4, 6, 26, 11, 13, 15, 16] 90
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 89, 17, 20, 20, 15, 9, 9, 9] 80
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [1, 3, 5, 7, 920, 12, 15, 18, 1] 30
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [30, 1, 5, 3, 52, 7, 10, 6, 9, 23, 2, 9] 6
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [1, 5, 8, 7, 10, 919, 100, 9, 23, 2, 7] 2
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [3, 6, 2, 7, 4, 8, 1, 9, 10, 88] 102
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [8, 122, 9, 4, 6, 10, 13, 15, 9] 136
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [4, 6, 11, 11, 15, 10] 16
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [11, 1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10] 32
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [7, 3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 10, 11, 12, 13, 14, 15, 16, 17, 18, 29, 19, 20, 16] 44
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [8, 1, 5, 6, 3, 8, 7, 6, 9, 2, 8] 22
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [4, 5, 555, 4, 5, 100, 10, 11, 15] 104
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [2, 4, 6, 8, 10, 12, 14, 16, 20, 22, 24, 26, 28, 30] 118
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [3, 1, 2, 3, 4, 5, 6, 7, 18, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20] 56
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [5, 6, 4, 5, 7, 10, 11, 15, 5] 16
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 3, 5, 7, 9, 1, 12, 4, 14, 18, 9] 22
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [3, 8, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15] 86
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [4, 6, 11, 11, 15, 10, 11, 11] 16
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [9, 4, 5, 5, 12, 11, 555, 10, 13, 15, 5] 14
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [1, 3, 5, 29, 7, 9, 11, 13, 2, 4, 6, 8, 8, 10, 12, 14] 36
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 18] 66
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [1, 3, 5, 7, 19, 9, 12, 15, 18, 15, 15, 3] 0
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [3, 6, 7, 4, 8, 1, 9, 10, 5, 3] 20
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [3, 5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 44, 8, 187] 614
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [1, 3, 5, 4, 7, 19, 9, 12, 15, 54, 15, 15, 7] 70
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 42, 13, 14, 15, 16, 17, 18, 19, 20, 10, 42] 52
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [27, 11, 22, 33, 44, 55, 14, 66, 77, 88, 99, 100, 99] 254
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [4, 5, 11, 10, 11, 11] 10
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [3, 5, 7, 6, 187, 8, 10, 556, 3, 187, 920, 42, 37, 29, 7, 8, 187, 7, 7] 620
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 2, 28, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 8, 13] 114
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [3, 22, 6, 7, 4, 8, 9, 9, 5, 23, 8, 9, 3] 30
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [3, 1, 2, 3, 4, 5, 6, 7, 18, 8, 9, 10, 11, 13, 14, 15, 17, 18, 19, 20, 1] 56
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [3, 22, 1, 6, 7, 4, 8, 1, 9, 9, 5, 23, 8, 0, 1, 3] 32
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [9, 4, 5, 5, 12, 11, 555, 10, 13, 15, 5, 13] 14
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [5, 6, 4, 5, 7, 10, 11, 5] 16
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [3, 1, 2, 3, 4, 5, 6, 7, 28, 17, 8, 9, 10, 23, 11, 13, 14, 15, 17, 18, 19, 20, 18] 38
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [3, 1, 2, 8, 3, 4, 5, 6, 7, 17, 8, 9, 10, 18, 12, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 17] 56
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [3, 22, 1, 6, 7, 8, 9, 9, 6, 23, 8, 1] 36
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [3, 1, 2, 3, 3, 5, 6, 98, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 5, 19, 20, 10, 20] 154
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 5, 3, 8, 1, 26, 10, 44, 9, 2, 44, 1, 8] 80
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [5, 7, 9, 2, 6, 3, 8, 10, 556, 100, 187, 42, 37, 29, 7, 8, 3] 162
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [122, 9, 5, 123, 10, 11, 13, 15, 13, 13, 6, 13] 0
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 29, 7, 8, 6, 100, 8, 5] 1044
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [6, 4, 5, 15, 10, 11, 14, 555] 4
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 32, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 556] 1506
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [9, 4, 5, 5, 33, 10, 11, 555, 13, 15] 14
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [22, 33, 44, 55, 66, 77, 88, 99, 100] 0
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [6, 15, 4, 7, 26, 10, 11, 25, 13, 15] 10
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [3, 8, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 20, 10, 17, 18, 20, 20, 15] 82
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [920, 7, 4, 8, 0, 9, 10, 5] 8
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [3, 1, 101, 3, 4, 5, 6, 7, 17, 8, 14, 11, 11, 12, 13, 14, 15, 919, 17, 18, 19, 20, 10, 16] 88
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [77, 5, 6, 5, 7, 10, 11] 10
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [1, 3, 5, 7, 920, 12, 18, 1, 7] 12
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [122, 9, 6, 10, 11, 13, 15, 13, 10, 10] 20
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [1, 30, 1, 5, 3, 8, 7, 10, 6, 9, 23, 2, 9] 50
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [9, 4, 5, 12, 19, 11, 555, 37, 13, 15] 16
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 1] 48
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [2, 5, 8, 7, 10, 6, 9, 23, 2, 100] 106
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [122, 9, 6, 10, 11, 13, 15, 10] 20
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [3, 22, 6, 7, 4, 8, 9, 9, 5, 23, 8, 9, 3, 9] 30
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [16, 6, 15, 26, 4, 7, 26, 10, 11, 13, 15] 42
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 3, 5, 7, 9, 1, 12, 4, 14, 9] 4
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [2, 4, 6, 13, 187, 919, 8, 10, 12, 14, 17, 18, 44, 20, 22, 26, 24, 26, 28, 30] 148
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [122, 9, 4, 6, 10, 11, 13, 15, 13, 13, 6, 122] 128
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [1, 3, 5, 7, 9, 12, 15, 15, 1, 15, 19] 12
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [3, 8, 17, 2, 557, 4, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15, 11] 56
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [5, 3, 8, 7, 10, 6, 9, 24] 30
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [3, 5, 7, 9, 2, 6, 8, 10, 556, 101, 187, 920, 42, 37, 29, 7, 8, 6, 100, 8, 5, 9, 9] 950
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [2, 10, 2, 11, 13, 54, 2, 6] 70
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [3, 2, 27, 10, 11, 7, 1, 2, 2] 14
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [11, 33, 54, 44, 55, 77, 88, 66, 100, 44] 154
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [11, 67, 22, 33, 44, 2, 55, 66, 88, 8, 100, 100, 55, 88, 67] 264
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 14, 15, 16, 17, 18, 33, 20, 10, 8, 13] 114
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [1, 3, 7, 9, 12, 15, 18] 0
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [3, 6, 7, 4, 8, 1, 8, 3, 10, 5, 10, 102, 5, 5] 112
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4] 14
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [1, 5, 8, 8, 10, 6, 9, 23, 2, 7] 14
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 2, 3, 4, 5, 6, 7, 9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17] 102
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [6, 4, 5, 555, 10, 15, 6, 6, 6, 6] 16
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [3, 1, 2, 3, 4, 5, 67, 6, 7, 8, 9, 10, 11, 12, 17, 14, 15, 16, 9, 17, 18, 20, 20, 15, 16] 86
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [4, 5, 5, 12, 11, 555, 10, 13, 15, 5] 12
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [16, 0, 1, 15, 11, 6, 26, 10, 13, 11, 15] 16
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [3, 55, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 16, 9, 17, 20, 20, 15, 9, 9, 1] 60
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [16, 44, 16, 4, 6, 26, 11, 13, 15] 74
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [2, 8, 11, 12, 11, 13, 7, 2] 22
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [55, 2, 3, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 5, 3, 13, 15, 16, 17, 18, 19, 20, 10, 18] 98
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [1, 2, 3, 4, 5, 6, 7, 13, 9, 11, 12, 42, 13, 14, 15, 17, 19, 10, 19] 78
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [3, 5, 7, 9, 2, 6, 8, 10, 26, 556, 100, 187, 920, 42, 37, 29, 7, 8, 6, 100, 187] 722
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [1, 3, 5, 17, 9, 920, 12, 15, 18] 920
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [1, 3, 8, 8, 1, 1, 26, 10, 45, 9, 2] 18
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [4, 5, 10, 11, 15, 1, 6] 0
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [11, 24, 32, 54, 44, 55, 66, 77, 43, 88, 66, 28, 89, 100, 44, 22] 316
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [0, 2, 3, 4, 6, 6, 7, 8, 9, 6, 10, 11, 12, 12, 3, 17, 14, 15, 16, 17, 18, 19, 20, 10] 48
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [3, 1, 2, 3, 100, 5, 6, 7, 17, 8, 9, 10, 11, 12, 17, 14, 14, 16, 9, 17, 18, 20, 20] 80
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [16, 6, 15, 4, 6, 26, 11, 13, 15] 36
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [2, 3, 4, 7, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 4] 104
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [1, 2, 3, 4, 5, 6, 7, 8, 9, 37, 10, 11, 12, 54, 3, 13, 14, 20, 15, 16, 17, 18, 19, 20, 10, 3] 148
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [3, 1, 2, 7, 3, 4, 5, 6, 7, 17, 8, 9, 10, 10, 12, 13, 14, 15, 16, 99, 18, 19, 20, 3, 3, 12] 32
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [16, 1, 15, 6, 26, 10, 11, 13, 11] 16
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [3, 1, 2, 3, 3, 6, 7, 17, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 10, 3, 2] 60
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [1, 4, 3, 8, 7] 12
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [1, 45, 8, 7, 6, 26, 9, 2, 26] 28
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [11, 22, 33, 54, 32, 44, 55, 66, 77, 66, 100, 44, 54, 44] 340
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [3, 5, 9, 2, 6, 3, 8, 10, 556, 100, 187, 37, 29, 7, 8, 6] 118
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [1, 2, 28, 4, 5, 6, 7, 8, 9, 6, 10, 11, 12, 12, 13, 6, 15, 16, 17, 18, 19, 20, 10, 8, 13, 18] 124
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [3, 5, 99, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 9, 29] 728
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 3, 5, 7, 9, 12, 15, 18, 15, 15, 18] 30
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [3, 8, 2, 557, 4, 5, 6, 43, 17, 8, 9, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15] 86
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [2, 0, 20, 3, 8, 7, 6, 9, 1, 2] 2
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [3, 1, 2, 3, 4, 5, 6, 7, 17, 8, 9, 10, 77, 11, 12, 5, 17, 14, 15, 16, 9, 17, 20, 20, 15, 9, 9, 1, 9] 68
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [3, 7, 4, 8, 1, 9, 10, 5, 3] 8
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [1, 3, 5, 7, 9, 12, 15, 15, 15] 12
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [16, 122, 5, 7, 187, 16, 11, 13, 2, 4, 6, 8, 10, 12, 14] 162
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [1, 3, 5, 7, 9, 11, 15, 15, 1] 0
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [3, 8, 2, 557, 4, 5, 6, 43, 17, 8, 3, 10, 11, 12, 17, 15, 16, 10, 17, 18, 20, 20, 15, 20] 106
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [16, 14, 4, 6, 26, 10, 11, 122, 15, 26] 178
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [55, 3, 1, 17, 2, 3, 4, 5, 7, 17, 8, 18, 10, 10, 11, 13, 14, 15, 16, 99, 18, 19, 20, 8, 3, 3, 99, 19] 36
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [6, 15, 4, 7, 37, 26, 10, 11, 25, 13, 15] 26
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [2, 4, 6, 42, 8, 10, 14, 16, 18, 20, 22, 24, 26, 28, 30, 28, 14, 4] 176
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [1, 2, 3, 4, 5, 7, 8, 9, 6, 7, 11, 12, 12, 3, 13, 14, 15, 16, 17, 18, 19, 20, 10, 17, 7] 86
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [122, 122, 4, 6, 557, 13, 15, 13, 10] 128
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [12, 22, 33, 44, 55, 66, 43, 87, 99, 100, 100] 232
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [4] 0
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [1] 0
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [2, 1] 0
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [1, 2] 2
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [2, 4, 6] 4
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [3, 7, 9, 11, 15, 23] 0
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [3, 5, 100, 7, 9, 12, 15, 18] 30
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [11, 22, 33, 66, 44, 67, 77, 88, 99, 100] 276
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [2, 4, 6, 6, 10, 11, 13] 10
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13] 110
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30] 142
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16] 142
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30] 112
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [2, 4, 6, 19, 8, 10, 11, 13, 15] 14
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [11, 22, 33, 44, 55, 66, 77, 88, 99, 44] 264
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [3, 6, 2, 7, 4, 8, 1, 9, 10] 14
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1, 3, 5, 1, 9, 12, 15, 18] 30
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [13, 3, 5, 1, 9, 12, 15] 12
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [3, 5, 100, 7, 9, 12, 18] 12
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [11, 22, 33, 44, 55, 66, 77, 88, 99, 99] 220
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6] 118
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [11, 22, 33, 44, 66, 67, 77, 88, 99, 100] 254
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 138
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [1, 3, 5, 7, 9, 11, 13, 2, 4, 6, 8, 10, 14, 11] 18
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100] 252
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [11, 22, 33, 66, 67, 77, 88, 99, 100] 88
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4] 118
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 24, 26, 28, 30] 92
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [11, 22, 33, 66, 68, 67, 77, 88, 99, 100] 276
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [2, 4, 6, 8, 10, 12, 16, 18, 20, 22, 24, 26, 28, 30, 30] 120
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [2, 4, 6, 8, 10, 19, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16] 138
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [11, 22, 33, 66, 68, 67, 77, 88, 98, 100] 276
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [1, 2, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 48
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [11, 22, 33, 66, 44, 67, 77, 88, 37, 100] 276
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [2, 4, 12, 6, 8, 10, 11, 13, 15] 20
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [11, 22, 33, 44, 55, 65, 77, 88, 99, 99, 11] 154
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [3, 5, 7, 9, 12, 18] 18
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [3, 5, 100, 7, 8, 101, 12, 15, 18, 15] 0
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [1, 4, 3, 8, 16, 7, 10, 14] 26
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [11, 22, 33, 66, 68, 67, 77, 98, 100, 98] 284
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [11, 22, 33, 66, 44, 67, 77, 88, 99] 176
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [23, 11, 22, 33, 66, 68, 67, 77, 88, 98, 100, 100] 266
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [11, 22, 33, 66, 44, 66, 77, 88, 37, 100] 342
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [11, 22, 33, 66, 68, 67, 77, 99, 100] 88
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [11, 8, 33, 66, 67, 77, 88, 99, 100] 74
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [3, 5, 7, 9, 2, 122, 6, 7, 10, 556, 100, 187, 920, 42, 37, 29] 720
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 4, 3, 8, 16, 7, 10, 14, 16] 26
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14] 28
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [2, 4, 7, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30] 112
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [1, 4, 3, 8, 16, 7, 10, 14, 1, 16, 1] 42
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [22, 33, 44, 55, 66, 77, 88, 99, 44, 22] 22
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 1] 138
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 4, 3, 8, 16, 7, 10, 14, 8, 17] 26
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 9] 28
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19, 20] 62
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [2, 4, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 26, 28, 30] 138
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [1, 2, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20] 68
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [1, 4, 3, 8, 1, 16, 7, 9, 14, 8, 17, 7] 36
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [11, 8, 33, 66, 67, 77, 88, 99, 100, 87] 74
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [3, 6, 2, 7, 4, 8, 1, 9, 5] 14
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [3, 5, 101, 7, 9, 12, 18] 12
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [11, 22, 33, 10, 66, 67, 77, 88, 99, 100] 220
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [11, 22, 33, 66, 68, 67, 77, 920, 88, 99, 100] 1008
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 100] 96
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 4] 146
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19, 20, 19] 62
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [3, 6, 2, 7, 8, 1, 9, 10] 16
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [55, 11, 22, 33, 44, 55, 66, 77, 88, 99, 99] 0
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 19, 12, 14] 26
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [2, 4, 6, 8, 10, 16, 18, 20, 22, 24, 26, 28, 12, 30, 30] 130
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [11, 22, 33, 10, 44, 55, 88, 77, 88, 99, 10, 100] 132
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [3, 6, 2, 7, 4, 8, 1, 9, 10, 3] 14
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [3, 5, 100, 7, 9, 12, 6] 12
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [2, 4, 6, 8, 10, 13, 15] 12
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4] 120
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [11, 22, 33, 10, 44, 55, 88, 7, 77, 88, 99, 10, 100] 130
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 12] 142
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4, 18] 138
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 6] 142
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [1, 55, 2, 55, 3, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 12] 78
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77] 74
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [3, 6, 2, 7, 4, 1, 9, 10] 16
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [11, 22, 33, 67, 77, 88, 99, 100] 210
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [2, 4, 6, 19, 8, 10, 11, 13, 15, 4, 4] 18
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [1, 2, 3, 4, 5, 6, 7, 8, 5, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 12, 20] 102
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [2, 4, 6, 11, 17, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6] 118
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [65, 3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29] 1038
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [11, 33, 66, 67, 77, 88, 99, 100] 188
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [11, 8, 33, 66, 67, 77, 88, 100, 77] 174
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [23, 11, 22, 33, 66, 37, 12, 67, 77, 88, 98, 100, 100, 11] 188
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [11, 22, 33, 44, 66, 67, 77, 88, 99, 100, 66] 254
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [11, 22, 2, 33, 67, 77, 88, 99, 100] 22
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 14] 28
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [65, 3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 920, 42, 37, 29] 606
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [3, 5, 7, 9, 2, 122, 6, 7, 10, 556, 100, 187, 920, 42, 37, 122, 29] 842
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [3, 5, 28, 101, 23, 7, 9, 12, 18] 12
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [1, 2, 3, 4, 5, 6, 7, 5, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 12, 20] 32
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [3, 6, 2, 7, 4, 8, 1, 10, 3] 24
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 4] 146
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [22, 33, 69, 66, 68, 67, 77, 920, 99, 100] 1086
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [11, 22, 44, 55, 66, 77, 88, 99, 100] 22
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 24, 26, 28, 30, 16, 18] 108
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [3, 5, 100, 6, 9, 12, 6] 18
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [11, 22, 33, 68, 67, 77, 88, 98, 100] 188
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [1, 2, 3, 4, 5, 6, 3, 26, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13] 128
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [3, 2, 7, 4, 1, 9, 10] 6
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 2, 99, 44, 99] 188
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18] 138
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [1, 4, 3, 8, 16, 7, 10, 14, 8, 7, 67, 8] 34
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [3, 6, 24, 7, 4, 8, 1, 9, 10] 14
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6] 94
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 10] 262
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [1, 2, 3, 4, 5, 42, 67, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18] 66
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [11, 22, 33, 100, 55, 66, 77, 88, 99, 44] 320
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [3, 5, 100, 77, 9, 12, 18] 12
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 31, 16, 4] 116
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [2, 4, 556, 6, 8, 10, 11, 13, 15] 20
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 100] 74
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [3, 6, 4, 2, 7, 4, 8, 1, 9, 5] 12
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [1, 29, 3, 8, 16, 7, 10, 14] 22
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [11, 22, 33, 12, 44, 54, 14, 66, 77, 88, 2, 99, 44, 99] 242
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [3, 6, 2, 7, 19, 8, 1, 9, 5] 14
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [1, 4, 3, 8, 16, 7, 10] 12
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [1, 4, 3, 8, 16, 7, 10, 14, 7, 7, 67, 8] 34
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [11, 22, 33, 78, 44, 55, 66, 77, 88, 99, 44] 100
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [2, 6, 6, 10, 11, 13] 16
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [11, 22, 33, 44, 66, 67, 77, 99, 100, 66] 132
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 2, 99, 44] 188
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 100, 67] 96
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [11, 22, 9, 33, 66, 67, 77, 88, 99, 100] 210
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [11, 22, 33, 68, 67, 77, 88, 99, 100] 90
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [3, 6, 2, 7, 8, 9, 10] 6
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [3, 5, 7, 9, 12, 18, 12] 18
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 67, 15, 16, 17, 18, 19, 20, 1, 10] 84
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [11, 22, 33, 55, 65, 88, 99, 99, 11] 110
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [2, 4, 8, 10, 12, 16, 14, 18, 20, 22, 24, 26, 28, 30, 30, 16, 22] 142
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [11, 22, 33, 10, 44, 55, 88, 77, 88, 24, 10, 100] 156
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [11, 22, 68, 67, 77, 88, 98, 100] 210
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2] 66
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [1, 4, 3, 8, 16, 7, 10, 8, 14, 16] 36
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [78, 11, 22, 33, 66, 68, 67, 77, 98, 100] 168
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 33] 252
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [11, 22, 33, 44, 55, 77, 88, 99, 10, 100, 33] 166
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [187, 1, 2, 3, 4, 24, 5, 42, 7, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2] 76
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [13, 3, 5, 1, 9, 1, 12, 15] 0
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [187, 1, 2, 18, 4, 4, 24, 5, 42, 7, 187, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2] 32
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [11, 22, 33, 10, 44, 55, 88, 7, 77, 88, 99, 100] 220
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 28] 756
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [3, 7, 4, 1, 9, 10] 10
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [1, 5, 3, 8, 7, 10, 6, 9, 23] 18
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [11, 22, 44, 55, 66, 77, 88, 99, 100, 77] 22
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [11, 22, 33, 10, 66, 67, 77, 88, 99, 100, 77] 220
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 5] 728
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 187, 29] 728
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16] 114
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [3, 5, 100, 7, 9, 12, 15, 33] 12
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [3, 6, 2, 6, 7, 4, 8, 1, 10, 3] 16
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [187, 1, 2, 18, 4, 4, 24, 5, 42, 7, 187, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 3, 2, 17, 18] 32
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [11, 8, 33, 66, 66, 77, 67, 88, 99, 100] 262
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [78, 3, 5, 100, 7, 9, 12, 15, 18] 100
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [2, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 26, 28, 30, 17] 108
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [2, 4, 6, 8, 10, 12, 16, 18, 20, 22, 24, 26, 28, 30, 30, 30] 150
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [3, 69, 2, 7, 4, 8, 1, 9, 10, 3] 8
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [11, 22, 33, 66, 67, 77, 88, 99, 101] 88
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [3, 6, 2, 7, 8, 920, 9, 10] 936
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [11, 22, 33, 55, 65, 88, 99, 99, 10] 110
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [11, 22, 33, 10, 44, 55, 88, 7, 77, 99, 10, 100, 100] 132
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [2, 4, 8, 10, 12, 16, 14, 18, 101, 22, 24, 26, 28, 30, 30, 16, 22] 142
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [2, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 23, 13, 28, 6] 64
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [1, 3, 5, 7, 9, 11, 13, 2, 3, 6, 8, 13, 10, 14, 11] 22
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [88, 6, 2, 7, 19, 8, 1, 9, 5, 9] 14
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [11, 22, 33, 44, 65, 77, 88, 99, 99, 11] 66
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [22, 11, 22, 33, 10, 44, 55, 88, 77, 88, 99, 10, 100, 100] 330
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [13, 78, 3, 5, 1, 9, 1, 12, 15] 90
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [3, 5, 100, 55, 98, 7, 9, 12, 6] 12
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6] 74
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 2] 728
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 37, 3, 2] 68
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [78, 67, 11, 22, 33, 66, 68, 67, 77, 98, 100] 186
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 138
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [1, 3, 5, 7, 9, 12, 15, 18, 15] 30
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [3, 6, 2, 6, 7, 4, 8, 1, 10, 3, 6] 16
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [11, 22, 33, 12, 44, 55, 14, 66, 77, 88, 3, 99, 44, 5, 88] 188
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [22, 33, 44, 55, 66, 77, 88, 99, 44, 22, 77] 22
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [13, 5, 8, 9, 12, 15] 0
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6, 23, 10, 14] 88
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77] 22
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [22, 33, 44, 55, 66, 77, 100, 88, 99, 44, 22, 77] 132
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [11, 22, 33, 44, 68, 77, 99, 100, 66] 166
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [2, 4, 6, 88, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16] 194
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [2, 4, 8, 10, 12, 16, 14, 18, 101, 22, 24, 26, 28, 30, 16, 22] 148
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [11, 8, 33, 66, 66, 10, 77, 67, 88, 99, 100] 84
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [1, 15, 4, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 13, 20, 19] 62
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [22, 33, 69, 66, 68, 67, 101, 77, 920, 99, 18, 66, 67] 132
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66] 174
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [2, 4, 6, 8, 10, 11, 11, 15] 12
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [11, 22, 33, 44, 66, 8, 67, 4, 77, 88, 99, 100] 266
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [11, 22, 33, 44, 66, 22, 67, 77, 88, 99, 100, 77] 88
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 12, 14, 9] 26
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [2, 6, 11, 17, 8, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6] 120
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [11, 22, 33, 44, 55, 88, 77, 88, 99, 10, 100, 10, 88] 262
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [11, 22, 34, 66, 44, 67, 77, 88, 99, 100] 276
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [11, 33, 2, 66, 1, 88, 99] 154
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [1, 2, 16, 7, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13] 110
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [11, 8, 89, 33, 66, 67, 77, 88, 99, 100] 196
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [13, 5, 26, 8, 9, 12, 37] 20
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [1, 5, 1, 9, 12, 15, 18, 5] 0
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [3, 6, 2, 7, 4, 8, 1, 9, 5, 7] 14
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [11, 22, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 99] 286
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [23, 11, 22, 33, 66, 68, 67, 77, 88, 98, 100, 100, 68, 23] 266
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [11, 8, 89, 33, 66, 67, 88, 99, 100] 8
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [1, 2, 3, 4, 5, 42, 7, 7, 556, 42, 10, 11, 12, 13, 14, 15, 16, 17, 31, 19, 20] 90
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [5, 1, 2, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18] 80
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [3, 6, 2, 7, 4, 8, 1, 0, 9, 5] 14
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [1, 3, 8, 7, 10, 23] 0
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [2, 4, 6, 8, 10, 11, 11, 15, 8, 4] 16
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [88, 6, 2, 7, 19, 1, 67, 9, 5, 9] 6
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 100, 66] 274
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [8, 4, 12, 6, 13, 8, 10, 12, 13, 15] 30
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [78, 11, 22, 33, 66, 68, 67, 77, 100] 68
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 6
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [3, 5, 100, 77, 54, 9, 12, 18] 18
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [11, 8, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 100, 66] 404
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [11, 22, 33, 66, 67, 77, 68, 88, 99, 101] 176
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [2, 6, 10, 11, 13] 6
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [22, 44, 55, 66, 77, 100, 88, 99, 44, 22, 77] 232
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [11, 22, 32, 68, 67, 77, 88, 98, 100] 188
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [11, 21, 33, 44, 55, 89, 77, 88, 99, 10, 100] 142
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [11, 8, 76, 33, 66, 67, 88, 99, 100, 77, 76, 100, 66] 108
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [1, 3, 5, 6, 7, 9, 8, 11, 13, 4, 6, 20, 9, 12, 14, 9] 42
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 2] 1040
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 37, 3, 2, 5, 20, 18] 88
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [34, 1, 2, 4, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 15] 46
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [22, 44, 55, 66, 77, 100, 88, 99, 44, 22, 37] 232
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [23, 11, 22, 33, 66, 37, 67, 77, 88, 98, 100, 100, 11, 77] 198
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [11, 22, 21, 33, 68, 67, 77, 88, 98, 100] 210
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [78, 67, 11, 22, 33, 66, 68, 77, 98, 100] 188
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [11, 22, 33, 44, 54, 66, 68, 88, 99, 44] 264
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 67, 65] 96
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [11, 8, 89, 33, 66, 67, 77, 88, 99, 100, 33] 196
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [11, 22, 44, 55, 66, 77, 88, 99, 100, 78, 77, 88, 100] 188
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [2, 4, 6, 88, 10, 12, 14, 16, 15, 20, 22, 24, 28, 30, 16, 16, 24] 210
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [3, 5, 7, 9, 2, 122, 7, 10, 556, 187, 920, 42, 37, 122, 29] 296
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 99, 100] 32
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [2, 6, 6, 10, 11, 13, 13] 16
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [11, 11, 22, 33, 66, 67, 77, 68, 88, 99, 101] 68
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [11, 22, 33, 10, 0, 55, 88, 21, 7, 77, 88, 99, 100] 32
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [11, 68, 34, 66, 44, 67, 77, 88, 99, 100] 322
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [3, 6, 2, 7, 8, 6, 920, 9, 10] 12
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [2, 6, 5, 10, 11, 13] 16
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [1, 2, 3, 4, 5, 42, 16, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 48
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [2, 4, 6, 8, 10, 12, 14, 16, 18, 37, 22, 37, 24, 26, 28, 30, 16, 18] 114
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [21, 22, 33, 55, 65, 88, 99, 99, 11] 110
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 3, 100, 187, 920, 42, 37, 29, 2] 1708
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20] 100
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [2, 4, 6, 28, 8, 13, 10, 11, 13, 15] 32
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [11, 22, 33, 44, 54, 14, 66, 77, 88, 99, 44, 99] 80
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [1, 3, 5, 7, 17, 9, 8, 11, 13, 4, 88, 8, 9, 12, 14, 9] 24
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [11, 8, 30, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 66] 240
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [3, 556, 2, 7, 8, 9, 10, 3] 556
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [11, 22, 33, 66, 68, 67, 77, 920, 88, 99, 100, 99] 1008
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77, 77] 22
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [11, 8, 33, 66, 67, 77, 88, 100, 77, 67] 174
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [11, 22, 44, 55, 66, 77, 88, 99, 100, 11] 22
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [11, 22, 44, 55, 66, 1, 88, 99, 100, 77] 22
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 11, 13, 14, 16, 18, 19, 20] 110
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [1, 2, 3, 4, 5, 7, 8, 22, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 28
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [1, 4, 3, 8, 16, 7, 10, 14, 16, 7] 26
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [3, 5, 55, 98, 7, 9, 12, 6, 12] 104
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [101, 11, 8, 33, 66, 66, 10, 77, 67, 88, 99, 100, 66] 254
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 26, 28, 30, 17] 112
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [3, 100, 55, 98, 7, 9, 12, 6, 3] 204
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66] 338
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [11, 22, 33, 6, 66, 68, 67, 77, 88, 100, 67] 196
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [1, 4, 3, 8, 20, 16, 7, 10, 14, 8, 7, 67, 7] 46
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [11, 8, 89, 33, 66, 67, 77, 88, 99, 100, 8] 196
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 76, 100, 66, 88] 262
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [55, 11, 22, 68, 33, 45, 66, 77, 88, 99, 99] 68
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [2, 4, 7, 17, 10, 8, 10, 12, 14, 42, 18, 20, 17, 24, 25, 28, 30] 138
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [3, 33, 5, 7, 9, 122, 6, 19, 7, 10, 556, 100, 187, 920, 42, 37, 29, 10] 1162
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [1, 4, 3, 8, 16, 7, 10, 14, 8, 17, 8] 26
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [11, 10, 76, 33, 44, 55, 88, 33, 77, 88, 99, 10, 100] 108
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [11, 22, 33, 6, 66, 68, 67, 77, 88, 99, 65, 100] 196
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [2, 6, 11, 17, 8, 8, 10, 12, 14, 16, 18, 20, 17, 54, 24, 13, 28, 29, 6] 116
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [78, 11, 22, 34, 66, 68, 67, 77, 98, 100] 202
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [11, 22, 33, 66, 44, 67, 77, 66, 88, 99] 154
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [1, 4, 3, 8, 16, 7, 10, 14, 16, 7, 16, 8] 34
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [3, 6, 28, 9, 7, 19, 8, 1, 9, 5] 6
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [3, 5, 28, 101, 23, 7, 9, 12, 18, 28] 40
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [1, 3, 5, 7, 17, 9, 8, 11, 13, 4, 88, 8, 9, 12, 14, 9, 17] 24
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30, 16, 12] 154
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [11, 22, 3, 44, 55, 66, 88, 0, 100, 77] 132
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 100] 132
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [17, 33, 2, 66, 1, 88] 154
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [8, 4, 12, 6, 13, 8, 10, 8, 13, 15] 26
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [88, 6, 2, 7, 19, 8, 1, 9, 5, 9, 1] 14
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [11, 8, 33, 66, 66, 77, 88, 99, 100, 66] 140
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [2, 4, 6, 19, 8, 10, 11, 13, 15, 4, 4, 8, 15] 26
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [11, 22, 44, 55, 66, 77, 87, 99, 100, 77] 22
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [11, 22, 33, 44, 68, 77, 920, 100, 66] 166
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [1, 4, 3, 8, 16, 7, 10, 16] 28
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [11, 22, 98, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 99] 80
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [3, 556, 2, 7, 8, 9, 31, 10, 3, 556] 1122
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [3, 28, 5, 7, 9, 2, 122, 6, 8, 10, 556, 3, 100, 187, 920, 42, 37, 29, 2] 88
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [2, 4, 6, 19, 8, 37, 11, 13, 22] 4
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [2, 4, 6, 8, 10, 8, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 30] 130
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [65, 3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 26, 37, 29] 1038
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [11, 22, 33, 10, 55, 88, 7, 77, 99, 10, 100, 100] 230
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [11, 22, 16, 55, 66, 77, 88, 99, 100] 22
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [11, 22, 33, 100, 55, 66, 77, 88, 99, 44, 22] 320
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [11, 8, 33, 66, 77, 88, 99, 100, 87] 262
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [11, 22, 101, 10, 44, 55, 88, 21, 7, 77, 88, 100] 132
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [11, 22, 33, 78, 44, 55, 66, 77, 88, 99, 44, 55] 100
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [11, 22, 44, 55, 66, 77, 88, 99, 100, 11, 11] 22
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [3, 5, 7, 9, 2, 122, 7, 10, 556, 187, 920, 42, 122, 29] 174
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [11, 22, 33, 66, 44, 66, 77, 88, 36, 100] 342
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [11, 22, 33, 44, 68, 77, 921, 100, 66, 100] 266
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [11, 8, 89, 33, 66, 67, 88, 99, 100, 88, 100] 96
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [3, 6, 2, 7, 7, 19, 8, 1, 9, 5, 6] 6
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 7, 76, 100, 66, 7] 338
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [3, 6, 2, 7, 4, 8, 1, 9, 10, 3, 3] 14
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [12, 11, 33, 66, 67, 77, 88, 99, 100] 66
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [8, 33, 66, 66, 77, 67, 88, 22, 100] 88
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [11, 22, 33, 6, 66, 67, 68, 67, 77, 88, 99, 65, 100] 116
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [11, 22, 101, 10, 44, 55, 88, 21, 7, 77, 88, 100, 7] 132
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [3, 5, 7, 9, 101, 2, 122, 6, 8, 10, 556, 100, 187, 920, 41, 37, 29, 5] 1038
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [11, 8, 33, 66, 67, 77, 88, 99, 100, 77, 77, 100, 66, 100, 66] 274
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [2, 4, 55, 88, 10, 12, 14, 16, 18, 20, 22, 24, 28, 30, 16, 28] 222
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [11, 11, 22, 33, 66, 66, 77, 68, 88, 99, 101] 134
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [3, 5, 7, 9, 101, 2, 122, 6, 8, 10, 556, 100, 187, 920, 41, 37, 29, 5, 187] 1038
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [3, 6, 24, 7, 4, 8, 0, 9, 10] 14
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [11, 67, 68, 34, 66, 44, 67, 77, 88, 99] 78
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [3, 6, 2, 7, 4, 8, 1, 9, 10, 2] 16
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [3, 6, 24, 7, 4, 8, 1, 10, 10, 4] 28
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [11, 22, 44, 55, 66, 77, 88, 99, 100, 77, 77, 77, 44] 22
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [11, 23, 36, 32, 68, 67, 77, 88, 98, 100] 220
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [3, 101, 7, 9, 12, 18] 18
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [1, 2, 3, 4, 5, 42, 7, 7, 556, 42, 10, 11, 12, 13, 14, 15, 16, 17, 31, 19, 20, 42] 132
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [11, 22, 33, 44, 68, 77, 100, 66, 100] 132
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [2, 4, 6, 8, 1, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 31, 16, 41] 112
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [11, 8, 30, 66, 67, 77, 88, 77, 99, 100, 77, 76, 100, 66, 66] 316
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [2, 4, 6, 17, 10, 8, 10, 14, 16, 18, 20, 17, 23, 13, 28, 30, 6, 23, 10, 15] 74
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [1, 2, 3, 4, 5, 42, 7, 7, 42, 29, 10, 11, 11, 13, 14, 16, 18, 19, 20] 64
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [4, 6, 88, 10, 12, 14, 16, 15, 20, 22, 24, 28, 30, 16, 16, 24] 120
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [1, 2, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 17, 20] 118
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [11, 33, 67, 77, 88, 99, 100] 0
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [1, 4, 3, 8, 7, 10, 14, 16, 7, 16, 8] 54
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [11, 8, 33, 66, 66, 77, 67, 88, 3, 99, 100] 162
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [11, 22, 33, 10, 32, 0, 55, 88, 21, 7, 77, 88, 99, 12, 100] 220
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [3, 5, 100, 54, 101, 9, 12, 15, 18] 54
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [23, 11, 22, 33, 100, 55, 66, 77, 88, 99, 44] 0
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [5, 1, 2, 3, 4, 5, 42, 7, 7, 9, 11, 12, 69, 12, 14, 15, 16, 17, 18, 19, 20, 18] 42
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [11, 22, 98, 33, 12, 44, 54, 14, 66, 77, 88, 99, 44, 66] 146
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [1, 15, 3, 4, 5, 42, 7, 7, 9, 11, 12, 13, 14, 15, 16, 16, 18, 19] 62
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [22, 3, 5, 28, 101, 23, 7, 9, 12, 18] 46
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 8, 9, 12, 14, 9, 9] 28
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [1, 2, 34, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 99, 17, 20] 44
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [3, 5, 28, 101, 23, 7, 187, 12, 18] 12
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 104
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [1, 55, 2, 55, 3, 4, 5, 42, 7, 1, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 78] 118
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [3, 6, 1, 7, 4, 8, 1, 0, 9, 5] 14
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [1, 55, 2, 55, 3, 4, 5, 42, 7, 1, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 20, 78, 78] 196
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [3, 6, 1, 7, 4, 8, 1, 0, 9, 5, 0] 14
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [3, 6, 24, 7, 4, 8, 1, 10, 10, 4, 7, 24] 52
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [100, 1, 29, 3, 8, 16, 7, 10, 14] 26
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [1, 3, 5, 7, 9, 8, 11, 13, 4, 6, 7, 12, 14, 9] 26
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [13, 5, 26, 8, 9, 12] 20
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [3, 5, 7, 4, 12, 18, 12] 22
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [65, 11, 8, 33, 33, 66, 67, 77, 88, 99, 100, 7, 76, 100, 66, 7] 166
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [2, 4, 6, 6, 10, 11, 13, 11] 10
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [12, 8, 33, 66, 67, 77, 99, 100, 77, 100] 274
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [11, 22, 33, 10, 44, 55, 88, 21, 7, 77, 88, 100, 21] 132
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [65, 3, 5, 7, 9, 2, 122, 6, 8, 556, 100, 187, 920, 42, 37, 29, 42] 606
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [6, 6, 10, 11, 13, 13] 6
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [3, 5, 7, 9, 2, 122, 6, 8, 10, 556, 100, 187, 920, 42, 37, 29, 5, 187] 728
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [2, 7, 4, 8, 1, 0, 9, 5] 8
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [23, 11, 22, 33, 66, 37, 67, 77, 88, 98, 100, 100, 11, 77, 98] 198
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [187, 1, 2, 3, 4, 24, 5, 42, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 6, 19, 20, 37, 77, 2, 5, 20, 18, 17, 16] 126
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [1, 3, 5, 7, 9, 8, 11, 13, 4, 4, 6, 8, 9, 12, 14, 11] 32
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [1, 4, 3, 5, 16, 7, 10, 14, 10] 18
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [11, 8, 89, 33, 67, 77, 88, 99, 100, 37, 33] 8
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [1, 2, 34, 3, 4, 5, 42, 7, 7, 42, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 32, 99, 17, 20, 42, 17] 64
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [13, 5, 8, 12, 15] 12
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [23, 11, 22, 33, 100, 55, 23, 66, 77, 88, 99, 45] 154
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [1, 2, 3, 4, 5, 42, 7, 7, 9, 10, 11, 12, 13, 14, 15, 16, 4, 17, 18, 19, 20, 1] 100
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [4, 6, 6, 10, 11, 13] 16
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [11, 22, 33, 10, 44, 55, 88, 7, 77, 99, 10, 100, 55] 132
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [2, 4, 6, 17, 10, 8, 10, 12, 14, 16, 18, 20, 17, 24, 13, 28, 30, 6, 4, 2, 4, 18, 18] 138
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [33, 5, 100, 77, 54, 9, 18, 3] 0
  putStrLn "ok 997 HEP_OK_TOKEN"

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
