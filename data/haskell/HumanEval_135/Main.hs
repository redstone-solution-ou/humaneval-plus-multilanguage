module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Ord a => Int -> [a] -> Int -> IO ()
check c arr expected = do
  let result = canArrange arr
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 ([1, 2, 4, 3, 5] :: [Int]) (3)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ([1, 2, 4, 5] :: [Int]) ((-1))
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 ([1, 4, 2, 5, 6, 7, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ([4, 8, 5, 7, 3] :: [Int]) (4)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ([] :: [Int]) ((-1))
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ([1] :: [Int]) ((-1))
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 ([1, 2, 3, 4, 5] :: [Int]) ((-1))
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ([5, 4, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ([1, 3, 5, 4, 6, 7, 9, 8] :: [Int]) (7)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ([10, 9, 8, 7, 6, 5, 4, 3, 2, 1] :: [Int]) (9)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ([1, 4, 2, 5, 6, 7, 8, 9, 10, 3] :: [Int]) (9)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ([1, 3, 2, 4] :: [Int]) (2)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ([5, 4, 3, 2] :: [Int]) (3)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ([(-1), 0, 1, 2, 3] :: [Int]) ((-1))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ([2, 3, 1, 4] :: [Int]) (2)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 ([1, 3, 4] :: [Int]) ((-1))
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ([6, 0, 1, 2, 3] :: [Int]) (1)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ([1, 4, 2, 5, 6, 8, 9, 10, 3] :: [Int]) (8)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ([2, 3, 4, 5] :: [Int]) ((-1))
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ([2] :: [Int]) ((-1))
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 ([1, 2, 5, 6, 8, 9, 10, 3] :: [Int]) (7)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ([5, 4, 3, 1, 2] :: [Int]) (3)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ([1, 3, 5, 4, 6, 7, 8] :: [Int]) (3)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ([3, 1] :: [Int]) (1)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ([1, 4, 2, 5, 6, 7, (-1), 9, 10, 3] :: [Int]) (9)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ([1, 4, 2, 5, 7, (-1), 9, 10, 3] :: [Int]) (8)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ([6, 0, 1, 3] :: [Int]) (1)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ([(-1), 0, (-2), 1, 2, 3] :: [Int]) (2)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ([1, 4, 2, 5, 6, 8, 7, (-1), 9, 10, 3] :: [Int]) (10)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ([10, 1] :: [Int]) (1)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ([5, 4, 2] :: [Int]) (2)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ([2, 1] :: [Int]) (1)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ([3, 2, 4] :: [Int]) (1)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ([5, 4, 6, 2] :: [Int]) (3)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ([1, 4, 2, 6, 8, 7, (-1), 9, 10, 3] :: [Int]) (9)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 ([6, 0, 1, 2, 4] :: [Int]) (1)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ([5, 4, 2, 1, 8] :: [Int]) (3)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ([9, 8, 7, 6, 5, 4, 3, 2, 1] :: [Int]) (8)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ([8, 4, 3, 2] :: [Int]) (3)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ([1, 4, 2, 6, 7, 5, (-1), 10, 3] :: [Int]) (8)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ([(-1), 2, 1] :: [Int]) (2)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ([1, 3, 5, 4, 6, 7, 9] :: [Int]) (3)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ([1, 3, (-2)] :: [Int]) (2)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ([(-1), 2, 0] :: [Int]) (2)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ([5, 10, 1] :: [Int]) (2)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ([6, 0, 10, 2, 4] :: [Int]) (3)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ([6, 3, 4, 5] :: [Int]) (1)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ([1, 4, 2, 5, 6, 7, (-1), 9, 3] :: [Int]) (8)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ([6, 0, 10, 4] :: [Int]) (3)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ([2, 3, 7, 4] :: [Int]) (3)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ([10, 8, 7, 6, 5, 4, 3, 2, 1] :: [Int]) (8)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ([6, 0, 2, 4] :: [Int]) (1)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 ([2, 4, 10, 5] :: [Int]) (3)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ([8, 4, 3] :: [Int]) (2)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ([3] :: [Int]) ((-1))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ([5, 4, 6, (-2)] :: [Int]) (3)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ([5, 4, 2, 1] :: [Int]) (3)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ([4, 2, 1] :: [Int]) (2)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ([10, 3, (-2), (-1), 1] :: [Int]) (2)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ([1, 3] :: [Int]) ((-1))
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ([3, 7] :: [Int]) ((-1))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ([0, 4, 2, 1, 8] :: [Int]) (3)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ([10, 9, 8, 7, 6, 5, 4, 3, 2, 0] :: [Int]) (9)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ([10, 3, 2, (-2), (-1), 1] :: [Int]) (3)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ([6, 4, 3, 1, 2] :: [Int]) (3)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ([(-1), 0, 1, 7, 3] :: [Int]) (4)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ([1, 8, 4, 3, 2] :: [Int]) (4)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ([1, 3, 5, 4, 6, 7, 10, 8] :: [Int]) (7)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ([3, 1, 4] :: [Int]) (1)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ([1, 6, (-2), 3] :: [Int]) (2)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ([5, 4, (-3)] :: [Int]) (2)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ([(-1), 0, 6, 7, 3] :: [Int]) (4)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ([5, (-3)] :: [Int]) (1)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ([6, 0, 1, 2, 3, 4] :: [Int]) (1)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ([(-1), 5, 0, 1, 2, 3] :: [Int]) (2)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ([7] :: [Int]) ((-1))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 ([1, 3, 5, 4, 10, 6, 7, 9] :: [Int]) (5)
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ([6, 3, 2, 4] :: [Int]) (2)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ([1, 3, 2, (-3), 4] :: [Int]) (3)
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ([1, 4, 2, 5, (-2), 7, (-1), 9, 10, 3] :: [Int]) (9)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ([1, 3, 5, 4, (-1), 6, 7, 9, 8] :: [Int]) (8)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ([1, 4, 5, 6, 8, 7, (-1), 9, 10, 3] :: [Int]) (9)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ([(-3), 5, 4, (-2)] :: [Int]) (3)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ([5, 3, 2] :: [Int]) (2)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ([(-1), (-2), 1, 2, 3] :: [Int]) (1)
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ([2, 1, 4, 10, 5] :: [Int]) (4)
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ([0, 3] :: [Int]) ((-1))
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ([(-2), 5, (-3)] :: [Int]) (2)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ([2, 3, 4, 7] :: [Int]) ((-1))
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ([10, 9, 8, 7, 6, 5, 4, 3, 1, 0] :: [Int]) (9)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ([6, 1, 2, 4] :: [Int]) (1)
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ([4, 1] :: [Int]) (1)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 ([(-1), 2] :: [Int]) ((-1))
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ([5, 6, 7, 0, 10, 4] :: [Int]) (5)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 ([0, 1, 2, 4] :: [Int]) ((-1))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ([10] :: [Int]) ((-1))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 ([1, 6, 0, (-2), 3] :: [Int]) (3)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 ([5, (-3), 4, 6, (-2)] :: [Int]) (4)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ([5, 10] :: [Int]) ((-1))
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ([4, 2, 1, 3, 5, 6, 7] :: [Int]) (2)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ([10, 9, 8, 4, 7, 6, 5, 2, 1] :: [Int]) (8)
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ([3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (13)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ([1, 3, 5, 4, 2, 6, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ([1, 2, 3, 10, 9, 8, 7, 6, 5] :: [Int]) (8)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ([10, 9, 8, 1, 2, 3, 4, 7, 6, 5] :: [Int]) (9)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ([1, 10, 2, 9, 3, 8, 4, 7, 5, 6] :: [Int]) (8)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ([5, 4, 3, 2, 1, 6, 7, 8, 9, 10] :: [Int]) (4)
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ([1, 3, 2, 5, 4, 7, 6, 9, 8, 10] :: [Int]) (8)
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ([4, 3, 2, 1] :: [Int]) (3)
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ([4, 8, 2, 1] :: [Int]) (3)
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ([4, 6, 2, 1] :: [Int]) (3)
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ([10, 8, 17, 7, 6, 5, 2, 18, 1] :: [Int]) (8)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ([3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 14, 17, 20] :: [Int]) (13)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ([10, 9, 8, 4, 17, 6, 5, 2, 1] :: [Int]) (8)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ([1, 3, 2, 5, 4, 7, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 ([4, 6, 3, 1] :: [Int]) (3)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ([4, 3, 2, 5, 1] :: [Int]) (4)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 ([1, 2, 4, 10, 9, 8, 7, 6, 5] :: [Int]) (8)
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ([2, 4, 10, 9, 8, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 ([1, 5, 4, 2, 6, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ([1, 3, 5, 4, 2, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ([10, 9, 8, 1, 2, 3, 4, 7, 6] :: [Int]) (8)
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ([4, 3, 12, 2, 1] :: [Int]) (4)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ([19, 4, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ([10, 9, 8, 4, 18, 6, 5, 2, 1] :: [Int]) (8)
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ([4, 2] :: [Int]) (1)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 ([4, 3, 2, 5] :: [Int]) (2)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ([4, 9, 3, 2, 5] :: [Int]) (3)
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ([4, 2, 5, 1] :: [Int]) (3)
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ([4, 3] :: [Int]) (1)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 ([4, 6, 3] :: [Int]) (2)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ([10, 9, 8, 1, 18, 2, 3, 4, 7, 6] :: [Int]) (9)
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ([9, 4, 2, 1] :: [Int]) (3)
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ([4, 3, 1] :: [Int]) (2)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ([0, 1, 3, 2, 5, 4, 7, 9, 8, 10] :: [Int]) (8)
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ([0, 1, 3, 2, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (9)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ([3, 2, 1, 5] :: [Int]) (2)
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ([1, 3, 5, 4, 0, 2, 6, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ([0, 3, 12, 18, 2, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (10)
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 ([1, 3, 5, 2, 6, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ([4] :: [Int]) ((-1))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ([1, 3, 5, 2, 6, 8, 10] :: [Int]) (3)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ([1, 4, 5, 2, 6, 8, 10] :: [Int]) (3)
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ([1, 2, 3, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ([4, 3, 2, 5, 16, 1] :: [Int]) (5)
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ([1, 3, 2, 5, 4, 7, 6, 8, 10] :: [Int]) (6)
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ([1, 5, 4, 2, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ([4, 3, 2, 5, 19, 1] :: [Int]) (5)
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 ([1, 0, 3, 2, 5, 4, 7, 6, 9, 8] :: [Int]) (9)
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ([4, 2, 3, 5, 1] :: [Int]) (4)
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ([0, 3, 12, 18, 21, 5, 4, 6, 7, 9, 11, 8, 10] :: [Int]) (11)
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ([5, 4, 9] :: [Int]) (1)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ([1, 0, 5, 4, 2, 6, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ([0, 1, 3, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (8)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ([19, 4, 2, 1] :: [Int]) (3)
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 ([19, 4, 17, 2, 1] :: [Int]) (4)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ([11, 3] :: [Int]) (1)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ([1, 3, 5, 4, 0, 16, 6, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ([8, 3, 1] :: [Int]) (2)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ([5, 15, 2] :: [Int]) (2)
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ([11, 2, 3] :: [Int]) (1)
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ([1, 2, 4, 10, 9, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ([3, 5] :: [Int]) ((-1))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ([3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 7, 4, 1, 2, 5, 8, 14, 17, 20] :: [Int]) (12)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ([19, 4, 3, 10, 8, 9, 1] :: [Int]) (6)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ([1, 3, 5, 4, 0, 16, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ([19, 0, 4, 2, 1] :: [Int]) (4)
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ([9, 13, 4, 2, 1] :: [Int]) (4)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ([2, 5] :: [Int]) ((-1))
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ([4, 16, 2, 5, 19, 1] :: [Int]) (5)
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 ([5, 4, 9, 2] :: [Int]) (3)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ([10, 9, 8, 4, 17, 6, 5, 15, 2, 1] :: [Int]) (9)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ([3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 4, 1, 2, 5, 8, 14, 17, 20] :: [Int]) (11)
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 ([19, 4, 12, 2, 1] :: [Int]) (4)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ([5] :: [Int]) ((-1))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ([8, 14, 3, 1] :: [Int]) (3)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ([1, 3, 2, 5, 14, 4, 0, 16, 7, 10] :: [Int]) (8)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ([19, 4, 12, 2] :: [Int]) (3)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 ([3, 5, 4, 8, 15, 7, 10] :: [Int]) (5)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ([5, 2] :: [Int]) (1)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ([1, 4, 5, 18, 2, 6, 8, 10] :: [Int]) (4)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ([1, 4, 5, 2, 6, 8] :: [Int]) (3)
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 ([2, 1, 5] :: [Int]) (1)
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 ([3, 6, 9, 12, 15, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (12)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 ([10, 9, 8, 1, 2, 3, 4, 7, 5] :: [Int]) (8)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ([9, 4, 2] :: [Int]) (2)
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 ([4, 18, 3, 1] :: [Int]) (3)
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 ([15, 2, 3, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 ([9, 2, 1] :: [Int]) (2)
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ([4, 2, 5, 19, 1] :: [Int]) (4)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 ([4, 6, 17] :: [Int]) ((-1))
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ([1, 3, 5, 2, 4, 8, 10] :: [Int]) (3)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 ([5, 4, 2, 6, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 ([8, 4, 15, 9, 2] :: [Int]) (4)
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 ([1, 5, 0, 16, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 ([5, 4] :: [Int]) (1)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 ([5, 4, 3, 2, 1, 6, 7, 9, 10] :: [Int]) (4)
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 ([4, 3, 5, 16, 1] :: [Int]) (4)
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ([3, 4] :: [Int]) ((-1))
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 ([8, 4, 3, 15, 9, 2] :: [Int]) (5)
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 ([4, 3, 7, 5, 19, 1] :: [Int]) (5)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 ([4, 6, 2, 7, 9] :: [Int]) (2)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 ([6, 9, 12, 15, 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (11)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 ([5, 15] :: [Int]) ((-1))
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ([4, 21, 3, 9] :: [Int]) (2)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 ([11, 2] :: [Int]) (1)
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 ([1, 3, 5, 2, 6, 8] :: [Int]) (3)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 ([1, 0, 5, 14, 2, 6, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 ([6, 2, 1] :: [Int]) (2)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 ([5, 4, 15, 2] :: [Int]) (3)
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 ([20, 19, 4, 3, 2, 1] :: [Int]) (5)
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 ([1, 3, 2, 6, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 ([5, 4, 3, 1, 6, 7, 9, 10] :: [Int]) (3)
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 ([12, 3] :: [Int]) (1)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 ([8, 4, 15, 10, 9, 2] :: [Int]) (5)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 ([1, 3, 5, 4, 0, 17, 16, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 ([3, 5, 0, 16, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 ([19, 18, 3, 1] :: [Int]) (3)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 ([5, 9] :: [Int]) ((-1))
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 ([4, 5, 1] :: [Int]) (2)
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 ([15] :: [Int]) ((-1))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 ([3, 2, 1] :: [Int]) (2)
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 ([0, 20, 2, 1] :: [Int]) (3)
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 ([15, 1, 12, 3, 5, 4, 2, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 ([1, 3, 2, 6, 5, 8] :: [Int]) (4)
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 ([1, 3, 5, 9, 6, 8, 10] :: [Int]) (4)
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 ([2, 3] :: [Int]) ((-1))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 ([3, 4, 21, 2, 9] :: [Int]) (3)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 ([4, 10, 2, 7] :: [Int]) (2)
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 ([12, 1] :: [Int]) (1)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 ([20, 1, 2, 3, 10, 9, 8, 7, 6, 5] :: [Int]) (9)
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 ([3, 2, 5] :: [Int]) (1)
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 ([4, 0, 1] :: [Int]) (1)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 ([0, 1, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 ([1, 10, 2, 9, 3, 8, 4, 13, 5, 6] :: [Int]) (8)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 ([1, 3, 5, 2, 21, 4, 8, 10] :: [Int]) (5)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 ([2, 4, 10, 8, 7, 6, 5] :: [Int]) (6)
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 ([8, 4, 15, 9] :: [Int]) (3)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 ([3, 12, 2, 1] :: [Int]) (3)
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 ([3, 5, 0, 16, 15, 8, 7] :: [Int]) (6)
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 ([19, 4, 13, 2, 1] :: [Int]) (4)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 ([15, 3, 5, 4, 2, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 ([1, 3, 5, 6, 8, 14, 10] :: [Int]) (6)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 ([19, 3, 0, 4, 2, 1] :: [Int]) (5)
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 ([19, 4, 12, 1] :: [Int]) (3)
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 ([4, 5, 19, 1] :: [Int]) (3)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 ([10, 8, 17, 7, 5, 3, 18, 1] :: [Int]) (7)
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 ([3, 6, 9, 12, 15, 18, 21, 19, 16, 13, 4, 1, 2, 8, 14, 17, 20] :: [Int]) (11)
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 ([11, 10, 2] :: [Int]) (2)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 ([4, 9, 3, 2] :: [Int]) (3)
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 ([2, 8, 4, 3, 15, 9] :: [Int]) (5)
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 ([19, 3, 13, 2, 1] :: [Int]) (4)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 ([12, 5, 9] :: [Int]) (1)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 ([1, 3, 2, 5, 14, 4, 16, 7, 10] :: [Int]) (7)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 ([10, 2, 7] :: [Int]) (1)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 ([4, 3, 2, 1, 6, 7, 8, 9, 10] :: [Int]) (3)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 ([1, 20, 5, 2, 21, 4, 8, 10] :: [Int]) (5)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 ([5, 19, 1] :: [Int]) (2)
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 ([1, 3, 5, 4, 2, 8, 10] :: [Int]) (4)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 ([1, 3, 2, 12, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 ([13, 6, 2, 1] :: [Int]) (3)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 ([19, 4, 12, 0, 1] :: [Int]) (3)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 ([10, 3, 5, 19, 1] :: [Int]) (4)
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 ([5, 6, 9] :: [Int]) ((-1))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 ([19, 8, 14, 3] :: [Int]) (3)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 ([4, 18, 20, 5, 2, 1] :: [Int]) (5)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 ([15, 1, 12, 20, 5, 4, 2, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 ([10, 9, 21, 4, 17, 6, 15, 2, 1] :: [Int]) (8)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 ([15, 5, 4, 2, 7, 10] :: [Int]) (3)
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 ([4, 5, 12, 1] :: [Int]) (3)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 ([1, 4, 5, 2, 11, 8, 10, 6] :: [Int]) (7)
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 ([(-1), 5, 0, 2] :: [Int]) (2)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 ([16, 9, 2, 1] :: [Int]) (3)
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 ([2, 3, 10, 9, 8, 6, 1, 5] :: [Int]) (6)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 ([4, 6, 2, 0, 1] :: [Int]) (3)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 ([20, 4, 12, 1] :: [Int]) (3)
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 ([3, 2, 5, 19, 1] :: [Int]) (4)
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 ([1, 3, 0, 6, 8, 14, 10] :: [Int]) (6)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 ([4, 15, 2] :: [Int]) (2)
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 ([4, 10, 12] :: [Int]) ((-1))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 ([9] :: [Int]) ((-1))
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 ([3, 2, 5, 4, 7, 9, 8, 10] :: [Int]) (6)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 ([4, 18, 20, 5, 9, 1] :: [Int]) (5)
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 ([4, 16, 2, 5, 19] :: [Int]) (2)
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 ([5, 4, 3, 2, 1, 6, 15, 9, 10] :: [Int]) (7)
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 ([4, 5, 2, 6, 8] :: [Int]) (2)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 ([4, 20, 5, 9, 1] :: [Int]) (4)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 ([15, 16, 2, 3, 5, 19] :: [Int]) (2)
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 ([10, 9, 8, 1, 5, 2, 3, 4, 7, 6] :: [Int]) (9)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 ([3, 2, 15, 5] :: [Int]) (3)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 ([10, 8, 17, 7, 6, 2, 18, 1] :: [Int]) (7)
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 ([1, 2, 4, 17, 10, 9, 7, 6, 18] :: [Int]) (7)
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 ([1, 3, 2, 5, 8] :: [Int]) (2)
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 ([3, 2] :: [Int]) (1)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 ([4, 10, 7] :: [Int]) (2)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 ([18, 4, 6, 17] :: [Int]) (1)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 ([19, 4, 3, 20, 2] :: [Int]) (4)
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 ([5, 6, 4, 9] :: [Int]) (2)
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 ([1, 3, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 ([1, 20, 5, 6, 2, 21, 4, 8, 10] :: [Int]) (6)
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 ([19, 4, 14, 3, 2, 1] :: [Int]) (5)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 ([19, 18, 1] :: [Int]) (2)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 ([4, 3, 2, 0, 5, 16, 1] :: [Int]) (6)
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 ([19, 4, 10, 8, 9, 1] :: [Int]) (5)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 ([19, 5] :: [Int]) (1)
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 ([3, 0, 2, 1] :: [Int]) (3)
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 ([4, 13, 12] :: [Int]) (2)
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 ([37.45846213316932, (-21.8131802318007), (-18.630055685163583), (-76.49298700358514), (-63.655488885630994), 81.75342869524977, 96.86306070463999, 77.21191831561089, 22.028951203200748, (-54.83341431889768)] :: [Double]) (9)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 ([20, 6, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 ([1, 20, 3, 5, 4, 0, 2, 6, 8, 7, 10] :: [Int]) (9)
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 ([6, 4, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 ([5, 2, 6, 21, 8] :: [Int]) (4)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 ([1, 2, 10, 9, 8, 6, 5, 3] :: [Int]) (7)
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 ([1, 3, 2, 5, 14, 4, 0, 16, 10] :: [Int]) (8)
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 ([19, 4, 10, 7, 9] :: [Int]) (3)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 ([1, 3, 2, 5] :: [Int]) (2)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 ([3, 6, 9, 12, 0, (-1), 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (13)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 ([5, 3, 2, 1, 6, 7, 8, 9, 10] :: [Int]) (3)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 ([2, 0] :: [Int]) (1)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 ([4, 2, 10, 9, 8, 6, 5, 3] :: [Int]) (7)
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 ([3, 5, 0, 16, 15, 7] :: [Int]) (5)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 ([19, 4, 13, 2, 8] :: [Int]) (3)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 ([4, 3, 2, 1, 6, 15, 9, 10] :: [Int]) (6)
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 ([5, 4, 3, 2, 1, 6, 7, 17, 10] :: [Int]) (8)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 ([15, 2, 5, 19] :: [Int]) (1)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 ([18, 9, 6, 15, 16, 2, 3, 5, 19] :: [Int]) (5)
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 ([1, 3, 2, 6, 8] :: [Int]) (2)
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 ([19, 12, 1] :: [Int]) (2)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 ([(-1), 12, 3] :: [Int]) (2)
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 ([22.028951203200748, (-21.8131802318007), 37.45846213316932, (-76.49298700358514), 90.03562713717855] :: [Double]) (3)
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 ([6, 21, 1] :: [Int]) (2)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 ([6] :: [Int]) ((-1))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 ([15, 16, 2, 3, 4, 19] :: [Int]) (2)
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 ([9, 1] :: [Int]) (1)
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 ([1, 10, 2, 9, 3, 18, 8, 4, 5, 6] :: [Int]) (7)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 ([4, 18, 20, 2, 1] :: [Int]) (4)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 ([1, 4, 2] :: [Int]) (2)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 ([1, 5, 2, 6, 8] :: [Int]) (2)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 ([18, 5] :: [Int]) (1)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 ([20, 15] :: [Int]) (1)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 ([4, 10, 11, 12] :: [Int]) ((-1))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 ([3, 2, 12, 8, 7, 10] :: [Int]) (4)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 ([20] :: [Int]) ((-1))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 ([8] :: [Int]) ((-1))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 ([10, 3, 16, 19, 1] :: [Int]) (4)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 ([13, 1] :: [Int]) (1)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 ([19, 4, 3, 20, 1] :: [Int]) (4)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 ([19, 4, 6, 2, 1] :: [Int]) (4)
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 ([0, 5, 4] :: [Int]) (2)
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 ([8, 3] :: [Int]) (1)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 ([17, 3, 0, 2] :: [Int]) (2)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 ([20, 5, 1, 2] :: [Int]) (2)
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 ([10, 9, 8, 5, 2, 3, 4, 7, 6] :: [Int]) (8)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 ([7, 4, 15, 9] :: [Int]) (3)
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 ([19, 4, 10, 8, 9, 16, 1] :: [Int]) (6)
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 ([19, 4, 13, 3, 2, 1] :: [Int]) (5)
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 ([10, 9, 1, 2, 3, 4, 7, 6, 5] :: [Int]) (8)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 ([4, 3, 5, 1] :: [Int]) (3)
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 ([0, 20, 1, 5, 4, 6, 7, 9, 8, 10] :: [Int]) (8)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 ([1, 5, 4, 2, 6, 7, 10] :: [Int]) (3)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 ([19, 4, 3, 8, 9, 1] :: [Int]) (5)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ([1, 5] :: [Int]) ((-1))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 ([13, 9, 0, 8, 4, 18, 6, 5, 2, 1] :: [Int]) (9)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 ([4, 2, 1, 6, 15, 9, 10] :: [Int]) (5)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 ([4, 9, 19, 2] :: [Int]) (3)
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 ([4, 3, 2, 5, 21] :: [Int]) (2)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 ([10, 3, 6, 19, 1] :: [Int]) (4)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 ([4, 17, 18, 20, 2, 1] :: [Int]) (5)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 ([20, 3, 12, 1] :: [Int]) (3)
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 ([5, 1] :: [Int]) (1)
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 ([2, 11, 3] :: [Int]) (2)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 ([1, 0, 3] :: [Int]) (1)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 ([10, 9, 21, 17, 6, 15, 2, 1] :: [Int]) (7)
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 ([19, 4, 6, 2] :: [Int]) (3)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 ([4, 1, 3, 5] :: [Int]) (1)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 ([2, 3, 1] :: [Int]) (2)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 ([0, 1, 3, 2, 5, 4, 6, 15, 7, 9, 8, 10] :: [Int]) (10)
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 ([4, 2, 13, 6, 15, 9, 10] :: [Int]) (5)
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 ([4, 3, 2, 6] :: [Int]) (2)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 ([1, 3, 0, 5, 4, 2, 6, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 ([10, 2] :: [Int]) (1)
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 ([2, 21, 5] :: [Int]) (2)
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 ([4, 3, 0, 5, 16, 1] :: [Int]) (5)
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 ([1, 4, 20, 2, 6, 8, 10] :: [Int]) (3)
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 ([10, 8, 17, 6, 2, 18] :: [Int]) (4)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 ([1, 10, 9, 3, 8, 4, 13, 5, 6] :: [Int]) (7)
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 ([5, 2, 1, 4, 21, 8] :: [Int]) (5)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 ([1, 3, 5, 4, 6, 7, 8, 10] :: [Int]) (3)
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 ([6, 3] :: [Int]) (1)
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 ([1, 5, 2, 6] :: [Int]) (2)
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 ([1, 4, 15, 18, 2, 6, 8, 10] :: [Int]) (4)
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 ([9, 2] :: [Int]) (1)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 ([8, 4, 3, 15, 9] :: [Int]) (4)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 ([18, 9, 6, 15, 20, 16, 2, 3, 5, 19] :: [Int]) (6)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 ([19, 21, 17, 3, 1] :: [Int]) (4)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 ([(-1), 15] :: [Int]) ((-1))
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 ([4, 2, 10, 9, 8, 6, 13, 5, 3] :: [Int]) (8)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 ([4, 3, 11, 2, 5, 21] :: [Int]) (3)
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 ([1, 3, 2, 5, 4, 7, 6, 9, 10] :: [Int]) (6)
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 ([6, 16, 1] :: [Int]) (2)
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 ([9, 8, 5, 2, 3, 4, 7, 6] :: [Int]) (7)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 ([20, 1, 2, 3, 10, 9, 8, 7, 17, 5] :: [Int]) (9)
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 ([5, 10, 7] :: [Int]) (2)
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 ([19, 5, 17, 7, 2, 1] :: [Int]) (5)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 ([19, 4, 18, 3, 1] :: [Int]) (4)
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 ([8, 4, 13, 9] :: [Int]) (3)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 ([11, 4, 10, 9, 12] :: [Int]) (3)
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 ([19, 4, 12, 15, 2] :: [Int]) (4)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 ([4, 2, 3, 5, 0] :: [Int]) (4)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 ([1, 15, 3] :: [Int]) (2)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 ([1, 3, 4, 2, 6, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 ([18, 9, 4, 6, 15, 20, 16, 2, 3, 5, 19] :: [Int]) (7)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 ([10, 3, 12, 6, 19, 1] :: [Int]) (5)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 ([3, 2, 5, 4, 7, 8, 10] :: [Int]) (3)
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 ([3, 2, 5, 4, 14, 7, 8, 10] :: [Int]) (5)
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 ([1, 13, 4, 5, 18, 2, 6, 8, 10] :: [Int]) (5)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 ([15, 1, 12, 3, 19, 4, 2, 8, 7, 10] :: [Int]) (8)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 ([18, 4, 5] :: [Int]) (1)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 ([1, 3, 2, 5, 13, 4, 7, 6, 9, 8, 10] :: [Int]) (9)
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 ([4, 1, 3, 11, 2, 5, 21] :: [Int]) (4)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 ([4, 19, 2, 5, 1] :: [Int]) (4)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 ([19, 4, 13, 3, 2] :: [Int]) (4)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 ([4, 9, 19, 3] :: [Int]) (3)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 ([1, 5, 2, 6, 20] :: [Int]) (2)
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 ([5, 3, 2, 1] :: [Int]) (3)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 ([19, 4, 10, 8, 9, 18, 16, 1] :: [Int]) (7)
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 ([4, 18, 2, 1] :: [Int]) (3)
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 ([1, 4, 15, 18, 11, 2, 6, 8, 10] :: [Int]) (5)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 ([8, 4, 15, 2] :: [Int]) (3)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 ([20, 19, 4, 3, 1, 0] :: [Int]) (5)
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 ([4, 2, 13, 12, 15, 9, 10] :: [Int]) (5)
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 ([1, 5, 6, 8, 14, 10] :: [Int]) (5)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 ([16, 4, 12, 2] :: [Int]) (3)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 ([5, 15, 17, 2] :: [Int]) (3)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 ([1, 4, 15, 18, 11, 2, 8, 10] :: [Int]) (5)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 ([19, 4, 13, 2] :: [Int]) (3)
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 ([1, 3, 4, 0, 2, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 ([3, 2, 5, 7, 9, 8, 10] :: [Int]) (5)
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 ([19, 4, 10, 8, 9, 16] :: [Int]) (3)
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 ([1, 20, 5, 2, 3, 21, 4, 8, 10] :: [Int]) (6)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 ([6, 20, 1] :: [Int]) (2)
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 ([8, 10, 12] :: [Int]) ((-1))
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 ([3, 2, 4, 5, 21] :: [Int]) (1)
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 ([1, 20, 5, 16, 3, 4, 8, 10] :: [Int]) (4)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 ([11, 4, 17, 18, 20, 2, 1] :: [Int]) (6)
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 ([11, 2, 4] :: [Int]) (1)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 ([4, 6] :: [Int]) ((-1))
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 ([13, 4, 10, 12] :: [Int]) (1)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 ([18, 19, 3, 13, 2, 1] :: [Int]) (5)
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 ([8, 4, 2] :: [Int]) (2)
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 ([10, 8, 17, 7, 9, 6, 2, 18, 1] :: [Int]) (8)
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 ([20, 1, 2, 3, 10, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 ([0, 1, 5, 6, 4, 8, 14, 10] :: [Int]) (7)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 ([4, 2, 3, 1] :: [Int]) (3)
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 ([3, 5, 0, 16, 7, 10] :: [Int]) (4)
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 ([14, 5, 2, 19, 1] :: [Int]) (4)
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 ([1, 3, 9, 6, 8, 10] :: [Int]) (3)
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 ([5, 2, 6, 20] :: [Int]) (1)
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 ([12, 2, 3] :: [Int]) (1)
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 ([8, 4, (-1), 3, 15, 9, 2] :: [Int]) (6)
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 ([1, 0, 2, 5, 4, 7, 6, 9, 8] :: [Int]) (8)
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 ([1, 5, 0, 16, 8, 7, 12, 10] :: [Int]) (7)
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 ([13, 10, 12] :: [Int]) (1)
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 ([2, 4] :: [Int]) ((-1))
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 ([15, 1, 12, (-1), 20, 5, 4, 2, 8, 7, 10] :: [Int]) (9)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 ([20, 2, 3, 10, 9, 8, 7, 17, 5] :: [Int]) (8)
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 ([4, 6, 3, 2, 5, 1] :: [Int]) (5)
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 ([10, 2, 12, 6, 1] :: [Int]) (4)
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 ([3, 10, 2, 7] :: [Int]) (2)
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 ([5, 9, 19, 3] :: [Int]) (3)
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 ([1, 5, 4, 2] :: [Int]) (3)
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 ([3, 5, 2, 16, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 ([4, 20, 1] :: [Int]) (2)
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 ([19, 17, 4, 3, 21, 2] :: [Int]) (5)
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 ([3, 5, 18, 0, 16, 15, 8, 7] :: [Int]) (7)
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 ([4, 6, 2, 5, 1] :: [Int]) (4)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 ([13, 4, 2, 1] :: [Int]) (3)
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 ([9, 6] :: [Int]) (1)
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 ([20, 1, 2, 4, 10, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 ([1, 3, 5, 16, 4, 2, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 ([8, 4, 1] :: [Int]) (2)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 ([4, 3, 1, 5] :: [Int]) (2)
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 ([8, 7, 4, 15, 9] :: [Int]) (4)
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 ([20, 4, 6, 3] :: [Int]) (3)
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 ([10, 8, 5, 2, 3, 4, 7, 6] :: [Int]) (7)
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 ([1, 5, 4, 2, 6, 8, 10] :: [Int]) (3)
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 ([10, 21, 17, 15, 2] :: [Int]) (4)
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 ([8, 4, 15, 11, 9] :: [Int]) (4)
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 ([19, 13, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 ([0, 5] :: [Int]) ((-1))
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 ([13, 11, 4, 10, 12] :: [Int]) (2)
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 ([20, 5, 1] :: [Int]) (2)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 ([5, 4, 21, 9] :: [Int]) (3)
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 ([3, 2, 4, 7, 9, 8, 10] :: [Int]) (5)
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 ([1, 3, 5, 4, 0, 6, 8, 7, 10] :: [Int]) (7)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 ([4, 5, 6, 1] :: [Int]) (3)
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 ([16, 15] :: [Int]) (1)
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 ([0, 2, 3, 10, 9, 8, 6, 1, 5] :: [Int]) (7)
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 ([13, 12] :: [Int]) (1)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 ([15, 2, 3, 10, 9, 6, 5] :: [Int]) (6)
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 ([13] :: [Int]) ((-1))
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 ([4, 17, 18, 20, 1] :: [Int]) (4)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 ([10, 16, 17, 7, 5, 3, 18, 1] :: [Int]) (7)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 ([3, 6, 9, 12, 15, (-1), 21, 19, 16, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (13)
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 ([16, 9, 3, 1] :: [Int]) (3)
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 ([20, 4, 17, 2, 1] :: [Int]) (4)
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 ([19, 4, 3, 12, 2] :: [Int]) (4)
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 ([13, 11, 4, 10, 14] :: [Int]) (2)
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 ([20, 3, 0, 4, 2, 1] :: [Int]) (5)
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 ([21, 1] :: [Int]) (1)
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 ([19, 4, 3, 1] :: [Int]) (3)
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 ([16, 4, 12, 3] :: [Int]) (3)
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 ([19, 4, 10, 8, 9, 11, 1] :: [Int]) (6)
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 ([4, 18, 20, 5, 1] :: [Int]) (4)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 ([1, 5, 4, 2, 6, 8] :: [Int]) (3)
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 ([1, 3, 6, 8, 7, 10] :: [Int]) (4)
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 ([3, 0, 6, 8, 14, 10] :: [Int]) (5)
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 ([19, 6, 5] :: [Int]) (2)
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 ([1, 4, 16, 15, 18, 11, 6, 8, 10] :: [Int]) (6)
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 ([8, 15] :: [Int]) ((-1))
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 ([15, 2, 3, 9, 6, 5] :: [Int]) (5)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 ([4, 8, 19, 16, 3] :: [Int]) (4)
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 ([4, 18, 20, 5, 2] :: [Int]) (4)
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 ([19, 4, 10, 8, 11, 1] :: [Int]) (5)
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 ([12] :: [Int]) ((-1))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 ([9, 7, 8, 20, 1] :: [Int]) (4)
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 ([16, 1] :: [Int]) (1)
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 ([1, 10, 2, 9, 3, 18, 8, 4, 13, 6] :: [Int]) (9)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 ([16, 21, 1] :: [Int]) (2)
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 ([19, 20, 13, 4, 10, 8, 9, 16] :: [Int]) (5)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 ([1, 5, 0, 16, 7, 10] :: [Int]) (4)
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 ([15, 2, 3, 9, 8, 6, 5] :: [Int]) (6)
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 ([7, 4, 3, 15, 9] :: [Int]) (4)
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 ([2, 12] :: [Int]) ((-1))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 ([4, 11, 7] :: [Int]) (2)
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 ([5, 4, 17, 2, 1] :: [Int]) (4)
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 ([6, 2, 5, 1] :: [Int]) (3)
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 ([8, 4, 10, 9, 2] :: [Int]) (4)
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 ([6, 12, 2, 3] :: [Int]) (2)
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 ([4, 10, 20, 12] :: [Int]) (3)
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 ([3, 2, 12, 8, 7, 14, 10] :: [Int]) (6)
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 ([1, 3, 14, 5, 4, 0, 17, 15, 16, 10] :: [Int]) (9)
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 ([4, 1, 16, 5] :: [Int]) (3)
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 ([4, 10, 14, 12] :: [Int]) (3)
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 ([1, 0, 5, 4, 10, 7, 6, 9, 8] :: [Int]) (8)
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 ([1, 4, 15, 11, 2, 8, 10] :: [Int]) (4)
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 ([19, 17, 4, 3, 21, 20, 2] :: [Int]) (6)
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 ([10, 11] :: [Int]) ((-1))
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 ([1, 5, 4, 6, 8, 7, 10] :: [Int]) (5)
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 ([1, 4, 11, 2, 5, 8] :: [Int]) (3)
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 ([0, 7, 1, 5, 6, 4, 8, 14, 10] :: [Int]) (8)
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 ([19, 4, 10, 8, 11, (-1)] :: [Int]) (5)
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 ([5, 4, 15, 17, 2] :: [Int]) (4)
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 ([16, 9, 3, 2, 1] :: [Int]) (4)
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 ([20, 19, 4, 12, 2, 1] :: [Int]) (5)
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 ([4, 14, 2] :: [Int]) (2)
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 ([7, 15] :: [Int]) ((-1))
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 ([1, 5, 6, 8] :: [Int]) ((-1))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 ([1, 3, 2, 0, 13, 4, 7, 6, 9, 8, 10] :: [Int]) (9)
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 ([15, 16, 2, 7, 3, 5, 19] :: [Int]) (4)
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 ([17, 5, 9, 19, 3] :: [Int]) (4)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 ([10, 20, 2, 7] :: [Int]) (2)
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 ([18, 3] :: [Int]) (1)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 ([16, 0, 6, 8, 14] :: [Int]) (1)
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 ([1, 3, 2, 8] :: [Int]) (2)
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 ([1, 3, 2, 5, 14, 4, 16, 10] :: [Int]) (7)
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 ([15, 8, 2, 7, 3, 10] :: [Int]) (4)
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 ([4, 9, 3, 11, 2, 5, 21] :: [Int]) (4)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 ([1, 10, 2, 9, 3, 18, 8, 4, 6] :: [Int]) (7)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 ([1, 13, 4, 5, 18, 2, 6, 8, 11] :: [Int]) (5)
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 ([1, 5, 0, 17, 8, 10] :: [Int]) (4)
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 ([8, 20, 19, 4, 3, 2, 1] :: [Int]) (6)
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 ([5, 4, 3, 1, 6, 8, 9, 10] :: [Int]) (3)
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 ([4, 0, 3, 12, 2, 19, 1] :: [Int]) (6)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 ([1, 3, 4, 2, 6, 8, 7, 9] :: [Int]) (6)
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 ([5, 10, 14, 12] :: [Int]) (3)
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 ([11, 1, 4] :: [Int]) (1)
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 ([1, 20, 6, 2, 21, 8, 10] :: [Int]) (5)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 ([4, 13] :: [Int]) ((-1))
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 ([3, (-1), 0, 2, (-2)] :: [Int]) (4)
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 ([1, 2, 3, 4, 5, 6] :: [Int]) ((-1))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 ([6, 5, 4, 3, 2, 1] :: [Int]) (5)
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 ([1, 5, 2, 4, 3] :: [Int]) (4)
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 ([4, 2, 1, 3, 11, 7] :: [Int]) (5)
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 ([6, 1, 3, 11, 7] :: [Int]) (4)
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 ([3, 6, 9, 12, 15, 18, 21, 19, 13, 10, 7, 4, 1, 2, 5, 8, 11, 14, 17, 20] :: [Int]) (12)
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 ([1, 2, 3, 10, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 ([1, 3, 7] :: [Int]) ((-1))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 ([2, 1, 3, 11, 7] :: [Int]) (4)
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 ([0, 2, 3, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 ([1, 2, 3, 18, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 ([1, 10, 2, 9, 3, 14, 4, 7, 5, 6] :: [Int]) (8)
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 ([1, 2, 4, 18, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 ([0, 1, 3, 7] :: [Int]) ((-1))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 ([2, 1, 3, 7] :: [Int]) (1)
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 ([10, 9, 8, 1, 2, 4, 7, 6, 5] :: [Int]) (8)
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 ([0, 2, 3, 21, 9, 8, 6] :: [Int]) (6)
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 ([0, 2, 4, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 ([1, 10, 2, 9, 14, 7, 5, 6] :: [Int]) (6)
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 ([19, 2, 1, 3, 11, 7] :: [Int]) (5)
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 ([1, 2, 18, 9, 8, 7] :: [Int]) (5)
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 ([2, 3, 11, 7] :: [Int]) (3)
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 ([2, 3, 10, 9, 8, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 ([1, 2, 3, 10, 9, 7, 5] :: [Int]) (6)
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 ([18, 1, 3] :: [Int]) (1)
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 ([2, 3, 10, 9, 7, 5] :: [Int]) (5)
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 ([1, 2, 3, 18, 9, 8, 7] :: [Int]) (6)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 ([0, 2, 4, 10, 17, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 ([5, 4, 3, 2, 12] :: [Int]) (3)
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 ([18, 1, 20, 3] :: [Int]) (3)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 ([1, 2, 18, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 ([2, 3, 10, 9, 8, 7, 6] :: [Int]) (6)
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 ([1, 2, 18, 10, 7, 5] :: [Int]) (5)
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 ([16, 2, 3, 10, 9, 8, 7, 6, 5] :: [Int]) (8)
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 ([16, 2, 3, 10, 9, 8, 6] :: [Int]) (6)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 ([5, 14, 3, 2, 12] :: [Int]) (3)
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 ([1, 14, 3, 18, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 ([13, 1, 2, 3, 10, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 ([4, 2, 1, 19, 5, 6, 7] :: [Int]) (4)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 ([4, 2, 1, 6, 7, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 ([5, 4, 3, 2, 10, 12] :: [Int]) (3)
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 ([4, 2, 3, 1, 19, 5, 6, 7] :: [Int]) (5)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 ([2, 10, 9, 7, 5] :: [Int]) (4)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 ([1, 4, 7] :: [Int]) ((-1))
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 ([4, 3, 2, 1, 6, 8, 9, 10, 7] :: [Int]) (8)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 ([1, 2, 18, 9, 8, 7, 11] :: [Int]) (5)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 ([14, 4, 7] :: [Int]) (1)
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 ([1, 3, 10, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 ([2, 1, 3, 10, 7] :: [Int]) (4)
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 ([10, 9, 8, 2, 4, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 ([1, 3, 0, 10, 9, 8, 6, 15] :: [Int]) (6)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 ([3, 6, 9, 12, 15, 18, 21, 19, 13, 10, 7, 4, 1, 2, 5, 8, 14, 17, 20] :: [Int]) (12)
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 ([2, 3, 10, 9, 7, 6] :: [Int]) (5)
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 ([18, 1, 21, 20, 3] :: [Int]) (4)
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 ([1, 2, 18, 10, 7, 4] :: [Int]) (5)
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 ([2, 1, 6, 7, 9, 10] :: [Int]) (1)
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 ([11, 2, 18, 10, 7, 4] :: [Int]) (5)
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 ([1, 2, 5, 4, 7, 6, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 ([18, 1, 3, 2] :: [Int]) (3)
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 ([2, 3, 10, 9, 8, 6, 5] :: [Int]) (6)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 ([3, 5, 4, 2, 6, 8, 7, 10] :: [Int]) (6)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 ([5, 14, 3, 2, 6, 12] :: [Int]) (3)
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 ([2, 1, 3, 11] :: [Int]) (1)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 ([4, 2, 1, 5, 7, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 ([4, 2, 1, 6, 7, 8, 9, 20, 10] :: [Int]) (8)
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 ([4, 2, 1, 5, 7, 9, 10] :: [Int]) (2)
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 ([2, 3, 10, 9, 14, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 ([4, 2, 1, 6, 7, 11, 9] :: [Int]) (6)
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 ([1, 2, 4, 18, 9, 3, 13, 7, 5] :: [Int]) (8)
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 ([3, 2, 5, 4, 7, 6, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 ([5, 14, 3, 12] :: [Int]) (2)
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 ([19, 2, 0, 3, 11, 7] :: [Int]) (5)
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 ([2, 1, 4, 7] :: [Int]) (1)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 ([2, 17, 3, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 ([2, 17, 11, 3, 10, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 ([11, 1, 18, 10, 7, 4] :: [Int]) (5)
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 ([4, 2, 1, 19, 5, 14, 6, 7] :: [Int]) (6)
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 ([4, 3, 2, 1, 6, 7, 8, 11, 10] :: [Int]) (8)
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 ([1, 3, 10, 9, 8, 7] :: [Int]) (5)
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 ([1, 7] :: [Int]) ((-1))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 ([4, 2, 19, 5, 6, 7] :: [Int]) (3)
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 ([6, 1, 3, 11, 13] :: [Int]) (1)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 ([2, 1, 5, 7, 9, 10] :: [Int]) (1)
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 ([16, 2, 3, 11, 7] :: [Int]) (4)
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 ([2, 17, 11, 3, 10, 9, 8, 6] :: [Int]) (7)
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 ([4, 2, 1, 17, 19, 5, 14, 6, 7] :: [Int]) (7)
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 ([1, 2, 8, 3, 10, 9, 7, 5] :: [Int]) (7)
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 ([6, 1, 13] :: [Int]) (1)
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 ([2, 3, 10, 9, 7] :: [Int]) (4)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 ([11, 3, 10, 9, 7, 5] :: [Int]) (5)
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 ([3, 4, 7] :: [Int]) ((-1))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 ([1, 2, 18, 9, 8, 19] :: [Int]) (4)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 ([12, 1, 10, 2, 9, 3, 14, 4, 7, 5, 6] :: [Int]) (9)
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 ([4, 2, 1, 5, 7, 8, 9] :: [Int]) (2)
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 ([4, 2, 5, 6, 7] :: [Int]) (1)
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 ([2, 4, 7] :: [Int]) ((-1))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 ([2, 1, 6, 7, 8, 9, 10] :: [Int]) (1)
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 ([2, 11, 7] :: [Int]) (2)
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 ([1, 10, 2, 9, 3, 8, 7, 5, 6] :: [Int]) (7)
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 ([2, 10, 9, 7] :: [Int]) (3)
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 ([13, 1, 2, 3, 6, 10, 9, 8, 7, 5] :: [Int]) (9)
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 ([2, 3, 10, 5, 8, 7, 6] :: [Int]) (6)
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 ([1, 3, 2] :: [Int]) (2)
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 ([11, 5, 4, 3, 2, 10, 12] :: [Int]) (4)
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 ([0, 2, 4, 10, 17, 9, 8, 5] :: [Int]) (7)
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 ([16, 2, 10, 9, 8, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 ([11, 3, 10, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 ([1, 4, 3, 7] :: [Int]) (2)
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 ([2, 1, 3, 11, 18] :: [Int]) (1)
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 ([4, 2, 1, 19, 5, 14, 18, 7] :: [Int]) (7)
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 ([2, 17, 4, 7] :: [Int]) (2)
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 ([2, 1, 5, 7, 10] :: [Int]) (1)
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 ([4, 3, 2, 1, 6, 7, 8, 9, 20, 10] :: [Int]) (9)
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 ([14, 1, 3, 7] :: [Int]) (1)
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 ([4, 2, 1, 12, 6, 7, 11, 9] :: [Int]) (7)
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 ([6, 1, 3, 12, 11, 13] :: [Int]) (4)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 ([2, 18, 10, 6, 4] :: [Int]) (4)
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 ([6, 4, 3, 2, 12] :: [Int]) (3)
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 ([0, 2, 10, 9, 8, 6, 5] :: [Int]) (6)
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 ([4, 2, 1, 5, 7, 9, 10, 3] :: [Int]) (7)
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 ([2, 20, 10, 9, 7] :: [Int]) (4)
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 ([1, 2, 4, 20, 18, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 ([13, 1, 2, 3, 10, 9, 8, 7] :: [Int]) (7)
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 ([4, 2, 1, 21, 6, 7, 8, 9, 10] :: [Int]) (4)
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 ([2, 17, 11, 3, 10, 9, 8, 13, 6, 5] :: [Int]) (9)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 ([18, 1, 21, 3] :: [Int]) (3)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 ([2, 10, 9, 7, 3, 5] :: [Int]) (4)
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 ([4, 2, 1, 6, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 ([4, 3, 2, 1, 6, 7, 8, 9] :: [Int]) (3)
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 ([4, 2, 1, 6, 8, 19, 9, 10] :: [Int]) (6)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 ([3, 5, 4, 2, 6, 8, 20, 10] :: [Int]) (7)
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 ([4, 17, 1, 5, 7, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 ([0, 1, 2, 3, 7] :: [Int]) ((-1))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 ([18, 1, 20, 15] :: [Int]) (3)
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 ([4, 2, 1, 5, 7, 14, 8, 9, 10] :: [Int]) (6)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 ([2, 1, 5, 3, 10, 7] :: [Int]) (5)
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 ([2, 7] :: [Int]) ((-1))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 ([18, 1, 14, 3] :: [Int]) (3)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 ([1, 3, 0] :: [Int]) (2)
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 ([1, 0, 2, 10, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 ([10, 0, 7] :: [Int]) (1)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 ([1, 2, 9, 14, 7, 5, 6] :: [Int]) (5)
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 ([2, 20, 10, 9, 8, 7, 6] :: [Int]) (6)
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 ([1, 5, 4, 2, 6, 12, 7, 10] :: [Int]) (6)
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 ([1, 2, 18, 9, 3, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 ([3, 10, 8, 9, 6, 5] :: [Int]) (5)
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 ([4, 7] :: [Int]) ((-1))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 ([4, 14] :: [Int]) ((-1))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 ([2, 4, 10, 9, 7, 5] :: [Int]) (5)
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 ([2, 0, 5, 3, 10, 7] :: [Int]) (5)
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 ([1, 2, 3, 18, 8, 7] :: [Int]) (5)
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 ([1, 18, 9, 8, 7] :: [Int]) (4)
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 ([6, 20, 10, 9, 7] :: [Int]) (4)
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 ([1, 2, 9, 14, 7, 5, 10, 6] :: [Int]) (7)
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 ([2, 1, 3, 13] :: [Int]) (1)
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 ([2, 10, 9, 7, 6, 5] :: [Int]) (5)
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 ([2, 1, 3, 10, 11, 18] :: [Int]) (1)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 ([9, 14, 4, 7] :: [Int]) (2)
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 ([1, 2, 17, 3, 18, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 ([18, 3, 2] :: [Int]) (2)
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 ([0, 2, 4, 10, 17, 9, 6, 5] :: [Int]) (7)
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 ([3, 2, 18, 10, 6, 4] :: [Int]) (5)
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 ([18, 1, 15] :: [Int]) (1)
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 ([0, 14, 3, 18, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 ([4, 2, 1, 6, 8, 13, 19, 9, 10] :: [Int]) (7)
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 ([1, 14, 17, 4, 7] :: [Int]) (3)
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 ([1, 15, 2, 9, 14, 7, 5, 6] :: [Int]) (6)
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 ([13, 11, 3, 6, 10, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 ([4, 16, 2, 1, 6, 8, 13, 19, 9, 10] :: [Int]) (8)
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 ([1, 11, 3, 2] :: [Int]) (3)
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 ([3, 1, 6, 8, 9, 10] :: [Int]) (1)
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 ([1, 2, 9, 8, 19] :: [Int]) (3)
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 ([17, 18, 1, 21, 3] :: [Int]) (4)
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 ([13, 1, 2, 3, 10, 9, 7, 5] :: [Int]) (7)
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 ([3, 5, 2, 6, 8, 20, 10] :: [Int]) (6)
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 ([2, 5, 3, 11, 7] :: [Int]) (4)
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 ([2, 1, 6, 7, 8, 9] :: [Int]) (1)
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 ([18, 10, 6, 4] :: [Int]) (3)
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 ([2, 1, 3, 9] :: [Int]) (1)
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 ([0, 2, 4, 10, 17, 9, 5] :: [Int]) (6)
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 ([6, 4, 17, 2, 12] :: [Int]) (3)
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 ([21, 4, 7] :: [Int]) (1)
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 ([18, 1, 6] :: [Int]) (1)
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 ([2, 17, 3, 10, 9, 8, 6] :: [Int]) (6)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 ([0, 2, 10, 9, 8, 6] :: [Int]) (5)
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 ([2, 1, 5, 18, 10, 7] :: [Int]) (5)
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 ([4, 2, 1, 12, 6, 7, 8, 9, 10] :: [Int]) (4)
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 ([0, 21, 2, 4, 10, 17, 9, 6, 5] :: [Int]) (8)
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 ([0, 2, 10, 16, 17, 9, 8, 5] :: [Int]) (7)
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 ([2, 1, 9] :: [Int]) (1)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 ([1, 2, 9, 16, 7, 5, 6] :: [Int]) (5)
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 ([2, 1, 5, 0, 7, 10] :: [Int]) (3)
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 ([4, 2, 1, 6, 7, 8, 11, 9, 20, 10] :: [Int]) (9)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 ([1, 2, 9, 19] :: [Int]) ((-1))
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 ([0, 10, 2, 9, 3, 14, 4, 7, 5, 6] :: [Int]) (8)
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 ([5, 7] :: [Int]) ((-1))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 ([1, 6] :: [Int]) ((-1))
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 ([4, 2, 1, 19, 5, 14, 18, 12, 7] :: [Int]) (8)
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 ([21, 9, 5, 7] :: [Int]) (2)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 ([6, 14, 1, 3, 7] :: [Int]) (2)
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 ([1, 2, 3, 9, 8, 6, 5] :: [Int]) (6)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 ([3, 5, 2, 6, 8, 20] :: [Int]) (2)
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 ([2, 1, 5, 3, 10, 11, 4, 18] :: [Int]) (6)
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 ([1, 5, 7] :: [Int]) ((-1))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 ([2, 1, 5, 13, 10] :: [Int]) (4)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 ([18, 2, 1, 21, 3] :: [Int]) (4)
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 ([1, 19, 2, 5, 4, 7, 9, 8, 10] :: [Int]) (7)
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 ([4, 2, 3, 1, 18, 5, 6, 7] :: [Int]) (5)
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 ([1, 2, 18, 10, 6, 5] :: [Int]) (5)
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 ([17, 1, 2, 18, 9, 8, 7] :: [Int]) (6)
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 ([0, 2, 11, 10, 17, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 ([18, 10, 9, 8, 1, 2, 3, 4, 7, 6, 5] :: [Int]) (10)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 ([4, 2, 1, 5, 7, 14, 9, 10] :: [Int]) (6)
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 ([1, 2, 3, 9] :: [Int]) ((-1))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 ([0, 2, 11, 17, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 ([15, 10, 0] :: [Int]) (2)
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 ([4, 2, 1, 6, 8, 9] :: [Int]) (2)
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 ([4, 2, 1, 19, 6, 14, 18, 7] :: [Int]) (7)
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 ([13, 1, 2, 3, 6, 10, 9, 8, 7, 11, 5] :: [Int]) (10)
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 ([2, 0, 3, 10, 7] :: [Int]) (4)
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 ([16, 2, 3, 10, 9, 7, 6, 5] :: [Int]) (7)
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 ([9, 3, 7] :: [Int]) (1)
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 ([4, 2, 0, 6, 8, 9] :: [Int]) (2)
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 ([12, 1, 10, 2, 9, 14, 4, 7, 5, 6] :: [Int]) (8)
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 ([0, 2, 3, 4, 10, 17, 9, 8, 5] :: [Int]) (8)
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 ([1, 2, 20, 3, 9, 8, 6] :: [Int]) (6)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 ([1, 2, 8, 3, 10, 9, 14, 5] :: [Int]) (7)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 ([4, 2, 19, 5, 6] :: [Int]) (3)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 ([20, 14, 4, 7] :: [Int]) (2)
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 ([2, 9, 14, 7, 5, 10, 6] :: [Int]) (6)
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 ([2, 3, 10, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 ([1, 10, 8, 9, 7] :: [Int]) (4)
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 ([2, 8, 3, 7] :: [Int]) (2)
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 ([1, 13] :: [Int]) ((-1))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 ([6, 14, 1, 7] :: [Int]) (2)
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 ([21, 1, 5, 7] :: [Int]) (1)
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 ([3, 18, 10, 6, 4] :: [Int]) (4)
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 ([4, 2, 1, 5, 7, 15, 9, 10] :: [Int]) (6)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 ([2, 12, 3, 11, 10, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 ([2, 3, 10, 9, 1, 7, 5] :: [Int]) (6)
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 ([17, 1, 2, 18, 21, 8, 7] :: [Int]) (6)
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 ([10, 1, 7] :: [Int]) (1)
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 ([18, 20, 14] :: [Int]) (2)
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 ([14, 3, 4, 7] :: [Int]) (1)
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 ([11, 2, 10, 7, 4] :: [Int]) (4)
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 ([4, 1, 3, 5, 6, 7] :: [Int]) (1)
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 ([2, 6, 4, 7] :: [Int]) (2)
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 ([17, 2, 18, 21, 8, 7] :: [Int]) (5)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 ([0, 1, 6] :: [Int]) ((-1))
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 ([18, 1, 2, 3, 9, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 ([4, 1, 3, 18, 5, 6, 7] :: [Int]) (4)
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 ([1, 10, 2, 9, 14, 7, 4, 6] :: [Int]) (6)
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 ([2, 20, 10, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 ([2, 1, 13] :: [Int]) (1)
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 ([2, 12, 11, 10, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 ([3, 10, 8, 7, 6, 5] :: [Int]) (5)
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 ([1, 2, 9, 14, 7, 20, 10, 17] :: [Int]) (6)
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 ([4, 1, 6, 7, 5, 9] :: [Int]) (4)
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 ([1, 16, 14, 3, 18, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 ([19, 2, 0, 11, 7] :: [Int]) (4)
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 ([1, 0, 2, 10, 8, 6, 5] :: [Int]) (6)
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 ([1, 2, 8, 10, 9, 14, 5] :: [Int]) (6)
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 ([1, 2, 18, 0, 7, 5] :: [Int]) (5)
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 ([18, 10, 6] :: [Int]) (2)
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 ([0, 1, 2, 4, 10, 21, 17, 9, 6, 5] :: [Int]) (9)
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 ([13, 1, 2, 3, 6, 10, 9, 7, 11] :: [Int]) (7)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 ([1, 2, 10, 6, 5] :: [Int]) (4)
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 ([18, 0, 1] :: [Int]) (1)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 ([5, 2, 6, 8, 20] :: [Int]) (1)
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 ([4, 2, 1, 5, 19, 8, 9] :: [Int]) (5)
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 ([6, 1, 16, 13] :: [Int]) (3)
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 ([18, 10, 14, 6, 4] :: [Int]) (4)
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 ([6, 1, 3, 11, 5, 7] :: [Int]) (4)
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 ([1, 2, 5, 7] :: [Int]) ((-1))
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 ([0, 1, 8, 2, 3, 7] :: [Int]) (3)
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 ([1, 9] :: [Int]) ((-1))
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 ([4, 2, 1, 5, 7, 13, 14, 9, 10] :: [Int]) (7)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 ([4, 2, 19, 6] :: [Int]) (3)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 ([2, 6, 14, 1, 7] :: [Int]) (3)
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 ([4, 15, 3, 5, 6, 7] :: [Int]) (2)
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 ([2, 17, 11, 3, 10, 8, 6, 5] :: [Int]) (7)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 ([1, 3, 12, 10, 9, 8, 6, 15] :: [Int]) (6)
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 ([13, 1, 2, 3, 6, 10, 9, 8, 11, 7, 5] :: [Int]) (10)
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 ([0, 5, 3, 10, 7] :: [Int]) (4)
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 ([4, 2, 1, 5, 7, 9, 21, 10, 3] :: [Int]) (8)
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 ([1, 2, 13, 14, 7, 5, 6] :: [Int]) (5)
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 ([17, 4, 7] :: [Int]) (1)
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 ([1, 10, 2, 3, 8, 4, 7, 5, 6] :: [Int]) (7)
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 ([0, 14, 3, 18, 9, 7, 5] :: [Int]) (6)
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 ([4, 2, 11, 1, 5, 7, 15, 9, 10] :: [Int]) (7)
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 ([0, 2, 4, 17, 9, 5] :: [Int]) (5)
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 ([1, 3, 9, 8, 6, 5] :: [Int]) (5)
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 ([0, 5, 3, 7, 19, 10] :: [Int]) (5)
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 ([19, 2, 1, 8, 3, 11, 7] :: [Int]) (6)
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 ([12, 1, 10, 2, 9, 4, 7, 5, 6] :: [Int]) (7)
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 ([3, 4, 5, 2, 6, 8, 20] :: [Int]) (3)
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 ([4, 3, 2, 6, 7, 8, 11, 9] :: [Int]) (7)
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 ([1, 8, 9, 7] :: [Int]) (3)
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 ([2, 17, 11, 3, 10, 8, 15, 5] :: [Int]) (7)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 ([1, 2, 9, 14, 7, 5, 0, 6] :: [Int]) (6)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 ([7, 1, 3, 11, 13] :: [Int]) (1)
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 ([3, 6, 8, 9, 10] :: [Int]) ((-1))
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 ([3, 4, 2, 1, 6, 7, 8, 9, 20] :: [Int]) (3)
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 ([2, 5, 7] :: [Int]) ((-1))
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 ([16, 2, 3, 10, 9, 7, 6, 0, 5] :: [Int]) (7)
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 ([2, 1, 3] :: [Int]) (1)
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 ([0, (-1), 21, 2, 4, 10, 17, 9, 6, 5] :: [Int]) (9)
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 ([2, 21, 10, 9, 8, 7, 5] :: [Int]) (6)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 ([17, 18, 1, 21, 2] :: [Int]) (4)
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 ([2, 1, 7] :: [Int]) (1)
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 ([3, 5, 2, 19, 8, 21] :: [Int]) (4)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 ([2, 1, 6, 5, 7, 10] :: [Int]) (3)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 ([17, 1, 20, 3] :: [Int]) (3)
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 ([1, 2, 3, 6, 10, 9, 7, 11] :: [Int]) (6)
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 ([1, 10, 7, 5] :: [Int]) (3)
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 ([1, 2, 3, 9, 6, 12] :: [Int]) (4)
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 ([21, 5, 7] :: [Int]) (1)
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 ([21, 4, 1, 5] :: [Int]) (2)
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 ([12, 3, 11, 10, 9, 8, 7, 5] :: [Int]) (7)
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 ([1, 16, 14, 3, 19, 11, 13, 7, 5] :: [Int]) (8)
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 ([4, 1, 5, 7, 9, 10, 3] :: [Int]) (6)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 ([3, 10, 8, 9, 6] :: [Int]) (4)
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 ([11, 7] :: [Int]) (1)
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 ([1, 3, 9, 8, 5] :: [Int]) (4)
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 ([5, 14, 3, 2, 9] :: [Int]) (3)
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 ([2, 6, 14, 4, 7] :: [Int]) (3)
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 ([1, 5, 3, 10, 11, 4, 18] :: [Int]) (5)
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 ([10, 2, 3, 8, 4, 7, 5, 6] :: [Int]) (6)
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 ([18, 0, 21, 1] :: [Int]) (3)
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 ([1, 3, 20] :: [Int]) ((-1))
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 ([18, 12, 3] :: [Int]) (2)
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 ([0, 2, 16, 7] :: [Int]) (3)
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 ([19, 2, 1, 3, 12, 10, 11, 7] :: [Int]) (7)
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 ([2, 6, 4] :: [Int]) (2)
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 ([4, 1, 5, 7, 8, 9] :: [Int]) (1)
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 ([1, 4] :: [Int]) ((-1))
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 ([14, 4, 17, 1, 5, 7, 8, 9, 10] :: [Int]) (3)
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 ([19, 1, 0, 11, 7] :: [Int]) (4)
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 ([4, 2, 1, 17, 19, 5, 14, 6] :: [Int]) (7)
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 ([14, 7] :: [Int]) (1)
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 ([14, 3, 2, 12] :: [Int]) (2)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 ([10, 2, 11, 7] :: [Int]) (3)
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 ([2, 1, 6, 7, 8, 20, 10] :: [Int]) (6)
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 ([1, 3, 5, 4, 2, 6, 8, 7, 14, 10] :: [Int]) (9)
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 ([1, 9, 7] :: [Int]) (2)
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 ([14, 9, 1, 20, 15] :: [Int]) (4)
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 ([1, 20, 9, 8, 6] :: [Int]) (4)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 ([0, 2, 10, 16, 17, 19, 9, 8, 5] :: [Int]) (8)
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 ([1, 8, 3, 10, 9, 7, 5] :: [Int]) (6)
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 ([1, 2, 4, 10, 17, 9, 6, 5] :: [Int]) (7)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 ([1, 8, 9] :: [Int]) ((-1))
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 ([17, 1, 2, 18, 9, 8, 3, 7] :: [Int]) (6)
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 ([2, 1, 6, 7, 8, 20, 5, 10] :: [Int]) (6)
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 ([1, 5, 16, 7, 9, 10, 3] :: [Int]) (6)
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 ([0, 4, 17, 1, 5, 7, 8, 19, 10] :: [Int]) (8)
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 ([5, 2, 6, 12, 8, 20] :: [Int]) (4)
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 ([5, 3, 2, 1, 6, 7, 8, 9, 20, 10] :: [Int]) (9)
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 ([4, 2, 1, 6, 8, 13, 9, 10] :: [Int]) (6)
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 ([1, 2, 5, 4, 7, 6, 9, 8, 12] :: [Int]) (7)
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 ([1, (-1), 3, 6, 10, 9, 7] :: [Int]) (6)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 ([1, 5, 4, 7, 6, 8, 12, 2] :: [Int]) (7)
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 ([4, 3, 2, 1, 6, 7, 8, 11, 9, 10] :: [Int]) (8)
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 ([1, 2, 18, 9, 19] :: [Int]) (3)
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 ([2, 8, 5, 3, 7] :: [Int]) (3)
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 ([4, 2, 1, 3, 5, 6, 12, 7] :: [Int]) (7)
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 ([2, 1, 7, 10] :: [Int]) (1)
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 ([3, 5, 4, 2, 6, 9, 20, 10] :: [Int]) (7)
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 ([6, 19, 2, 11, 7] :: [Int]) (4)
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 ([10, 1, 17, 7] :: [Int]) (3)
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 ([13, 1, 2, 3, 6, 10, 9, 8, 5] :: [Int]) (8)
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 ([10, 8, 9, 7] :: [Int]) (3)
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 ([1, 4, 12] :: [Int]) ((-1))
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 ([4, 2, 0, 6, 7, 8, 9, 10] :: [Int]) (2)
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 ([2, 14, 11, 3, 10, 9, 8, 6, 5] :: [Int]) (8)
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 ([2, 1, 3, 11, 12, 7] :: [Int]) (5)
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 ([16, 2, 3, 10, 9, 8, 14, 6] :: [Int]) (7)
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 ([6, 4] :: [Int]) (1)
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 ([0, 14, 3, 18, 9, 7] :: [Int]) (5)
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 ([1, 2, 3, 18, 9, 6, 5] :: [Int]) (6)
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 ([2, 12, 0, 11, 10, 9, 8, 7, 5] :: [Int]) (8)
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 ([13, 11, 3, 6, 10, 9, 8, 5] :: [Int]) (7)
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 ([4, 1, 18, 5, 6, 7] :: [Int]) (3)
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 ([10, 18, 2, 3, 8, 4, 7, 5, 6] :: [Int]) (7)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 ([18, 20, 3] :: [Int]) (2)
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 ([3, 14, 4, 7] :: [Int]) (2)
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 ([5, 14, 11, 3, 2, 12] :: [Int]) (4)
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 ([8, 1, 20, 3] :: [Int]) (3)
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 ([2, 1, 6, 7, 8, 10] :: [Int]) (1)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 ([2, 6, 5, 7, 10] :: [Int]) (2)
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 ([1, 3, 9] :: [Int]) ((-1))
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 ([2, 20, 10, 7, 4] :: [Int]) (4)
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 ([18, 2, 1, 21] :: [Int]) (2)
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 ([4, 3, 1, 6, 8, 13, 19, 9, 10] :: [Int]) (7)
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 ([8, 1, 5, 3, 10, 7] :: [Int]) (5)
  putStrLn "ok 973 HEP_OK_TOKEN"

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
