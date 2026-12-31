module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> (Maybe Int, Maybe Int) -> IO ()
check c xs expected = do
  let result = largestSmallestIntegers xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [2, 4, 1, 3, 5, 7] (Nothing, (Just 1))
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [2, 4, 1, 3, 5, 7, 0] (Nothing, (Just 1))
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, 3, 2, 4, 5, 6, (-2)] ((Just (-2)), (Just 1))
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [4, 5, 3, 6, 2, 7, (-7)] ((Just (-7)), (Just 2))
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [7, 3, 8, 4, 9, 2, 5, (-9)] ((Just (-9)), (Just 2))
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [] (Nothing, Nothing)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [0] (Nothing, Nothing)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [(-1), (-3), (-5), (-6)] ((Just (-1)), Nothing)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [(-1), (-3), (-5), (-6), 0] ((Just (-1)), Nothing)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [(-6), (-4), (-4), (-3), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [(-6), (-4), (-4), (-3), (-100), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [9, (-4), (-6), 5, 0, (-2)] ((Just (-2)), (Just 5))
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [1, 1, 1, 1, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [(-2), (-2), (-2), 3, 3, 3] ((Just (-2)), (Just 3))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [(-10), 0, 10, (-20), 30] ((Just (-10)), (Just 10))
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [0, 0, 0, 0, 1, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [1, 2, 3, (-3), (-2), (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [1, 2, 3, 4, 5] (Nothing, (Just 1))
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [(-1), (-2), (-3), (-4), (-5)] ((Just (-1)), Nothing)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [0, (-1), 2, 3, (-4), 5, (-6)] ((Just (-1)), (Just 2))
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [1, 3, (-5), (-7), 2, (-4), 6] ((Just (-4)), (Just 1))
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [(-5), (-10), 0, 10, (-20), 30] ((Just (-5)), (Just 10))
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 1, 0, 1, 1, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [0, 0, 0, 0, 1, (-1), 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [9, (-4), (-6), 5, 0, (-2), 9] ((Just (-2)), (Just 5))
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, 2, 3, 5] (Nothing, (Just 1))
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 2, 3, (-3), 9, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [(-10), 0, 30, 10, 30] ((Just (-10)), (Just 10))
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [9, (-4), (-6), 5, 0, (-6), (-2), 9] ((Just (-2)), (Just 5))
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [1, 1, 0, 1, (-2), 1, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [(-10), 0, 10, (-7), 30] ((Just (-7)), (Just 10))
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [(-5), (-10), 1, 10, 30] ((Just (-5)), (Just 1))
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [1, 0, 1, (-2), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [(-10), 1, 10, 30] ((Just (-10)), (Just 1))
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [0, 0, 0, 1, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [(-1), 1, (-2), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [(-2), (-2), 3, 3, 3] ((Just (-2)), (Just 3))
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [3, (-1), (-2), (-3), (-4), (-5)] ((Just (-1)), (Just 3))
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 1, 1, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [3, 10, (-20), 30] ((Just (-20)), (Just 3))
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [1, 2, 2, 5] (Nothing, (Just 1))
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [(-1), 1, 1, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [2, 3, 5] (Nothing, (Just 2))
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [2, 2, 6] (Nothing, (Just 2))
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [(-10), 6, 0, 30, 10, 30, 30] ((Just (-10)), (Just 6))
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [0, 0, 0, 1, 0, 1, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 5, 2] (Nothing, (Just 2))
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [0, 3, (-5), (-7), 2, (-4), 6] ((Just (-4)), (Just 2))
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 2, 3, 3, 4, 5] (Nothing, (Just 1))
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [0, 5, (-1), 2, 3, (-4), 5, (-6)] ((Just (-1)), (Just 2))
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [3, (-1), (-3), (-4), (-5)] ((Just (-1)), (Just 3))
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [(-2), (-3), (-4), (-5), (-4)] ((Just (-2)), Nothing)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [0, 0, 0, 1, (-1), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 2, 2, 5, (-5), 1] ((Just (-5)), (Just 1))
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 2, (-5), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [(-7), 2, (-4), 5] ((Just (-4)), (Just 2))
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [0, 0, 0, 1, (-2), 0, 1, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [0, (-2), 0, 1, (-2), 1, 3] ((Just (-2)), (Just 1))
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [0, (-1), 3, (-4), 5, (-6)] ((Just (-1)), (Just 3))
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [0, 0, 0, (-2)] ((Just (-2)), Nothing)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [1, 1, 1, 3, 6, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [(-10), 3, 6, 0, 30, 10, 30, (-1), 30, 30] ((Just (-1)), (Just 3))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [3, 10, (-20), (-6)] ((Just (-6)), (Just 3))
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [(-5), (-10), 0, 10, 30, (-5)] ((Just (-5)), (Just 10))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [2, 3, 4] (Nothing, (Just 2))
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [1, 1, 2, 1, (-1), 1, (-6)] ((Just (-1)), (Just 1))
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [(-5), (-10), 6, (-4), (-20), (-10)] ((Just (-4)), (Just 6))
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [(-4), (-4), (-1), 3, (-4), 5, (-6), (-4)] ((Just (-1)), (Just 3))
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [2, 5, 2, 6] (Nothing, (Just 2))
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [1, 1, 2, (-5)] ((Just (-5)), (Just 1))
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [0, (-7), (-1), 2, 3, (-4), 5, (-6)] ((Just (-1)), (Just 2))
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [1, 1, 1, (-1), 1, (-6)] ((Just (-1)), (Just 1))
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 2, 2, 5, 1, 5] (Nothing, (Just 1))
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [0, 0, 0, 1, (-1), (-1), 5] ((Just (-1)), (Just 1))
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [0, (-2), 0, (-2), 0] ((Just (-2)), Nothing)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [(-4), (-4), (-1), 3, (-4), 5, (-7), (-4)] ((Just (-1)), (Just 3))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [1, 2, 1, (-1), 1, (-6), (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [3, (-3), (-4), 10, (-5)] ((Just (-3)), (Just 3))
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [3, 10, 30] (Nothing, (Just 3))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [0, 0, 0, 1, 0, 1, (-1), 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [2, 3] (Nothing, (Just 2))
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [9, (-6), 5, 0, (-6), (-2), 9] ((Just (-2)), (Just 5))
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [0, 0, 0, 0, 0, 1, (-1), (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, (-5)] ((Just (-5)), (Just 1))
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [0, 0, 0, 1, 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 3, (-5), (-5), 2, (-4), 6] ((Just (-4)), (Just 1))
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [0, 0, 0, 1, (-2), 0, 1, 2, (-1), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [4, 3, 10, 30] (Nothing, (Just 3))
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [(-1), (-6), 3, 4] ((Just (-1)), (Just 3))
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [(-10), 3, 6, 0, 30, 10, 30, (-1), 30, 30, 30] ((Just (-1)), (Just 3))
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [2, 1, 3, 9, (-7), 2, (-4), 6] ((Just (-4)), (Just 1))
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [3, (-1), (-3), (-4), (-5), (-3)] ((Just (-1)), (Just 3))
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [3, (-2), (-1), (-2), (-3), (-4), (-5), (-2)] ((Just (-1)), (Just 3))
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [3, 2, (-2), (-2), (-3), (-4), (-6), (-5), (-2)] ((Just (-2)), (Just 2))
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [2, 5, 6] (Nothing, (Just 2))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [1, 0, 1, 9, 1] (Nothing, (Just 1))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [(-1), 30, 3, 4] ((Just (-1)), (Just 3))
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [1, 0, 1, 2, 1, (-1), 1, (-6)] ((Just (-1)), (Just 1))
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [(-2), 3, 3, 3] ((Just (-2)), (Just 3))
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [(-4), (-1), 3, (-4), 5, (-7), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [3, 9, 30] (Nothing, (Just 3))
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [(-2), (-3), (-4), (-5), (-4), (-3)] ((Just (-2)), Nothing)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [(-1), (-10), (-10), 1, 10, 30, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 2, 5, (-5), 1] ((Just (-5)), (Just 1))
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [0, 0, 0, 0, (-5), (-1)] ((Just (-1)), Nothing)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 1, 1, (-1), 1, (-6), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 2, 1, 1, 1, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [0, (-1), 2, 3, 5, (-6), 5] ((Just (-1)), (Just 2))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, 2, 1, 2, 1, 1, 1] (Nothing, (Just 1))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 20] ((Just (-1)), (Just 5))
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [2, 4, 6, (-8), (-10), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [0, 0, (-1), (-3), (-7), 2, 4, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6)] ((Just (-2)), (Just 1))
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [(-10), (-15), (-20), 10, 5, 0] ((Just (-10)), (Just 5))
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [0, 0, (-1), 2, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [(-2), (-4), (-6), (-4), (-10), (-8), 0, (-1)] ((Just (-1)), Nothing)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [1, 3, (-5), 7, 9, (-8), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [(-10), (-2), 0, 2, 8, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [6, 1, 3, (-5), 7, 9, (-8), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [(-10), (-2), 0, 2, (-6), 8, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [0, 0, (-3), (-7), 2, 4, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [(-10), (-20), 10, 5, 0] ((Just (-10)), (Just 5))
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [0, 0, (-1), (-3), (-7), (-2), 4, 6, (-2)] ((Just (-1)), (Just 4))
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [(-1), 5, (-3), 7, (-9), 10, (-15), 20] ((Just (-1)), (Just 5))
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1, (-5), 20, 9, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [0, 0, (-1), (-3), (-7), 2, 4, (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [(-20), 5, 10, (-5), 15, 11, (-8), 14, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 20, (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [0, 0, (-1), 3, (-3), 2, 4, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5] ((Just (-2)), (Just 1))
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, (-5), 9, (-8), (-7), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [(-10), (-20), 10, 5, 0, 10] ((Just (-10)), (Just 5))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [0, 0, (-1), 3, 2, 1, (-2), 0, 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [0, (-19), (-1), 7, (-3), (-7), 2, 4, (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [0, 0, (-1), 3, 2, 3, 1, 10, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [6, 1, 3, (-5), 7, 9, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [6, 1, 3, (-5), 7, 8, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [0, 0, (-1), (-3), (-7), 4, 6, (-2)] ((Just (-1)), (Just 4))
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 9, (-8), (-7), (-7), 5, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [1, 3, (-5), 1, 7, 9, (-8), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [0, (-1), 5, (-3), 7, (-9), 10, 20, (-15), 20] ((Just (-1)), (Just 5))
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [(-20), 6, 10, (-5), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 6))
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [(-10), (-2), 0, 2, (-6), 8, 10, 15, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [(-10), (-2), 0, 2, (-6), 8, 10, 15, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [6, 1, 3, (-5), 4, 9, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [(-10), 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [(-10), (-20), (-20), 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [0, 0, (-1), 2, 3, 20, (-2), 0, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [(-10), (-2), 0, 2, 8, 10, 15, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [(-1), 5, (-3), 7, (-9), 11, (-15), 20, 5] ((Just (-1)), (Just 5))
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [2, 3, 4, 5, 6, 7, (-2), (-4), (-6)] ((Just (-2)), (Just 2))
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [(-10), (-15), (-20), 10, 5, 0, (-15), (-15)] ((Just (-10)), (Just 5))
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 2, 3, 10, 20, 6, 7, (-2), (-4), (-6), 7] ((Just (-2)), (Just 1))
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [0, 0, (-1), 3, 2, 3, 1, 10, (-2), 0, 0, 2, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [0, 0, (-1), (-3), (-7), (-2), 4, (-2), 0] ((Just (-1)), (Just 4))
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [9, (-7), (-7), 5, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [0, 0, (-1), (-3), (-7), (-2), (-7), (-2), 0] ((Just (-1)), Nothing)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [(-10), (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [(-15), (-10), (-2), 0, 2, 8, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [(-10), (-2), 0, 2, (-6), 2, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [6, 3, (-5), 7, 8, (-8), (-7), 5, 6] ((Just (-5)), (Just 3))
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [(-19), 5, 10, (-5), 4, 15, 12, (-8), (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 3, 3, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [1, 3, (-5), 7, 9, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [0, 0, (-1), 3, (-3), 6, 4, 6, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [1, 3, (-5), 1, 7, 9, 2, (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, (-8), 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [2, 4, 6, (-8), (-10), 1, (-3), (-5), 2] ((Just (-3)), (Just 1))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 20, 10] ((Just (-1)), (Just 5))
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [(-10), (-20), 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [(-20), 5, 10, (-5), 15, 11, (-8), 10, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [0, 0, (-1), 3, 2, 3, 1, 7, (-19), (-2), 0, 0, 2, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [5, 1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5] ((Just (-2)), (Just 1))
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [0, 0, (-1), 3, 2, 3, 1, 10, (-2), 0, 0, 2, 11, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [2, 4, 6, (-8), (-10), 1, (-3), 0] ((Just (-3)), (Just 1))
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [(-7), 1, (-6), 0, 0, (-3), (-7), 2, 4, 6] ((Just (-3)), (Just 1))
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-15), 5] ((Just (-2)), (Just 4))
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [(-10), 12, 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [(-10), (-2), 0, 2, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [0, 0, (-1), 3, (-8), 1, (-2), 0, 0, 2, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [(-2), (-4), (-6), (-4), (-5), (-10), (-8), 0, (-1)] ((Just (-1)), Nothing)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [(-10), (-15), (-20), 10, 5, 0, (-16), (-15), (-15), (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [9, (-7), (-7), (-7), 2, 5, 0, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [(-10), 7, (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [6, 3, 5, (-5), 7, 8, (-8), (-7), 5, 6] ((Just (-5)), (Just 3))
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [(-2), 0, 2, (-6), 2, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1, (-10), (-2), 0, 2, 8, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [(-20), 5, 10, (-5), 15, 11, (-8), 10, (-2), (-15), 5] ((Just (-2)), (Just 5))
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [(-20), 5, 10, (-5), 15, 11, (-8), 15, 14, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [5, (-10), (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [(-10), 10, 0, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 8, 9, (-8), (-7), (-7), 5, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [(-7), 1, (-6), 0, 0, (-3), (-7), 2, (-9)] ((Just (-3)), (Just 1))
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [(-10), (-20), (-20), 1, 10, 0] ((Just (-10)), (Just 1))
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [5, (-1), (-10), (-20), 10, 5, 0, (-20)] ((Just (-1)), (Just 5))
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [0, 0, (-1), (-3), (-7), (-2), (-9), 4, (-2), 0] ((Just (-1)), (Just 4))
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [6, (-10), (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [3, (-5), 7, 9, (-8), (-7), (-9), 5] ((Just (-5)), (Just 3))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [6, 1, 3, (-5), 7, 8, (-8), (-7), 6, 6] ((Just (-5)), (Just 1))
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [1, (-5), 19, 9, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [2, (-10), (-2), 0, 2, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, (-5), 0, 2, (-2), 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 0, 2, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [0, 0, (-1), 3, (-3), 6, 4, 6, 2, (-5), 6] ((Just (-1)), (Just 2))
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [0, 0, (-3), (-8), 2, 4, 6, 2] ((Just (-3)), (Just 2))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [(-7), 1, (-6), 0, (-3), (-7), 2, 4, 6] ((Just (-3)), (Just 1))
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [0, (-1), 2, 3, 20, (-2), 12, (-7), 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [(-10), (-2), 0, 2, (-7), 8, 10, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [0, 5, (-3), 7, (-9), 10, (-15), 20, (-3)] ((Just (-3)), (Just 5))
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, 10, 2, (-10), (-2), 2, 0, 2, 9, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [0, 0, (-1), 3, (-8), 1, (-2), 0, 0, 2, (-3), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [(-20), 5, (-3), 10, (-5), 15, 11, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [(-7), 1, (-3), 0, (-3), (-7), 2, 4, 6, (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [1, 10, 2, (-10), (-2), 2, 0, 2, 9, 1, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [1, 3, (-5), 1, 7, 9, (-8), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), 0, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [0, (-1), 5, (-3), (-9), 10, (-16), 20, (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-15), 5, 5] ((Just (-2)), (Just 4))
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [6, (-19), 3, (-5), 4, 9, (-8), (-7), 5] ((Just (-5)), (Just 3))
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [(-10), (-20), 10, 5, 0, (-20), 5] ((Just (-10)), (Just 5))
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 3, (-5), 1, 7, 9, 2, 7, (-10), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [(-7), 1, 0, 0, (-3), (-7), 2, (-9), (-7), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 15, 3, 20] ((Just (-1)), (Just 2))
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [(-1), 5, (-3), 7, (-9), 10, (-15), 10, 10] ((Just (-1)), (Just 5))
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, (-5), 9, (-8), (-7), (-7), 1] ((Just (-5)), (Just 1))
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 2, (-10), (-2), 2, 0, 2, 9, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), 0, (-16)] ((Just (-2)), (Just 4))
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [0, 0, 9, (-3), (-7), 2, 4, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [0, (-1), 2, (-9), 20, (-2), 0, (-7), 3, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [(-2), 0, 2, (-6), 8, 15, 10, 15, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [6, 3, 5, (-5), 7, 8, (-8), (-8), 5, 6] ((Just (-5)), (Just 3))
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [2, 4, 6, (-10), (-9), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [(-10), (-15), (-20), 10, 5, 0, 15, (-15)] ((Just (-10)), (Just 5))
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [6, 1, 3, (-5), 4, 9, (-8), (-6), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [0, 0, (-3), (-7), (-9), 2, 4, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [1, 2, (-10), (-16), (-2), 2, 0, 2, 9, 10, 15, 10] ((Just (-2)), (Just 1))
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [0, 0, (-3), (-7), (-9), 2, 4, 6, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [(-7), 1, (-5), 0, 0, (-3), (-16), 2, (-9), 0] ((Just (-3)), (Just 1))
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [0, 0, (-1), 3, (-3), 2, 4, 6, (-3)] ((Just (-1)), (Just 2))
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [15, 0, 14, (-3), (-8), 2, 4, 6, 1, 2, 0] ((Just (-3)), (Just 1))
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [1, 2, 3, (-14), 4, 6, 7, (-15), (-4), (-6), 5, (-4)] ((Just (-4)), (Just 1))
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [0, (-2), 2, (-9), 20, (-2), 0, 3, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [(-1), 5, (-3), 7, (-9), 10, (-15), 20, (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [(-20), 10, (-5), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [(-2), (-7), 12, 2, (-6), 2, 15, 2] ((Just (-2)), (Just 2))
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [10, 0, 0, 0] (Nothing, (Just 10))
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [1, 3, (-5), 7, 9, 2, 6, (-7), (-9), 5, 5, 3] ((Just (-5)), (Just 1))
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [0, 0, (-1), (-3), (-7), 2, 4, 0, 6, (-7), (-7), (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [10, 0, 0, 0, 10] (Nothing, (Just 10))
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [1, 8, 9, (-8), (-7), (-7), 5, 1, (-8)] ((Just (-7)), (Just 1))
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [6, (-19), 3, (-5), 4, 9, (-8), (-14), 5, (-5)] ((Just (-5)), (Just 3))
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [0, (-3), (-7), (-9), 2, 3, 8, (-9), 6, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), 0, (-15), 11] ((Just (-2)), (Just 4))
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [1, 8, 9, (-8), (-7), (-7), 5, 1, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [0, 0, (-1), 3, (-3), 6, 4, 6, 2, (-5), 6, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [2, 4, 6, (-3), (-8), (-10), 1, (-3), 0] ((Just (-3)), (Just 1))
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [0, 0, (-1), 3, 2, 3, 1, 10, (-2), (-4), 0, 0, 2, 11, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [(-7), 1, (-3), (-7), (-1), 15, (-7), 2, 4, 6, (-3)] ((Just (-1)), (Just 1))
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 10, 2, (-2), 2, 0, 2, 9, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [(-10), 5, 4, 10, 0, 0, 10] ((Just (-10)), (Just 4))
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [0, 6, (-1), 2, 3, 1, 10, (-2), 0, 0, 2, 11, (-1), 3] ((Just (-1)), (Just 1))
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [15, (-10), 7, (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 3, (-14), 4, 6, 7, (-15), (-4), (-3), 5, (-4)] ((Just (-3)), (Just 1))
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [(-10), (-2), 0, 2, 8, 10, 15, 1, 2] ((Just (-2)), (Just 1))
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [(-2), 0, 2, 1, (-6), 8, 15, 10, 15, 0] ((Just (-2)), (Just 1))
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [(-20), 5, 10, (-5), 15, 11, (-8), 10, (-15)] ((Just (-5)), (Just 5))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [6, (-19), 3, (-5), 4, 9, (-8), (-14), 5, (-2)] ((Just (-2)), (Just 3))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [(-7), 1, (-5), 0, 0, (-2), (-16), 2, (-9), 0, (-9), (-5)] ((Just (-2)), (Just 1))
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [1, 10, 0, 0, 0, 0] (Nothing, (Just 1))
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [5, (-1), (-10), (-20), 5, 0, (-20), (-1)] ((Just (-1)), (Just 5))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [(-10), (-20), (-19), 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [10, 0, 0, 0, 10, 0] (Nothing, (Just 10))
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [1, 3, (-5), (-3), 1, 7, 9, (-8), (-7), (-9), 5] ((Just (-3)), (Just 1))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [1, 10, 8, 9, (-8), (-7), (-7), 5, 1, (-8)] ((Just (-7)), (Just 1))
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [(-10), (-20), (-20), 1, 10, 0, (-20)] ((Just (-10)), (Just 1))
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [(-19), 5, 10, (-5), 4, 15, 11, (-8), 7, (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [6, 3, 5, (-5), 7, (-8), (-7), 5, 6] ((Just (-5)), (Just 3))
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [0, (-1), (-3), (-7), (-2), 4, (-2), 0] ((Just (-1)), (Just 4))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [0, 0, (-1), 2, 3, 20, (-2), (-1), (-7), 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 2, (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [0, (-7), 0, (-7), 4, 6, (-2)] ((Just (-2)), (Just 4))
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [0, 0, (-1), 3, 2, 3, 1, 7, (-19), (-2), 0, 0, 2, (-1), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [(-11), (-10), (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [(-19), 5, 10, (-5), 4, 15, 11, (-9), (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [(-19), 5, (-5), 4, 15, 11, (-8), 5, 15, 11, (-15), 5, 5] ((Just (-5)), (Just 4))
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [0, 2, 1, (-6), 8, 15, 10, 15, 0] ((Just (-6)), (Just 1))
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [(-10), (-2), (-19), 2, (-6), 8, 10, 15, 11] ((Just (-2)), (Just 2))
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [1, 3, (-5), 1, 7, 9, (-8), (-7), (-9), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [0, 0, (-1), 2, 3, 20, (-2), (-7), 0, 2, (-2)] ((Just (-1)), (Just 2))
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [0, 0, (-1), (-17), 3, (-8), 2, 2, (-2), (-16), 0, 2, 2, 2, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [6, (-10), (-20), 10, 5, 0, (-20), 6] ((Just (-10)), (Just 5))
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [(-1), (-3), 7, (-9), (-14), 3, (-15), 20] ((Just (-1)), (Just 3))
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [1, 1, (-5), 9, (-8), (-7), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [0, 0, (-1), (-3), (-7), 4, (-8), (-2)] ((Just (-1)), (Just 4))
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [(-1), (-3), (-9), (-14), 3, (-15), 20, (-9)] ((Just (-1)), (Just 3))
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [6, 5, (-5), (-16), 8, (-8), (-7), 5, 6, (-7)] ((Just (-5)), (Just 5))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [0, 2, 1, (-6), 8, 15, 10, (-5), 15, 0] ((Just (-5)), (Just 1))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [(-1), 15, 0, 14, (-3), (-8), 2, 4, 6, 1, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [0, (-1), 5, 7, (-9), 19, 10, (-16), 11, 20, (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 3] ((Just (-2)), (Just 1))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [0, 6, (-1), 2, 3, 1, 10, (-2), 0, 0, 2, 11, (-1), 3, 11] ((Just (-1)), (Just 1))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [2, 4, 6, (-10), 1, (-3), 0, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [0, 0, (-1), 3, (-8), 1, (-2), 0, 2, (-3), 1, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-15), 15] ((Just (-2)), (Just 4))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [(-1), 5, (-3), 7, (-9), 10, 20, 20] ((Just (-1)), (Just 5))
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [2, 4, 6, (-10), 1, (-3), 0, 1, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [0, 0, (-1), (-7), 4, 6] ((Just (-1)), (Just 4))
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [0, 0, (-1), 2, 9, 3, 20, (-2), 0, (-7), 0, 15, 3, 20] ((Just (-1)), (Just 2))
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [9, (-7), (-16), (-7), (-7), 2, 5, 0, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [6, (-14), (-19), 3, (-5), 4, 9, (-8), (-7), 5] ((Just (-5)), (Just 3))
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [1, 8, 9, (-8), (-7), (-7), 1, (-8)] ((Just (-7)), (Just 1))
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [1, 3, 0, (-5), 1, 7, 9, 2, (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [(-11), (-10), (-20), 10, 5, 0, (-20), 10] ((Just (-10)), (Just 5))
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [1, 3, (-5), 1, 7, 9, (-8), 0, (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [6, (-10), (-20), 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 20, (-3), (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [14, 8, 9, (-8), (-7), (-7), 5, 1, 9] ((Just (-7)), (Just 1))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [6, (-10), (-20), 10, 5, 0, (-20), 10] ((Just (-10)), (Just 5))
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [(-2), 0, 2, (-6), 8, 4, 15, 10, 19, 15, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [2, (-9), (-2), 0, 2, 10, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [0, 0, (-1), 3, 2, 1, (-2), 0, 0, 2, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [0, (-1), 5, (-3), 7, 6, (-9), 10, (-15), 20, (-3), (-15), (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [0, 0, (-1), 2, 3, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [(-1), (-3), 7, (-9), (-14), 3, (-15), (-16)] ((Just (-1)), (Just 3))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [(-19), 5, (-5), 4, 15, 11, (-8), 5, 15, 11, (-15), 5, 5, (-15)] ((Just (-5)), (Just 4))
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [(-20), 5, 10, 15, 11, (-8), (-2), (-15), 11] ((Just (-2)), (Just 5))
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [6, (-1), 2, 3, 1, 10, (-2), 0, 0, 2, 11, (-1), 3] ((Just (-1)), (Just 1))
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 0, 2, 2, (-8)] ((Just (-1)), (Just 1))
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [0, 0, (-1), 3, (-1), 2, 3, 1, 7, (-19), (-2), 0, 0, 2, (-1), 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [46, (-41), 77, (-2), (-5), (-2), 4, (-10), (-73), 2] ((Just (-2)), (Just 2))
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [(-20), 5, (-3), 10, (-5), 15, 11, (-2), (-15), (-15), (-2)] ((Just (-2)), (Just 5))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, (-10), (-2), (-73), 0, 2, 8, 10, 2, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [15, (-10), 7, (-20), 10, 0, (-20)] ((Just (-10)), (Just 7))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [0, (-1), 3, (-8), 1, (-2), 0, 0, 2, (-3), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [0, 0, (-1), 2, (-1), 9, 3, 20, (-2), 0, (-7), 0, 15, 3, 20] ((Just (-1)), (Just 2))
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [(-10), (-20), (-20), 1, 10, 0, (-20), 0] ((Just (-10)), (Just 1))
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [(-16), 10, 5, 10, (-5), 4, 11, (-8), (-2), 0, (-15), 11] ((Just (-2)), (Just 4))
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [15, (-10), 7, (-20), 10, 5, 0, (-20), (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [(-1), 15, 0, 14, (-3), (-8), 2, 4, 6, 1, 2, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [0, 1, (-5), 2, 9, (-8), (-7), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [0, (-1), 5, (-3), 8, (-9), 10, (-15), 20, 10] ((Just (-1)), (Just 5))
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [6, 8, (-19), 10, 5, 0, (-20)] ((Just (-19)), (Just 5))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [46, (-41), 77, (-2), (-5), (-2), (-10), 6, (-73), 2] ((Just (-2)), (Just 2))
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [5, 1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5, (-2)] ((Just (-2)), (Just 1))
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [(-10), (-15), (-20), 10, 5, 0, 10] ((Just (-10)), (Just 5))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 3, 0, (-5), 7, 0, 2, (-7), 5, 7] ((Just (-5)), (Just 1))
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [5, (-10), (-20), (-17), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [1, (-10), (-2), (-10), 0, 2, 8, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [6, 3, (-6), (-5), 7, 8, (-8), (-7), 6, 6, 6, 6] ((Just (-5)), (Just 3))
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [1, (-1), 2, 3, 20, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 1))
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, (-5), 9, (-8), (-7), 6, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [0, 0, (-1), 3, 2, 3, 1, 10, (-2), 0, 0, 2, (-1), (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [0, 0, (-2), (-3), (-7), (-2), (-9), 4, (-2), 0] ((Just (-2)), (Just 4))
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [1, 2, 3, 10, 5, 20, 6, 7, (-2), (-4), (-6), 7] ((Just (-2)), (Just 1))
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [(-19), 5, 10, (-5), 4, 5, 15, 11, (-8), (-2), 11, 5, 5] ((Just (-2)), (Just 4))
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [0, 1, (-5), 2, 9, (-8), (-7), 5, 1, (-7)] ((Just (-5)), (Just 1))
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [1, 10, 2, (-10), (-2), 15, 2, 0, 2, 9, 1, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [0, 0, (-1), 3, 2, 3, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [(-19), 10, (-5), 4, 15, 10, (-8), (-2), 11, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [1, 3, (-5), 1, 7, 9, 2, (-7), (-9), (-41), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [(-10), (-20), (-20), 1, 10, 3, 0] ((Just (-10)), (Just 1))
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [1, 2, 3, 10, 20, 20, 6, 7, (-2), (-4), (-6), 7] ((Just (-2)), (Just 1))
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [(-20), 5, 10, (-5), 15, 11, (-8), 10, (-2), (-15), (-2)] ((Just (-2)), (Just 5))
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [46, (-41), 77, (-1), (-5), (-2), 4, (-10), (-73), 2] ((Just (-1)), (Just 2))
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [(-19), 5, 10, (-5), 4, (-7), 15, 11, (-8), (-2), 11, 5, 5] ((Just (-2)), (Just 4))
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [6, 3, (-5), 7, 8, (-8), (-7), 5, 6, 7, (-8)] ((Just (-5)), (Just 3))
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [3, 0, (-5), 7, 0, 2, (-7), 5, 7] ((Just (-5)), (Just 2))
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [0, 0, (-1), 3, (-8), 2, 1, 0, 0, 2, 2, (-8), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [(-10), (-20), (-20), 1, 11, 0] ((Just (-10)), (Just 1))
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [9, (-7), (-16), (-7), (-16), (-7), 2, 5, 0, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [15, (-10), 4, 7, (-20), 10, 5, 0, (-20), 10] ((Just (-10)), (Just 4))
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [0, 6, (-1), 2, 1, 10, (-2), 0, 0, 2, 11, (-1), 3, 11] ((Just (-1)), (Just 1))
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [(-10), (-2), 0, (-19), 2, (-6), 8, 15, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [1, 3, (-5), (-3), 1, 7, 9, (-8), (-7), (-9), 5, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [0, 0, (-1), (-1), 2, 3, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [(-10), (-20), (-20), 12, 10, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [(-2), 0, 2, 8, 10, (-2), 1, 2] ((Just (-2)), (Just 1))
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [0, 6, (-1), 2, 1, 10, (-2), 0, 0, 2, 11, (-1), 3, 11, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [(-10), (-20), (-20), 1, 10, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [0, 0, (-1), (-8), 1, (-2), 0, 0, 0, 2, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [(-20), 6, 10, (-5), 15, 11, (-8), (-2), (-15), (-20)] ((Just (-2)), (Just 6))
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [0, 0, (-1), 3, (-8), 10, 0, 0, 2, 2, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [2, 4, 6, (-3), (-8), (-10), 1, (-2), 0] ((Just (-2)), (Just 1))
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [2, (-1), 2, 3, 20, (-2), 0, 8, 0, 3] ((Just (-1)), (Just 2))
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 20, (-14), 10] ((Just (-1)), (Just 5))
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [0, 0, (-17), 3, (-8), 2, 2, (-2), (-16), 0, 2, 2, 2, 2] ((Just (-2)), (Just 2))
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [(-19), 5, 10, 4, (-4), 4, 15, 11, (-8), (-2), 46, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [(-4), (-7), 1, (-5), 0, 0, (-3), (-16), 2, (-9), 0] ((Just (-3)), (Just 1))
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [(-10), (-15), (-20), 10, 5, 0, 10, (-15)] ((Just (-10)), (Just 5))
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [(-1), 0, (-1), (-3), (-7), 2, 4, 14] ((Just (-1)), (Just 2))
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [5, (-11), (-20), (-17), 10, 5, 0, (-20), (-17)] ((Just (-11)), (Just 5))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [1, 8, 9, (-9), (-7), (-7), 6, 1, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [6, (-1), 2, 3, 3, 1, 10, (-2), 0, 0, 2, 11, (-1), 3] ((Just (-1)), (Just 1))
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [9, 0, (-1), (-3), (-7), 2, 4, 14] ((Just (-1)), (Just 2))
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, (-10), (-2), (-10), (-19), 2, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [0, (-1), 5, (-3), 8, (-9), 10, (-15), 20, 10, 0] ((Just (-1)), (Just 5))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [0, 4, 5, (-3), 8, (-9), 10, (-15), 20, 10, 0] ((Just (-3)), (Just 4))
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, (-5), 20, 8, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [0, 0, (-1), 3, (-3), 6, 4, 6, 2, 4] ((Just (-1)), (Just 2))
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [0, (-1), 2, (-9), 20, (-2), (-1), (-7), 3, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [1, (-5), (-5), (-3), 1, 7, 9, (-8), (-7), (-9), 5, (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [0, 7, 0, 0] (Nothing, (Just 7))
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [1, (-5), 9, (-8), (-4), 5, 1] ((Just (-4)), (Just 1))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [(-10), 7, 9, (-20), 10, 5, 0, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [14, 1, 3, (-5), 1, 7, 9, 2, (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [6, 3, (-5), 9, (-8), (-7), 5] ((Just (-5)), (Just 3))
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [(-1), 1, (-5), 0, 0, (-2), (-16), 2, (-9), 0, (-9), (-5)] ((Just (-1)), (Just 1))
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [5, 8, (-19), 10, 5, 0, (-19)] ((Just (-19)), (Just 5))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), 0, (-15), 10] ((Just (-2)), (Just 4))
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [0, 0, (-3), (-8), 4, 4, 6, 2, 0] ((Just (-3)), (Just 2))
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), (-20), 20, 3, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [0, (-1), 5, 7, (-9), 18, 10, (-16), 11, 20, (-3), (-1)] ((Just (-1)), (Just 5))
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [(-10), 3, 10, 5, 0, (-20)] ((Just (-10)), (Just 3))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [9, 5, (-1), (-3), (-7), 2, 4, 14] ((Just (-1)), (Just 2))
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [(-20), (-19), (-15), (-5), 15, 11, (-8), 14, (-2), (-15)] ((Just (-2)), (Just 11))
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [1, (-10), (-2), 0, 2, 8, 10, 15, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [(-10), (-20), (-20), 10, 0, 0] ((Just (-10)), (Just 10))
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 5, 20, (-17), 10] ((Just (-1)), (Just 5))
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [0, 0, (-1), 3, 2, 3, 10, (-2), 0, 0, 2, (-1), (-2)] ((Just (-1)), (Just 2))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [1, 10, 2, (-10), (-2), 15, 2, 0, 2, 9, 1, 10] ((Just (-2)), (Just 1))
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [3, 0, 0, (-2), (-3), (-2), (-9), 4, (-2), 0] ((Just (-2)), (Just 3))
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [(-19), 5, (-5), 4, 16, 11, (-8), 5, 15, 11, (-15), 5, 5] ((Just (-5)), (Just 4))
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [(-20), 5, 10, (-5), 15, 11, (-8), 10, (-2), (-14), 5] ((Just (-2)), (Just 5))
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, (-1), 5, (-3), 7, 6, (-15), 20, (-3), (-15), (-3)] ((Just (-1)), (Just 1))
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [0, 0, (-3), (-7), (-9), 2, 4, 6, 0] ((Just (-3)), (Just 2))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [15, (-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 3, 5, 1, 7, 9, (-8), 2, (-7), (-9), 5] ((Just (-7)), (Just 1))
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [1, 8, 9, 7, (-8), (-7), (-7), 5, 1, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, 5, 5] ((Just (-2)), (Just 4))
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [(-20), 5, (-3), 10, (-5), 15, 11, (-2), (-15), (-2)] ((Just (-2)), (Just 5))
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [0, (-15), 0, (-3), (-7), 4, 6, (-3)] ((Just (-3)), (Just 4))
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [0, 0, (-1), 2, 20, (-2), (-1), (-6), 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [0, 0, (-1), (-16), (-8), 2, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [0, 0, (-1), 3, (-8), 2, (-2), 0, (-5), 0, (-2), 0, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [2, (-10), (-2), 0, 2, 10, 15, (-2)] ((Just (-2)), (Just 2))
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [(-11), (-10), (-20), 10, 0, (-20), 10] ((Just (-10)), (Just 10))
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [(-3), 0, (-1), (-3), (-7), 4, (-8), 0, (-2), (-3)] ((Just (-1)), (Just 4))
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [(-20), (-10), (-2), 0, (-19), (-20), 3, 2, (-6), 8, 15, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [6, (-10), (-20), 10, 4, 0, 6] ((Just (-10)), (Just 4))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [5, (-10), (-20), 10, 5, 0, (-20), 5] ((Just (-10)), (Just 5))
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [6, 5, (-5), (-16), (-17), 8, (-8), (-7), 19, 5, 6, (-7)] ((Just (-5)), (Just 5))
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [0, 0, (-1), 3, (-8), 1, (-2), 0, 0, 7, 2, (-3), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [0, (-2), 2, (-9), 20, (-2), 0, 3, 0, 2] ((Just (-2)), (Just 2))
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [1, 10, 2, 3, (-10), (-2), 2, 0, (-20), 9, 1, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [0, 0, (-1), 3, 2, 3, 0, 10, (-2), 0, 0, 2, (-1), (-2)] ((Just (-1)), (Just 2))
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [12, (-2), 0, 2, (-6), 2, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [(-20), 5, 10, (-5), 15, 11, 12, 16, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [(-20), 5, 10, (-5), 15, 11, (-7), 15, 14, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [(-10), (-2), 0, (-19), 2, (-6), 8, 15, 1, 0, 0] ((Just (-2)), (Just 1))
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [9, 0, (-1), (-3), (-7), 2, 4, 14, (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [1, 3, 5, 1, (-7), 7, 9, (-8), 2, (-7), 5] ((Just (-7)), (Just 1))
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [0, (-1), 3, (-8), 1, (-2), 0, 0, 2, (-3), 1, 3] ((Just (-1)), (Just 1))
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [(-1), 0, (-1), (-3), (-7), 2, 4, 14, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [(-1), 0, 0, (-3), (-7), (-9), 2, 4, 6, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [6, 1, 4, (-5), 7, 8, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [(-41), (-20), 10, 0] ((Just (-20)), (Just 10))
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [(-19), 5, 10, (-5), 4, 15, 11, (-9), 7, (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [0, 6, (-1), 2, 1, 10, (-2), 0, 0, 2, 11, (-1), 3, 11, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [(-20), (-11), (-20), (-17), 10, 5, 0, (-20), (-17)] ((Just (-11)), (Just 5))
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [0, (-8), 0, (-1), 3, (-8), 1, (-2), 0, 2, (-3), 1, 1, 3] ((Just (-1)), (Just 1))
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [0, (-1), 3, (-3), 6, 4, 6, 2, (-5), 6, 2, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [(-19), 5, 10, (-5), 4, (-8), 11, (-2), (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [(-7), 1, (-3), (-7), (-1), 15, (-7), 2, 4, 6] ((Just (-1)), (Just 1))
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [0, 0, (-1), 2, 3, 20, (-2), 0, 0, 2, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [15, (-10), 7, (-20), 10, 5, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [(-20), 10, (-5), 15, 11, (-8), (-15)] ((Just (-5)), (Just 10))
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [(-10), (-15), (-20), 10, 5, 0, 5] ((Just (-10)), (Just 5))
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [0, 0, (-1), 2, 9, 20, (-2), 0, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [0, (-2), 2, (-9), 20, (-2), 0, 3, 0, 2, 0] ((Just (-2)), (Just 2))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [(-1), 0, 0, (-3), (-7), (-17), 2, 4, 6, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [0, 0, (-1), (-8), 1, (-2), 0, 0, 2, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [0, 0, (-1), 2, 0, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [2, 10, 4, 6, (-10), 11, (-3), (-5)] ((Just (-3)), (Just 2))
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [0, (-1), 3, (-3), 6, 4, 7, 2, (-5), 6, 2, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [0, 0, (-1), 3, (-8), (-41), 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [0, 0, (-1), 3, (-5), 3, 1, 10, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [(-1), 2, 3, 3, 1, 10, (-2), 0, 0, 2, 11, (-1), 3, 11] ((Just (-1)), (Just 1))
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [0, 0, (-3), (-7), (-9), 2, 4, 6, 0, 2] ((Just (-3)), (Just 2))
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [46, (-41), 4, 2, (-1), (-5), (-2), 4, (-10), (-73), 2] ((Just (-1)), (Just 2))
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [5, (-11), 1, (-17), 10, 5, 0, (-20), (-17)] ((Just (-11)), (Just 1))
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [1, 0, 3, (-5), 1, 7, 9, 2, (-9), (-41), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [0, 0, (-8), 4, 4, 6, 2, 0] ((Just (-8)), (Just 2))
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [0, 5, (-3), (-7), (-9), 2, 4, 6, 6] ((Just (-3)), (Just 2))
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [(-10), (-20), (-20), 2, 4, 0] ((Just (-10)), (Just 2))
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 0, 3, (-5), 1, 7, 9, 2, (-9), (-41)] ((Just (-5)), (Just 1))
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [(-1), (-5), 0, 0, (-2), (-16), 2, (-9), 0, (-9), (-5)] ((Just (-1)), (Just 2))
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [0, 0, (-10), (-1), 2, 9, 3, 20, (-2), 0, (-7), 0, 3, 20] ((Just (-1)), (Just 2))
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [1, 0, 3, (-5), 1, 7, 9, 20, (-9), (-41), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [8, (-19), 10, 5, 0, (-20)] ((Just (-19)), (Just 5))
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 15, 3, 20, 20] ((Just (-1)), (Just 2))
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 0, (-5), 7, 0, 2, (-7), 5, 7] ((Just (-5)), (Just 1))
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [(-17), 2, 4, (-10), (-9), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [20, 0, (-1), 2, 1, (-2), 0, 0, 2, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [46, (-41), 77, (-1), (-5), (-2), 4, (-10), 2] ((Just (-1)), (Just 2))
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [15, (-10), 4, 20, 7, (-7), (-20), 10, 5, 0, (-20), 10] ((Just (-7)), (Just 4))
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [1, 2, 3, 4, 5, 6, 9, 7, (-2), (-4), (-6), 5] ((Just (-2)), (Just 1))
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [6, (-10), (-20), 10, 4, 0, (-20)] ((Just (-10)), (Just 4))
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [0, 5, (-3), 7, (-9), 10, (-15), 20, (-3), 10] ((Just (-3)), (Just 5))
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [1, 10, 8, (-5), (-8), (-7), (-7), 5, 1, (-8)] ((Just (-5)), (Just 1))
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [3, (-5), 1, 7, 9, (-8), (-7), (-9), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [(-1), (-3), (-9), (-14), 3, (-15), 20, (-9), (-9)] ((Just (-1)), (Just 3))
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [5, 1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5, 2] ((Just (-2)), (Just 1))
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [6, 2, 3, 10, 20, 20, 6, 7, (-2), (-4), (-6), 7] ((Just (-2)), (Just 2))
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [(-10), (-2), 0, (-19), 2, (-6), (-1), 15, 1, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [0, 0, 9, (-4), (-7), 2, 4, 6] ((Just (-4)), (Just 2))
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [5, (-10), (-20), 10, 5, 0, (-20), 5, 5] ((Just (-10)), (Just 5))
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [4, 0, 0, (-1), 3, (-3), 6, 4, 6, 2, 4] ((Just (-1)), (Just 2))
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [1, 10, 8, 9, (-8), (-7), (-7), 5, 1, (-8), 9] ((Just (-7)), (Just 1))
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [0, 0, (-1), 3, 2, 3, 1, (-19), (-2), 0, 0, 2, (-1), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [0, 0, (-1), (-3), (-7), (-2), 4, (-2), 0, (-2), (-2)] ((Just (-1)), (Just 4))
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 3, (-5), 2, 7, 9, (-8), (-7), (-9), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [(-19), 5, 10, (-19), 15, 11, (-8), (-2), (-15), 11, (-15), 15] ((Just (-2)), (Just 5))
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [2, 4, 6, (-10), (-9), 1, (-3), (-5), (-10)] ((Just (-3)), (Just 1))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [6, (-10), (-19), 5, 0, (-21), (-20), (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [1, 10, 2, (-10), (-2), 2, 0, 9, 1, 10, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [9, 2, (-7), (-7), 5, 1, 9] ((Just (-7)), (Just 1))
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 2, 3, (-14), 4, 6, 7, (-15), (-4), (-6), 5, (-4), 7] ((Just (-4)), (Just 1))
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [6, (-1), 2, 3, 3, 10, (-2), 0, 2, 11, (-1), 3] ((Just (-1)), (Just 2))
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [(-19), 5, 10, (-5), 16, 11, (-9), (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [1, 3, 5, 1, 7, (-8), 2, (-7), (-9), 5] ((Just (-7)), (Just 1))
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [0, 0, (-1), 3, (-8), 2, 1, (-2), 0, 0, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [(-1), 0, 0, (-3), (-7), (-9), 2, 4, 6, 5] ((Just (-1)), (Just 2))
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [(-11), (-20), 10, 5, 0, (-20)] ((Just (-11)), (Just 5))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [0, 0, (-1), (-3), (-7), 2, 4, 0, 6, (-7), (-7)] ((Just (-1)), (Just 2))
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [0, 1, (-1), 3, (-9), (-41), 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [5, (-10), (-20), 10, 5, (-4), 0, (-20)] ((Just (-4)), (Just 5))
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [0, 0, (-1), 3, 2, 3, 1, (-19), (-2), 0, 0, 2, (-1), 1, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [9, (-7), (-19), (-7), (-16), (-7), 2, 5, 0, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [0, 1, (-5), 2, 9, (-8), 16, (-7), 5, 1, (-7), (-8)] ((Just (-5)), (Just 1))
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [0, (-8), 0, (-1), 3, (-8), 1, (-2), 0, 2, (-3), 14, 1, 1, 3, (-8)] ((Just (-1)), (Just 1))
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [0, (-3), (-7), (-9), 2, 3, 8, (-9), 6] ((Just (-3)), (Just 2))
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [1, 2, 3, 10, 5, 6, 7, (-2), (-4), (-6), 7] ((Just (-2)), (Just 1))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [0, 0, (-1), 3, (-2), 6, 4, 6, 2, 4] ((Just (-1)), (Just 2))
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [15, (-19), 5, 10, (-5), 16, 4, 15, 11, (-8), (-2), 11, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [0, 0, (-1), 2, (-20), 20, (-2), 0, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [(-7), 1, (-5), 0, 0, (-16), 2, (-9), 0, 0] ((Just (-5)), (Just 1))
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [(-7), 1, (-5), 0, 0, (-16), 2, (-9), 0] ((Just (-5)), (Just 1))
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [6, 1, 3, (-10), (-5), 7, 9, (-8), (-7), (-9), 19, 5, (-9)] ((Just (-5)), (Just 1))
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [5, 11, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5] ((Just (-2)), (Just 2))
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [(-7), 0, (-7), 4, 6, (-2)] ((Just (-2)), (Just 4))
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [0, 0, (-1), 3, (-8), 1, (-2), 0, 0, 7, 2, (-3), 1, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [(-7), 1, (-5), 0, 0, (-2), (-16), (-20), 2, (-9), 0, (-15), (-5)] ((Just (-2)), (Just 1))
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [10, 5, 10, 8, 4, 15, 11, (-8), (-2), 0, (-15), 10] ((Just (-2)), (Just 4))
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [1, (-10), (-2), 0, 2, 9, 10, 15, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [1, 10, 0, 0, (-1), 0, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [0, 0, (-1), 3, 2, 3, 46, 1, 10, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [(-10), (-2), 0, 1, 2, 10, 15, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [5, 8, 20, 10, 5, 0, (-19)] ((Just (-19)), (Just 5))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 8, 9, (-9), (-7), (-7), 15, 1, 1] ((Just (-7)), (Just 1))
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [0, 0, (-1), 3, (-1), 2, 1, 7, (-19), (-2), 0, 0, 2, (-1), 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [0, (-1), 3, 2, 1, (-2), 0, 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [5, (-17), 1, 2, 3, 4, 5, 6, 7, (-2), (-4), (-6), 5, 2, 2] ((Just (-2)), (Just 1))
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [(-1), 0, 1, (-3), (-7), (-17), 2, 4, 6, 6, (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [0, 0, (-15), 3, 2, 3, 1, 10, (-2), 0, 0, 2, (-1), (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [1, 2, 3, 10, 5, 20, 6, 7, (-2), (-4), (-6)] ((Just (-2)), (Just 1))
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [(-10), (-2), 0, (-6), 8, 10, 15] ((Just (-2)), (Just 8))
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [6, 5, 8, (-19), 10, 5, 0, (-20)] ((Just (-19)), (Just 5))
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [0, 0, (-1), 2, 3, 20, (-2), 0, (-7), 0, 2, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [(-1), 5, (-3), 7, (-9), 10, (-15), 10, 10, (-9)] ((Just (-1)), (Just 5))
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [(-19), 5, 10, (-5), 4, 15, 11, (-8), (-2), 11, (-8), (-15), 15] ((Just (-2)), (Just 4))
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [(-20), 5, (-3), 10, (-5), 15, 11, (-2), 14, (-2), (-2), (-2)] ((Just (-2)), (Just 5))
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [6, 1, 3, 9, (-5), 7, 8, (-8), (-7), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [1, 3, (-5), 1, 7, 9, 2, (-9), (-41), 5, (-41)] ((Just (-5)), (Just 1))
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [0, 0, 3, (-8), 2, 1, (-2), 0, 0, 2, 2, 2] ((Just (-2)), (Just 1))
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [0, (-3), (-7), (-9), 2, 3, 8, 6, 6, (-7)] ((Just (-3)), (Just 2))
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [(-10), (-20), (-20), 1, 3, 0] ((Just (-10)), (Just 1))
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [(-19), 5, (-5), 4, 16, 11, (-8), 5, 15, 11, (-15), 5, 5, 11] ((Just (-5)), (Just 4))
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [(-6), 8, (-19), 10, 5, 0, (-20)] ((Just (-6)), (Just 5))
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [4, 6, (-10), 1, (-3), 0, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [1, 3, 5, 1, 7, 9, (-8), 2, (-7), (-9), 5, 5] ((Just (-7)), (Just 1))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [0, 0, (-1), (-3), (-7), (-2), (-9), 4, (-2), 0, (-2)] ((Just (-1)), (Just 4))
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [3, (-5), 7, 9, (-8), (-15), (-7), (-9), 5] ((Just (-5)), (Just 3))
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [6, (-5), 7, 8, (-8), (-7), 5, 6, 7, (-8)] ((Just (-5)), (Just 5))
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [(-7), 1, (-5), 0, 0, (-16), 2, (-9), 0, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [0, (-1), 3, (-3), 6, 4, 2, (-5), 6, 2, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [(-1), 15, 0, 14, (-3), 2, (-8), 2, 6, 1, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [0, 0, (-1), 3, 2, 3, 46, 1, 10, (-2), 0, 0, 2, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [(-73), (-2), 0, 2, 8, 10, 15, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [(-20), (-11), (-20), (-17), 10, 5, 0, (-20)] ((Just (-11)), (Just 5))
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [(-20), 5, 10, (-5), 4, 11, 12, 16, (-2), (-15), 16] ((Just (-2)), (Just 4))
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [(-1), 2, 3, 3, 1, 10, 0, 0, 2, 11, (-1), 3, 11] ((Just (-1)), (Just 1))
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [12, (-2), 2, (-6), 2, 15] ((Just (-2)), (Just 2))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, (-5), 20, 8, (-8), (-7), 4] ((Just (-5)), (Just 1))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [(-20), (-5), 0, 0, (-5), (-2), (-16), 2, (-9), 0, (-5)] ((Just (-2)), (Just 2))
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [(-10), (-15), (-20), 10, 5, 0, 5, (-20)] ((Just (-10)), (Just 5))
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [1, (-10), (-2), 46, 0, 2, 9, 10, 15, 15] ((Just (-2)), (Just 1))
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [0, 1, (-10), (-10), (-19), 2, 10, 15] ((Just (-10)), (Just 1))
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [(-1), 5, (-3), 7, (-9), 10, (-15), 20, (-3), 5] ((Just (-1)), (Just 5))
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [(-8), 1, (-1), 2, 3, 20, (-2), 0, (-7), 0, 3] ((Just (-1)), (Just 1))
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [(-21), 5, (-10), (-20), 10, 5, 0, (-20), 5] ((Just (-10)), (Just 5))
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [(-1), 3, (-3), 6, 4, 7, 2, (-5), 6, 2, 6] ((Just (-1)), (Just 2))
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [0, 0, (-1), 3, (-1), (-19), 2, 1, 7, (-19), (-2), 0, 0, 2, (-1), 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [15, (-19), 5, 10, (-5), 4, 11, (-8), (-2), 11, (-15), 15] ((Just (-2)), (Just 4))
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [1, (-5), 0, 0, (-16), 2, (-9), 0, 0] ((Just (-5)), (Just 1))
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [6, (-19), 12, (-10), (-19), 5, 0, (-21), (-20), (-20), 0] ((Just (-10)), (Just 5))
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [0, 0, (-1), 3, 2, 3, 1, 7, (-19), (-2), 0, 14, 2, (-1), 0, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [0, 0, (-1), 3, 2, 3, 1, 7, (-19), (-2), 0, 14, 2, (-1), 0, 1, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [(-1), 15, 0, 14, (-3), 2, (-8), 2, 77, 1, 2, 0, 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [10, 5, 10, (-5), 4, 15, 11, (-8), (-2), 0, 18, (-15), (-8), 16, 10] ((Just (-2)), (Just 4))
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [6, 5, (-5), (-16), 8, (-8), (-7), 5, 6, (-7), 6, (-7)] ((Just (-5)), (Just 5))
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [(-10), (-20), 10, 0, 10] ((Just (-10)), (Just 10))
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [0, 0, 12, (-1), 2, 3, 20, (-2), 0, (-7), 0, 2, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [(-19), 5, 10, (-19), 15, 11, 8, (-8), (-2), (-15), 11, (-15), 15] ((Just (-2)), (Just 5))
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [4, 6, 5, (-5), (-16), 8, (-8), (-7), 5, 4, 6, (-16)] ((Just (-5)), (Just 4))
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [7, (-19), 10, 5, (-20)] ((Just (-19)), (Just 5))
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [1, (-5), 9, (-8), (-7), (-7), 1, (-5)] ((Just (-5)), (Just 1))
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [3, (-5), 2, 7, 9, (-8), (-7), (-9), 5, 1] ((Just (-5)), (Just 1))
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [(-5), 0, 5] ((Just (-5)), (Just 5))
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [(-5), 0, 5, 0, (-5)] ((Just (-5)), (Just 5))
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [0, 0, 0] (Nothing, Nothing)
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [(-1), (-2), (-3)] ((Just (-1)), Nothing)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [1, 2, 3] (Nothing, (Just 1))
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [(-1000000), 0, 1000000] ((Just (-1000000)), (Just 1000000))
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [(-9), (-6), (-3), (-1), (-8)] ((Just (-1)), Nothing)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [(-10)] ((Just (-10)), Nothing)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [(-5), 10] ((Just (-5)), (Just 10))
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [1, 2, 3, 4] (Nothing, (Just 1))
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3] ((Just (-3)), (Just 1))
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [(-2), (-4), (-6), 0, (-4), (-10), 0, (-1)] ((Just (-1)), Nothing)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [0, (-1), (-1), 2, 1, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [7, 1, 3, (-5), 7, 9, (-8), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [0, 2, (-1), (-1), 2, 1, (-2), 0, 0, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [0, (-1), 5, (-3), 7, (-9), 10, (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [0, 0, (-1), 2, 1, (-2), 0, 0, 2, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [(-10), (-15), (-20), 10, 5, (-20), 0] ((Just (-10)), (Just 5))
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [(-20), 5, 10, (-5), (-4), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [(-20), 5, 10, (-5), 16, (-4), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [0, 2, (-1), (-1), 2, 1, (-2), 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [5, 10, (-5), 15, 11, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [0, 2, (-1), (-1), 2, 1, (-2), 0, 0, 8, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [(-2), (-4), (-6), 0, (-4), (-10), 0, (-1), (-10)] ((Just (-1)), Nothing)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [5, 10, (-5), 15, 6, (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [(-20), 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [2, 4, 1, 6, (-8), (-10), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [1, 3, (-5), 7, 9, (-8), (-7), (-9), 5, (-9)] ((Just (-5)), (Just 1))
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [0, 2, (-1), (-1), 2, 1, (-2), 0, (-7), 2, 0, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [0, 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [0, 2, (-1), (-1), 2, 1, (-2), 0, (-7), 2, 0, 0, 0, (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [2, 4, 6, (-8), (-10), 1, (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [0, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [0, 2, (-1), (-1), 2, (-2), 0, 0, 2, 0, (-1)] ((Just (-1)), (Just 2))
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 0, 0, 0, (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [2, 4, 6, (-10), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [2, 4, 6, (-10), 1, (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [(-20), 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [0, 2, (-1), (-1), 2, (-2), 0, 0, 2, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [(-20), 0, 10, (-5), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [0, (-1), 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [(-2), (-4), (-6), (-4), (-10), (-8), 0, (-1), (-6)] ((Just (-1)), Nothing)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [0, (-4), 0, (-1), (-1), 2, (-2), 0, 0, 2, 0, (-4)] ((Just (-1)), (Just 2))
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [(-2), (-4), (-6), 16, (-4), (-10), 0, (-1)] ((Just (-1)), (Just 16))
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [0, 5, (-3), 7, (-9), 10, (-15), 6, 20] ((Just (-3)), (Just 5))
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [0, (-2), (-1), 5, (-3), 7, 10, (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [(-20), 0, (-5), 5, 15, 11, (-2), (-15), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [(-1), (-4), (-6), 16, (-4), (-10), 0, (-1)] ((Just (-1)), (Just 16))
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [1, 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20)] ((Just (-2)), (Just 1))
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [2, 4, 1, 6, (-8), (-9), (-6), (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [2, 5, 6, (-10), 1, (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [(-10), (-15), (-20), 5, (-20), 0, 0] ((Just (-10)), (Just 5))
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [2, 5, 6, (-10), 1, (-3), (-3), (-5), 20] ((Just (-3)), (Just 1))
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [1, 2, 3, 5, 6, 7, (-2), (-4), (-6)] ((Just (-2)), (Just 1))
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7), (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 2, 3, 5, 4, 5, 6, 7, (-2), (-4), (-6), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, (-10)] ((Just (-3)), (Just 1))
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [2, (-1), (-1), 2, 1, (-2), 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [1, 2, 3, 5, (-1), 6, 7, (-2), (-4), (-6)] ((Just (-1)), (Just 1))
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [0, 2, (-1), (-1), 2, 1, 15, (-2), (-1), 0, 8, 16, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [(-6), 0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [3, 2, 4, 6, (-8), (-10), 1, (-4), (-5), 3] ((Just (-4)), (Just 1))
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [1, 2, (-6), 3, 5, (-8), 6, 7, 16, (-6)] ((Just (-6)), (Just 1))
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [0, 2, 1, (-1), (-1), 2, 1, (-2), 0, 2, 0, 0, 0, (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [0, 2, (-1), (-1), 2, (-2), 0, 0, 2, (-3)] ((Just (-1)), (Just 2))
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [0, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [(-10), (-15), (-20), 4, 10, 0] ((Just (-10)), (Just 4))
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [(-10), (-15), (-20), 10, 5, (-20), 0, 0] ((Just (-10)), (Just 5))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [(-20), 0, 10, (-5), 15, 11, 0, (-8), (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 3, 0, (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [(-20), 5, (-5), 15, 11, 4, (-2), (-15), (-20), (-20)] ((Just (-2)), (Just 4))
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [(-20), 0, (-5), (-20), 15, 11, (-2), (-15), (-20)] ((Just (-2)), (Just 11))
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [3, 2, 4, 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [0, 5, 6, (-3), 7, (-9), 10, (-15), 6, 20, 20] ((Just (-3)), (Just 5))
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [0, 0, (-1), 2, 1, 2, (-2), 0, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [0, 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 1, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, (-7), (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [2, 5, 6, (-10), 1, (-3), (-5), 20] ((Just (-3)), (Just 1))
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [2, (-1), (-1), 2, 1, (-2), 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [0, 2, (-1), (-1), 2, 2, 1, (-2), 0, (-7), 2, 0, 0, (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), 4, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [(-10), (-15), (-20), (-15), 10, 5, 0] ((Just (-10)), (Just 5))
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [7, 1, 3, (-20), 7, 9, (-8), (-6), (-9), 5, (-8)] ((Just (-6)), (Just 1))
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [(-1), (-1), 2, 1, (-2), 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [0, (-1), 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2, 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [0, (-1), 5, (-3), 7, (-9), 10, (-15), 2] ((Just (-1)), (Just 2))
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [2, 4, 1, 6, (-8), (-9), (-6), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [2, 4, 6, (-8), (-10), (-2), 1, (-3)] ((Just (-2)), (Just 1))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [(-7), (-10), (-15), (-20), 10, 5, (-20), 0, 0, (-15)] ((Just (-7)), (Just 5))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [(-2), (-4), (-6), 0, (-4), (-10), 0, (-1), (-10), (-10)] ((Just (-1)), Nothing)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [2, 4, 6, (-10), 1, (-3), (-5), 0] ((Just (-3)), (Just 1))
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, (-7), (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [1, 2, (-6), 3, 5, (-8), 6, (-2), 16, (-6)] ((Just (-2)), (Just 1))
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [3, 2, 4, 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [2, 4, 6, (-8), 4, 1, (-3), (-5), 4] ((Just (-3)), (Just 1))
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3, 0, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-6), 0, (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [0, 2, (-1), (-1), 2, 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 8] ((Just (-1)), (Just 1))
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [2, 7, 1, 3, (-5), 7, 9, (-8), (-7), (-9), (-4), 5] ((Just (-4)), (Just 1))
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [2, 5, 6, 2, 1, (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [2, 5, 6, 2, (-95), (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [(-10), (-15), (-20), 10, 5, (-20), (-19), 0] ((Just (-10)), (Just 5))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [(-10), (-15), (-20), 10, 5, (-15), (-20), 0, (-10)] ((Just (-10)), (Just 5))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [(-10), (-20), (-15), (-20), 4, 10, 0] ((Just (-10)), (Just 4))
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [0, (-1), 5, (-3), 0, 7, (-9), 10, (-15), 2, 5] ((Just (-1)), (Just 2))
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [2, (-10), 4, 1, 6, (-8), (-9), (-6), (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [(-20), (-5), 10, (-5), 16, (-4), 15, 11, (-8), (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [(-10), (-15), (-11), 9, 10, 5, (-20), 0] ((Just (-10)), (Just 5))
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [2, 11, 4, 6, (-10), 1, (-3), (-5), 10, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [2, 4, 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-8), (-3), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [2, 2, 4, 6, (-8), (-10), 1, (-3), 15, 3, 3, 0, 3, 4] ((Just (-3)), (Just 1))
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [0, (-1), 5, (-3), 7, (-9), 10, 20] ((Just (-1)), (Just 5))
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [2, 5, 6, (-10), 1, (-3), (-5), 20, 2] ((Just (-3)), (Just 1))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [2, (-10), 4, 1, 6, (-8), (-9), (-6), (-3), (-5), 2] ((Just (-3)), (Just 1))
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [(-10), (-15), (-20), 4, 10, 0, 10, 4, (-10)] ((Just (-10)), (Just 4))
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [0, 2, (-1), (-1), 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 8] ((Just (-1)), (Just 1))
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3, 4] ((Just (-3)), (Just 1))
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [0, (-1), 5, (-3), 7, (-9), 20, (-3)] ((Just (-1)), (Just 5))
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [1, 2, 10, 3, 5, (-8), 6, (-2), 16, (-6), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [(-20), 0, (-5), (-20), 15, 11, (-2), (-15), 2] ((Just (-2)), (Just 2))
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [3, 2, 4, 6, 7, (-10), 1, (-3), (-5), 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [(-20), 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20), (-20), (-5)] ((Just (-2)), (Just 5))
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [(-10), (-15), (-20), 10, 5, 0, 0, (-20), (-10)] ((Just (-10)), (Just 5))
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [2, 4, 6, (-8), (-10), (-2), 1, (-3), 6, (-2)] ((Just (-2)), (Just 1))
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [3, 2, 4, 6, (-8), (-10), 20, (-3), (-5), 3, 3, 0, 3] ((Just (-3)), (Just 2))
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [2, (-1), (-1), 2, 1, 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [0, 0, (-1), 1, 2, 1, 2, (-2), 0, 0, 2, 0, 2, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [3, 2, 4, 6, (-11), (-10), 2, (-3), (-5), 3, 2] ((Just (-3)), (Just 2))
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [0, (-1), 5, (-3), 7, (-9), 10, (-15), (-16), 2] ((Just (-1)), (Just 2))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [0, 0, (-1), 2, 1, 2, (-2), (-1), 0, 2, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), (-15), 14] ((Just (-2)), (Just 5))
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [2, 5, 5, 6, 6, (-10), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [0, (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [2, 4, (-8), (-10), 1, (-3), (-5), (-4), 3, (-8), (-3), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [1, 2, 10, 3, 5, (-8), 6, (-2), (-6), 6, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [0, 2, (-1), (-1), 2, 1, (-2), 0, (-7), 2, 0, 0, 0, (-11), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [(-20), 0, 10, (-5), 15, 11, 0, (-4), (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [(-2), (-4), (-6), 0, (-4), (-10), 0, (-1), (-10), (-10), 0] ((Just (-1)), Nothing)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [0, (-1), 2, (-1), (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [2, 4, 6, (-8), 4, 1, (-3), (-5), 4, (-3), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), 4, (-15), (-20)] ((Just (-2)), (Just 4))
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [0, 5, 6, (-3), 7, (-9), (-4), 10, (-15), 6, 20, 20] ((Just (-3)), (Just 5))
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [0, (-1), (-10), 5, (-3), (-9), 10, (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [3, 2, 4, 6, (-11), (-10), 2, (-5), 3, 2] ((Just (-5)), (Just 2))
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [0, (-1), (-10), 5, (-3), 10, (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [2, 5, 5, 6, 6, 3, (-10), 1, (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [3, 2, 4, 6, (-9), (-10), 1, (-4), (-5), 3] ((Just (-4)), (Just 1))
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [1, 2, 10, 3, 5, (-8), 6, (-2), (-6), 6, 1, 6] ((Just (-2)), (Just 1))
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [0, 2, (-1), 2, 1, 15, (-2), (-1), 0, 8, 16, 0, 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [2, 4, 6, (-8), (-10), 1, (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [(-20), 5, (-5), (-4), 15, 20, 11, (-8), (-2), (-15), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [(-2), (-4), (-6), 16, (-4), (-10), 0, (-1), (-4)] ((Just (-1)), (Just 16))
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [2, (-1), (-1), 2, 1, (-2), 0, 9, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [(-15), (-20), 5, (-20), 0] ((Just (-15)), (Just 5))
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [(-2), (-4), (-6), (-20), (-4), (-10), (-2), 0, (-1), (-6)] ((Just (-1)), Nothing)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [1, 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20), 3] ((Just (-2)), (Just 1))
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [5, 6, (-3), 7, (-9), (-4), 10, (-15), 6, 20, 20] ((Just (-3)), (Just 5))
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [2, 4, 6, (-10), (-2), 1, (-3)] ((Just (-2)), (Just 1))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [2, 5, (-6), 15, 6, 3, 1, (-3), (-5), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [3, 2, 4, 6, (-8), (-10), 1, (-5), (-5), 3] ((Just (-5)), (Just 1))
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [1, 9, 2, 10, 10, 3, 5, (-8), 6, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [2, 2, 4, 6, (-8), 3, (-10), 1, (-3), 15, 3, 3, 0, 3, 4] ((Just (-3)), (Just 1))
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [4, 6, (-10), (-3), (-5), (-5)] ((Just (-3)), (Just 4))
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [7, 1, (-10), 3, (-20), 7, 9, (-8), (-6), (-11), (-9), 5, (-8)] ((Just (-6)), (Just 1))
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [2, 5, 6, (-10), 1, (-15), 20, (-3), (-5), 20] ((Just (-3)), (Just 1))
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [0, (-1), (-3), 7, (-9), 10, (-15), 20] ((Just (-1)), (Just 7))
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [2, 5, 6, (-10), (-19), (-15), 20, (-3), (-5), 20] ((Just (-3)), (Just 2))
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [9, 5, 6, 2, 1, (-3), (-5), 1] ((Just (-3)), (Just 1))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [(-20), 5, 10, (-5), 16, (-4), 15, 11, (-8), (-2), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [(-15), 85, 0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [2, 4, 1, 6, (-9), (-6), (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [4, 5, (-10), (-3), (-5), (-5), 4] ((Just (-3)), (Just 4))
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [0, (-1), (-1), 1, 8, (-2), 0, (-7), 2, 2, 0, 7, 0, 0, (-7), (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [(-20), 5, 10, (-5), (-4), 15, 11, (-8), (-2), (-15), 5] ((Just (-2)), (Just 5))
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [3, 2, 2, 4, 6, (-8), (-10), 1, (-4), (-5), 3] ((Just (-4)), (Just 1))
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [0, 2, (-1), (-1), 2, 1, (-2), 0, 0, 2, 0, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [2, 4, 6, (-10), 1, (-3), (-5), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7), (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [0, (-6), 2, (-1), (-1), 2, 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 8] ((Just (-1)), (Just 1))
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [(-15), 2, 4, 1, 6, (-9), (-6), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [0, 2, (-1), (-1), 2, 0, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [2, 4, 6, (-8), (-10), 1, 8] ((Just (-8)), (Just 1))
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [(-20), 5, 10, (-5), 15, (-6), 11, (-8), (-2), 4, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [(-10), (-15), (-20), 10, 5, (-20), (-15), (-20), 0, (-10)] ((Just (-10)), (Just 5))
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [0, (-1), 2, (-1), (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 0, 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [2, (-1), (-1), 2, 0, 0, 2, 0, (-1)] ((Just (-1)), (Just 2))
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [2, 5, 6, (-10), (-19), (-15), 20, (-3), (-3), (-5), 20] ((Just (-3)), (Just 2))
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [1, 9, 2, 10, 10, 3, 5, (-8), 5, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [2, 2, 4, 6, (-8), 3, (-10), 1, (-3), 15, 3, 3, 0, 3, 4, 3, 15] ((Just (-3)), (Just 1))
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [3, 2, 4, 6, (-8), (-10), 1, (-5), (-5), 3, (-5)] ((Just (-5)), (Just 1))
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [5, 6, (-3), (-2), 7, (-9), (-4), 10, (-15), 6, 20, 20] ((Just (-2)), (Just 5))
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [5, 6, (-3), (-2), 7, (-9), 2, (-4), 10, (-15), 6, 20, 20, 6] ((Just (-2)), (Just 2))
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [(-2), 2, 5, 5, 6, 4, (-10), 1, (-3), (-5), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [1, 9, 2, (-16), 10, 3, 6, (-8), 5, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [0, 0, 2, (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7), 1] ((Just (-1)), (Just 1))
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 6, 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [2, (-1), (-1), (-95), 2, 1, 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [2, 4, (-8), (-7), (-10), 1, (-3), (-1), (-4), 3, (-8), (-3), (-3)] ((Just (-1)), (Just 1))
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [(-20), 0, (-5), (-20), 15, 11, (-2), (-15), (-20), (-20)] ((Just (-2)), (Just 11))
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [0, (-1), (-1), 2, 1, (-2), 0, (-1), 0, 8, 2, 0, 1, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [(-2), (-4), (-6), (-4), (-10), (-9), 0, (-1), (-6)] ((Just (-1)), Nothing)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 3, 0, (-7), 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [2, 5, 6, (-10), 1, (-15), 20, (-3), (-5), 20, (-15)] ((Just (-3)), (Just 1))
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [2, 4, 6, (-10), 1, (-3), 9, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [3, 2, 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [0, (-1), (-1), 1, 8, (-2), 0, (-7), 2, 2, 0, 7, 0, 0, (-7), (-7), (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [0, (-2), (-1), 5, (-3), 7, (-2)] ((Just (-1)), (Just 5))
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [0, 5, (-3), 7, 10, (-15), (-16), 2] ((Just (-3)), (Just 2))
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [2, 5, 6, (-10), 1, (-15), 20, (-3), (-5), 20, 8, (-15)] ((Just (-3)), (Just 1))
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [2, 4, 1, 6, 2, (-9), (-6), (-3), (-5), (-9)] ((Just (-3)), (Just 1))
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [3, 2, 6, (-8), (-7), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [3, 2, 4, 6, (-9), (-10), 1, (-5), (-5), 3] ((Just (-5)), (Just 1))
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [1, 2, 10, 3, (-16), 11, 6, (-2), 16, (-6), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [(-20), 0, 10, (-5), 15, 11, (-2), (-15)] ((Just (-2)), (Just 10))
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [(-10), (-15), (-20), (-9), 4, 10, 0] ((Just (-9)), (Just 4))
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [0, 2, (-1), 2, 1, 15, (-2), 4, 0, 8, 16, 0, 0, (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [2, (-1), 2, 0, 0, 2, (-1)] ((Just (-1)), (Just 2))
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [0, 2, (-1), 2, 1, 15, (-2), 4, 0, 8, 16, 0, (-7), (-20), (-1)] ((Just (-1)), (Just 1))
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [3, 6, 4, 6, (-9), (-10), 1, (-4), (-5), 3] ((Just (-4)), (Just 1))
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [(-20), 5, (-5), (-4), 15, 11, (-8), (-15), (-20), (-20), (-5)] ((Just (-4)), (Just 5))
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [2, 4, 6, (-8), 4, 1, 3, (-5), 4, (-3), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [(-20), 0, (-5), (-20), 15, 11, (-2), (-15), (-20), (-20), (-20)] ((Just (-2)), (Just 11))
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [3, 2, 6, (-8), (-7), (-4), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [2, 4, 6, 15, (-8), (-10), 1, (-3), (-5), 1, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [2, 6, 1, 6, 2, (-9), (-6), (-3), (-5), (-9)] ((Just (-3)), (Just 1))
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [2, (-10), 4, 1, 6, (-8), (-9), (-6), (-3), 2, (-5), 2] ((Just (-3)), (Just 1))
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [(-20), 5, 10, (-2), 15, (-6), 11, (-8), (-2), 4, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [1, 2, 11, 3, 5, (-8), 6, (-2), (-6), 6, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [(-7), (-15), (-20), 10, 5, (-15), (-20), 0, (-10)] ((Just (-7)), (Just 5))
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [1, 2, (-16), 10, 3, 6, (-8), 5, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [0, 0, 2, (-1), 2, 1, 8, (-2), 0, (-7), 2, 2, 0, 0, 0, (-7), (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [3, 2, 6, (-8), (-7), (-4), 7, 1, (-4), (-5), (-4), 3, (-10), (-8)] ((Just (-4)), (Just 1))
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [(-20), 5, 10, (-5), 16, (-4), 15, 11, (-8), (-2), 1, 1, (-20)] ((Just (-2)), (Just 1))
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [0, 2, (-1), (-1), 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 8, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [0, 0, (-1), 2, 1, 2, (-2), 0, 0, 2, 0, 2, 2, 4] ((Just (-1)), (Just 1))
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [0, (-7), 0, (-1), 2, 1, 2, (-2), 0, 2, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [0, 5, 6, 7, (-9), 10, (-15), 6, 20, 20] ((Just (-9)), (Just 5))
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [1, 2, 10, 7, 3, 5, (-8), 6, (-2), (-6), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [3, (-95), 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-10), (-8), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [2, 2, 4, 6, (-8), (-10), 1, (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [4, 5, (-10), (-3), (-5), (-5)] ((Just (-3)), (Just 4))
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [2, 4, (-8), (-10), 1, (-3), (-4), 3, (-8), (-3), (-3), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), 2, 0, 0, (-7), 0, 8] ((Just (-1)), (Just 1))
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [3, 2, 6, (-8), (-10), 1, (-3), (-5), 3, 6, 3, 3, 6] ((Just (-3)), (Just 1))
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [5, 6, (-3), (-2), 7, 11, (-9), 2, (-4), 10, (-15), 6, 20, 20, 6, 6] ((Just (-2)), (Just 2))
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), 4, (-15), (-20), 10] ((Just (-2)), (Just 4))
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [(-20), 5, 10, (-4), (-4), 16, 15, 11, (-8), (-2), (-15), 15] ((Just (-2)), (Just 5))
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [9, (-20), 5, 10, (-5), 15, (-6), 11, 1, 11, (-8), (-2), 4, (-15)] ((Just (-2)), (Just 1))
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [2, (-11), 4, 6, (-8), (-10), 1, 8] ((Just (-8)), (Just 1))
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [2, (-1), 2, 1, (-2), 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [5, 10, (-4), (-4), 15, 11, (-2), 11, (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [(-2), (-4), (-6), 0, (-4), (-10), (-10), 0, (-1), (-10), (-10), 0] ((Just (-1)), Nothing)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [0, (-1), 5, (-3), 7, (-9), 10, (-15), (-16), 2, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [2, 4, 6, (-10), 1, (-3), 9, 85, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 6, 3, 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [0, 2, (-1), (-1), 2, 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [(-20), 5, 10, (-5), 16, (-4), 15, 12, (-8), (-2), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [0, 0, (-1), 1, (-2), 0, 0, 2, 0, (-5), 85, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [2, 2, 4, 6, (-8), 3, 1, (-3), 15, 3, 3, 0, 3, 4] ((Just (-3)), (Just 1))
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [2, (-1), 2, 1, (-2), 0, (-4), 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [0, 5, 6, 7, 7, (-9), 10, (-15), 6, 20, 20] ((Just (-9)), (Just 5))
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [1, 3, (-5), 7, 9, 3, (-8), (-7), (-9), 5] ((Just (-5)), (Just 1))
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [0, 2, (-1), (-1), 2, 0, 0, 2, (-3)] ((Just (-1)), (Just 2))
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [(-1), (-1), 2, 1, (-2), (-1), 0, 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [0, (-3), 7, 10, (-15), (-16), 2] ((Just (-3)), (Just 2))
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [0, 5, (-3), (-9), 10, (-15), 20] ((Just (-3)), (Just 5))
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [(-20), 5, 10, (-5), 16, (-4), 15, 12, (-8), (-2), (-15), (-5)] ((Just (-2)), (Just 5))
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [3, (-95), 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-10), (-8), (-6), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [0, (-2), (-1), 5, (-3), 7, 10, (-15), (-1)] ((Just (-1)), (Just 5))
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [2, (-8), (-1), 2, 0, 0, 2, (-1), (-1), (-1)] ((Just (-1)), (Just 2))
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [(-2), (-4), (-6), 16, (-4), (-10), 0, (-1), (-4), (-1)] ((Just (-1)), (Just 16))
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [3, 2, 6, (-8), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [(-20), 5, (-5), (-4), 11, (-8), (-2), (-15), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [1, 9, 2, 10, 10, 3, (-10), (-8), 5, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [(-10), (-15), (-20), (-9), 4, 10, 0, 10, 10] ((Just (-9)), (Just 4))
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [1, 2, 10, 3, 5, (-8), 6, (-2), (-20), (-6), 6] ((Just (-2)), (Just 1))
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [0, 2, (-1), 2, 1, (-2), 0, 0, 8, 2, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [2, (-11), 4, (-8), (-10), 1, 8] ((Just (-8)), (Just 1))
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [(-20), 5, 10, (-5), 16, (-4), 15, 12, (-8), (-2), (-15), (-5), 10] ((Just (-2)), (Just 5))
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [0, 5, (-3), 7, 10, (-15), (-16), 2, (-16)] ((Just (-3)), (Just 2))
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [2, (-1), (-1), 2, 1, (-2), 0, 0, 2, 0, 0, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [1, 2, 3, 5, 6, 7, (-2), (-3), (-6), (-6)] ((Just (-2)), (Just 1))
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [2, 6, (-10), 1, (-3), (-5), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [(-9), (-10), (-15), (-20), 4, 0] ((Just (-9)), (Just 4))
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [3, 16, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3, 3, 4, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [3, 2, 6, (-8), 1, (-3), (-5), (-4), 3, (-10), (-4)] ((Just (-3)), (Just 1))
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [3, 2, 4, 6, (-8), (-10), 0, (-3), (-5), 3, 3] ((Just (-3)), (Just 2))
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [2, (-1), (-1), 2, 1, (-2), 0, 2, 0, 0, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [(-10), (-15), (-20), 10, 5, 0, 0, (-20), 4, (-10)] ((Just (-10)), (Just 4))
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [0, (-1), 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [(-1), (-10), (-16), (-20), 4, 0] ((Just (-1)), (Just 4))
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [(-20), 5, 10, (-4), (-4), 16, 15, 11, (-8), (-2), 15] ((Just (-2)), (Just 5))
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [0, 0, (-1), 85, 1, 2, (-3), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [1, (-5), 7, 9, (-8), (-7), (-9), 5, (-9), 1] ((Just (-5)), (Just 1))
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [(-6), 0, 2, 2, 2, (-2), 0, 0, 2] ((Just (-2)), (Just 2))
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [2, 5, 6, (-10), 1, (-9), (-3), (-5), 1, (-10), (-10)] ((Just (-3)), (Just 1))
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [2, 7, 1, 3, (-5), 7, 9, (-7), (-7), (-9), (-4), 5] ((Just (-4)), (Just 1))
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [(-20), 5, 10, (-5), 16, (-4), 15, 12, (-8), (-2), (-15), (-15)] ((Just (-2)), (Just 5))
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [0, (-2), (-1), 11, 5, (-3), 7, 10, (-15), (-1)] ((Just (-1)), (Just 5))
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [(-15), (-20), 10, 5, (-20), (-19), 0] ((Just (-15)), (Just 5))
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [0, 0, (-4), (-1), 2, 1, 2, (-2), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [(-15), 85, 0, 0, (-1), 2, 1, 2, (-1), 0, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [0, (-1), 4, (-3), 7, (-9), 20, (-3)] ((Just (-1)), (Just 4))
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [1, (-11), 4, 6, (-8), (-10), 1, 8] ((Just (-8)), (Just 1))
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [1, 2, 10, 10, 3, 5, (-8), 5, (-2), (-6), 6, (-4), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [2, 2, 4, (-8), (-10), 1] ((Just (-8)), (Just 1))
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [0, 2, 0, (-1), (-1), 2, 1, 8, (-2), (-95), 0, (-7), 2, 2, 0, 0, 0, 0, (-7), 0, 8, (-1), 8] ((Just (-1)), (Just 1))
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [(-1), (-1), 2, 1, (-2), (-1), 0, 2, 0, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [3, 2, 4, 6, 2, 7, (-10), 1, (-3), (-5), 3, 3] ((Just (-3)), (Just 1))
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [0, (-1), (-1), 1, 8, 0, (-7), 2, 2, 0, 7, 0, (-7), (-7), (-7)] ((Just (-1)), (Just 1))
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [7, 1, 7, (-20), 7, 9, (-6), (-9), 5, (-8)] ((Just (-6)), (Just 1))
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [3, 2, (-9), (-8), (-7), (-10), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [2, 6, 1, 6, 2, (-9), (-6), (-3), (-5), (-5), (-9), (-6)] ((Just (-3)), (Just 1))
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [2, 4, 6, (-11), 4, 1, 3, (-5), 4, (-3), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [0, 5, 6, (-3), 7, (-9), (-4), 10, (-15), 6, 20, 20, (-3)] ((Just (-3)), (Just 5))
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [0, 3, 0, (-1), 2, 1, 2, (-2), 0, 0, 2, 0, 2, 2, 4, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [0, 2, (-1), (-1), 2, 0, 0, 1, (-3)] ((Just (-1)), (Just 1))
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [1, 2, 10, 3, (-8), 6, (-2), (-6), 6, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [(-20), 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20), (-20), 5] ((Just (-2)), (Just 5))
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [2, 4, 1, 6, (-8), (-8), (-9), (-6), (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [2, 4, 6, (-10), (-2), (-3)] ((Just (-2)), (Just 2))
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [1, 2, 10, 10, 3, 5, (-8), 5, (-2), (-6), 6, (-4)] ((Just (-2)), (Just 1))
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [9, (-20), 5, 10, (-5), 15, (-6), 11, 1, 11, (-8), (-2), 4, (-15), (-15)] ((Just (-2)), (Just 1))
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [(-20), 5, 10, (-5), 16, (-4), 15, (-8), (-8), (-2), (-15), (-5)] ((Just (-2)), (Just 5))
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [3, 2, 4, 6, (-8), 1, 6, (-3), (-5), 3, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [2, 2, 4, 6, (-8), 3, (-10), (-3), 15, 3, 3, 0, 3, 4, 4] ((Just (-3)), (Just 2))
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [0, (-1), 5, (-3), 7, (-9), 10, (-15), (-16), 2, (-16)] ((Just (-1)), (Just 2))
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [2, (-20), 5, (-6), 15, 6, 11, 3, 1, (-3), (-5), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [3, 2, 4, 6, (-8), (-10), 1, (-3), (-5), 3, 3, 0, 3, 2] ((Just (-3)), (Just 1))
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [0, (-2), 0, (-1), 5, (-3), 7, (-2)] ((Just (-1)), (Just 5))
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [(-2), (-4), (-6), (-4), (-10), 0, (-1), (-4)] ((Just (-1)), Nothing)
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [(-1), (-4), (-6), 16, (-4), (-10), 0, (-1), 0] ((Just (-1)), (Just 16))
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [2, 2, 6, (-8), 3, 0, (-3), 15, 3, 3, 0, 3, 4] ((Just (-3)), (Just 2))
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [3, 0, 2, 3, 6, (-8), 1, 6, (-3), (-5), 3, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [20, (-20), 5, (-20), 0] ((Just (-20)), (Just 5))
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [0, (-1), 5, (-3), (-9), 10, (-15)] ((Just (-1)), (Just 5))
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [1, 9, 2, 10, 10, 3, 5, (-8), 7, (-2), (-6), 6, (-4), 0, 1, (-2)] ((Just (-2)), (Just 1))
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [2, 7, 1, 3, (-5), 9, (-8), (-7), (-9), (-4), 5] ((Just (-4)), (Just 1))
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [(-2), (-4), (-6), (-4), (-10), (-8), 0, (-1), (-6), (-8)] ((Just (-1)), Nothing)
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [20, (-6), 16, (-4), (-10), 0, (-1), 16, (-4), (-1)] ((Just (-1)), (Just 16))
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [0, 0, (-1), 2, 1, 2, (-2), (-1), 0, 2, 1] ((Just (-1)), (Just 1))
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [0, 5, (-3), 7, (-9), 10, (-15), 7, 20] ((Just (-3)), (Just 5))
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [0, 2, (-1), (-1), 2, 0, 6, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [2, 11, 6, (-10), 1, (-3), (-5), 10, 1] ((Just (-3)), (Just 1))
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [20, 7, 5, 0] (Nothing, (Just 5))
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [0, 3, (-1), (-1), 2, 0, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [0, 5, 6, 7, 7, (-9), 10, (-15), (-8), 6, 20, 20, (-15)] ((Just (-8)), (Just 5))
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [(-1), 2, (-1), 2, (-4), 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [0, 2, (-1), (-1), 2, 1, 8, (-2), (-95), 15, 0, (-7), 2, 2, 0, 0, 0, (-7), 0, 7, 8, (-2)] ((Just (-1)), (Just 1))
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [(-2), (-3), (-6), 16, (-4), (-10), 0, (-1), (-4)] ((Just (-1)), (Just 16))
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [2, 4, (-8), (-8), (-10), (-2), 1, (-3), 6, (-2)] ((Just (-2)), (Just 1))
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [0, 5, 7, (-9), 10, (-15), 4, 7, 20] ((Just (-9)), (Just 4))
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [3, 2, 4, 6, 2, 7, (-10), 1, (-3), (-5), 3, (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [2, 4, 6, (-10), 1, (-3), 5, (-5), 2] ((Just (-3)), (Just 1))
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [0, 0, (-1), 2, 1, 2, (-2), 0, 3, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [2, 4, 6, (-8), (-7), (-10), 1, (-3), (-5), (-4), (-8), (-3), (-3)] ((Just (-3)), (Just 1))
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [(-2), (-4), (-4), (-10), (-8), 0, (-1), (-6)] ((Just (-1)), Nothing)
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [1, 2, 3, (-3), 5, (-8), 6, (-2), 16, 6, 1] ((Just (-2)), (Just 1))
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [0, (-4), 0, (-1), (-1), 2, (-2), (-16), 0, 2, 0, (-4)] ((Just (-1)), (Just 2))
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [0, 2, (-1), (-1), 2, 1, (-2), 0, 0, 8, 2, 0, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [0, 2, (-1), 2, (-2), 0, 0, 8, 2, 0, 2] ((Just (-1)), (Just 2))
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [(-20), (-20), 0, (-5), (-20), 15, 11, (-2), (-15), (-20), (-20), (-20)] ((Just (-2)), (Just 11))
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [0, (-1), 2, (-1), (-1), 2, 1, (-2), (-1), 0, 8, 2, 1, 0] ((Just (-1)), (Just 1))
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [0, 0, (-1), 9, 1, 2, (-2), 0, 3, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [3, 2, 6, (-8), (-8), (-7), 1, (-3), (-5), (-4), 3, (-10), (-8)] ((Just (-3)), (Just 1))
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [0, 2, (-1), (-1), 2, 1, 8, (-2), 0, (-7), (-1), 2, 2, 0, 0, 0, (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [(-20), 0, (-5), (-2), 5, 15, 11, (-2), (-15), (-20)] ((Just (-2)), (Just 5))
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [(-2), (-4), (-6), (-4), (-10), (-8), 0, (-1), (-8), (-8)] ((Just (-1)), Nothing)
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [2, 2, 4, 6, (-8), (-10), 1, (-3), 6] ((Just (-3)), (Just 1))
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [1, 5, (-5), (-4), 15, 11, (-8), (-2), (-15), (-20), 1] ((Just (-2)), (Just 1))
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [(-2), (-4), (-6), (-4), (-10), (-8), 0, (-1), (-8), (-8), (-8)] ((Just (-1)), Nothing)
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [0, (-1), (-1), 1, (-4), 8, (-2), 0, (-7), 2, 2, 0, 7, 0, 0, (-7), (-7), 1, (-7), 0] ((Just (-1)), (Just 1))
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [4, 1, 6, (-8), (-9), (-6), (-3), (-5)] ((Just (-3)), (Just 1))
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [0, 2, (-1), 2, (-2), 0, 0, 8, 2, 0, 2, 0] ((Just (-1)), (Just 2))
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [1, 2, 3, 5, (-1), 7, (-2), (-4), (-6)] ((Just (-1)), (Just 1))
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [1, 5, (-5), (-4), 15, 11, (-8), 10, (-2), (-15), (-20), (-15)] ((Just (-2)), (Just 1))
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [(-20), 5, 10, (-5), 15, 11, (-8), (-2), 4, 85, (-15)] ((Just (-2)), (Just 4))
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 [(-20), 5, 10, (-6), 15, 11, (-8), (-2), 4, (-15), (-20), 5] ((Just (-2)), (Just 4))
  putStrLn "ok 1005 HEP_OK_TOKEN"
  check 1006 [0, (-4), 0, (-1), (-1), 2, (-2), (-16), 0, 2, 0, (-4), (-4)] ((Just (-1)), (Just 2))
  putStrLn "ok 1006 HEP_OK_TOKEN"
  check 1007 [0, 0, (-1), (-95), 1, 2, (-2), 0, 3, 8, 2] ((Just (-1)), (Just 1))
  putStrLn "ok 1007 HEP_OK_TOKEN"
  check 1008 [(-20), 5, 10, (-5), (-4), 15, 11, (-8), (-5), (-15)] ((Just (-4)), (Just 5))
  putStrLn "ok 1008 HEP_OK_TOKEN"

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
