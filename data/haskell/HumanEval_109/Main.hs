module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Bool -> IO ()
check c xs expected = do
  let result = moveOneBall xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [3, 4, 5, 1, 2] True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [3, 5, 10, 1, 2] True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [4, 3, 1, 2] False
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [3, 5, 4, 1, 2] False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [] True
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [1] True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [5, 6, 7, 8, 1, 2, 3, 4] True
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 2, 3, 4, 5, 6, 7, 8] True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [8, 7, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [2, 1] True
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [4, 3, 2, 1] False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [9, 7, 8, 6, 4, 5, 3, 1, 2] False
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [3, 2, 1, 4, 5] False
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 2, 3, 4, 5] True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [5, 4, 3, 2, 1] False
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [5, 6, 7, 8, 1, 2, 4] True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [5, 4, 3, 2] False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [8, 7, 6, 5, 4, 2, 1] False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [9, 2, 1] False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [1, 2, 3, 4] True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [5, 6, 8, 1, 2, 4] True
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [6, 7, 8, 1, 2, 3, 4] True
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [9, 2, 6] True
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [5, 6, 8, 2, 4] True
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [4, 3, 2] False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [86, 5, 9, 2, 4] False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [9, 5, 2, 6] False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [8, 7, 6, 5, 3, 1] False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [1, 2, 3] True
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [86, 5, 2, 4] False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [8, 7, 6, 5, 3, 2] False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [7, 8, 6, 4, 5, 3, 1, 2] False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [4, 1] True
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [8, 1] True
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [3, 2, 1] False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [4, 3] True
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [2, 1, 4, 5] False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [9, 7, 8, 5, 4, 3, 1, 2] False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [7, 6, 5, 4, 2, 1] False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [9, 4, 1] False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [86, 5, 2] False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [6, 2, 1, 4] False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [8] True
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [3] True
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [4] True
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [1, 3] True
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [7, 5, 4, 3] False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [2] True
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [3, 5, 1] True
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [3, 4] True
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [3, 2, 4, 5] False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 2] True
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [2, 3, 1, 4, 5] False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [13] True
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [86, 7, 6, 5, 4, 2, 1] False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [2, 3, 1, 5] False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [8, 7, 5, 3, 2] False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [5, 2] True
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [2, 4, 5] True
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [8, 2, 1, 4, 5] False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [9, 7, 6, 4, 5, 3, 1, 2] False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [5, 8, 2, 4] True
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [9, 7, 8, 5, 4, 86, 3, 1, 2] False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [2, 8, 7, 6, 5, 3, 1] False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [2, 6, 9] True
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [9, 2] True
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [9, 7, 8, 5, 4, 6, 1, 2] False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [7, 6, 4, 5, 3, 1, 2] False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [3, 2, 6, 9] False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [1, 3, 2, 6] False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [5, 6, 7, 8, 1, 2, 3] True
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [9, 7, 13, 5, 4, 6, 1, 2] False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [8, 7, 13, 6, 2] False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [8, 7, 6, 3, 2] False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [5, 6, 8, 7, 2, 3] False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 7, 3] False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [3, 5] True
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [6, 7, 8, 1, 3, 4] True
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [6, 7, 8, 1, 2, 4] True
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [9, 6, 7, 8, 1, 2, 3] False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [8, 7, 14, 6, 2] False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [3, 2] True
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [86, 4, 1] False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [8, 7, 2, 6, 5, 3] False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [5, 6, 8, 7, 2, 4] False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [6, 8, 7, 13, 86] False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [5, 3, 2, 6, 7, 1, 8, 4] False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [1, 3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [1, 4, 7, 8, 5, 3, 2, 6] False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [1, 2, 3, 4, 5, 6, 7, 9, 8] False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [1, 3, 2, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [(-2), 0, 2, 1, 3, 8, 7, 6, 5, 4] False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [10, 9, 8, 7, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [0, 1, 6, 2, 5, 8, 7, 4, 3] False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [5, 3, 2, 6, 7, 1, 4] False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [1, 3, 2, 4, 7, 6, 9, 8] False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [1, 3, 2, 4, 7, 6, 9, 11, 8] False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [1, 3, 2, 4, 7, 6, 9, 0, 8] False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [5, 3, 6, 7, 1, 8, 4] False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [1, (-2), 7, 8, 5, 3, 2, 6] False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 3, 5, 7, 9, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [0, 1, 6, 2, 5, 8, 7, 3] False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [1, (-2), 7, 8, 5, 3, 6] False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [5, 3, 6, 7, 0, 8, 4] False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 3, 2, 4, 6, 9, 0, 8] False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [0, 1, 6, 5, 8, 7, 4, 3] False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 3, 4, 5, 6, 7, 8] True
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 13] False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [3, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [1, 3, 5, 7, 10, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [5, 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [4, 7, 8, 5, 3, 2, 6] False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 4, 5, 6, 7, 8] True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 3, 0, 7, 9, 11, 2, 4, 6, 8, 10, 13] False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [5, 2, 6, 1, 8, 4] False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [1, 3, 2, 4, 7, 6, 11, 8] False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 4, 5, 6, 7] True
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [1, 2, 4, 7, 6] False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [9, 5, 7, 10, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [3, 2, 7, 4, 6, 9, 0, 8] False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 3, 2, 4, 6, 9, (-1), 0, 8] False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [11, 1, 0, 5, 6, 7, 8] False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [3, 5, 7, 9, 11, 2, 4, 6, 8, 10] False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 3, 2, 4, 6, (-1), 0, 8] False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [3, 2, 4, 6, (-1), 0, 8, 1] False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 3, 2, 4, 6, 9, 8] False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [2, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [(-2), 0, 2, 1, 3, 8, 6, 5, 4] False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [1, 4, 5, 3, 6, 7] False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [7, 1, 3, 2, 4, 6, (-1), 0, 8] False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [5, 3, 2, 6, 8, 1, 4] False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [10, 0, 1, 6, 2, 5, (-1), 8, 7, 3] False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [5, 3, 6, 7, 1, 4] False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [8, 7, 6, 5, 4, 3, 2] False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, (-2), 7, 4, 3, 2, 6] False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [5, 3, 6, 7, 1, 8] False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [5, 3, 6, 0, 8] False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, (-2), 11, 8, 5, 3, 2, 6] False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [3, 5, 7, 10, 13, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [1, 3, 2, 4, 7, 9, 0, 8] False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 3, 2, 4, 7, 6, 9] False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [5, 7, 9, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [8, 7, 5, 4, 2, 1] False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [0, 1, 6, 5, 2, 8, 7, 4, 3] False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [1, 5, 2, 4, 7, 6, 9] False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [5, 3, 0, 8] False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [4, 8, 5, 3, 2, 6] False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 2, 3, 4, 5, 6, 9, 8] False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [5, 3, 2, 6, 7, 8, 1, 4] False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [5, 7, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [0, 1, 6, 8, 7, 4, 3] False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [5, 2, 6, 1, 7, 4] False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [5, 3, 6, 2, 1, 8, 4] False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [10, 5, 3, 6, 7, 1, 4] False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [1, 3, 2, 4, 7, 6, 9, 12, 8] False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 3, 5, 7, 11, 2, 4, 8, 12] False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [1, 3, 2, 7, 6, 9, 11, 8] False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 3, 5, 11, 2, 4, 8, 12] False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [1, 11, 8, 5, 3, 2, 6] False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [5, 7, 9, 11, 2, 4, 6, 8, 10] False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [1, 3, 5, 7, 11, 2, 8, 6, 12] False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [1, 3, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 8, 5, 3, 2, 6] False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [10, 1, (-2), 7, 3, 5, 2, 6] False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [5, 7, 9, 3, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 4, 7, 6] False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [5, 7, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, (-2), 6, 8, 5, 3, 2, 13] False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [0, 1, 6, 2, 5, 8, 7, 13, 3] False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [1, 4, 6] True
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [1, (-2), 8, 5, 3, 2] False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [4, 6] True
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [4, 5, 3, 6, 8] False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [3, 5, 7, 10, 13, 11, 2, 4, 8, 12] False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [3, 5, 7, 9, 11, 2, 4, 6, 10, 13] False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [7, 6] True
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [(-2), 11, 8, 5, 3, 2, 6] False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [5, 12, 6, 7, 1, 8, 4] False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [3, 11, 6] False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [5, 3, 2, 6, 7, 0, 4] False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 3, 5, 7, 11, 2, 10, 4, 8, 12] False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [5, 2, 10, 1, 4] False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [3, 2, 7, 4, 6, 9, 0] False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [3, 5, 4, 7, 6, 8] False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [5, 3, 6, 7, 4] False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [4, 5, 7, 3, 6, 8] False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [3, 2, 4, 6, 9, 0, 8] False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [10, 3, 6, 7, 1, 4] False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [5, 3, 6, 7, 0, 8] False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [3, 8, 7, 5, 4, 2] False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [10, 2, 3, 6, 7, 1, 12, 4] False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [4, 8, 5, 3, 2] False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [8, 1, 2, 4, 7, 6] False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [5, 3, 6, 1, 12, 7, 4] False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [(-2), 3, 2, 4, 6, (-1), 0, 8] False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [5, 2, 7, 1, 3] False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [11, 1, 0, 5, 6, 10, 7, 8] False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 3, 2, 4, 6, (-1), 0, (-2)] False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [5, 3, 6, 7, 0, 8, 4, 2] False
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [1, 5, 11, 2, 4, 8, 12] False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [5, 3, 7, 1, 8, 6] False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [8, 7, 6, 11, 4, 3, 2, 1] False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [5, 3, 2, 6, 7, 0, 10] False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [5, 7, 9, 11, 2, 4, 8, 10, 12] False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [5, 2, 1, 3] False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [11, 8, 5, 3, 2, 6] False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [3, 11, 0, 6] False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [1, 5, 3, 0, 8] False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 4, 5, 6, 8] True
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [11, 1, 0, 6, 10, 7, 8] False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [1, 4, 5, 3, 6] False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [1, 3, 4, 5, 6, 8] True
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [55, 22, 7, 10] False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [(-1), 8, 6, 7, 1, 4, 3] False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [7, 6, 11, 4, 3, 2, 1] False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [5, 1, 3] True
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [1, 3, 4, 5, 6, 2, 8] False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [1, 3, 11, 4, 8, 12] False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [11, 6] True
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [8, 14, 7, 13, 6, 5, 2, 1] False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [3, 5, 7, 11, 2, 10, 4, 8, 12] False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [0, 1, 4, 6] True
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [11, 13, 1, 0, 6, 10, 7, 8] False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [5, 2, 8, 6, 1, 22, 4] False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [9, 5, 7, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [3, 5, 7, 9, 11, 2, 6, 10, 8] False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [1, 5, 4, 7, 6, 9] False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [11, 13, 1, 6, 10, 8] False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 3, 5, 9, 7, 10, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [3, 5, 7, 9, 11, 2, 4, 6, 8, 0, 12] False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [5, 3, 6, 4, 1, 8] False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [5, 3, 6, 1, 14, 7, 4] False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [5, 3] True
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [(-2), 7, 8, 5, 3, 2, 6] False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [11, 13, 6] True
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [(-2), 3, 1, 4, 6, (-1), 0, 8] False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [1, (-2), 11, 8, 5, 3, 2] False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 0, 6, 10, 3, 8] False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [0, 1, 6, 5, 2, 7, 4, 3] False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [3, 5, 7, 9, 11, 2, 10, 14, 8] False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [(-2), 3, 1, 4, 6, (-1), 0] False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [5, 3, 6, 7] False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [6, 2, 1, 3] False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [1, 3, 5, 7, 9, 11, 55, 4, 6, 8, 10, 12] False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [10, 3, 7, 1, 4] False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [0, 13, 1, 6, 2, 5, 8, 7, 3] False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 3, 2, 5, (-2), 4, 7, 6, 9, 8] False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [5, 7, 9, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [3, 4, 5, 6, 2, 8] False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [6] True
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [3, 2, 4, 7, 6, 11, 8] False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [3, 5, 7, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [1, 2, 0, 7, 6, 4] False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [5, 6, 1, 8, 4] False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [2, 7, 1, 8, 6] False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [5, 2, 4, 7, 6, 9] False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [3, 5, 7, 9, 11, 2, 10, 14] False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [3, 22, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [55, 22, 7] False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [3, 55, 0, 6] False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [3, 2, 4, 7, 9, 0, 8] False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [8, 1, 2, 3, 7, 6] False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [5, 3, 7, 8, 6] False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [5, 0, 6, 7, 13, 11, 4] False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [3, 2, 4, 7, 6, 8] False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 2, 4, 6, 9, 8] False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [5, 7, 9, 2, 6, 8, 10, 12] False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [0, 1, 6, 2, 5, 9, 7, 13, 3] False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [3, 7, 1, 8] False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [9, 4, 5] True
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, 4, 5, 6] True
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [1, 3, 0, 7, 9, 11, 2, 4, 6, 10, 13] False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 3, 2, 5, 7, 6, 9, 11, 8] False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [12, 5, 2, 6, 1] False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [22, 5, 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [8, 5, 2, 7, 1, 3] False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [5, 7, 2, 6, 8, 10] False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [0, 1, 2, 5, 8, 7, 3] False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [0, 6, 8, 7, 4, 3] False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 5, 4, 7, 6] False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [1, 3, 2, 4, 6, 14, (-1), 0, 8] False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [1, 3, 5, 7, 11, 2, 10, 4, 8] False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [8, 5, 14, 7, 1, 3] False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [3, 4, 6, (-1), 0, 8, 1] False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [8, 7, 6, 5, 3, 2, 1] False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [8, 6, 5, 3, 2, 1] False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [(-2), 2, 1, 3, 8, 7, 6, 5, 4] False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [3, 6, 7, 0, 8] False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [1, 3, 2, 4, 9, 8] False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 3, 4, 7, 6, 9, 12, 8] False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [3, 2, 4, 7, 6, 9] False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 2, 4, 9, 8] False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [11, 13, 6, 10, 8] False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [1, 8, 4, 3, 2, 6, 5] False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [4, 3, 7, 1, 8, 6] False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 2, 3, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [0, 1, 6, 2, 5, 9, 7, 13, 12, 3] False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [9, 4, 22, 5] False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [5, 7, 9, 11, 2, 4, 6, 8, 13, 10] False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [55, 21, 7] False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [5, 3, 7, 8, 10] False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [8, 7, 6] False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [5, 3, 6, (-1), 7, 0, 8, 4] False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [5, 2, 14, 6, 7, 0, 10] False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [(-2), 0, 2, 1, 3, 7, 6, 5, 4] False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [1, 3, 5, 7, 11, 8, 6, 12] False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [8, 10, 7, 6, 5, 4, 3, 2] False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [1, 2, 6, 9, 8] False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [22, 5, 3, 6, 7] False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [8, 7, (-1), 11, 4, 3, 2, 1] False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [3, 6, 7, 0, 5, 8, 4] False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [5, 2, 6, 1, 7] False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [13, 3, 5, 7, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [1, (-2), 8, 5, 3, 2, (-1)] False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [3, 2, 4, (-1), 0, 8, 1] False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 3, 5, 7, 11, 2, 10, 4, 6] False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [(-2), 4, 6, (-1), 0] False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [5, 3, 8, 6] False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [8, 19, 6, 89, 7] False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [11, 1, 0, 6, 10, 7] False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [5, 7, 1, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [6, 3] True
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [1, 4, 5, 6, 12, 8] False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [1, 0, 6, 3, 8] False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [7, 3, 2, 4, 6, 9, (-1), 0, 8] False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [(-2), 3, 7, 8, 6] False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [3, 6, (-1), 0, 8, 1] False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [5, 3, 2, 7, 1, 8, 4] False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 10, 4, 5, 6, 7, 8] False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [4, 8, 5, 55, 3, 6] False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [(-2), 3, 10, 4, 6, (-1), 0, 8] False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [1, (-2), 11, 5, 3, 2] False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [3, 2, 4, 6, 9, 8] False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [10, 3, 6, 8, 1, 4] False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [1, 3, 2, 4, 21, 7, 6, 11, 8] False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [(-2), 0, 2, 3, 8, 5, 4] False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [1, 3, 11, 4, 8, (-1)] False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [3, 2, 4, 9, 0, 8] False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 5, 3, 2, 6] False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [10, 0, 1, 6, 2, 5, 8, 7, 3] False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [8, 1, 2, 3, 7] True
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [5, 3, 2, 11, 1, 8, 4] False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [3, 6, 0, 5, 8, 4] False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [1, 5, 3, 0, 9] False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [1, 13, 7, 4, 3, 2, 6] False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [5, 3, 6, 1, 7, 4] False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [5, 3, 6, 7, 1, 8, 10, 4, 9] False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [7, 1, 3, 2, 4, 6, (-1), 8] False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [0, 8, 1, 6, 2, 5, 9, 7, 13, 3] False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [1, 4, 7] True
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [2, 3, 4, 5, 6, 9, 8] False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [14, 0, 6, 8] True
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [3, 10, 4, 6, (-1), 0, 8] False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 4, 6, 7] True
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [5, 3, 6, 2, 10, 4] False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [5, 2, 3] True
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [5, 3, 6, 7, 0, 9, 4, 2] False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [3, 7, 9, 11, 2, 10, 14, 8] False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [5, 3, 7] False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [1, 3, 2, 14, 7, 6, 9, 8] False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, 2, 5, 4, 7, 19, 9, 8] False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [1, 3, 2, 14, 6, 9, 8] False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [5, 3, 6, 7, (-2)] False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [5, 0, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 8, 5, 3, 2, (-1)] False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [11, 13] True
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [5, 3, 9, 6] False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [5, 2, 4, 10, 6, 9] False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [1, 4, 11, 6] False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [(-2), 2, 1, 8, 7, 6, 5, 4] False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [3, 5, 7, 10, 13, 11, 2, 4, 9, 12] False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [3, 4, 8, 12] True
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [21] True
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [(-2), 11, 8, 5, 21, 3, 2, 6] False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [55, 22, 10] False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [1, 7, 8, 5, 3, 2, 6] False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [3, 5, 4, 6, 8] False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 13, 7, (-2), 3, 2, 6] False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [3, 4, 8] True
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [55, 7, 10] True
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [3, 2, 7, 6, 9, 0] False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [3, 2, 4, 7, 5, 6, 11, 8] False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [11, 0, 13, 1, 6, 10, 8] False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [(-2), 11, 8, 5, 21, 3, 2] False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [0, 1, 6, 14, 7, 4, 3] False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [55, 21, 8, 7] False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [2, 12, 6] False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [5, 3, 7, 13, 8, 10] False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [5, 2, 4, 10, 8, 9] False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [10, 3, 1, 4] False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [3, 2, 4, 6, 0, 8] False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [3, 2, 4, 7, 6, 1, 11, 8] False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 3, 2, 4, 21, 7, 6, 8] False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [1, 5, 0, 6, 7] False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [12, 3, 11, 6] False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [3, 5, 7, 9, 11, 1, 6, 10, 8] False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [3, 4, 6, (-1), 19, 8, 1] False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [10, 1, 6, 2, 5, 8, 7, 3] False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [11, 89, 8, 5, 3, 2, 6] False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [5, 7, 9, 11, 6, 8, 10, 12] False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [3, 6, 0, 7, 5, 8, 4] False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [5, 7, 9, 11, 2, 4, 6, 8, 0, 12] False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [4, 5, 14, 6, 8] False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [2, 6, 1, 8, 4] False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [0, 1, 6, 5, 9, 7, 13, 3] False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [5, 13, 3, 8, 6] False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [3, 5, 7, 8, 10, 13, 11, 2, 4, 9, 12] False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [1, 3, 4, 5, 6, 9] True
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, 3, 9, 7, 10, 11, 2, 4, 6, 8, 12] False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [5, 1, 9, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [1, 3, 2, 4, 14, (-1), 0, 8] False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [1, 55, 5, 2, 0, 9] False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 4, 7, 9] True
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [5, 3, 55, 7, 0, 8, 4, 2] False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [12, 0, 1, 5, 8, 7, 10] False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [4, 3, 6, 7, 1, 8] False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [89, 5, 3, 6, 7, 1, 8] False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [5, 2, 8, 6] False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [7, 2, 4, 6, (-1), 0, 8] False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [3, 2, 4, 7, 89, 8] False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [3, 14] True
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, 3, 2, 7, 6, 9] False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 3, 2, (-2), 14, 7, 6, 9, 8] False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [4, 8, 5, 55, 2, 6] False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [4, 5, 55, 6, 8] False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [55, 22, 4, 10] False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [0, 1, 6, 2, 5, 9, 7, (-1), 13, 3] False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [7, 1, 3, (-2), 4, 6, (-1), 8] False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [5, 3, 6, 1, 0, 14, 7, 4] False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [4, 89, 5, 3, 6, 7, 1, 8] False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [3, 4, 9, 0, 8] False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [3, 2, 4, 6, 11, 8] False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [5, 6, 1, 8, 3] False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [0, 2, 5, 8, 7, 13, 3] False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, 3, 11, 4, 8, 89] False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [22, 4, 5, 55, 6, 8] False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [1, 4, 5, 6, 12, 13, 8] False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [8, 3, 4, 5, 6, 9] False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [3, 5, 7, 10, (-2), 11, 2, 4, 8, 12] False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [8, 3, 2, 6] False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [5, 7] True
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [8, 14, 7, 13, 6, 5, 2] False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 3, 5, 9, 7, 10, 11, 2, 13, 4, 6, 8, 12] False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [7, 4] True
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [55, 21, 2, 8, 7] False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [1, 3, 7, 11, 2, 10, 4, 8] False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [4, 6, 5] False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [0, 13, 1, 4, 6, 2, 5, 8, 7, 3] False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [5, 1, 0, 6, 10, 3, 8] False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 4, 14, 5, 6] False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [9, 5, 7, 10, 11, 2, 19, 6, 8, 12] False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [1, 3, 11, 4, 19, 8, 12] False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [5, 2, 6, 1, 0, 3] False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [1, 3, 2, 4, 6, 9] False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [2, 10, 1, 4] False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [1, 5, 2, 0, 9] False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [1, 12, 8, 5, 3, 2, 6] False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [5, 3, 7, 13, 10] False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [5, 2, 4, 10, 9] False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [1, 6, 3, 2, 4, 14, (-1), 0, 8] False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [1, 4, 7, 8, 5, 3, 2] False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [0, 1, 6, 14, 2, 10, 8, 7, 3] False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [5, 3, 2, 7, 8, 4, 1] False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 3, 2, 4, 7, 9, 11, 8] False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [55, 2, 8, 7] False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [0, 6, 4, 1, 8] False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [(-2), 11, 5, 3, 2, 6] False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [55, 2, 89, 7] False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [1, 3, 11, 4, 8, 0, 89] False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [8, 5, 13, 2, 7, 1, 3] False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [5, 55, 7, 0, 8, 4, 2] False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [7, 1, 3, (-2), 4, 6, 8] False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [1, 3, 5, 7, 11, 4, 8, 12] False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [10, 14, 8, 7, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [12, 3, 11, 13, 8] False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [5, 3, 2, 7, 14, 1, 8, 4] False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [7, 5] True
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 4, 5, 9, 3, 6] False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [12, 6, 7, 1, 8, 4] False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [1, 3, 4, 8, 89] True
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [11, 1, 0, 6, 7, 8] False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [1, 2, 3, 5, 6, 7, 8] True
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [3, 4, 6, (-1), (-2), 0] False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [(-2), 3, 1, 4, 13, (-1), 0] False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [5, (-1), 3] True
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [0, 1, 6, 2, 5, 8, 7, 4] False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [0, 1, 6, 2, 5, 9, 7, 11, (-2), 3] False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [8, 2, 3, 7, 6] False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [5, 0, 2, 10, 1, 4] False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [5, 3, 55, 2, 6, 7, 4] False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [5, 3, 6, 7, 0, 89, 8, 4] False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [(-2), 2, 1, 3, 89, 7, 6, 5, 19, 4] False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [1, 3, 2, 19, 4, 7, 6, 11, 8] False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [4, 5, 6, 1, 2, 3] True
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [2, 3, 1] True
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 3, 2] False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50] True
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [50, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [1, 2, 3, 4, 5, (-2), 7, 9, 8] False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [1, 2, 4, (-2), 7, 9, 8] False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [7, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 2, 3, 4, 5, 6, 11, 8] False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [(-2), 0, 2, 1, 3, 8, 7, 6, 4] False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [2, 3, 4, (-2), 7, 9, 8] False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [1, 2, 3, 4, 5, (-2), 6, 11, 8] False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [1, 4, 7, 8, 9, 5, 3, 2, 6] False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [1, 4, (-2), 7, 9, 8] False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 3, 5, 7, 6, 9, 8] False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [5, 3, 2, 9, 7, 1, 8, 4] False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [1, 3, 5, 7, 6, 9] False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [1, 2, 4, 9, 7, 0, 8] False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [9, 1, 6, 2, 5, 8, 7, 4, 3] False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 2, 3, 4, 5, (-2), 9, 8] False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 7, 2, 3, 4, 5, 6, 8] False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [1, 2, 4, 7, 9, 8] False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [3, 5, 7, 6, 8, 11, 12, 9] False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [3, 5, 7, 6, 8, 11, 12, 4] False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, 2, 3, 4, 5, 6, 8] True
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [1, 2, 4, 0, (-2), 7, 9, 8] False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [8, 7, 5, 4, 3, 2, 1] False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [5, 3, 2, 9, 7, 10, 1, 8, 4] False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [9, 1, 6, 2, 8, 7, 4, 3] False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [10, 9, 8, 7, 6, 5, (-2), 2, 1] False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [1, 3, 5, 4, 7, 6, 9] False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [1, 2, 3, 4, 11, 5, 6, 7, 9, 8] False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [1, 2, 4, 5, 6, 7, 8] True
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 2, 4, 9, 0, 8] False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 3, 4, 5, (-2), 6, 11, 8] False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [2, 3, 5, (-2), 7, 9, 8] False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [1, 2, 7, 4, 5, (-2), 6, 11, 8] False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [8, 7, 5, 3, 0, 2, 1] False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [8, 7, 5, 10, 0, 2, 1] False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [1, 2, 4, 0, (-2), 7, 8] False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [10, 9, 8, 7, 6, (-2), 2, 1] False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [(-2), 1, 2, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [5, 2, 7, 10, 1, 8, 4, 9] False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [1, 2, 7, 0, 8] False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [10, 1, 2, 4, (-2), 7, 9, 8] False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [5, 7, 6, 8, 11, 12, 4] False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [1, 2, (-2), 7, 9, 6] False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [4, 5, 7, 6, 8, 11, 12, 10] False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [10, 1, 2, 5, (-2), 7, 9, 8] False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [5, 2, 7, 10, 1, 8, 4] False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 4, 8, 9, 5, 3, 2, 6] False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [5, 7, 6, 8, 11, 12, 10] False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [8, 7, 5, 10, 0, 2] False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 2, 7, 8] True
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [1, 2, 7, 0] True
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [8, 7, 5, 3, 10, 0, 2] False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [1, 4, 8, 5, 3] False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [1, 2, 4, (-2), 7, 10, 8] False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [5, 7, 6, 8, 3, 11, 10] False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [1, 3, 5, 7, 2, 9] False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [10, 9, 8, 7, 6, (-2), 4, 2, 1] False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [1, 2, 3, 10, 4, 11, 5, 6, 7, 9, 8] False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [1, 2, 4, 7, 0, 8] False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [1, 2, 0, 3, 4, 5, (-2), 6, 11, 8] False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [5, 7, 6, 11, 10] False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [1, 4, 5, 7, 6, 9] False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [8, 6, 5, 4, 3, 2, 1] False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [1, 3, 4, 5, 6, 11, 8] False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [3, 5, 6, 8, 11, 12, 9] False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [7, 6, 5, 4, 3, 12, 1] False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [5, 7, 9, 10, 1, 8, 4] False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 3, 6, 7, 9, 8] False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [9, 0, 1, 12, 6, 2, 5, 8, 7, 4, 3] False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [1, 3, 4, 7, 0] True
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [1, 2, 3, 4, 5, (-2), 7, 8] False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [1, 2, 4, 12, 7, 0, 8] False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [2, 3, 4, 5, 6, (-2), 7, 8] False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [9, 1, 6, 5, 8, 7, 4, 3] False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [3, 5, 7, 6, 1, 8, 11, 12, 4] False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [3, 5, 7, 8, 11, 12, 4] False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [8, 7, 5, 4, 3, 2, 0, 1] False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 2, 4, 5, 6, 7, (-2)] True
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [8, 7, 5, 3, 0, 2] False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [(-2), 0, 2, 1, 8, 7, 6, 5, 4] False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [1, 9, 3, 4, 5, (-2), 6, 11, 8] False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [0, 1, 12, 6, 2, 5, 8, 7, 4, 3] False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [8, 6, 5, 10, 0, 2] False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [1, 3, 5, 7, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [9, 0, 1, 12, 6, 2, 8, 7, 4, 3] False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [11, 1, 3, 4, 7, 0] False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [(-2), 2, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [1, 3, 2, 5, 4, 7, 9, 8] False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [8, 6, 1, 5, 10, 0, 2] False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [1, 2, 5, 7, 9, 6, 8] False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [(-2), 0, (-1), 2, 1, 8, 7, 6, 5, 4] False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [9, 0, 1, 12, 6, 11, 5, 8, 7, 4, 3] False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [7, 6, 5, 3, 12, 1] False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [1, 3, 2, 5, 4, 7, 8] False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [5, 3, 2, 9, 1, 8, 4] False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [(-2), 0, 2, 1, 3, 10, 7, 6, 4] False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 12, 3, 4, 7, 0] False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [9, 0, 1, 12, 6, 5, 8, 7, 4, 3] False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [5, 3, 2, 9, 7, 10, 1, 12, 8, 4] False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [(-2), 2, 5, 4, 7, 6, 9] False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [10, 1, (-1), 4, (-2), 7, 9, 8] False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [9, 0, 1, 12, 6, 11, 5, 8, 7, 3] False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [10, 5, 4, 7, 6, 9] False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [1, 4, 5, 7, 6, 8, 9] False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [7, 6, 5, 3, 12] False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [7, 8, 6, 1, 5, 10, 0, 2] False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [8, 7, 5, 0, 2] False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [8, 7, 5, 3, 0, 1] False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [1, 4, 8, 5, 3, 2] False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [5, 3, 2, 6, 7, 1, 0, 8, 4] False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [5, 3, 2, 9, 8, 4] False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [7, 6, 5, 3] False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [9, 1, 6, 2, 5, (-2), 8, 7, 4, 3] False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [3, 6, 10, 11, 12, 9, 5] False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [5, 11, 2, 7, 10, 1, 8, 4, 9] False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [1, 2, 5, 7, 9, 8] False
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, 3, 4, 5, (-2), 6, 2, 11, 8] False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [3, 6, 10, 11, 12, 7, 9, 5] False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [2, 3, 4, 5, (-2), 7, 8] False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [3, 2, 6, 7, 1, 8, 4] False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [9, 1, 12, 6, 11, 5, 8, 7, 4, 3] False
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [9, 1, 6, 5, 8, 7, 4] False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 3, 2, 5, 4, 8] False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [11, 2, 4, 7, (-1), 8] False
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [9, 0, 1, 2, 12, 6, 5, 8, 7, 4, 3] False
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [5, 2, 7, 10, 1, 4, 9] False
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 4, 8, 9, 5, 2, 6] False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [12, 1, 3, 2, 5, 4, 8] False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [5, 7, 6, 10] False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [11, 2, 4, 7, 8] True
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [0, 5, 2, 7, 1, 8, 4] False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [0, 1, 2, 12, 6, 5, 8, 7, 4, 3] False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [2, 12, 3, 4, 7, 0] False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 9, 3, 5, (-2), 6, 11, 8] False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [8, 7, 5, 11, 0, 2] False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [1, 3, 5, 7, 4, 2, 9] False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [4, 7, 6, 8, 3, 11, 10] False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [2, 9, 3, 4, 7, 0] False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [10, 1, 2, 7, 9, 6, 8] False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [3, 5, 8, 11, 10, 4] False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [5, 7, 9, 10, 1, 8] False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [8, 6, 1, 10, 0, 2] False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [2, 4, (-2), 7, 9, 8] False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 3, (-3), 9, (-2), 7, 10, 8] False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [3, 4, (-2), 7, 9, 8] False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [8, 7, 6, 5, 3, 4, 1] False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [8, 7, 6, 5, 9, 3, 1] False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [8, 6, 5, 10, 0, 2, 1] False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [10, 5, 4, 7, 9] False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [(-2), 0, (-1), 2, 1, 8, 6, 5, 4] False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [1, 2, 4, 12, 7, 5, 8] False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [1, 2, 3, 10, 4, 11, 5, 6, 9, 8] False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [1, 2, 12, 7, 0, 8] False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [4, 7, 0] True
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [3, 4, 5, 6, 8] True
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 2, 4, 0, (-2), 7, 6, 12] False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [5, 9, 6, 10] False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [10, 2, 4, 6, 9] True
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [(-2), 2, 5, 4, 7, 6, 8] False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [1, 2, 6, 0, 8] False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [1, 3, 5, 8, 2, 9] False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [9, 8, 7, 6, (-2), 1] False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [3, 5, 8, 11, 10] False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [1, 4, 7, 0] True
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 3, 5, 6, 8, 2] False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [1, 12, 2, (-2), 7, 9, 6] False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [3, 5, 7, 4, 2, 9] False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [9, 8, 7, 11, (-2), 1] False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [10, 5, 12, 4, 6, 9] False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [1, 3, 7, 6, 9] False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [9, 1, 12, 6, 11, 5, 8, 4, 3] False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [12, 6, 5, 4, 3, 1] False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [1, 4, (-3), 5, (-1)] False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [8, 6, 3, 4, 1] False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [2, 3, 5, 12, 7, 9, 8] False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [3, 2, 6, 7, 1, 4] False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [8, 7, 0, 2] False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [9, 1, 6, 5, 8, 4, 3] False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [3, 7, 0, 2] True
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 3, 5, 7, 11, 2, 6, 8, 10, 12] False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [2, 3, (-3), 9, (-2), 7, 10, 8] False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [1, 2, 4, (-2), 7, (-3), 8, 9] False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [4, 1, 5, 7, 6, 8, 11, 12, 10] False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [7, 5, 3, 12] False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [8, 5, 11, 0, 2] False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [10, 1, 2, (-2), 7, 9, 8, 5] False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [5, 3, 2, 6, 9, 7, 1, 12, 8, 4] False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [(-2), 1, 5, 3, 7, 6, 9, 8] False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [8, 1, 5, 10, 0, 2] False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [9, 7, 6, (-2), 1] False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [1, 2, 4, 5, 6, (-3), (-2)] True
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [10, 1, (-1), 11, 4, (-2), 7, 9, 8] False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [9, 7, 6, (-1), 1] False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [7, 6, 5, 11, 3, 12] False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [1, 3, 2, 5, 8] False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [1, 9, 3, 5, (-2), 6, 11] False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [7, 8, 1, 5, 10, 0, 2] False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [11, 4, 7, (-1), 8] False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [7, 5, 3, 9] False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [5, 7, 8, 11, 12, 4] True
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [1, 2, 12, 4, 7, 9] False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [7, 6, 5, 4, 3, (-2), 2, 1] False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [5, 3, 11, 6, 7, 1, 4] False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [1, 2, 3, 4, 5, (-1), 9, 8] False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [4, 7, 6, 3, 11, (-2)] False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [1, 3, 4, 5, (-1), 6, 2, 11, 8] False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [1, 0, 3, 5, 4, 7, 6, 9] False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [0, 2, 5, 4, 7, 6] False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [10, 5, 7, 6, 9] False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [1, 2, 4, 12, 7, 10, 8] False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [5, 2, 7, 11, 10, 1, 4, 9] False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [10, 1, 2, (-2), 7, 9, 8] False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [1, 2, 7, 4, 5, (-2), 6, 11, 8, 12] False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [1, 4, 5, 7, 0] True
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [10, 1, 2, (-2), 6, 9, 8] False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [1, 3, 5, 7, 6, 8, 11, 12, 4] False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [1, 2, 4, 5, 6, 7, (-1)] True
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [0, 5, 7, 1, 8, 4] False
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [1, 7, 0] True
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [1, 3, 7, 12, 6, 9] False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [2, 4, 9, 0, 8] False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [3, 2, 9, 1, 8, 4] False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [8, 7, (-2), 5, 3, 4, 1] False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [1, 2, 4, (-2), 7, 0, 10, 8] False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-48), 1, 12, 11, (-1), 51, 97, (-50)] False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [8, 7, 5, 11, 3, 0, 2] False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [3, 7, 6, 9] False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [(-2), 0, 2, 1, 8, 7, 6, 5, 97] False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [7, 4, 1, 5, 10, 0, 2] False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [7, 10, 5, 3, 4, 1] False
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [3, 7, 2] True
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [5, 2, 7, 10, 1, 4, 97] False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 9, 3, 4, (-50), (-2), 6, 11, 8] False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [7, (-1), 6, 5, 3, 12] False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [9, 8, 6, (-2), 1] False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [1, 12, 2, (-3), 7, 9, 6] False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [3, 6, 10, 11, 12, 9] False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [10, 1, 2, 5, (-2), 6, 7, 9, 8] False
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [1, 5, 7, 6, 9] False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [1, 12, 3, 4, 7] False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [1, (-2), 3, 5, 6, 8, 2] False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [9, 1, 12, 6, 11, 5, 7, 4, 3] False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [10, 7, 0, 9] False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [5, 7, 9, 10, 0, 8] False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [10, 7, 5, 11, 3, 12] False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [1, 2, 4, 0, (-2), 6, 12] False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [1, (-2), 5, 6, 8, 2] False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [3, 5, 4, 7, 6, 9, 8] False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [(-2), 0, 2, 1, 8, 7, 6, 5, (-48), 4] False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [2, 3, 5, 12, 6, 9, 8] False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [1, 3, (-48), 7, 9, 11, 2, 4, 6, 8, 10, 12] False
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [8, 7, 6, 5, (-2), 3, 1] False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [10, 5, 7, 9] True
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [3, 2, 5, 4, 7, 9, 8] False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [1, 2, 3, 4, 5, (-2), 9, 0] False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [9, 6, 5, 10, 0, 2, 1] False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [10, 3, 2, (-2), 6, 7, 9, 8] False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [10, 1, 2, 7, 9, 8] False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [10, 1, 2, 9, 6, 8] False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [5, 2, (-1), 10, 1, 8, 4, 9] False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [0, 5, 2, 7, 1, 8] False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [1, 6, 5, 8, 7, 4] False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [11, 97, 4, 7, (-1), 8, 2] False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [7, 5, 3, 0, 2, 1] False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [2, 5, 97, 7, 6, 9, 8] False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [3, 7, 4, 97, 5, 2] False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [1, 3, (-3), 2, 5, 8] False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [7, 5, 3, 2, 1] False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [8, 6, 3, 4, 5, 1] False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [10, 1, 2, 5, 6, 7, 9, 8] False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [8, 0] True
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [9, 1, 6, 5, 4, 3] False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [9, 1, 2, 5, 8, 7, 4, 3] False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [1, 3, 2, 5, 4] False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [3, 5, 7, 4, 9] False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [5, 7, 3, 9, 10, 1, 8, 4] False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [7, 6, 5, 3, 9] False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [1, 51, 2, 5, 8] False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [7, 4, 97, 5, 2] False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [3, 2, 9, 1, 8] False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 3, 5, 7, 6, 8, 11, 13, 4] False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [52, (-48), 1, 12, 11, (-1), 51, 97, (-50)] False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [10, 0, 9] True
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [(-48), 1, 3, 4, 7, 0] False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [11, 3, 7, (-1), 8] False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [5, 3, 13, 2, 6, 7, 1, 8, 4] False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [(-2), 0, (-1), 2, 8, 6, 5, 4, 1] False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [5, 2, 10, (-48), 1, 8, 4] False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [1, 3, 2, 5, 4, 7, 9, 11, 8] False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [9, 0, 1, 2, 12, 6, 5, 7, 4, 3] False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [1, 51, 5, 8] False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [2, 3, 4, 5, (-2), 9, 8] False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [10, 1, 2, 9, 6] False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [0, 5, 2, 7, 1, 4] False
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [2, 3, (-3), 9, 10, 8] False
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [10, 1, 6, 2, 5, (-2), 8, 7, 4, 3] False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [5, 7, 8, 11, 4] True
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [8, 6, 3, (-48), 4, 5, 1] False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [1, 2, 3, 4, 5, (-2), 10, 0] False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [8, 7, 5, 10, 3, 2, 1] False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [8, 7, 5, 3, 10] False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [12, 2, 10, 3, 11, 5, 6, 9, 8] False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [1, 2, 7, 4, 5, (-2), 6, 11, 9, 12] False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [1, 2, 3, 4, 5, (-2), 6, 8] False
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [2, 3, 9, (-2), 7, 10, 8] False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [3, 5, 7, 4, 2, 10, 9] False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [8, 9, 7, 5, 11, 0, 2] False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [1, 2, 5, 9, 8] False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [7, 5, 4, 3, 2, 0, 1] False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [(-2), 5, 6, 8, 2] False
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [7, 5, 10, 0, 2] False
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [10, 1, (-1), 11, 3, (-2), 7, 9, 8] False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [1, 3, 5, 7, 6, 8, 13, 4] False
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [10, 1, 9, 6, 8] False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [3, 2, 5, 7, 1, 4] False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [4, 7, (-1), 8] False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [10, 0] True
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [1, 2, 7, 9, 8] False
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [13, 8, 0] False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [1, 5, 3, 6, 7, 9, 8] False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [1, 12, 3, 6, 7, 9, 8] False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [4, 7, 6, 11, (-2)] False
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [12, 1, 9, 3, 2, 5, 4, 8] False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [10, 2, 9, 6] False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [5, (-50), 8, 6, 11, 10] False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [10, 9, 8, 7, 5, 4, 3, 2, 1] False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [5, 3, 13, 2, 6, 51, 7, 1, 8, 4] False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [1, 3, 5, 4, 7, 6, 51] False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [1, 9, 3, 4, (-50), (-2), 6, 11] False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [2, 3, 9, 10, 8] False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [1, 3, 7, 4, 2, 9] False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [1, 0] True
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [11, 51, 1, 3, 7, 0] False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [8, 4, 11, 0, 2] False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [(-2), 0, (-1), 2, 1, 8, 5, 4] False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [7, (-48), 6, 5, 3, 9] False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [2, 9, 12, 10, 8] False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [1, 2, 0, 3, 4, 5, 6, 11, 8] False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [3, 5, 7, 11, 9, 4] False
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [1, 3, 5, (-2), 6, 2, 11, 8] False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [9, 8, 11, (-2), 1] False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [1, 2, 3, 4, 5, 6, 10] True
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [3, 4, 7, 2] True
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [3, 7, 0] True
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [1, (-50), 12, 2, (-2), 7, 9, 6] False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [9, 1, 12, 6, 5, 7, 4, 3] False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [3, 5, 7, (-2), 8, 11, 12, 9] False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [12, 2, 5, 4, 3, 1] False
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [(-2), 2, 6, 9, 4] False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [1, 2, 4, 0, (-2), 6] False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [1, 2, 0, 3, 4, 5, (-3), 9, 6, 11, 8] False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 13, 2, 5, 8] False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [8, 7, 0, 3, 10] False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [3, 4, 6, 8] True
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [5, 3, 2, 9, 11, 4] False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [7, 5, 11, 3, 2, 1] False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [10, 1, 2, 9, 5, 6, 8] False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [0, 5, 2, 7, 1, 12] False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [0, 2, 1, 3, 10, 7, 6, 4] False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [1, 4, 0, (-2), 7, 9, 8] False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [9, 1, 5, 4, 3] False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [12, 0, 97, 7, 3, 2, 9, 5, 4, 8] False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [2, 4, 5, (-2), 9, 8] False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [10, 5, 1, 2, 4, (-2), 7, 9, 8] False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [1, 2, 4, 12, 10, 8] False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [10, 2, 7] True
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [1, 13, 2, 3, 4, 5, (-2), 6, 8] False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [(-48), 3, 4, 7, 0] False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [4, 1, 5, 9, 7, 6, 8, 11, 12, 10] False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [9, 1, 12, 6, 5, 7, 3] False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [8, 7, 6, 4, 3, 2, 1] False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [1, 2, 3, 4, 5, (-2), 12, 6, 8] False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [(-1), 12, 2, 5, 4, 3, 1] False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [11, 0, 9] True
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [10, 0, 3, 9, 6, 8] False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [2, 3, 10, 8] False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [5, 7, 10, 8, 11, 12, 4] False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [4, 7, 5, 11, 3, 1] False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [1, 4, 51, 7, 9, 8] False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [(-48), 1, 3, 4, 6, 0] False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [51, 13, 2, 3, 4, 5, (-2), 6, 8] False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [5, 3, 11, 6, 7, 2, 1, 4] False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [10, 2, (-2), 7, 9, 8, 5] False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [1, (-2), 7, 9] False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [1, 2, 6, 8] True
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [4, 7, 5, 11, (-50), 1] False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [3, 2, 6, 7, 1, 8, 51, 4] False
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [10, 1, 2, 9] True
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [1, 3, 5, 7, 6, 8, 13] False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [9, 0, 1, 12, 6, 8, 7, 4, 3] False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [1, 7, 2, 4, 5, 6, 8] False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [(-2), 2, 9, 4] False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [2, 3, (-3), 9, 10] False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [8, 7, 5, 3, 9] False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [10, 9, 8, 7, 6, 5, 4, 2, 1] False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [10, 9, 8, 7, 6, 4, 3, 2, 1] False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [8, 7, 5, 3, 52, 10, (-50), 0, 2] False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [2, 5, 97, 7, 3, 9, 8] False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [3, 7, 2, 9, (-2), 1, 8] False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [8, 7, 97, 9] False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [2, 7, 9, 10, 1, 8] False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [4, 7, 5, (-50), 1, 11] False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [5, 8, 7, 6, 10] False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [0, 13, 7, 5, (-2), 6, 11, 8, 12] False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [2, 7, 1, 0] False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [1, 0, (-2), 7, 9, 8] False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [(-2), 2, 4, 7, 6, 8] False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [9, 5, (-50), 2, 7, 10, 1, 8, 4] False
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [1, 3, (-3), 2, 8] False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [4, 5, 7, 6, 8, 9] False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [4, 5, 11, 1] True
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [1, 7, 8] True
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [2, 5, 4, 7, 6, 9] False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [(-2), 0, 2, 8, 7, 6, 5, 4] False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [12, 1, 9, 2, 5, 4, 8] False
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [9, 8, 10, 7, 5, 4, 3, 2, 1] False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [2, 4, 5, (-2), 9] False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [13, 2, 5, 8] True
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [1, 2, 4, 5, 6, 7] True
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [8, 7, 6, 5, (-2), (-50), 3, 0, 1] False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [4, 7, 3, 11, (-2)] False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [1, 4, (-3), 5] False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [6, 3, 11, (-2)] False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [3, 2, 6, 7, 12, 4] False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [5, 2, 7, 10, 4, 9] False
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [10, 3, 2, (-2), (-50), 6, 7, 9, 8] False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [(-1), 12, 5, 4, 3, 1] False
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [8, 7, 5, 3, (-1), 2, 1] False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [3, 2, 4, 5, 6, (-3), (-2)] False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [4, 1, 5, (-50), 6, 11, 7] False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [3, 7, 1] True
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [3, 7, 4, 2, 9, (-3), 1, 8] False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [1, 3, 5, 7, 6, 8, 12, 4] False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [3, 7, 1, 2] True
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [9, 1, 6, 11, 5, 8, 4, 3] False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [0, 1, 6, 2, 8, 7, 4, 3] False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [1, 3, 5, 7, 11, 2, 6, 8, 10] False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [2, 10, 13] True
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [10, 5, 4, 7, 6] False
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [4, 5, 6, 8, 11, 9] False
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [2, 3, 9, 53, 10, 8] False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [1, 3, 2, (-3), 9, (-2), 7, 10, 8] False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [1, 2, 0, 12, 3, 4, 5, 6, 11, 8] False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [7, 4, 97, 5, 11] False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [3, 7] True
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [1, 2, 4, 7, 9, 3, 8] False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [5, 7, 10, 8, 4] False
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [10, 5, 4, 6] False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [(-2), 0, 2, 1, 3, 8, (-1), 7, 6, 5, 4] False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [9, 6, 5, 10, 0, 1] False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [8, 7, (-2), 5, 3, 1] False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [4, 5, 7, 6, 8, (-3)] False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [(-2), 6, 8, 2] False
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [1, 2, 4, (-2), 0, 10, 8] False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [1, 4, 51, 7, 9, 53, 8] False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [4, 7, (-3), 3, 11, (-2)] False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [4, 7] True
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [4, 6, 11, 8] False
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [10, 9, 8, 7, 6, 5, 4, 3, 51, 1] False
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [1, (-2), 7, 9, 8] False
  putStrLn "ok 956 HEP_OK_TOKEN"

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
