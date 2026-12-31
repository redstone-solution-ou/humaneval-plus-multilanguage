module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [String] -> [Integer] -> Integer -> IO ()
check c operators operands expected = do
  let result = doAlgebra operators operands
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 ["**", "*", "+"] [2, 3, 4, 5] (37)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ["+", "*", "-"] [2, 3, 4, 5] (9)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 ["//", "*"] [7, 3, 4] (8)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ["+", "-", "*", "//"] [5, 2, 3, 4, 7] (6)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ["**", "-", "//"] [9, 2, 5, 3] (80)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ["*", "-", "*", "//"] [3, 6, 2, 4, 2] (14)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 ["-", "//", "+", "*"] [10, 2, 4, 3, 6] (28)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ["+", "-", "*", "**"] [2, 3, 4, 5, 2] ((-95))
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ["*", "+", "-"] [1, 2, 3, 4] (1)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ["-", "+", "*", "**"] [5, 4, 3, 2, 1] (7)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ["*", "//", "-"] [10, 5, 3, 2] (14)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ["**", "+", "-"] [3, 2, 1, 4] (6)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ["*", "+", "//"] [2, 5, 3, 8] (10)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ["-", "+", "*", "**"] [5, 3, 3, 2, 1] (8)
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ["*", "-", "*"] [10, 5, 3, 2] (44)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 ["-", "//", "-"] [10, 5, 3, 2] (7)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ["*", "*", "-"] [10, 5, 3, 2] (148)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ["-", "+", "*", "**"] [5, 3, 3, 2, 2] (14)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ["*", "*", "-"] [9, 10, 3, 2] (268)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ["*", "-", "*", "//"] [2, 6, 2, 4, 2] (8)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 ["+", "-", "*", "*"] [2, 3, 4, 5, 2] ((-35))
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ["*", "+", "//"] [2, 3, 8, 5] (7)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ["-", "//", "+", "*"] [9, 2, 4, 3, 6] (27)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ["*", "+", "//"] [2, 5, 4, 8] (10)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ["*", "-", "**"] [10, 5, 3, 2] (41)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ["-", "+", "*", "**"] [5, 3, 2, 2, 2] (10)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ["-", "//", "+"] [10, 2, 4, 3] (13)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ["*", "//", "//"] [2, 5, 8, 5] (0)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ["-", "//", "-"] [10, 2, 3, 2] (8)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ["*", "//"] [2, 5, 5] (2)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ["-", "+", "**", "**"] [5, 3, 3, 2, 2] (83)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ["**", "**", "//"] [9, 2, 5, 3] (1144561273430837494885949696427)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ["*", "-", "*", "//"] [2, 6, 2, 3, 2] (9)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ["*", "//", "+"] [2, 5, 8, 5] (6)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ["-", "+", "*", "**"] [5, 4, 3, 2, 2] (13)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 ["//", "//", "+"] [2, 4, 3, 4] (4)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ["+", "//", "//"] [2, 5, 4, 8] (2)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ["**", "//", "//"] [2, 5, 4, 8] (1)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ["**", "+", "//"] [2, 5, 4, 8] (32)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ["*", "//", "//"] [2, 3, 8, 5] (0)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ["-", "//", "+", "*", "*"] [10, 2, 4, 2, 6, 2] (34)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ["*", "-", "*", "*"] [10, 5, 3, 2, 5] (20)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ["**", "+", "-"] [3, 2, 0, 4] (5)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ["-", "+", "*", "**"] [5, 5, 3, 2, 2] (12)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ["-", "//", "+", "*", "*"] [10, 2, 4, 2, 5, 2] (30)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ["**", "**", "//"] [9, 2, 5, 4] (858420955073128121164462272320)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ["-", "-", "+", "*", "*"] [10, 2, 4, 2, 5, 2] (24)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ["*", "*", "-"] [10, 4, 3, 2] (118)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ["-", "+", "*", "**"] [8, 4, 2, 2, 2] (12)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ["+", "//", "*", "**"] [2, 3, 4, 5, 2] (2)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ["//", "+", "//"] [2, 4, 3, 4] (0)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ["-", "+", "-", "**"] [5, 4, 3, 2, 1] (2)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 ["-", "+", "**", "**"] [5, 5, 3, 2, 2] (81)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ["-", "+", "**"] [5, 3, 3, 2] (11)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ["+", "-", "*", "**"] [8, 3, 4, 5, 2] ((-89))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ["+", "//", "*", "**"] [2, 3, 3, 5, 2] (27)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ["-", "+", "-", "**", "**"] [5, 4, 3, 2, 1, 5] (2)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ["-", "//", "+", "*", "*"] [10, 2, 4, 3, 5, 2] (40)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ["-", "+", "*", "**", "*"] [5, 3, 2, 2, 2, 2] (18)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ["**", "**", "//"] [9, 2, 6, 4] (2947546144434645792880218215353129666419552898068960277274240)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ["//", "+", "//"] [1, 4, 3, 4] (0)
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ["+", "-", "*", "**", "+"] [2, 2, 3, 4, 5, 2] ((-3066))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ["*", "*", "-"] [10, 5, 10, 2] (498)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ["-", "//", "-"] [2, 3, 6, 2] (0)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ["-", "+", "**", "**"] [5, 3, 3, 2, 1] (11)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ["+", "+", "//"] [6, 4, 3, 8] (10)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ["//", "+", "//"] [8, 4, 3, 4] (2)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ["**", "//"] [9, 5, 4] (14762)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ["**", "+", "-"] [4, 2, 0, 4] (12)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ["*", "-", "**"] [10, 5, 2, 6] ((-14))
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ["-", "+", "**"] [10, 3, 3, 2] (16)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ["**", "+", "//"] [8, 5, 4, 8] (32768)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ["**", "+", "-"] [2, 2, 2, 4] (2)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ["*", "**", "//", "-"] [10, 5, 3, 3, 2] (414)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ["-", "//", "+", "//", "*", "*"] [10, 2, 4, 3, 5, 2, 4] (10)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ["**", "+", "-"] [0, 2, 1, 4] ((-3))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 ["-", "//", "-"] [1, 5, 3, 2] ((-2))
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ["//", "-"] [1, 5, 3] ((-3))
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ["-", "-", "//"] [1, 5, 3, 2] ((-5))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ["//", "+", "*", "**"] [5, 3, 3, 2, 2] (13)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ["**", "+", "-"] [2, 8, 2, 4] (254)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ["*", "//", "+"] [2, 5, 8, 6] (7)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ["-", "+", "**"] [5, 3, 2, 3] (10)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ["*", "-"] [10, 5, 2] (48)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ["-", "+", "*", "**", "*"] [5, 3, 2, 2, 2, 4] (34)
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ["**", "+", "-"] [3, 2, 0, 5] (4)
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ["*", "*"] [9, 10, 3] (270)
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ["//", "+"] [4, 3, 4] (5)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ["-", "+", "*", "**"] [8, 4, 2, 1, 2] (6)
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ["*", "-", "*", "*", "-"] [10, 5, 3, 2, 5, 3] (17)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ["*", "//"] [2, 3, 8] (0)
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ["**", "//", "//"] [5, 4, 8, 4] (19)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 ["+", "-", "*", "//"] [3, 2, 3, 4, 7] (4)
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ["*", "-", "-", "*"] [10, 5, 3, 2, 5] (37)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 ["-", "+", "-", "**", "**", "+"] [5, 4, 3, 2, 1, 5, 2] (4)
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ["*", "*", "-", "*"] [10, 10, 5, 10, 2] (480)
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 ["//", "+", "//", "//"] [8, 4, 3, 4, 4] (2)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 ["-", "+", "**", "**"] [5, 3, 10, 2, 1] (102)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ["**", "+", "-"] [3, 1, 1, 4] (0)
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ["**", "+", "-", "+"] [2, 2, 2, 4, 2] (4)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ["*", "+", "-"] [10, 4, 3, 2] (41)
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ["*", "+", "//"] [2, 3, 8, 3] (8)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ["+", "-", "*", "*"] [2, 3, 4, 5, 10] ((-195))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ["+", "-", "*", "//"] [10, 5, 2, 3, 9] (15)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ["*", "**", "-", "//"] [5, 2, 7, 10, 3] (637)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ["**", "-", "//", "+", "*"] [2, 3, 4, 5, 6, 7] (50)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ["//", "-", "*", "**", "+"] [10, 3, 5, 2, 7, 1] ((-636))
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ["*", "*", "-", "**", "//", "+"] [2, 4, 5, 2, 10, 3, 8] ((-293))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ["//", "**", "-", "+"] [7, 5, 3, 9, 2] ((-7))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ["*", "+", "//", "-", "**"] [9, 3, 8, 2, 10, 7] ((-9999969))
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ["**", "//", "-", "*", "+"] [3, 4, 5, 6, 7, 8] ((-18))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ["+", "-", "//", "*", "**"] [10, 5, 2, 4, 3, 8] (15)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ["-", "//", "*", "**", "+"] [7, 8, 3, 10, 2, 4] ((-189))
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ["-", "//", "*", "**", "+"] [7, 8, 3, 8, 2, 4] ((-117))
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ["//", "-", "*", "**", "+"] [10, 3, 6, 2, 7, 2] ((-763))
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 ["//", "**", "-", "+"] [7, 5, 3, 9, 9] (0)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ["//", "-", "*", "**", "+"] [10, 2, 6, 2, 7, 2] ((-761))
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 ["//", "-", "*", "**", "+"] [10, 6, 2, 7, 2, 6] ((-91))
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ["//", "-", "**", "+"] [10, 6, 2, 7, 2] ((-125))
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 ["//", "-", "**", "+"] [10, 6, 2, 6, 2] ((-61))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ["*", "+", "//", "-", "**"] [9, 3, 8, 2, 10, 2] ((-69))
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ["**", "//", "-", "*", "+"] [3, 4, 3, 6, 7, 8] ((-7))
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ["-", "//", "*", "**", "+"] [9, 8, 3, 8, 2, 4] ((-115))
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ["+", "-", "//", "*", "**"] [10, 5, 1, 4, 3, 8] (15)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ["//", "-", "*", "**"] [10, 3, 2, 7, 2] ((-95))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ["//", "**", "-", "+"] [4, 5, 3, 9, 9] (0)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 ["*", "+", "//", "-", "**"] [9, 3, 8, 2, 10, 6] ((-999969))
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ["//", "-", "*", "//"] [10, 3, 2, 7, 2] ((-4))
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ["*", "+", "//", "-", "**"] [2, 3, 8, 2, 10, 2] ((-90))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ["//", "**", "-", "+"] [7, 5, 9, 3, 9] (6)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 ["-", "//", "+", "**", "+"] [7, 8, 3, 8, 2, 4] (73)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ["+", "-", "//", "*", "**"] [10, 5, 1, 4, 6, 8] (15)
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ["**", "-", "//", "+", "*"] [2, 3, 2, 5, 6, 7] (50)
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ["+", "-", "//", "*", "**"] [10, 5, 2, 4, 3, 7] (15)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ["*", "+", "//", "-", "**", "*"] [9, 3, 8, 2, 10, 6, 9] ((-8999969))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ["//", "**", "-", "+", "+"] [7, 5, 4, 9, 3, 9] (3)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ["//", "-", "*", "**", "+"] [10, 6, 2, 2, 6, 10] ((-117))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ["**", "-", "//", "+", "*"] [2, 3, 2, 5, 6, 6] (44)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ["*", "+", "//", "-", "**"] [9, 3, 8, 1, 10, 6] ((-999965))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 ["//", "-", "*", "**", "+"] [10, 2, 6, 2, 5, 2] ((-185))
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ["//", "**", "-", "+"] [2, 5, 9, 3, 9] (6)
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ["-", "//", "+", "**", "-"] [7, 8, 3, 8, 2, 4] (65)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ["-", "**", "*", "**", "+"] [9, 8, 3, 8, 2, 4] ((-32755))
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ["+", "-", "*", "**", "-"] [10, 5, 1, 4, 3, 8] ((-57))
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ["-", "//", "*", "**", "+"] [7, 8, 8, 10, 2, 4] ((-89))
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ["//", "-", "**", "//"] [10, 3, 2, 7, 2] ((-61))
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ["+", "-", "//", "*", "**"] [3, 5, 1, 4, 6, 8] (8)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ["-", "//", "*", "**", "**"] [7, 8, 3, 8, 2, 4] ((-562949953421305))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 ["**", "//", "-", "**", "+"] [3, 4, 3, 6, 7, 8] ((-279901))
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ["*", "+", "//", "-", "**"] [9, 3, 8, 6, 10, 7] ((-9999972))
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ["**", "-", "//", "*", "*"] [2, 3, 8, 5, 6, 6] ((-28))
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ["**", "-", "+"] [7, 9, 3, 9] (40353613)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ["**", "**", "-", "+", "+"] [7, 5, 4, 9, 3, 9] (1535589058228964592278097181151415909200385800452495618150720642558740272322299488400821914700875797183165562794910089618874549353298389638535468977632311792677723234363039812929990798224753440087824188191010805346435998749996092640979530974424855611373502186548925391038652857840156250967512563069982941255640478823554939640561443613796856865588141056286824186637033949488464663290280364476539987909480558828315138852768523111975503843351865420654483184799794043499337516602578703543161331291559200663108824166410988611631420810)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ["**", "-", "//", "+", "*"] [2, 3, 5, 5, 6, 8] (55)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ["-", "*", "+"] [5, 9, 3, 9] ((-13))
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 ["**", "-", "//", "+", "**"] [2, 3, 4, 5, 6, 7] (279944)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ["**", "-", "//", "+", "*"] [2, 3, 1, 5, 6, 6] (44)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ["-", "//", "*", "**", "+"] [8, 8, 10, 1, 2, 4] (12)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ["//", "**", "-", "+"] [10, 7, 3, 9, 9] (0)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ["**", "-", "//", "+", "*"] [2, 3, 1, 9, 6, 6] (44)
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ["*", "-", "**", "//"] [10, 3, 2, 7, 2] ((-34))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ["**", "-", "+"] [7, 4, 3, 9] (2407)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ["//", "-", "*", "**", "+"] [10, 5, 6, 2, 7, 2] ((-764))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ["//", "**", "-", "+", "+"] [7, 5, 4, 9, 3, 3] ((-3))
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ["//", "-", "+", "//"] [10, 3, 2, 7, 2] (4)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ["-", "//", "*", "**", "+"] [8, 7, 10, 1, 2, 4] (12)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ["+", "-", "//", "-", "**"] [3, 5, 1, 4, 6, 8] ((-1679608))
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ["//", "**", "-", "+"] [7, 4, 9, 3, 9] (6)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ["-", "+", "*", "**", "+"] [7, 8, 3, 8, 2, 4] (195)
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ["+", "-", "//", "-", "**"] [3, 5, 1, 4, 6, 2] ((-28))
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 ["**", "-", "*", "//", "+", "*"] [2, 3, 1, 5, 6, 6, 6] (44)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ["//", "**", "-", "+", "+"] [7, 5, 4, 10, 3, 9] (2)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ["-", "-", "*", "**", "+"] [7, 8, 8, 10, 2, 4] ((-797))
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 ["**", "-", "//", "+", "**"] [2, 9, 4, 5, 6, 7] (280448)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ["+", "-", "//", "-", "**"] [3, 5, 1, 4, 6, 5] ((-7768))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ["**", "-", "+"] [7, 2, 9, 3] (43)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ["**", "-", "+"] [7, 9, 10, 9] (40353606)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ["**", "//", "-", "*", "+"] [3, 4, 2, 6, 7, 8] (6)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 ["**", "-", "//", "+", "*"] [2, 3, 3, 5, 6, 5] (38)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ["+", "-", "//", "*"] [10, 2, 4, 3, 8] (4)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ["//", "-", "**", "**", "+"] [10, 6, 2, 7, 2, 6] ((-562949953421305))
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ["-", "//", "*", "**", "+"] [7, 8, 8, 9, 2, 4] ((-70))
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 ["-", "-", "*", "**", "+"] [10, 6, 2, 2, 6, 10] ((-114))
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 ["**", "-", "+"] [7, 2, 3, 3] (49)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 ["**", "-", "+"] [7, 2, 3, 9] (55)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ["-", "//", "*", "**", "+"] [7, 9, 8, 10, 2, 4] ((-89))
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 ["-", "//", "*", "**", "+"] [7, 8, 3, 7, 8, 4] ((-11529591))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 ["+", "-", "//", "-", "**"] [3, 1, 1, 4, 6, 8] ((-1679612))
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 ["+", "-", "//", "-", "**"] [6, 3, 1, 4, 6, 8] ((-1679607))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ["*", "**", "-", "//"] [5, 2, 7, 10, 1] (630)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 ["*", "**", "-", "*"] [3, 2, 7, 10, 3] (354)
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ["-", "//", "*", "*", "+"] [7, 8, 3, 8, 2, 4] ((-21))
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 ["*", "**", "-", "//"] [3, 2, 7, 10, 3] (381)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 ["*", "+", "//", "-", "**", "-"] [9, 3, 8, 2, 10, 6, 10] ((-999979))
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 ["**", "-", "//", "+", "*"] [2, 3, 4, 4, 6, 7] (49)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 ["-", "//", "*", "**", "+", "+"] [7, 8, 8, 9, 2, 4, 2] ((-68))
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 ["-", "//", "*", "**", "+"] [7, 8, 2, 7, 8, 4] ((-23059193))
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 ["//", "-", "*", "**", "+"] [10, 6, 6, 7, 2, 6] ((-287))
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ["//", "+", "*", "//"] [10, 3, 2, 7, 2] (10)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 ["*", "*", "-", "**", "//", "+"] [2, 4, 5, 2, 10, 3, 10] ((-291))
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 ["**", "-", "//", "+", "*"] [2, 3, 4, 5, 6, 1] (14)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 ["+", "-", "*", "+", "*"] [2, 3, 1, 5, 6, 6] (36)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 ["-", "//", "+", "**", "+"] [7, 4, 8, 3, 2, 4] (20)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 ["//", "**", "-", "+"] [7, 5, 9, 3, 7] (4)
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ["**", "-", "**", "//"] [10, 3, 2, 7, 2] (936)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 ["*", "+", "//", "-", "**"] [9, 3, 7, 2, 10, 7] ((-9999970))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 ["**", "-", "//", "+", "*"] [9, 3, 3, 5, 6, 5] (759)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 ["*", "**", "-", "//", "*"] [5, 2, 7, 10, 1, 5] (590)
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 ["//", "**", "-", "+", "+"] [4, 10, 3, 10, 9, 9] (8)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 ["//", "-", "*", "**", "+"] [10, 6, 2, 6, 2, 6] ((-65))
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 ["*", "+", "//", "-", "*"] [9, 3, 8, 2, 10, 6] ((-29))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 ["*", "+", "//", "-", "*"] [10, 3, 8, 2, 10, 6] ((-26))
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 ["//", "-", "*", "**", "+"] [10, 5, 2, 6, 2, 6] ((-64))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 ["**", "-", "+", "+"] [7, 2, 6, 3, 3] (49)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 ["**", "-", "*", "//", "+", "*"] [2, 3, 1, 5, 1, 6, 6] (39)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 ["//", "-", "*", "**", "-"] [10, 6, 2, 6, 2, 6] ((-77))
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 ["*", "-", "**", "//"] [10, 3, 2, 2, 7] (30)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 ["+", "-", "//", "*"] [10, 2, 4, 3, 7] (5)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 ["**", "//", "-", "*", "+"] [4, 9, 5, 6, 7, 8] (52394)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 ["-", "**", "//", "*", "**", "+"] [9, 8, 8, 10, 2, 4, 2] ((-26843525))
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 ["**", "-", "+"] [7, 2, 9, 2] (42)
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 ["*", "+", "//", "-", "**"] [9, 4, 8, 2, 10, 7] ((-9999960))
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 ["//", "-", "**", "**", "+"] [10, 6, 6, 7, 2, 6] ((-134713546244127343440523266742756048889))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 ["-", "*", "+"] [4, 9, 3, 9] ((-14))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 ["+", "-", "*", "**"] [3, 0, 4, 6, 8] ((-6718461))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 ["//", "-", "**", "**", "+"] [10, 5, 2, 6, 2, 6] ((-68719476728))
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 ["//", "-", "**", "-", "**", "+"] [10, 5, 2, 6, 2, 6, 2] ((-124))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 ["**", "-", "//", "**", "*"] [2, 3, 3, 5, 6, 5] (8)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 ["+", "-", "*", "**", "-", "*"] [10, 5, 1, 4, 3, 8, 1] ((-57))
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 ["**", "-", "//", "+", "*"] [2, 3, 2, 1, 6, 6] (42)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 ["*", "+", "**", "-", "**"] [9, 3, 8, 1, 10, 6] ((-999965))
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 ["-", "-", "*", "**", "+"] [7, 8, 8, 10, 2, 3] ((-798))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 ["+", "-", "//", "*", "**"] [10, 5, 1, 4, 6, 4] (15)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 ["+", "-", "//", "*"] [10, 2, 4, 3, 6] (6)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 ["+", "-", "//", "**", "**"] [10, 5, 1, 4, 6, 4] (15)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 ["//", "**", "-", "+"] [7, 4, 8, 3, 9] (6)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 ["+", "-", "//", "-", "**"] [6, 3, 6, 4, 6, 8] ((-1679608))
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 ["**", "-", "*", "//", "+", "*"] [9, 8, 1, 5, 1, 6, 6] (43046752)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 ["-", "//", "*", "**", "+"] [7, 9, 8, 5, 2, 4] ((-14))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 ["//", "-", "*", "**", "+"] [10, 6, 2, 6, 6, 6] ((-93305))
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 ["**", "-", "//", "+", "*"] [9, 3, 4, 5, 6, 5] (759)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 ["**", "-", "//", "+", "*", "//"] [4, 9, 3, 3, 5, 6, 5] (262149)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 ["-", "*", "//", "+", "*", "+"] [2, 3, 1, 5, 1, 6, 6] (14)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 ["//", "-", "**", "**", "+"] [10, 5, 2, 6, 5, 6] ((-6445346696680782825416437566319089761637456833974531730775458184543286320283182271444696724454069038956845710516853679227391906314472525473605972032157139977579072274536639042609188424239239011508754703739045777656878358529704649968917973772632631547265108988673564340565414669050754107189934461209359173088009071057292182048207055511944321957631107582320769550273817437365425803616634744589768847406628195780833926069430597165954369780522749285621845574781238594256186903953861153303176896441658392575817676370529865789050949704491623251289858656430590799403111474069343311174729961703149302039829967343109506430902163853126226846299671207209843652715121060627707645328639969804594146255823707056928018553927401598448910817392258793829504109367951024355751777080090056862622346984774560976587957623743128115238602925503404340670688575287144521945780599246393041899381575385263083503362455788956808838972800128620297652599730863633054050090438583180834251017752933687059429621385942712776463461594548300808143636567774713596681273497730387423509577668208089024251510674662122432632162869668108587058231036051993177423888135796654318656178668928424648058848051792220086073932556880870287189856073831047955963229398581324101323231362238407743525921216178639759630863960474226981963192351867081978762519381048511502895225154417828433592413836524655836904676713984307823406569179981579147603605719854256521058621172913948212219490172881402521647067562490605538691785584359655383060639443319770538511630392607795855994239188562237591045172170524539916695587989171729234704669970852272933351060812646600238269804791572041061062461501928875344312783778465424827106948266395029882306697236807403393332813731759903371014973752286918973141942533857198916273437430179121966082098941430795643158448995160865252058185826864343164378893117772507107917168573251826491158682856722917102178012299493421142371212159974260697253467269858681739347420919886568774232587558428240114023772479534302834747399213924450634124374545524650721640211344540206968297272857957795161297483376612398654165419198925254600296174534137660467989108971096878378794687024368407062086940073182226762346459197778455449068509159527946121272321674354542956701803601978142689835979192731607207241265008765090796874283616201190465057777089656747003063774051497042738027862183211104731128))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 ["//", "-", "*", "*", "+"] [10, 5, 6, 2, 7, 2] ((-80))
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 ["**", "-", "//", "-", "+", "*"] [9, 3, 4, 5, 6, 5, 6] (753)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 ["//", "**", "-", "+"] [7, 5, 2, 9, 2] ((-7))
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 ["*", "+", "//", "-", "**"] [9, 4, 9, 2, 10, 7] ((-9999960))
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 ["//", "*", "**", "+", "**"] [7, 8, 3, 10, 2, 4] (16)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 ["-", "-", "*", "**", "+"] [8, 8, 8, 10, 2, 3] ((-797))
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 ["+", "-", "*", "**", "*", "-"] [10, 5, 1, 4, 3, 8, 3] ((-500))
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 ["**", "-", "+", "+"] [7, 5, 9, 3, 9] (16810)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 ["**", "-", "//", "**", "//"] [2, 3, 3, 5, 6, 5] (8)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 ["**", "-", "*", "+"] [4, 3, 6, 7, 8] (30)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 ["+", "//", "*", "**"] [10, 5, 3, 4, 3] (74)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 ["**", "-", "//", "+", "*"] [2, 3, 4, 4, 7, 7] (56)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 ["*", "+", "//", "-", "*"] [9, 10, 8, 2, 10, 6] (34)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 ["//", "-", "**", "//"] [10, 3, 2, 7, 3] ((-39))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 ["**", "//", "*", "**", "+"] [7, 9, 8, 10, 2, 4] (504420004)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 ["**", "-", "//", "**", "//"] [2, 2, 3, 5, 6, 5] (4)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 ["-", "//", "+", "**", "-"] [7, 8, 3, 8, 3, 4] (513)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 ["-", "**", "*", "**", "*"] [9, 8, 3, 8, 2, 4] ((-131063))
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 ["+", "-", "//", "-", "**"] [6, 3, 0, 4, 6, 8] ((-1679607))
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 ["-", "//", "*", "//", "+"] [7, 8, 3, 8, 2, 4] (3)
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 ["//", "**", "-", "+"] [2, 5, 10, 3, 9] (6)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 ["**", "-", "*", "+"] [4, 3, 6, 7, 5] (27)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 ["*", "+", "//", "-", "*"] [9, 10, 10, 2, 10, 6] (35)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 ["*", "*", "-", "**", "//", "+", "//"] [9, 2, 4, 5, 2, 10, 3, 10] (70)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 ["//", "-", "*", "**", "+", "+"] [10, 6, 9, 2, 2, 6, 10] ((-19))
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 ["*", "+", "//", "-", "*", "//"] [9, 10, 10, 2, 10, 2, 9] (93)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 ["//", "-", "*", "+", "+"] [10, 5, 6, 2, 7, 2] ((-1))
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 ["**", "-", "//", "+", "*"] [2, 3, 1, 1, 5, 6] (37)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 ["-", "//", "*", "**", "+"] [7, 8, 8, 10, 2, 0] ((-93))
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 ["**", "-", "//", "+", "**"] [2, 3, 4, 5, 0, 7] (8)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 ["-", "//", "+", "**", "-"] [7, 8, 3, 9, 2, 4] (82)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 ["**", "**", "-", "+", "+"] [7, 3, 4, 9, 3, 9] (283753509180010707824461062763116716606126555757084586223347181136010)
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 ["**", "-", "//", "*", "*"] [2, 3, 8, 4, 6, 6] ((-64))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 ["//", "-", "**", "+"] [10, 6, 2, 2, 6] (3)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 ["-", "//", "+", "**", "*"] [7, 8, 3, 8, 2, 4] (261)
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 ["-", "//", "*", "**", "+"] [7, 8, 3, 8, 7, 4] ((-4194293))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 ["+"] [5, 10] (15)
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 ["+", "*", "-"] [0, 0, 0, 0] (0)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 ["//", "-", "*", "**", "+", "**"] [10, 3, 5, 2, 7, 1, 3] ((-636))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 ["//", "-", "*", "**", "+"] [10, 3, 7, 5, 7, 1] ((-546871))
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 ["//", "-", "*", "**", "+", "**"] [10, 3, 5, 2, 4, 1, 3] ((-76))
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 ["+", "-", "*", "//"] [1, 5, 2, 3, 9] (6)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 ["*", "-", "**", "//", "+", "//"] [2, 4, 5, 2, 10, 3, 8] (6)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 ["//", "-", "*", "*", "+"] [10, 3, 5, 2, 7, 1] ((-66))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 ["**", "*", "*", "-", "//", "+"] [2, 4, 5, 2, 10, 3, 8] (165)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 ["//", "-", "*", "*"] [10, 3, 5, 2, 1] ((-7))
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 ["//", "-", "*", "**", "+", "**"] [10, 4, 5, 2, 4, 1, 7] ((-77))
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 ["//", "**", "-", "+"] [7, 5, 4, 9, 2] ((-7))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 ["//", "**", "-", "+"] [7, 4, 4, 9, 2] ((-7))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 ["**", "*", "*", "-", "//", "//"] [2, 4, 5, 2, 10, 3, 8] (160)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 ["*", "**", "-", "//"] [5, 1, 7, 10, 2] (0)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 ["+", "-", "//", "*", "**"] [10, 5, 1, 4, 3, 7] (15)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 ["//", "**", "-", "+"] [1, 5, 4, 9, 2] ((-7))
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 ["//", "-", "*", "*"] [8, 3, 5, 8, 1] ((-38))
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 ["*", "**", "+"] [2, 7, 10, 3] (564950501)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 ["*", "*", "-", "**", "//", "+"] [2, 4, 5, 2, 10, 7, 8] ((-98))
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 ["*", "**", "-", "*", "//"] [11, 5, 2, 7, 10, 3] (252)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 ["*", "**", "-", "*", "//", "//"] [11, 5, 2, 6, 7, 10, 3] (274)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 ["//", "-", "*", "**", "+", "+"] [10, 3, 7, 5, 7, 9, 1] ((-546862))
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 ["+", "-", "*", "//"] [1, 5, 3, 3, 9] (5)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 ["+", "-", "//", "*", "**"] [3, 5, 1, 4, 3, 7] (8)
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 ["+", "-", "//", "*", "**"] [10, 5, 4, 3, 8, 4] ((-4081))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 ["//", "**", "-", "-"] [1, 5, 4, 9, 2] ((-11))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 ["*", "**", "-", "*", "//"] [11, 5, 2, 6, 7, 10] (271)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 ["//", "+", "**", "+"] [7, 5, 4, 9, 2] (262147)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 ["+", "-", "//", "*", "**", "-"] [10, 5, 4, 3, 4, 3, 8] ((-57))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 ["//", "-", "*", "**", "+"] [10, 3, 5, 7, 1, 1] ((-31))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 ["*", "**", "-", "//"] [2, 1, 7, 10, 2] ((-3))
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 ["//", "+", "-", "+"] [7, 4, 4, 9, 2] ((-2))
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 ["//", "-", "**", "*", "*"] [10, 3, 5, 2, 1, 1] ((-22))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 ["+", "-", "//", "*", "**"] [3, 4, 1, 4, 3, 7] (7)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 ["+", "-", "//", "*", "**"] [10, 5, 2, 3, 11, 8] (15)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 ["+", "-", "//", "*", "**"] [7, 5, 1, 4, 3, 7] (12)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 ["*", "**", "//", "//"] [2, 1, 7, 10, 11] (0)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 ["*", "-", "**", "//", "+", "//"] [2, 4, 5, 2, 10, 7, 8] (6)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 ["//", "-", "*", "*", "*"] [8, 6, 3, 5, 8, 1] ((-119))
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 ["+", "-", "//", "*", "**"] [8, 5, 1, 4, 3, 7] (13)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 ["-", "//", "//", "**", "+"] [7, 8, 3, 10, 2, 4] (11)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 ["*", "**", "-", "**", "//", "//"] [11, 5, 2, 6, 7, 10, 3] ((-9056))
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 ["//", "-", "**", "*", "*"] [10, 3, 1, 5, 2, 1] (1)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 ["+", "-", "*", "//"] [7, 5, 3, 3, 9] (11)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 ["//", "**", "-", "-"] [1, 8, 4, 9, 2] ((-11))
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 ["//", "-", "*", "*", "*"] [8, 10, 3, 5, 8, 1] ((-120))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 ["//", "**", "-", "-"] [7, 4, 4, 9, 2] ((-11))
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 ["//", "-", "*", "**", "+", "**"] [10, 3, 5, 2, 6, 1, 3] ((-316))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 ["//", "-", "*", "**", "+", "**"] [10, 3, 5, 2, 4, 1, 5] ((-76))
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 ["**", "*", "*", "-", "//", "-"] [2, 4, 5, 2, 10, 3, 8] (149)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 ["//", "-", "**", "*", "*", "**"] [10, 9, 3, 5, 2, 1, 1] ((-485))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 ["**", "*", "*", "-", "//", "//"] [2, 4, 2, 10, 3, 8, 4] (320)
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 ["//", "**", "-", "-"] [7, 4, 7, 9, 2] ((-11))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 ["*", "**", "-", "**", "//", "//", "-"] [11, 5, 2, 6, 7, 10, 3, 10] ((-9066))
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 ["+", "-", "*", "//"] [1, 5, 2, 3, 3] (4)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 ["+", "-", "//", "*", "**"] [7, 5, 1, 4, 2, 7] (12)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 ["//", "-", "*", "*", "*", "//"] [8, 4, 6, 3, 5, 8, 1] ((-718))
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 ["//", "-", "*", "//", "+", "**"] [10, 3, 5, 2, 7, 1, 3] (3)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 ["//", "*", "*", "**", "+", "**"] [10, 3, 5, 2, 4, 1, 3] (241)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 ["+", "-", "**", "*", "//"] [10, 5, 2, 3, 9, 10] (8)
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 ["//", "-", "*", "*", "*", "//"] [8, 4, 10, 3, 5, 8, 1] ((-1198))
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 ["//", "**", "-", "+"] [7, 4, 3, 9, 2] ((-7))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 ["//", "-", "*", "**", "//", "**"] [10, 3, 5, 2, 7, 1, 3] ((-637))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 ["//", "+", "**", "+", "//"] [7, 5, 4, 9, 2, 9] (262145)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 ["//", "*", "*", "**", "+", "*"] [10, 3, 5, 2, 4, 1, 3] (243)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 ["+", "-", "*", "+"] [1, 5, 2, 3, 9] (9)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 ["//", "-", "*", "**", "+", "**"] [10, 4, 5, 2, 4, 1, 8] ((-77))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 ["*", "**", "-", "*"] [5, 1, 7, 10, 2] ((-15))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 ["+", "-", "*", "//", "-"] [10, 11, 2, 3, 9, 3] (18)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 ["*", "-", "**", "//", "//"] [11, 5, 2, 6, 7, 3] (52)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 ["-", "//", "*", "+"] [7, 8, 3, 10, 4] ((-9))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 ["*", "**", "-", "//"] [5, 1, 7, 10, 3] (2)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 ["//", "+", "-", "+"] [7, 5, 4, 9, 2] ((-2))
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 ["*", "**", "-", "**", "+", "//", "-"] [11, 5, 2, 6, 7, 10, 3, 10] ((-279668))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 ["**", "**", "-", "*"] [4, 1, 7, 10, 2] ((-16))
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 ["**", "//", "-", "*", "*", "+"] [10, 3, 5, 2, 7, 1, 7] (193)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 ["//", "-", "*", "*", "*", "//"] [8, 10, 3, 5, 8, 1, 1] ((-120))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 ["+", "-", "//", "**", "**"] [3, 5, 1, 4, 3, 7] (8)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 ["*", "**", "-", "**", "+", "//", "-"] [11, 5, 2, 4, 7, 10, 3, 10] ((-16116))
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 ["*", "*", "-", "**", "//", "+"] [2, 4, 5, 8, 2, 10, 7] (41)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ["*", "*", "-", "**", "//", "+", "+"] [2, 4, 5, 5, 8, 2, 10, 7] ((-195255))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 ["*", "*", "*", "**", "+", "**"] [10, 3, 5, 2, 4, 1, 3] (2401)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 ["+", "-", "//", "*", "**"] [10, 4, 1, 4, 3, 7] (14)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 ["*", "**", "-", "**", "//", "-"] [11, 5, 2, 4, 7, 3, 10] ((-5196))
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 ["//", "**", "*", "**", "+", "**"] [10, 4, 5, 2, 4, 1, 8] (1)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 ["+", "-", "//", "*", "**"] [10, 5, 2, 4, 4, 8] (15)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 ["**", "*", "-", "*", "+"] [3, 4, 5, 6, 7, 8] (371)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 ["+", "-", "*", "//", "-"] [10, 11, 2, 3, 3, 3] (16)
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 ["*", "**", "-", "//"] [2, 4, 7, 10, 2] (32763)
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 ["+", "-", "*", "//"] [7, 5, 3, 3, 3] (9)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 ["+", "-", "//", "*", "**"] [9, 4, 1, 4, 3, 7] (13)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 ["//", "-", "*", "**"] [8, 3, 5, 8, 1] ((-38))
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 ["+", "-", "//", "*", "**"] [7, 5, 2, 4, 3, 7] (12)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 ["-", "*", "//", "//"] [7, 5, 3, 3, 9] (7)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 ["*", "*", "-", "//", "*", "*"] [2, 4, 5, 2, 10, 3, 8] (40)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 ["//", "-", "*", "**", "+", "**"] [11, 3, 5, 2, 4, 1, 3] ((-76))
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 ["//", "-", "*", "**", "+"] [9, 3, 5, 7, 1, 1] ((-31))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 ["+", "-", "*", "+"] [1, 5, 2, 4, 9] (7)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 ["//", "-", "**", "*", "*", "**"] [10, 9, 3, 10, 2, 1, 1] ((-118097))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 ["+", "-", "**", "*", "**"] [10, 5, 1, 4, 3, 8] ((-6546))
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 ["*", "**", "-", "**", "//", "//", "-"] [11, 5, 2, 6, 7, 10, 10, 10] ((-2534))
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 ["*", "*", "-", "**", "//", "+"] [2, 4, 5, 8, 3, 10, 7] ((-4))
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 ["*", "//", "-", "*", "*", "+"] [10, 3, 5, 2, 7, 1, 7] ((-1))
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 ["//", "*", "*", "**", "+", "**"] [4, 3, 5, 2, 4, 1, 3] (81)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 ["//", "-", "*", "**", "+", "+"] [10, 3, 7, 5, 5, 9, 1] ((-21862))
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 ["*", "**", "-", "//"] [5, 6, 7, 10, 3] (1399677)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 ["+", "-", "//", "-", "**"] [8, 5, 1, 4, 3, 7] ((-2174))
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 ["//", "-", "*", "**", "+"] [10, 3, 5, 7, 6, 1] ((-588241))
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 ["//", "**", "-", "+"] [1, 5, 4, 6, 2] ((-4))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 ["*", "-", "**", "//"] [5, 2, 6, 7, 3] ((-93302))
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 ["+", "-", "//", "*", "**"] [10, 4, 8, 4, 3, 7] ((-4360))
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 ["**", "*", "*", "-", "//", "//"] [2, 4, 5, 2, 10, 3, 9] (160)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 ["+", "-", "*", "//", "-", "-"] [10, 11, 2, 2, 3, 3, 3] (14)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 ["**", "-", "//", "+", "*"] [3, 3, 4, 5, 6, 7] (69)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 ["+", "-", "//", "*", "**"] [4, 4, 1, 4, 3, 7] (8)
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 ["**", "*", "*", "-", "//", "-"] [2, 2, 5, 2, 10, 3, 8] (29)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 ["//", "**", "-", "-"] [7, 5, 4, 9, 2] ((-11))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 ["//", "-", "**", "**", "+"] [10, 3, 5, 2, 7, 1] ((-293873587705571876992184134305561419454666389193021880377187926569604314863681793212890621))
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 ["-", "//", "*", "+"] [6, 8, 3, 10, 4] ((-10))
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 ["//", "**", "-", "-", "//"] [7, 4, 4, 9, 2, 9] ((-9))
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 ["*", "**", "*", "-", "**", "//", "//", "-"] [11, 5, 2, 6, 7, 10, 3, 8, 10] ((-11768162))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 ["//", "**", "-", "+"] [1, 5, 11, 6, 2] ((-4))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 ["//", "**", "*", "*"] [10, 3, 5, 2, 1] (0)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 ["//", "-", "*", "**", "+", "**"] [8, 3, 5, 2, 7, 1, 3] ((-637))
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 ["//", "-", "*", "*"] [10, 1, 5, 2, 1] (0)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 ["//", "-", "*", "//", "+", "**"] [10, 3, 5, 1, 7, 1, 3] (4)
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 ["//", "**", "*", "*"] [10, 3, 5, 6, 1] (0)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 ["+", "-", "//", "*", "**"] [7, 5, 5, 4, 3, 7] ((-2175))
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 ["**", "*", "*", "//", "//", "//"] [8, 4, 5, 2, 10, 4, 3] (341)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 ["*", "**", "-", "**", "//", "**", "-"] [11, 5, 2, 6, 7, 10, 3, 10] ((-14))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 ["//", "**", "*", "**", "+", "**"] [10, 4, 1, 2, 4, 1, 8] (33)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 ["//", "**", "*", "**", "+", "**"] [11, 4, 1, 2, 4, 1, 8] (33)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 ["*", "-", "*", "+", "*"] [3, 4, 6, 6, 1, 8] ((-16))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 ["+", "-", "*", "*"] [1, 5, 2, 3, 3] ((-12))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 ["+", "-", "//", "**", "**"] [1, 4, 3, 7, 5, 5] (5)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 ["-", "//", "//", "**", "+"] [7, 9, 3, 10, 2, 4] (11)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 ["+", "-", "//", "*", "-"] [10, 5, 4, 3, 8, 4] (3)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 ["+", "-", "**", "+"] [1, 5, 2, 4, 9] ((-1))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 ["//", "-", "*", "//", "+", "**"] [10, 3, 5, 1, 5, 1, 3] (3)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 ["*", "**", "-", "//"] [8, 1, 7, 10, 2] (3)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 ["+", "-", "//", "*", "-"] [10, 5, 4, 3, 9, 4] (2)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 ["**", "-", "//", "+", "*"] [1, 3, 4, 5, 6, 7] (43)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 ["+", "-", "//", "*", "**"] [10, 5, 11, 4, 4, 8] ((-131057))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 ["//", "*", "*", "**", "+", "**", "+"] [10, 3, 5, 2, 4, 1, 3, 5] (246)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 ["*", "**", "-", "//"] [5, 1, 7, 10, 1] ((-5))
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 ["//", "-", "**", "-", "*", "*", "**"] [10, 9, 3, 5, 2, 1, 1, 10] ((-244))
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 ["*", "**", "-", "*", "//"] [11, 5, 2, 6, 7, 11] (272)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 ["*", "*", "*", "**", "+", "**"] [11, 3, 5, 2, 4, 1, 3] (2641)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 ["//", "-", "**", "**", "*", "**"] [10, 9, 3, 5, 2, 1, 1] ((-847288609442))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 ["//", "-", "*", "**", "+"] [10, 3, 5, 6, 6, 1] ((-233276))
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 ["//", "-", "*", "**", "*"] [9, 3, 5, 7, 1, 1] ((-32))
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 ["**", "-", "//", "+", "*"] [2, 4, 4, 5, 6, 7] (58)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 ["*", "**", "//"] [1, 7, 10, 2] (141237624)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 ["//", "-", "*", "**", "+", "**"] [10, 5, 2, 4, 1, 5, 3] (119)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 ["//", "+", "-", "*"] [7, 5, 4, 9, 2] ((-13))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 ["-", "*", "//", "//"] [6, 5, 3, 3, 9] (6)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 ["//", "-", "**", "*", "-", "**"] [10, 9, 3, 5, 2, 1, 1] ((-486))
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 ["*", "**", "-", "**", "+", "//", "-"] [11, 5, 6, 6, 7, 10, 3, 10] ((-108068))
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 ["*", "**", "-", "//"] [5, 1, 7, 10, 7] (4)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 ["*", "-", "*", "+", "-"] [3, 4, 6, 6, 1, 8] ((-31))
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 ["**", "**", "-", "//"] [5, 1, 7, 10, 3] (2)
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 ["//", "-", "*", "**", "+", "**"] [5, 3, 5, 2, 6, 1, 3] ((-318))
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 ["//", "*", "*", "**", "+", "**"] [4, 3, 5, 3, 4, 1, 3] (406)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 ["-", "*", "-", "*", "+"] [3, 4, 5, 6, 7, 8] ((-51))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 ["+", "-", "*", "//"] [10, 5, 3, 3, 9] (14)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 ["-", "//", "+"] [8, 3, 10, 4] (12)
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 ["*", "**", "//", "*"] [2, 1, 7, 10, 11] (0)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 ["//", "-", "*", "**", "+"] [10, 3, 5, 6, 6, 3] ((-233274))
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 ["+", "-", "+", "-"] [1, 5, 2, 4, 9] ((-1))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 ["//", "-", "**", "*", "*", "**"] [10, 9, 3, 2, 1, 1, 10] ((-8))
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 ["//", "-", "**", "*", "*", "*"] [10, 3, 5, 2, 1, 1, 5] ((-122))
  putStrLn "ok 451 HEP_OK_TOKEN"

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
  putStrLn "OK"
