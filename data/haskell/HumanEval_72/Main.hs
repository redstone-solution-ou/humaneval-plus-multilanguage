module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> Bool -> IO ()
check c q w expected = do
  let result = willItFly q w
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [3, 2, 3] (9) True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 2] (5) False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [3] (5) True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [3, 2, 3] (1) False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 2, 3] (6) False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [5] (5) True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [0] (0) True
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 2, 1] (4) True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [2, 3, 2] (7) True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1] (0) False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [4, 2, 1, 2, 4] (13) True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [4, 2, 1, 2, 4] (12) False
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 2, 3, 2, 1] (7) False
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 2, 3] (10) False
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [1, 2, 3, 2, 1] (10) True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 1, 1, 1, 1, 1, 1] (7) True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [4, 2, 1, 2, 4, 4] (14) False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [1, 0] (0) False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [1, 2, 3] (0) False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [1, 1, 0] (0) False
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [7, 2, 3] (0) False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [1, 1] (0) False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 1] (3) True
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [1, 0] (7) False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 10, 1] (4) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [4, 1, 2, 3] (10) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [4, 2, 1, 2, 4, 4] (7) False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [1] (12) True
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [2, 3, 2] (6) False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [0, 1, 1] (3) False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [3, 2, 1, 2, 4] (13) False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1] (13) True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [1, 10, 1] (5) False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [6] (0) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 13, 1, 0] (6) False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 2, 3] (1) False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [1, 1, 1, 1, 1, 1, 1, 1] (7) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 2, 3, 2, 1] (5) False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 2, 1] (3) False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 1, 0, 1] (0) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [1, 1, 1, 1, 1, 1] (8) True
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [] (0) True
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [1, 2, 13] (0) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [1, 2, 1] (13) True
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [2, 2] (12) True
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [1, 2, 3, 2, 1] (4) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 1, 2, 4, 4] (7) False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [3, 2, 1, 2, 4] (3) False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [3, 2, 1, 2, 4] (7) False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [(-15), 13, 83, 8] (0) False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [1, 1, 1, 1, 1, 1, 1, 2, 1] (7) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [4, 2, 1, 2, 8, 4] (14) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [1] ((-1)) False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 2, 13] (83) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, (-1), 0] (0) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [14, 1] (83) False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1, 2, 3, 1] (1) False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [1, 2, 13, 1] (1) False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [3, 1, 2, 1, 2, 4] (3) False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [4, 2, 1, 2, 8, 4, 1] (14) False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [4, 1, 2, 3] (6) False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 2, 1] (8) True
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [2, 3] (0) False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [4, 13, 1, 0] (6) False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [1, 1] ((-1)) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [] (2) True
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [2, 2] (2) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [3] ((-1)) False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [13, 83, 8] (0) False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [2, 2, 2] (12) True
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [1, 13, 1, 0] (5) False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [2] (13) True
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 1, 1, 1, 1, 1] (7) True
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [0] (1) True
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [13, 2, 1] (3) False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 10, 1, 1] (4) False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 77 [2, 3, 2] ((-1)) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [4, 1, 2, 8, 4] (13) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [13, 1] (2) False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 81 [1, 2, 3] (5) False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [1, 1, 0, 0] ((-15)) False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1] (14) True
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [4, 1, 2, 3] (0) False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 10, 1, 1] (83) False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [1, 2, 3, 2, 1] (8) False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [12, 13, 83, 8] (0) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [7, 2, 2] (12) False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [4, 2, 1, 2, 4, 4] (2) False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [2, 3, 2] (1) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [3, 1, 2, 1, 2, 4, 2] (3) False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 2, 1, 1] (8) False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [13, 83, 8] (1) False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [4, 1, 13, 1, 0] (6) False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [3] (14) True
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [1, 2, 13, 13] (12) False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [14, 1] (82) False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [6] ((-15)) False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [1, 13, 1, 0] (8) False
  putStrLn "ok 99 HEP_OK_TOKEN"
  check 100 [1, 1, 1, 1, 1, 1, 1, 1, 1] (7) False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [1, 0] ((-1)) False
  putStrLn "ok 101 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 102 [7, 2] (12) False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [4, 1, 2, 3] (1) False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [2, 3, 2] ((-2)) False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 1, 1, 1, 1] (7) True
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (20) False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, 3, 5, 7, 9, 7, 5, 3, 1] (30) False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20] (20) False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [1, 2, 3, 4] (5) False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [1, 2, 3, 2, 1, 0] (7) False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 2, 3, 4, 5, 6] (6) False
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 2, 3, 2, 1] (6) False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [7] (7) True
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [1, 2, 3, 2, 1, 0, 1] (7) False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12] (3) False
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [1, 2, 3, 1, 2, 1, 0, 1] (7) False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 2, 3, 2, 1, 0, 1] (8) False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [1, 2, 3, 2, 1, 0, 1] (4) False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 2, 3, 2, 1, 0, 1, 1] (8) False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, 2, 3, 4, 5, 6] (1) False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1] (14) False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (20) False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1, 2] (14) False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 2, 3, 2, 1, 2, 2] (6) False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [1, 3, 2, 1, 0] (8) False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1, 2, 2, 1, 0] (7) False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [1, 3, 5, 7, 9, 7, 5, 3, 1] (1) False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [2, 2, 1] (7) False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [1, 5, 2, 3, 4, 5, 6] (1) False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [1, 4, 2, 3, 2, 1, 1] (8) False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [1, 3, 2, 1, 0, 1] (8) False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [1, 4, 3, 3, 2, 1, 1] (8) False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [14, 2, 3, 4, 5] (6) False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, 2, 3, 4, 5, 6] (5) False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [1, 3, 1, 5, 7, 9, 7, 5, 3, 1, 5] (8) False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 2, 3, 2, 1, 0, 2] (7) False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [0, 2, 3, 2, 1, 0, 2] (7) False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [1, 2, 3, 2, 1, 0, 1] (9) False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 2, 3, 2, 1, 0, 9, 1] (9) False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12] (3) False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (21) False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2, 1, 0] (8) False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [14, 7] (8) False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [1, 2, 3, 4, 5, 6] (4) False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [4, 2, 3, 2, 1, 1] (8) False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2] (20) False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [1, 3, 5, 7, 9, 7, 5, 3, 1] (5) False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [1, 2, 3, 2, 1, 0, 1, 1] (7) False
  putStrLn "ok 149 HEP_OK_TOKEN"
  check 150 [1, 2, 3, 4, 5, 3] (6) False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [1, 2, 3, 5, 6] (1) False
  putStrLn "ok 151 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 152 [1, 4, 2, 5, 3, 2, 1, 1] (8) False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 2, 3, 2, 1, 0, 1, 0, 2, 2] (8) False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [1, 3, 5, 7, 9, 7, 5, 3, 1, 5] (7) False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (1) False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [1, 2, 1, 0] (14) False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 2, 3, 2, 1, 0, 1, 1] (4) False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12] (4) False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [1, 2, 4, 1, 0] (14) False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [2, 2, 1, 0] (21) False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [2, 2, 1, 4] (21) False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 2, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (1) False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [1, 2, 3, 4, 5, 6] (10) False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [1, 7, 2, 3, 4, 5, 6] (6) False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 2, 3, 1, 2, 1, 0, 1] (10) False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [1, 2, 3, 2, 1, 0, 9, 1] (0) False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [2, 3, 2, 1] (8) False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [30, 14, 2, 3, 4, 4, 5] (5) False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [7, 7] (7) False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [4, 2, 3, 2, 1, 1, 1] (0) False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [2, 2, 18, 0] (30) False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [1, 2, 3, 2, 1, 0, 9, 1, 1] (9) False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [1, 4, 2, 5, 1, 3, 2, 1, 1] (8) False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [2, 4, 6, 8, 10, 12, 16, 18, 20] (20) False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2] (20) False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (17) False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12] (4) False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [1, 4, 2, 5, 1, 14, 3, 2, 1, 1] (8) False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 2, 2, 1] (8) True
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 3, 2, 1, 0] (7) False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [1, 7, 2, 3, 4, 5, 6] (5) False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [1, 2, 5, 3, 4, 5, 6] (4) False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [2, 2, 18, 0] (31) False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16] (20) False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [0, 1, 4, 2, 5, 1, 3, 2, 1, 1] (8) False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [1, 2, 3, 4, 5, 6] (3) False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [1, 2, 3, 2, 1, 0, 1, 1, 1] (4) False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [2, 4, 6, 8, 10, 12, 16, 18, 20] (21) False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [1, 2, 3, 2, 1, 0, 1, 1] (9) False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [1, 1, 2, 3, 5, 6] (0) False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [14, 2, 3, 4, 5, 5] (6) False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 2, 5, 3, 4, 5, 6] (6) False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [0, 1, 2, 5, 1, 3, 2, 1, 1] (8) False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [2, 3, 1, 2, 1, 0, 1] (7) False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 3, 2, 3, 2, 1, 7, 2, 2] (20) False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [2, 1, 2, 3, 2, 1] (7) False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 4, 3, 3, 2, 1, 1, 1] (21) False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 2, 3, 2, 1, 0, 1, 0, 2, 2] (14) False
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [1, 2, 5, 3, 4, 5, 6, 5] (6) False
  putStrLn "ok 199 HEP_OK_TOKEN"
  check 200 [1, 2, 3, 7, 2, 1, 0, 1] (7) False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [1, 2, 3, 1, 0, 1, 1] (1) False
  putStrLn "ok 201 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 202 [3, 3, 3, 2, 1, 0, 1] (7) False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [1, 4, 3, 3, 2, 1, 1] (9) False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 4, 2, 3, 2, 1, 1, 1] (8) False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 3, 2, 1, 0, 2] (8) False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [1, 2, 30, 3, 2, 1, 0, 2] (7) False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [14, 2, 3, 4, 5, 5] (7) False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [1, 2, 3, 2, 1, 0, 12, 1, 1] (8) False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (16) False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [1, 2, 3, 4, 5, 6, 6] (7) False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [2, 6, 8, 10, 16, 18, 31, 20] (20) False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [1, 2, 3, 1, 2, 1, 0, 1] (30) False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [1, 2, 3, 2, 1, 0, 1, 1] (31) False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (19) False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 2, 3, 2, 1, 0, 1, 1, 1] (9) False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [1, 4, 3, 3, 12, 1, 1, 1, 1] (7) False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [0, 1, 2, 5, 1, 31, 3, 2, 1] (8) False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, 2, 3, 2, 1, 0, 1] (31) False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [1, 2, 2, 2, 1, 0, 2] (9) False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 2, 3, 2, 1, 0, 1] (14) False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 2, 4, 1, 0] (2) False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [1, 2, 2, 1] (7) True
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [30, 14, 2, 4, 4, 5] (10) False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [14, 2, 3, 4, 5, 3] (6) False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16] (1) False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [1, 3, 5, 7, 9, 7, 3, 1, 5] (7) False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 30, 3, 1, 5, 7, 9, 7, 5, 3, 1, 5] (8) False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (21) False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [2, 2, 1, 0] (20) False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [1, 2, 3, 6, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 2] (20) False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12, 6] (3) False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [1, 2, 3, 7, 2, 1, 0, 1] (6) False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, 2, 3, 2, 1, 0, 1] (30) False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 2, 4, 5, 0] (14) False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [1, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (1) False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 2, 3, 2, 1, 0, 1] (12) False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [2, 4, 6, 8, 10, 12, 16, 18, 20] (13) False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [1, 4, 2, 3, 2, 1, 1, 1] (9) False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [1, 2, 3, 2, 1, 0, 9, 1] (30) False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [1, 4, 31, 3, 3, 2, 2, 1, 1, 1] (21) False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [1, 5, 7, 9, 7, 5, 3, 1, 5] (7) False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (21) False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [1, 2, 5, 3, 4, 5, 6, 5, 5] (6) False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [7, 2, 4, 5, 5] (6) False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 4, 2, 3, 2, 0, 1] (8) False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [1, 4, 2, 5, 3, 2, 1] (8) False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [2, 2, 1, 0, 2] (17) False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [2, 4, 6, 8, 10, 14, 17, 17, 20, 12] (4) False
  putStrLn "ok 249 HEP_OK_TOKEN"
  check 250 [1, 2, 3, 2, 1, 0, 1, 1, 1] (1) False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12] (3) False
  putStrLn "ok 251 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 252 [0, 1, 4, 2, 5, 1, 3, 2, 1, 1] (10) False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 5, 7, 9, 7, 5, 1, 5] (8) False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [0, 2, 3, 2, 1, 0, 1, 1, 1] (31) False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [2, 4, 6, 8, 10, 12, 14, 17, 17, 20, 12] (11) False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [1, 5, 2, 3, 4, 5, 6] (2) False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (17) False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [1, 2, 11, 4, 5, 6] (4) False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [1, 4, 2, 5, 3, 2, 1, 1] (21) False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [] (6) True
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 3, 5, 7, 4, 9, 7, 5, 3, 1] ((-1)) False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [14, 2, 3, 4, 5, 3] (5) False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [1, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (2) False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [14, 2, 3, 4, 5, 18, 3] (6) False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 10, 3, 1, 2, 1, 0, 1] (30) False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [30, 14, 4, 4, 5] (10) False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [1, 3, 1, 0] (7) False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 2, 2, 1, 0] (6) False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [1, 30, 3, 5, 7, 9, 7, 5, 3, 1, 5] (8) False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, 5, 7, 10, 7, 5, 3, 1, 5] (7) False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [1, 2, 3, 4, 5, 6] (9) False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 2, 1, 0] (6) False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [1, 3, 18, 4, 1, 0] ((-1)) False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [2, 2, 18, 0] (13) False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 4, 2, 5, 3, 2, 1, 1] (9) False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [1, 4, 31, 3, 3, 2, 2, 1, 1, 1] (9) False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [1, 2, 3, 2, 1, 1, 0, 1, 1] (31) False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [1, 2, 2, 3, 4, 5, 6] (5) False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [1, 2, 4, 3, 4, 5, 7] (7) False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [1, 2, 5, 3, 4, 5, 6] (1) False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [2, 3, 2, 1, 0, 1] (9) False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [2, 4, 6, 8, 10, 14, 17, 17, 20, 12, 10] (4) False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [30, 14, 4, 4] (10) False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3] (20) False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12] (2) False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [1, 2, 3, 2, 1, 0, 1] (42) False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [2, 4, 8, 10, 12, 14, 16, 18, 21] (20) False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (22) False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 2, 11, 4, 5, 6] (10) False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [1, 2, 3, 2, 1, 0, 1, 21, 3] (2) False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (13) False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [1, 2, (-1), 4, 5, 0] (13) False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [1, 4, 3, 4, 5, 6] (6) False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [1, 2, 31, 1, (-1), 0] (6) False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 2, 3, 8, 2, 1, 0, 1] (7) False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [14, 2, 4, 5, 3] (6) False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [2, 2, 1, 4] (12) False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [2, 2, 1] (8) False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [1, 2, 3, 1, 2, 1, 0, 1, 2] (30) False
  putStrLn "ok 299 HEP_OK_TOKEN"
  check 300 [1, 4, 3, 3, 2, 1, 1, 1] (8) False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (19) False
  putStrLn "ok 301 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 302 [2, 1, 0] (22) False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12] (30) False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [1, 2, 4, 5, 6] (6) False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [1, 4, 3, 3, 2, 1, 1, 4] (2) False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 2, 2] (19) False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [1, 2, 1, 0, 0] (14) False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [1, 2, 5, 3, 4, 5, 6] (20) False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [4, 2, 3, 2, 0] (8) False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [1, 3, 5, 7, 4, 9, 7, 5, 1] ((-1)) False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [30, 14, 2, 4, 5] (10) False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [1, 4, 2, 3, 2, 0, 1] (0) False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [1, 2, 5, 3, 4, 4, 6, 5] (6) False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [0, 1, 9, 2, 5, 1, 3, 2, 1, 1] (8) False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 2, 2, 1, 2, 3, 2, 2, 2, 3, 2, 2, 2] (17) False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [30, 14, 2, 3, 4, 4, 5] (6) False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [2, 4, 11, 6, 8, 10, 12, 14, 17, 18, 20, 12, 6] (3) False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [1, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (21) False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (22) False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [2, 3, 2, 1] (7) False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [1, 4, 3, 3, 1, 1, 1, 1] (21) False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [0, 5, 1, 2, 0, 4, 5, 6] (5) False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [1, 5, 3, 5, 6, 5] (6) False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [1, 2, 1] (14) True
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [1, 2, 3, 4] (21) False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [4, 2, 3, 2, 0, 2] (8) False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2] (6) False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3] (16) False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [1, 2, 3, 2, 1, 0, 1, 1] (16) False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12] (9) False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [1, 2, 1, 3, 2, 1, 0] (7) False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [1, 2, 3, 4, 6] (9) False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [0, 1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 2, 16] (1) False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [1, 1, 2, 3, 1, 0, 1, 1] (1) False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [1, 2, 2, 1, 0, 1] (7) False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [1, 2, 3, 1, 2, 1, 0, 1, 2] (7) False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [1, 2, 9, 3, 2, 1, 0, 9, 1] (22) False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (30) False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [1, 2, 1, 2, 1, 2, 3, 2, 1, 2, 2, 2, 3] (1) False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [1, 3, 2, 1, 2, 2] (6) False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, 3, (-1), 4, 5, 0] (13) False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [1, 4, 3, 3, 2, 1, 1] (7) False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [14, 2, 4, 5, 3, 3] (6) False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [14, 2, 3, 4, 5, 3] (16) False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [1, 2, 3, 2, 1, 0, 1, 1, 1] (31) False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [2, 2, 1, 4] (6) False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [7] (6) False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [2, 3, 2, 1] (0) False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [1, 2, 3, 21, 5, 6, 4] (14) False
  putStrLn "ok 349 HEP_OK_TOKEN"
  check 350 [2, 4, 6, 8, 10, 14, 17, 17, 20, 12, 8] (10) False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [1, 2, 4, 1, 0, 4] (14) False
  putStrLn "ok 351 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 352 [1, 2, 3, 2, 1, 2] (6) False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 2, 4, 5, 0] (15) False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [1, 2, 3, (-1), 2, 1, 2, 0, 1] (4) False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 1, 16] (31) False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [1, 2, 3, 1, 2, 1, 2, 3, 2, 20, 2, 3, 2, 2, 3, 3] (16) False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [1, 4, 3, 3, 12, 1, 1, 1, 1] (6) False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 4, 2, 1, 7, 2, 2] (19) False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [7] (8) True
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, 2, 2, 3, 2, 1, 0] (7) False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [0, 1, 2, 5, 1, 31, 3, 2, 1] (13) False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [0, 1, 15, 5, 1, 3, 2, 1, 1] (8) False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [6, 8, 10, 16, 19, 31, 20] (20) False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 2, 3, 2, 1, 0, 14] (16) False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [1, 2, 5, 3, 4, 4, 6, 5, 3] (6) False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [1, 2, 3, 1, 2, 1, 0] (9) False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [1, 2, 42, 3, 4] (5) False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [1, 3, 2, 1, 1, 2] (6) False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [2, 3, 2, 1, 0] (21) False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 22] (19) False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [1, 2, 3, 2, 1, 0, 1, 1, 2, 1] (15) False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [1, 6, 3, 5, 7, 9, 7, 5, 3, 1] (17) False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [1, 4, 3, 4, 5, 6] (13) False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 1, 2, 1, 2, 3, 2, 1, 2, 2, 2, 3] (15) False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [30, 14, 4, 4, 4] (10) False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12, 12] (4) False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [6, 8, 10, 16, 19, 31, 20, 20] (42) False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [2, 4, 6, 8, 10, 12, 14, 7, 17, 18, 20, 12, 6] (3) False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [1, 2, 3, 1, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3, 3, 3] (20) False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [2, 2, 1, 1, 0] (20) False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [14, 2, 3, 4, 5, 3] (4) False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [1, 4, 3, 3, 2, 1, 1] (10) False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [4, 2, 3, 2, 0, 2, 2] (8) False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [1, 2, 1, 2, 1, 2, 3, 1, 2, 3, 2, 2, 3] (1) False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [2, 3, 1, 4, 5, 6] (0) False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [1, 2, 1, 1, 2] (6) False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [1, 2, 2, 3, 1, 0] (7) False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 2, 3, 2, 1, 0, 1, 1, 1] (19) False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [1, 7, 2, 3, 4, 5, 6] (16) False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [1, 5, 7, 21, 7, 5, 1, 5] (7) False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 11, 2, 3, 2, 1, 7, 2, 2] (20) False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 2, 3, 2, 1, 0, 9, 1] (22) False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [30, 14, 4, 4, 4, 4] (16) False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [2, 2, 1, 0, 2, 2] (0) False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [1, 5, 7, 9, 7, 5, 3, 1, 5, 5] (7) False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [1, 3, 2, 2, 1, 1, 2, 1] (6) False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [10, 2, 2, 1, 0, 2] (17) False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [1, 3, 5, 7, 9, 7, 5, 3, 1, 7] (30) False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [1, 1, 7, 2, 3, 4, 5, 6] (4) False
  putStrLn "ok 399 HEP_OK_TOKEN"
  check 400 [13, 2, 3, 4, 5, 3] (4) False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [1, 3, 2, 2, 1, 1, 2, 1, 1] (6) False
  putStrLn "ok 401 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 402 [1, 31, 1, 2, 3, 1, 0, 1, 1] (1) False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 3, 2] (19) False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [1, 2, 3, 1, 2, 1, 2, 3, 2, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [3, 3, 2, 1, 1, 1] (21) False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [1, 2, 30, 3, 1, 0, 1, 1, 1] (2) False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [2, 2, 18, 0] (29) False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, 2, 2, 3, 4, 5, 6, 2] (5) False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [1, 2, 2, 3, 2, 1, 2, 3, 1, 2, 3, 2, 1] (21) False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [1, 10, 31, 3, 1, 2, 1, 0, 1] (30) False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [7, 1, 2, 1, 0, 0] (14) False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [2, 1, 2, 3, (-1), 2, 1, 2, 0, 1] (4) False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [2, 3, 1, 4, 5, 6] ((-1)) False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [1, 2, 3, 2, 1, 0, 1, 1, 0] (4) False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [2, 3, 2, 1, 0, 1] (8) False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [1, 2, 4, 5, 6] (9) False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [1, 3, 2, 2, 1, 1, 2, 1, 1] (5) False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [1, 7, 2, 3, 4, 5, 6] ((-1)) False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [1, 2, 3, 2, 1, 0, 9, 1, 3] (22) False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [1, 3, 18, 16, 7, 0] ((-1)) False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [2, 2, 4] (6) False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 2, 15, 3, 2, 1, 0, 1] (7) False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 3, 5, 6, 1] (20) False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [2, 4, 6, 8, 17, 10, 12, 13, 17, 20, 12] (2) False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 4, 2, 5, 2, 1, 1] (9) False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [1, 4, 2, 5, 1, 3, 3, 2, 1, 1] (8) False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [2, 2, 4] ((-1)) False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [1, 29, 1, 2, 1, 0, 4, 1] (7) False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (19) False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [1, 2, 3, 5, 6] (5) False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [1, 2, 3, 3, 1, 2, 3, 2, 2, 3, 2, 16] (20) False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [1, 2, 3, 2, 2, 3, 2, 1, 2, 3, 2, 2, 2] (22) False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 3, 2, 1, 2, 3, 2, 1, 1, 2, 3, 2, 1, 2, 2] (7) False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, 2, 3, 2, 20, 2, 3, 2, 1, 1, 3, 2, 3, 2, 1, 7, 2, 2] (20) False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [1, 2, 3, 6, 2, 1, 1, 3, 2, 2, 3, 2, 2, 3, 2] (20) False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [1, 3, 5, 7, 9, 7, 5, 3, 1, 3] (6) False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [4, 2, 3, 1, 1, 1] (0) False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [4, 2, 3, 2, 0, 2] (9) False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [13, 3, 4, 5, 3, 3] (42) False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [1, 2, 1, 2, 1, 2, 3, 1, 2, 3, 2, 3] (1) False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 2, 3, 1, 2, 3, 2, 2, 3, 2, 16] (13) False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 2, 3, 2, 1, 3] (29) False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [1, 2, 3, 2, 1, 0, 1] (5) False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [2, 4, 6, 8, 10, 12, 13, 17, 20, 12] (2) False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [1, 4, 2, 5, 3, 2, 1, 2] (20) False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [1, 29, 1, 2, 1, 17, 4, 1] (7) False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [1, 2, 1, 3, 2, 1, 0, 9, 1] (30) False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [1, 4, 2, 5, 1, 3, 3, 2, 1] (8) False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [2, 2, 1, 0, 2, 2] (30) False
  putStrLn "ok 449 HEP_OK_TOKEN"
  check 450 [1, 2, 3, 2, 1, 0, 1, 0, 2, 2] (20) False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [1, 2, 3, 1, 2, 1, 16, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 451 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 452 [1, 2, 4, 2, 3, 2, 0, 1] (0) False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [1, 31, 1, 2, 3, 1, 1, 1] (1) False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [3, 3, 2, 1, 1, 1, 1] (10) False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [1, 4, 3, 3, 2, 1, 1, 4] (31) False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [1, 4, 2, 3, 2, 0, 1, 2] (8) False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [3, 3, 3, 2, 1, 0, 7] (7) False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [30, 14, 4, 4, 4, 4] (6) False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [1, 4, 3, 4, 5, 6] (8) False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [1, 2, 4, 5, 6] (4) False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 20, 12] (22) False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [1, 2, 3, 2, 1, 1, 0, 9, 1] (31) False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (21) False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [1, 2, 3, 3, 1, 1, 2, 3, 2, 1, 2, 3, 2, 16] (20) False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [6, 8, 10, 19, 3, 31, 20] (20) False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [6, 16, 8, 10, 19, 3, 31, 20] (20) False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [1, 2, 1, 1, 3, 2, 1, 0] (7) False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [1, 0, 2, 5, 3, 4, 5, 6] (20) False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [1, 3, 2, 2, 1, 1, 2, 1, 1, 1] (5) False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [17, 3, 1, 4, 5, 6] ((-1)) False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [1, 5, 7, 9, 7, 5, 1, 5] (16) False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [1, 30, 5, 7, 9, 7, 5, 3, 1, 5] (29) False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [13, 3, 4, 5, 3] (13) False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [2, 5, 2, 1] (4) False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [2, 4, 6, 8, 10, 12, 14, 17, 18, 20, 12] (4) False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [1, 2, 3, 2, 2, 3, 2, 1, 2, 2, 2, 2] (22) False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 7, 3, 5, 7, 9, 7, 5, 3, 1] (7) False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [7, 2, 5, 5, 5] (6) False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [1, 31, 3, 2, 1, 0, 1] (18) False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [2, 4, 5, 8, 10, 12, 16, 18, 20] (13) False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [7] (21) True
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [2, 2, 18, 0] (7) False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [1, 5, 3, 6, 5, 1] (5) False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [1, 3, 5, 7, 4, 9, 7, 5, 1] (42) False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [1, 1, 2, 3, 5, 6, 3] (0) False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [15, 3, (-1), 4, 5, 0] (13) False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [1, 2, 3, 2, 1, (-1), 1] (7) False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [1, 14, 3, 4, 1] (4) False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [2, 5, 3, 4, 5, 6] (6) False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 2] (21) False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [14, 3, 1, 0] (7) False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [30, 14, 4, 5, 4] (10) False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [0, 1, 15, 5, 1, 3, 2, 1, 0] (8) False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [1, 3, 5, 7, 9, 7, 5, 3, 1] (29) False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 2, 2, 0, 1, 0] (6) False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [2, 2, 18, 1, 0] (29) False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [1, 2, 5, 3, 4, 5, 6, 5] (21) False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [4, 2, 3, 2, 0, 2] (12) False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [30, 2, 3, 4, 5, 3] (6) False
  putStrLn "ok 499 HEP_OK_TOKEN"
  check 500 [1, 4, 2, 5, 3, 2, 1, 1] (22) False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 2, 5, 6] (31) False
  putStrLn "ok 501 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 502 [1, 2, 31, 1, 0] (16) False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [1, 2, 2, 3, 1, 0] (8) False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [1, 4, 2, 5, 3, 2, 1, 2, 2] (21) False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [1, 2, 3, 1, 2, 13, 1, 0, 1] (30) False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [1, 5, 7, 9, 7, 5, 3, 1, 5, 5, 1] (7) False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 2, 1, 1, 3, 2, 1, 0] (8) False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1, 16] (31) False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [30, 14, 4, 4, 5, 30] (10) False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [3, 4, 16, 6, 10, 14, 17, 17, 20, 12] (4) False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [1, 3, 2, 5, 7, 9, 7, 5, 3, 13, 1, 5] (9) False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 2, 5, 3, 4, 4, 6, 5, 3] (10) False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 2, 3, 5, 6, 5] (20) False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [1, 5, 7, 9, 7, 5, 1, 5] (5) False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [1, 5, 2, 4, 5, 6] (9) False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 2, 3, 1, 2, 3, 2, 2, 3, 2, 16] (4) False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, 2, 3, 2, 1, 2, 3, 2, 30, 1, 3, 2, 3, 2, 1, 7, 3, 2] (18) False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [1, 30, 3, 7, 9, 7, 5, 3, 1, 5] (8) False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [4, 7, 3, 2, 1, 1, 1] (0) False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [7, 1, 2, 1, 0, 0, 0] (30) False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2, 3] (1) False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [2, 2, 1, 0, 2, 18] (0) False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [1, 4, 2, 5, 3, 2, 1, 1] (15) False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [1, 2, 3, 2, 1, (-1)] (8) False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [7, 2, 5, 5, 5, 5] (1) False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 2, 2, 1, 3] (29) False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 4, 2, 1, 1, 3, 2, 1, 0] (4) False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1] (21) False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [6, 8, 10, 16, 19, 31, 20] (15) False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [1, 2, 3, 5, 6, 1] (19) False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [1, 2, 3, 2, 1, 0, 1, 1] (17) False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [2, 4, 5, 8, 10, 12, 16, 18, 20] (15) False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [14, 2, 3, 4, 5, 5] (5) False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [1, 2, 2, 3, 4, 5, 6, 2] (4) False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [1, 2, 3, 2, 1, 0, 1, 1, 0, 1] (4) False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [0, 1, 2, 5, 1, 31, 3, 2, 1, 31] (8) False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 6, 1, 2, 2] (14) False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [1, 2, 3, 6, 2, 1, 1, 3, 2, 2, 3, 2, 2, 3, 2] (4) False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [1, 2, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 1, 2] (14) False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [1, 2, 15, 3, 2, 1, 0, 1] (8) False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [1, 2, 3, 2, 1, 13, 1] (30) False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [2, 3, 1, 4, 5, 6, 2] ((-1)) False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 2, 4, 7, 0] (15) False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [1, 4, 3, 3, 3, 2, 1, 1] (9) False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [2, 2, 18, 19, 0] (42) False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 4, 2, 5, 2, 2, 1, 1] (15) False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [1, 3, 18, 16, 7, 0, 16] (9) False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 2, 2, 1, 0, 1] (22) False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [1, 30, 3, 7, 9, 7, 5, 3, 5] (8) False
  putStrLn "ok 549 HEP_OK_TOKEN"
  check 550 [1, 2, 3, 3, 1, 2, 3, 1, 2, 3, 2, 16] (1) False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [1, 2, 5, 1, 3, 2, 1, 1] (3) False
  putStrLn "ok 551 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 552 [1, 2, 2, 1, 0, 2] (7) False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [1, 2, 2, 3, 1, 0] (18) False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [2, 1, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] ((-1)) False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [2, 4, 8, 10, 12, 14, 16, 18, 21, 16] (20) False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [14, 2, 4, 5, 5, 3] (3) False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [4, 2, 3, 2, 1, 1, 1] (42) False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [10, 2, 2, 1, 0, 2] (11) False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 4, 3, 3, 4, 29, 2, 1, 1] (9) False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [4, 2, 3, 1, 1, 1] (12) False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [1, 3, 5, 7, 9, 7, 5, 3, 1] (7) False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [1, 2, 3, 2, 1, 2] (7) False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [2, 6, 4, 6, 8, 10, 12, 16, 18, 20] (20) False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 2, 1, 1, 3, 2, 5, 1, 0] (7) False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [1, 2, 5, 3, 4, 5, 6, (-1)] (6) False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [14, 2, 3, 4, 5, 3] (31) False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [1, 15, 2, 11, 2, 1, (-1)] (20) False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 3, 1, 16, 3] (31) False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [1, 4, 4, 4, 5, 6] (19) False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [1, 7, 2, 3, 4, 5, 6] (22) False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [20, 2, 4, 6, 8, 10, 12, 13, 17, 17, 20, 12, 2] (4) False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [1, 2, 30, 2, 1, 0, 1, 0, 2, 2] (20) False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [2, 2, 1, 1, 0] (19) False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [2, 5, 6, 8, 10, 30, 14, 17, 17, 20, 12, 10] (4) False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [2, 2, 0, 2, 18] (12) False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [0, 1, 2, 5, 1, 31, 3, 2, 1, 31, 2] (8) False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [1, 3, 7, 2, 0, 1] (7) False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [1, 2, 3, 2, 1, 2, 2] (17) False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [1, 2, 3, 1, 2, 1, 0] (19) False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [1, 2, 3, 2, 1, 0, 1, 0, 1] (0) False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [2, 6, 18, 8, 10, 16, 18, 31, 20] (20) False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [1, 1, 2, 3, 2, 1, (-1), 1] (9) False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 1, 4] ((-1)) False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [7, 2, 4, 5, 5, 2] (16) False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [4, 2, 3, 2, 0, 1, 2] (8) False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [19, 4, 8, 10, 12, 14, 16, 18, 21, 16] (20) False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [6, 3, 3, 2, 1, 0, 1] (7) False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [30, 14, 15, 4, 4, 5] (10) False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [1, 3, 5, 7, 9, 7, 5, 3, 1, 3, 5] (6) False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [2, 4, 6, 8, 10, 12, 14, 17, 17, 20] (4) False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [2, 4, 6, 8, 10, 12, 14, 17, 18, 12] (22) False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [1, 2, 3, 2, 1, 0, 1, 1, 2, 1] (5) False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 31, 1, 2, 3, 1, 0, 1, 1, 2] (1) False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [1, 3, 2, 1, 2, 2] (17) False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [14, 2, 4, 5, 3, 3, 3] (6) False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [1, 2, 3, 2, 1, 0, 9, 1] (1) False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [1, 6, 2, 3, 4, 5, 6, 2] (4) False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [1, 3, 2, 1, 1, 2] (7) False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [4, 1, 3, 2, 1, 0] (8) False
  putStrLn "ok 599 HEP_OK_TOKEN"
  check 600 [3, 3, 3, 15, 1, 0, 1] (7) False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [1, 2, 2, 3, 2, 1, 0] (9) False
  putStrLn "ok 601 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 602 [1, 4, 2, 5, 3, 2, 1] (7) False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [2, 4, 6, 8, 10, 12, 14, 11, 17, 17, 10, 20, 12] (22) False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [7, 2, 5, 5, 5] (1) False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [1, 2, 17, 1, 2, 1, 16, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [1, 2, 3, 2, 1, 0, 1] (15) False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [2, 5, 2, 1, 0, 2, 2, 2, 2] (0) False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [0, 2, 2, 2, 1, 2, 3, 2, 1, 2, 3, 2, 3, 2] (1) False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [1, 2, 3, 3, 1, 2, 3, 2, 1, 2, 9, 1, 16, 1] (31) False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [1, 3, 18, 16, 7, 12, 16, 16] (9) False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [1, 31, 1, 2, 3, 1, 1, 1] (0) False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [] (10) True
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [] (8) True
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [3] (0) False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10] (100) False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [10] (5) False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [] (1) True
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [2] (1) False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [2] (3) True
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [2, 5, 2] (10) True
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [1, 2, 3, 4] (8) False
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [1, 3, 5, 4, 7, 9, 7, 5, 3, 1, 5] (6) False
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 2] (19) False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1, 2, 3, 2, 1, 0, 0, 0] (7) False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (18) False
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (19) False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2] (0) False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [1, 2, 3, 1] (5) False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 2, 3, 2, 1, 0] (8) False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1, 10, 2, 4, 3, 2, 1, 4] (7) False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [1, 1, 2, 3] (1) False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [4, 6, 8, 10, 12, 14, 16, 18, 20] (20) False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (19) False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 2, 14, 4] (5) False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 4, 3, 2, 2] (20) False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [1, 2, 2, 1, 2, 3, 2, 1, 2, 2, 2] (3) False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [1, 2, 3, 4] (9) False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [1, 2, 3, 2, 1, 14, 3, 2, 1, 2, 3, 2, 2] (20) False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 2, 4] (5) False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [1, 2, 3, 2, 1, 2, 3, 2, 1, 3, 2, 1] (20) False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [1, 2, 3, 4, 4] (5) False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [30, 2, 3, 4, 4] (5) False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1] (6) False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [1, 2, 3, 2, 1, 2, 3, 2, 1, 3, 2, 1] (19) False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [2, 3, 2, 1, 0] (8) False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 3, 2, 2, 2] (0) False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 14] (20) False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1] (19) False
  putStrLn "ok 649 HEP_OK_TOKEN"
  check 650 [30, 2, 3, 4, 4] (12) False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [1, 3, 5, 7, 4, 9, 7, 5, 3, 1] (30) False
  putStrLn "ok 651 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 652 [4, 6, 8, 10, 12, 14, 16, 18, 20] (7) False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [6, 1, 3, 5, 4, 7, 9, 7, 5, 3, 1, 5] (6) False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [30, 3, 3, 4, 4] (12) False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 3] (5) False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [1, 2, 3, 2, 1, 2, 18, 3, 2, 1, 4, 3, 2, 2] (20) False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [30, 2, 3, 2, 4, 4] (5) False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [8, 1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5] (30) False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [30, 3, 3, 4, 4] (11) False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [30, 2, 3, 2, 4, 4] (4) False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1] (12) False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5] (30) False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [1, 3] (7) False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [4, 6, 8, 10, 12, 14, 16, 18, 20] (5) False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [30, 12, 2, 3, 2, 4, 4] (0) False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [1, 2, 3, 4, 5, 6, 2] (6) False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [1, 2, 3, 4, 5, 6] (7) False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 2] (0) False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [1, 2, 3, 2, 2, 1, 2, 3, 2, 1, 3, 2, 1, 2] (20) False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [1, 1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1, 1] (19) False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [4, 6, 8, 10, 12, 14, 18, 11] (5) False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 1] (19) False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [1, 3, 4, 5, 6, 2] (19) False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [1, 2, 3, 2, 1, 18, 3, 3, 2, 1, 2, 3, 2, 2] (21) False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1, 3] (19) False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 5, 7, 9, 7, 5, 3, 1] (30) False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1, 2, 3, 2, 1, 2, 3, 3, 2, 1, 2, 4, 2, 2] ((-1)) False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (9) False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1, 1] (31) False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1, 3] (6) False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [1, 3, 4, 5, 6, 2] (20) False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [30, 3, 3, 4, 4] (18) False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [1, 8, 2, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (7) False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [1, 2, 2, 1, 2, 3, 2, 1, 2, 19, 2, 3] (3) False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [1, 3] (4) False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [1, 1, 8, 2, 3, 2, 1, 3, 2, 1, 2, 3, 2, 1] (6) False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [4, 6, 8, 10, 12, 14, 16, 18, 20, 12] (19) False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [1, 2, 3, 2, 1, 2, 3, 2, 1, 2, 2, 2] (0) False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [1, 3, 2, 1, 2, 3, 2, 1, 2, 3, 2, 1] (19) False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 2, 3, 2, 30] (14) False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [1, 3, 4, 5, 6, 2] (21) False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [1, 3, 5, 7, 4, 9, 7, 5, 3, 1, 5] (9) False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [30, 2, 3, 2, 4, 4] (12) False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [1, 14] (7) False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [1, 2, 3, 2, 7, 2, 3, 2, 1, 2, 2, 2, 2] (12) False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [1, 8, 2, 3, 2, 1, 3, 2, 2, 1, 2, 3, 2, 1] (12) False
  putStrLn "ok 696 HEP_OK_TOKEN"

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
  putStrLn "OK"
