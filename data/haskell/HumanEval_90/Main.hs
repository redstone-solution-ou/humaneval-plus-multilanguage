module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Maybe Int -> IO ()
check c xs expected = do
  let result = nextSmallest xs
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [1, 2, 3, 4, 5] ((Just 2))
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [5, 1, 4, 3, 2] ((Just 2))
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [] Nothing
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 1] Nothing
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 1, 1, 1, 0] ((Just 1))
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [(-35), 34, 12, (-45)] ((Just (-35)))
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [1, 2, 3, 4, 5, 6] ((Just 2))
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [10, 8, 14, 9, 7, 15] ((Just 8))
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [(-5), (-3), (-2), (-8), (-1)] ((Just (-5)))
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [2, 2, 2, 2, 2, 2, 3, 3, 3, 3] ((Just 3))
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [4, 4, 4, 4, 4, 4, 4] Nothing
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [2, 2, 2, 3, 3, 3] ((Just 3))
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [5, 5, 5, 5, 1] ((Just 5))
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [7, 6, 5, 4] ((Just 5))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [0, 0, 0, 0, 1, 1, 1] ((Just 1))
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 4, 2, 6, 9, 0, (-1), (-5)] ((Just (-1)))
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [4, 15, 4, 4, 3, 4, 4, 4] ((Just 4))
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [7, 5, 4, 5] ((Just 5))
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [7, 6, 5, 4, 4] ((Just 5))
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2] ((Just 3))
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [1, 4, 2, 6, 9, 0, (-1), (-5), 1] ((Just (-1)))
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [5, 5, 5, (-5), 5, 1] ((Just 1))
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [4, 4, 4, 4, 4, 4, 4, 4] Nothing
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [2, 2, 1, 2, 2, 10, 2, 3, 3, 3, 3] ((Just 2))
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [4, 4, 4, 5, 4, 4, 4] ((Just 5))
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, 4, 10, 6, 9, 0, (-1), (-5), 1, (-1)] ((Just (-1)))
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 4, 2, 6, 9, 0, (-1), (-5), (-5)] ((Just (-1)))
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [4, 15, 4, 4, 3, 4, 4, 4, 4] ((Just 4))
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [5, 5, 2, 5, 5, 1, 5, 5] ((Just 2))
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [6, 5, 5, 5, 1] ((Just 5))
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [5, 5, 5, (-5), 5, 1, 1] ((Just 1))
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [5, 2, 5, 2, 5, 5, 5, 1, 5, 5] ((Just 2))
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [(-5), 5, 5, 5, (-5), 5, 1] ((Just 1))
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [9, 2, 2, 2, 3, 3, 3] ((Just 3))
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [7, (-2), 10, 4] ((Just 4))
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [10, 8, 14, 9, 15] ((Just 9))
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [13, 10, 8, 14, 9, 7] ((Just 8))
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [3, 1, 4, 2, 6, 9, 0, (-1), (-5), (-1)] ((Just (-1)))
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2, 2] ((Just 3))
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [7, 6, 5, 4, 8, 4] ((Just 5))
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [2, 2, 2, 2, 1, 1, 3, 3, 3, 3, 2, 2] ((Just 2))
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [5, 2, 5, 5, 14, 5, 5] ((Just 5))
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [10, 8, 14, 7, 9, 7, 15] ((Just 8))
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [2, 2, 2, 2, 3, 1, 1, 3, 3, 3, 3, 2, 2, 2] ((Just 2))
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [7, 15, 4, 4, 3, 4, 4, 4, 4] ((Just 4))
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [2, 6, 9, 0, (-1), (-5), (-5)] ((Just (-1)))
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [2, 2, 2, 2, 3, 1, 1, 3, 3, 3, 3, 2, 2, 2, 1] ((Just 2))
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [5, 2, 5, 2, 5, 5, 10, 5, 1, 5, 5] ((Just 2))
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [4, 4, 4, 4, 5, 4] ((Just 5))
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [6, 6, 5, 5, 5, 1] ((Just 5))
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [8, 14, 7, 9, 7, 15] ((Just 8))
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 2, 3] ((Just 3))
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [4, 4, 4, 4, 4, 5, 4, 4] ((Just 5))
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [10, 8, 14, 7, 9, 7, 7] ((Just 8))
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [7, 15, 4, 4, 3, 4, 4, 4, 4, 3, 15] ((Just 4))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [10, 8, 14, 9, 14] ((Just 9))
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [4, 4, 15, 4, 4, 5, 4] ((Just 5))
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [4, 4, 5, 10, 4, 4, 10] ((Just 5))
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 59 [8, 14, 7, 9, 7, 15, 7] ((Just 8))
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [6, 5, 5] ((Just 6))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 4, 2, 6, 9, 0, (-1), (-5), 9] ((Just (-1)))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [10, 8, 14, 9, 7, 10, 15] ((Just 8))
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [4, 4, 15, 4, 4, 5, 4, 4] ((Just 5))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [5, 5, 5, 5, (-5), 5, 1] ((Just 1))
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [2, 2, 2, 2, 2, 2, 3, 4, 3, 3, 3] ((Just 3))
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [10, 8, 14, 9, 7, 15, 9] ((Just 8))
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [15, 4, 4, 3, 4, 4, 4] ((Just 4))
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [2, 2, 2, 2, 3, 2, 1, 3, 3, 3, 3, 2, 2, 2, 1] ((Just 2))
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [1, 4, 2, 6, (-6), 9, (-5), 9, 9] ((Just (-5)))
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [7, 15, 4, 3, 4, 4, 4, 4, 3, 15] ((Just 4))
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [7, 6, 5, 4, 4, 7] ((Just 5))
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [7, 6, 5, 3, 4, 7] ((Just 4))
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 4, 2, 9, 0, (-1), (-5), (-5)] ((Just (-1)))
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [8, 14, 7, 7, 15, 7] ((Just 8))
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [7, 15, 4, 4, 4, 4, 4, 3, 15] ((Just 4))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [1, 4, 2, 8, 6, 9, 0, (-1), (-5)] ((Just (-1)))
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [(-5), 5, (-2), (-8), (-1)] ((Just (-5)))
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [10, 8, 14, 8, 7, 7, 9, 7, 7] ((Just 8))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [8, 14, 9, 7, 15, (-8)] ((Just 7))
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [5, 6, 9, 0, (-1), (-8), (-5), (-5)] ((Just (-5)))
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [7, 6, 4, 4] ((Just 6))
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [7, 6, 5, 3, 4, 7, 4] ((Just 4))
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [8, 10, 8, 14, 8, 9, 7, 15, 9] ((Just 8))
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 4, 2, 2, 6, 9, 0, (-1), (-5), (-5), (-5)] ((Just (-1)))
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [4, 4, (-1), 4, 4, 5, 4, 4] ((Just 4))
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [3, 1, 4, 2, 6, 0, (-1), (-5), (-1)] ((Just (-1)))
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [2, 2, 2, 3, 3, 2, 3, 3, 3, 3] ((Just 3))
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [6, 5, 5, 5, 1, 5] ((Just 5))
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [7, 6, 5, 4, 6, 7] ((Just 5))
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [8, 14, (-78), 7, 9, 7, 15, 7] ((Just 7))
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [2, 3, 2, 1, 2, 2, 10, 2, 3, 3, 3, 3] ((Just 2))
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 4, 2, 6, 9, 0, (-1), (-5), 1, 6] ((Just (-1)))
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [10, 8, 14, 10, 9, 7, 10, 15, 15] ((Just 8))
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [2, 6, 10, 0, (-1), (-5), (-5)] ((Just (-1)))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [7, 6, 5, 3, 7] ((Just 5))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [8, 10, 8, 14, 9, 7, 15] ((Just 8))
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [(-5), (-5), (-3), (-8), (-1)] ((Just (-5)))
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [4, 4, (-1), 4, 5, 5, 4, 4] ((Just 4))
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [(-8), 14, 6, 5, 3, 4, 7] ((Just 3))
  putStrLn "ok 99 HEP_OK_TOKEN"
  check 100 [10, 14, 7, 5, 10, 7, 9, 7, 7] ((Just 7))
  putStrLn "ok 100 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 101 [8, 14, (-78), 7, 9, 7, 15, 7, 7] ((Just 7))
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [1, 2, (-3), (-4), 5] ((Just (-3)))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 1, 1, 0, (-1), (-2), 2, 3] ((Just (-1)))
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [11, 15, 13, 16, 12, 14, 15] ((Just 12))
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [5, 3, 7, 8, 2, 1, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10)] ((Just (-9)))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23] ((Just 5))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [23, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1] ((Just 5))
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10)] ((Just (-8)))
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [11, 15, 13, 16, 12, 10, 14, 15] ((Just 11))
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [5, 3, 7, 8, (-80), 1, 9, (-1), (-10), 0] ((Just (-10)))
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 1, 1, 0, (-1), (-2), 16, 2, 3] ((Just (-1)))
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [1, 2, (-4)] ((Just 1))
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), 15, (-110), (-30), (-90)] ((Just (-100)))
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 23] ((Just 5))
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [23, 15, 13, 11, 9, 7, 5, 1] ((Just 5))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [5, 3, 7, (-80), 1, 9, (-1), (-10), 0] ((Just (-10)))
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [5, 3, 8, 2, 1, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [11, 15, 13, 13, 16, 12, 10, 14, 15] ((Just 11))
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 1, 1, (-1), (-2), 12, 2] ((Just (-1)))
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 2, 3, 4, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [11, 15, 13, 16, 12, 14, 15, 15] ((Just 12))
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [11, 15, 13, 13, 16, 12, 10, 14] ((Just 11))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [(-10), (-20), (-30), (-50), (-60), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [1, 1, 2, 1, 0, (-1), (-2), (-2), 16, 2, 3] ((Just (-1)))
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [(-10), (-20), (-30), (-30), (-61), (-70), (-80), (-90), (-100), 7, (-110)] ((Just (-100)))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), (-8), (-10), 2, 3] ((Just (-8)))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [11, 15, 13, 16, 12, 14, 15, 15, 15] ((Just 12))
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-6), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [5, 3, 8, 2, 1, 9, (-10), 0] ((Just 0))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13] ((Just 5))
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [5, 3, 7, 8, 8, (-6), 1, 9, (-1), (-10), 0, (-10), (-80)] ((Just (-10)))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [5, 3, 7, 8, 2, 1, 9, (-1), (-10), (-2), 0] ((Just (-2)))
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [(-10), (-20), (-30), (-30), (-61), (-69), (-80), (-90), (-100), 7, 4, (-110)] ((Just (-100)))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [(-10), (-30), (-30), (-61), (-69), (-80), (-9), (-90), (-100), 7, 4, (-110)] ((Just (-100)))
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 1, 1, (-1), (-2), 12, 2, 1] ((Just (-1)))
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [(-90), 11, 13, 16, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [(-90), 11, 13, 8, 14, 15] ((Just 8))
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [11, 15, 13, 16, 12, 10, 14, 15, 15] ((Just 11))
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 2, 0, 1, 1, (-1), (-2), 12, 2, 1] ((Just (-1)))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-4), (-3), (-4), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [1, 2, 0, 1, 1, (-1), (-2), 12, 10, 2, 1] ((Just (-1)))
  putStrLn "ok 149 HEP_OK_TOKEN"
  check 150 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-110), (-50)] ((Just (-100)))
  putStrLn "ok 150 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 151 [1, 2, 3, 4, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), 2] ((Just (-7)))
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [1, 2, (-3), (-4), 5, 1] ((Just (-3)))
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [15, 13, 16, 12, 14, 15, 15] ((Just 13))
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [(-10), (-20), (-30), (-30), (-61), (-69), (-80), (-90), (-100), 13, 4, (-110)] ((Just (-100)))
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [11, 15, 13, 13, 16, 12, 10, 1, 14, 15] ((Just 10))
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-110), (-50), (-10)] ((Just (-100)))
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [(-90), 11, 13, 20, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [11, 12, 13, 16, 19, 12, 14, 15] ((Just 12))
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 1, (-1), 1, (-1), (-2), 12, 2, 1, (-2)] ((Just (-1)))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [(-10), 6, (-20), (-30), 12, (-61), (-70), (-80), (-90), (-100), (-110), (-110)] ((Just (-100)))
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6] ((Just (-1)))
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [11, 15, 13, 16, 12, 14, 15, 15, 15, 13] ((Just 12))
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [11, 15, 13, (-9), 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 3, 3, (-6), 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [(-90), 11, 13, 20, 12, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [1, 1, 2, 1, 0, (-1), (-2), (-2), 16, 2] ((Just (-1)))
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [(-8), (-20), (-30), (-40), (-50), (-60), (-80), (-90), 12, (-100), (-9), (-110), (-50), (-10)] ((Just (-100)))
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [(-10), (-20), (-30), (-50), (-7), (-61), (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [23, 16, 13, 11, 9, 7, 5, 1, 11] ((Just 5))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [1, 1, 2, 1, 0, (-1), (-70), (-2), 16, 2, 3] ((Just (-2)))
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-90)] ((Just (-90)))
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [(-11), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-110), (-50), (-40)] ((Just (-100)))
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [1, 1, 1, (-1), 16, 2, 2, 3] ((Just 1))
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 5, (-50), 9, 11, 13, 15, 17, 19, 21, 10, 23] ((Just 1))
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-80), 74, (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1] ((Just (-1)))
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), (-60), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-2)))
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [(-30), 11, 13, 8, 14, 15] ((Just 8))
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-50)] ((Just (-90)))
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [(-90), 11, 13, 16, 12, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), (-60), 3, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-2)))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [(-10), (-20), (-51), (-69), (-30), (-40), (-50), 10, (-70), (-80), (-90), (-100), (-90)] ((Just (-90)))
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 2, 1, 0, (-1), (-2), (-2), 16, 2] ((Just (-1)))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [(-19), 15, 23, 13, 13, 16, 12, 10, 14, 15] ((Just 10))
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [(-90), 11, 13, (-20), 8, 21, 14, 15] ((Just (-20)))
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [(-10), (-20), (-30), 8, (-60), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [(-10), (-20), (-10), 13, 8, (-60), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [17, 11, 15, 13, 13, 17, 16, 12, 10, 14, 15] ((Just 11))
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [(-10), (-20), (-51), (-69), (-30), (-40), (-50), 10, (-70), (-80), (-90), (-100), (-90), (-50)] ((Just (-90)))
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [23, 16, 13, 11, 9, 7, 16, 1, 11] ((Just 7))
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [1, 2, 0, 1, 1, (-2), (-1), (-2), 12, 10, 2, 1] ((Just (-1)))
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [(-90), 11, 13, 20, 12, 14, 15, 15, 15, 14] ((Just 11))
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 2, 1, 1, (-1), 12, 10, 2, 1, 1] ((Just 1))
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [1, 5, (-50), 9, 11, 13, 15, 17, 19, 21, 10, 23, 11] ((Just 1))
  putStrLn "ok 199 HEP_OK_TOKEN"
  check 200 [11, 74, 13, 16, 13, 14, 15, 15, 15, 15] ((Just 13))
  putStrLn "ok 200 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 201 [1, 1, 1, 0, (-2), 2, 3] ((Just 0))
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [11, 15, 13, 16, 12, 10, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [(-10), (-20), (-51), (-69), (-30), (-40), (-50), 10, (-70), (-80), (-90), (-100), (-90), (-50), (-80)] ((Just (-90)))
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 9, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110), (-20), (-20)] ((Just (-100)))
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [2, 1, 2, (-3), (-4), 5] ((Just (-3)))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [(-90), 11, 13, 16, 15, 12, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [(-10), (-20), (-30), (-50), (-7), (-61), (-70), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [1, 1, (-1), 1, (-1), (-2), 12, 2, 1, (-2), 1] ((Just (-1)))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [(-90), 11, 13, 16, 12, 14, 15, 15, 15, (-90)] ((Just 11))
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [1, 1, 1, 0, 0, (-1), (-1), (-2), 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [(-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [1, 1, 0, (-1), 13, 3, 2, 3] ((Just 0))
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-2), (-3), (-4), (-5), (-8), (-6), (-7), (-8), (-10), 2, (-8), 3, 1] ((Just (-8)))
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [1, 2, 3, 4, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-10), (-69), (-110), (-10)] ((Just (-90)))
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10)] ((Just (-9)))
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [(-10), (-20), (-50), (-61), (-70), (-80), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6] ((Just (-1)))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 2, 3, 4, 5, (-3), 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-7), (-8), (-10), 2, (-7)] ((Just (-8)))
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [11, 15, 13, 16, 12, 14, 15, 15, 16, 15] ((Just 12))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [(-10), (-20), (-69), (-60), 19, (-60), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [(-10), (-20), (-30), 8, (-60), (-80), (-90), (-100), (-110), (-10), (-60)] ((Just (-100)))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [(-90), 11, 13, 14, 15, 14] ((Just 11))
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [11, 15, 13, 13, 16, 12, 10, 1, (-61), 14, 15] ((Just 1))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [(-10), (-20), (-30), (-50), (-60), (-80), (-90), (-100), (-110), (-50), (-10), (-30)] ((Just (-100)))
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [11, 15, 12, (-61), 16, 12, 53, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [11, 12, 13, 16, 19, 12, 14, 15, 15] ((Just 12))
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 5, (-50), 9, 11, 13, 15, 17, 19, 21, 10, 23, 11, 13] ((Just 1))
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [(-90), 11, 13, 16, 15, 12, 14, 53, 15, 15] ((Just 11))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [5, 3, 7, 8, (-1), 5, (-6), 0, 9, (-1), (-10), (-10), (-80)] ((Just (-10)))
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [(-10), (-51), 17, (-40), (-50), (-61), (-70), (-80), (-90), (-100), (-90)] ((Just (-90)))
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [5, 3, 8, 2, 1, 3, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [11, 12, 13, 16, 19, 12, 14, 15, 15, 16] ((Just 12))
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [5, 7, 9, 8, (-80), 1, 9, (-1), (-10), 0] ((Just (-10)))
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-2), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [5, 3, 7, 8, 1, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [1, 1, 2, (-4)] ((Just 1))
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1] ((Just (-1)))
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [5, 3, 8, 8, 1, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-80), (-110), (-50)] ((Just (-100)))
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [1, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), 8, (-8), (-10), 2, 3, (-10)] ((Just (-8)))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [(-10), (-20), (-30), 8, (-60), (-80), (-7), (-90), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [(-90), 11, 13, 20, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [5, 3, 8, 8, 1, 9, (-1), (-10), 0, 9] ((Just (-1)))
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [(-10), (-20), (-51), (-30), (-50), (-60), (-70), (-80), (-90), (-100), (-90)] ((Just (-90)))
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [11, 15, 13, 16, 12, 15, 14, 15] ((Just 12))
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [1, 22, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13] ((Just 5))
  putStrLn "ok 249 HEP_OK_TOKEN"
  check 250 [1, 2, 1, 0, (-1), (-2), (-2), 17, 2] ((Just (-1)))
  putStrLn "ok 250 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 251 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, (-1)] ((Just (-1)))
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [(-10), (-30), 8, (-60), (-80), (-7), (-90), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [(-90), 11, 13, 16, 12, 15, 15, 15] ((Just 11))
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [5, 3, 7, 8, 1, 9, (-1), 0] ((Just 0))
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [1, (-3), (-4), 5] ((Just (-3)))
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [15, 12, (-61), 16, 12, 53, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [11, 15, 13, 16, 12, 10, 14, 15, 15, 11, 15] ((Just 11))
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, (-8), 5] ((Just (-8)))
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [11, 15, 12, (-61), 16, 12, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [5, 3, 9, (-80), 1, 9, (-1), 0] ((Just (-1)))
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-20), (-2)] ((Just (-2)))
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-101), (-110), (-20), (-20)] ((Just (-101)))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 1] ((Just 5))
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [23, 16, 13, 11, 9, 7, 16, 1] ((Just 7))
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [5, 7, 9, 8, (-81), 2, 9, (-1), (-10), 0] ((Just (-10)))
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [(-10), (-20), (-51), (-50), (-60), (-70), (-80), (-90), (-100), (-90), (-20)] ((Just (-90)))
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-60), 3, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 7] ((Just (-2)))
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [(-90), 11, 13, 20, 14, 15, 15] ((Just 11))
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [11, 13, 16, 15, 12, 14, 15, 15, 15, 15, 14] ((Just 12))
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [23, 16, 14, 11, 9, 7, 16, 1, 11] ((Just 7))
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [11, 15, 13, 16, 12, 5, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [11, 15, 13, 14, 16, (-11), 12, 10, 14, 15] ((Just 10))
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [1, (-1), 1, (-1), (-2), 12, 2, 1, (-2)] ((Just (-1)))
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [(-10), (-30), 8, (-60), (-80), (-7), (-90), (-100), (-110), (-20), (-20)] ((Just (-100)))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), 2, (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [5, 3, 8, 2, 1, 9, (-10), 0, 5] ((Just 0))
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [(-90), 11, 13, 16, 12, 15, 15] ((Just 11))
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [(-10), (-20), (-30), 8, (-60), (-80), (-90), (-110), (-10), (-60)] ((Just (-90)))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [11, 15, 13, (-20), 14, 16, (-11), 12, 10, 14, 15] ((Just (-11)))
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [1, 2, 3, 3, 5, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), 2, (-6), (-7), (-8), (-10), 2, (-8), 10] ((Just (-8)))
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [(-10), (-20), (-30), (-30), (-61), (-69), (-80), (-90), (-100), 7, 4, 13] ((Just (-90)))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [23, 21, 19, 17, 15, 13, 5, 11, 9, 7, 5, 1, 5] ((Just 5))
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [1, 2, 3, 3, 5, 6, (-11), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, 1] ((Just (-10)))
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13] ((Just 7))
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), 15, (-110), (-30), (-90), (-50), (-110)] ((Just (-100)))
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [11, 15, 13, 16, 12, 14, 15, 16] ((Just 12))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [(-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10), (-51)] ((Just (-100)))
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [(-10), (-20), (-30), (-30), (-61), (-69), (-90), (-100), 7, 4, (-110)] ((Just (-100)))
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [(-5), 1, 2, 3, 3, 5, 6, (-11), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, 1] ((Just (-10)))
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-5), (-6), 3, (-7), (-8), (-9), (-10), (-8)] ((Just (-9)))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [11, 12, 13, 16, 19, 12, (-80), 15, 15, 15] ((Just 11))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [(-5), (-90), 11, 13, 16, (-3), 15, 12, 14, 15, 15, 15] ((Just (-5)))
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [1, 1, 1, (-1), 12, 2, 1] ((Just 1))
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [(-10), (-20), (-50), (-61), (-70), (-80), (-100), (-110), (-20), (-80)] ((Just (-100)))
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [1, 1, (-1), (-2), 12, 2, 1] ((Just (-1)))
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [(-90), 11, 13, 20, 12, 14, 15, 9] ((Just 9))
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [11, 15, 13, 16, 12, 10, 15, 15, 11, 16] ((Just 11))
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [1, 1, 1, (-1), 2, 12, 2, 1] ((Just 1))
  putStrLn "ok 299 HEP_OK_TOKEN"
  check 300 [1, 9, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 300 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 301 [(-10), (-20), (-30), 8, (-60), (-80), (-90), (-110), (-10)] ((Just (-90)))
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [15, 13, 16, (-70), 12, 14, 15, 15] ((Just 12))
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [5, 3, 7, 8, 2, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [(-90), 11, 13, (-20), 8, 21, 14, 15, 13] ((Just (-20)))
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [23, 16, 13, 11, 9, 7, 7, 5, 1, 11] ((Just 5))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [11, (-20), 15, 13, 16, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [(-5), 1, 3, 3, 5, 6, (-11), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, 1] ((Just (-10)))
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [0, (-60), 2, 0, (-1), (-2), 12, 2, 1, (-60)] ((Just (-2)))
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 2, 3, 3, (-6), 5, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-50), (-30)] ((Just (-90)))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [1, 1, 2, 1, 0, (-1), (-2), (-2), 16] ((Just (-1)))
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [0, (-60), 2, 0, 0, (-30), 12, 2, 1, (-60)] ((Just (-30)))
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [11, 15, 13, 16, 12, 14, 15, 15, 16, 15, 15] ((Just 12))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [23, 16, 13, 11, (-80), 7, 5, 1, 11] ((Just 1))
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [1, 2, 3, 5, 6, 7, 9, 10, (-1), (-2), (-4), (-3), (-4), (-6), (-7), (-8), (-10), 2, 2, 2] ((Just (-8)))
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [(-30), 11, 13, 8, 14, 0] ((Just 0))
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [11, 15, 12, (-61), 16, 23, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [14, (-100), (-90), 11, 13, 20, 14, 15, 15, 15, 15] ((Just (-90)))
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-80), 74, (-100), (-110), (-10), (-40)] ((Just (-100)))
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [11, 12, 13, 16, 19, 12, 13, 15, 15, 12] ((Just 12))
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [5, 3, 7, 8, (-10), 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [15, 13, 16, (-70), 12, 14, 15, 15, 15, 13] ((Just 12))
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [(-5), (-90), 11, 13, 16, (-3), 12, 14, 15, 15, 15] ((Just (-5)))
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [11, 15, 12, 15, (-61), 16, 23, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [1, 1, 1, 2, (-1), (-2), 12, 2, (-10)] ((Just (-2)))
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [(-2), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-6), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [(-90), 11, 13, 8, 17, (-81), 15] ((Just (-81)))
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [5, 3, 7, 8, 8, (-6), 1, 9, (-1), (-10), 0, (-10), (-80), 7] ((Just (-10)))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-2), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6] ((Just (-1)))
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [1, 2, 3, 3, (-6), 5, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [23, 21, 19, 17, 15, 13, 5, 11, 9, 8, 5, 1, 5, 15] ((Just 5))
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [11, 13, 13, 16, 12, 14] ((Just 12))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [1, 9, 2, 3, 2, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [(-20), (-30), (-50), (-60), (-20), (-80), (-90), (-100), (-50), (-30)] ((Just (-90)))
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [0, 2, (-3), (-4), 10, 2, (-61), 1] ((Just (-4)))
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [23, 16, 14, 11, 7, 16, 1, 11] ((Just 7))
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [(-2), 1, 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-6), (-3), (-4), (-5), (-6), (-7), (-8), (-9), 2] ((Just (-8)))
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [1, 1, (-1), (-2), 12, 13, 2, 1, 12] ((Just (-1)))
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [1, 1, 2, 2, (-4)] ((Just 1))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, 1, 1, 0, 0, (-1), (-1), (-2), 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3] ((Just (-1)))
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [15, 12, (-61), 16, 12, 53, 10, (-3), 15, 15, 15] ((Just (-3)))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [1, 1, 1, (-80), (-2), 2, 3] ((Just (-2)))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [1, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), 8, (-8), (-10), (-2), 2, 3, (-10)] ((Just (-8)))
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [(-10), (-20), (-30), (-30), (-61), (-69), (-90), (-100), 7, 4, (-110), (-90)] ((Just (-100)))
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [1, 1, 74, 1, 0, 0, (-1), (-1), 74, (-2), (-2), (-60), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-2)))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [(-10), (-20), (-31), (-30), (-61), (-69), (-90), (-100), 7, 4, (-110)] ((Just (-100)))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [11, 15, 13, 16, 12, 14, 15, 15, 15, 15] ((Just 12))
  putStrLn "ok 349 HEP_OK_TOKEN"
  check 350 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-20), (-8), (-10), (-4)] ((Just (-10)))
  putStrLn "ok 350 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 351 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-79), (-90), (-100), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [(-10), (-20), (-9), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 5, (-50), 9, 11, 13, 15, 17, 19, 21, 10, (-80), 11] ((Just (-50)))
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [11, 12, 13, 16, 19, 12, (-80), 15, 15, 15, 15] ((Just 11))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 1, 1, 0, (-1), (-2), 2, 3, (-2)] ((Just (-1)))
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [5, 9, (-80), 9, (-1), 0] ((Just (-1)))
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [5, 3, (-2), 2, 1, (-1), (-10), 0] ((Just (-2)))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [(-90), 11, 13, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [(-90), 11, 13, 13, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [(-10), (-20), (-30), 13, (-61), (-70), (-80), (-90), (-90), (-100), (-30)] ((Just (-90)))
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [(-90), 11, 13, 20, 12, 14, 8, 15, 9] ((Just 8))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [1, 2, 1, 0, (-1), (-2), (-2), 0, 16, 2] ((Just (-1)))
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [1, 1, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1] ((Just (-1)))
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [1, 1, 1, 0, 0, (-1), (-19), (-2), 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8] ((Just (-2)))
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [5, 3, 7, 8, 8, (-6), 1, (-5), 9, (-1), (-10), 0, (-10), (-80)] ((Just (-10)))
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [(-90), 11, 13, 16, 13, 14, 15, 15] ((Just 11))
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [11, 74, 13, 16, 15, 13, 14, 15, 15, 15, 15, 13] ((Just 13))
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [1, 5, (-50), 9, 11, (-50), 13, 15, 17, 19, 21, 10, 23, 9] ((Just 1))
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [11, 15, 13, 16, 12, 10, 14, 15, 15, 15, 16] ((Just 11))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [1, 2, 1, 0, (-1), (-2), (-2), 17, 2, (-2)] ((Just (-1)))
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, 3] ((Just (-8)))
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-11), (-8), (-10), 2, (-8), 5] ((Just (-10)))
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [(-30), 11, 13, (-51), 8, 14, 0, (-30)] ((Just (-30)))
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [(-10), (-20), (-50), (-61), (-70), (-80), (-100), (-110), (-20), (-70)] ((Just (-100)))
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [(-10), (-9), (-40), (-50), (-69), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [1, 1, (-1), 1, (-1), (-2), 12, 2, 1, (-2), 2] ((Just (-1)))
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 1, 2, 1, 0, (-1), (-70), (-2), 16, 2, 3, 1] ((Just (-2)))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [2, 1, 2, (-3), (-4), 5, 2] ((Just (-3)))
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [1, 2, 3, 4, 5, 5, 7, 9, 10, (-1), (-2), (-3), (-101), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-10)))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [11, 15, 12, 15, (-40), (-61), 16, 23, 14, 15, 15, 15] ((Just (-40)))
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [(-90), 11, 13, 12, 15, 15] ((Just 11))
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [1, 1, 74, 13, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1, 6] ((Just (-1)))
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [23, 15, 13, 11, 9, 7, 5, 1, 9] ((Just 5))
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [1, 1, 1, (-80), (-2), 2] ((Just (-2)))
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [11, 15, 13, 16, 12, 10, 15, 13, (-51), 15, 16] ((Just 10))
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [1, 2, 0, 1, 1, (-1), 12, 10, 2, 1] ((Just 0))
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [(-10), (-9), (-40), (-50), (-69), (-70), (-80), (-90), (-100), (-110), (-10), (-9)] ((Just (-100)))
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [(-90), 11, 13, 16, 15, 12, 14, 53, 15, 16] ((Just 11))
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [1, 1, 74, 1, 0, 0, (-1), (-1), 74, (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [(-10), (-20), (-30), (-30), (-61), (-69), (-91), (-100), 7, 4, (-110), (-90)] ((Just (-100)))
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [(-10), (-20), (-9), (-30), (-40), (-50), 22, (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 1, 2, (-4), (-4), 2] ((Just 1))
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [(-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-100), (-110), (-10), (-51)] ((Just (-100)))
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [(-10), (-20), (-30), (-50), (-60), (-70), (-79), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [(-30), 11, 1, 46, 8, 14, 0] ((Just 0))
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [(-90), 11, 13, 20, 15, 15] ((Just 11))
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [1, 5, (-50), 11, 13, 15, 17, 19, 10, 23, 11] ((Just 1))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [1, (-1), 1, (-1), 1, (-1), (-2), 12, 2, 1, (-2), 2] ((Just (-1)))
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [(-1), 1, 2, 1, (-2), 0, (-2), (-2), 0, 16, 2, 2] ((Just (-1)))
  putStrLn "ok 399 HEP_OK_TOKEN"
  check 400 [(-10), (-20), (-90), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-110), (-10), (-10)] ((Just (-90)))
  putStrLn "ok 400 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 401 [(-100), 1, 1, 0, 0, (-1), (-2), 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3] ((Just (-2)))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [2, 4, 5, 5, 7, 9, 10, (-1), (-2), (-3), (-101), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-10)))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [1, 1, 1, 0, 0, (-1), (-1), (-2), 2, 2, 3, 3, 4, 5, 5, 5, 7, 7, 8, 4] ((Just (-1)))
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [5, 3, 7, 8, 2, 1, 9, (-1), (-10), 0, (-1)] ((Just (-1)))
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, 3, 3, 5, 6, 7, 9, 10, (-2), (-3), (-5), (-6), (-7), (-8), (-10), 2, 3, (-10)] ((Just (-8)))
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [1, 9, 2, 3, 2, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 53, (-8), 1, (-7)] ((Just (-8)))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [(-90), 11, 13, 16, 15, 12, 14, 53, 15] ((Just 11))
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, 2, 3, 3, 5, 6, 7, 9, 10, 0, (-1), (-2), (-3), (-5), (-6), (-7), (-6), (-10), 2, 3] ((Just (-7)))
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [(-10), (-30), 8, (-60), (-80), (-7), 6, (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [1, 1, 1, 0, 0, (-1), (-1), (-2), 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3, 0] ((Just (-1)))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [1, 1, 2, (-4), 1] ((Just 1))
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 2, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), 2, (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [(-90), 11, 13, 16, 13, 14, 16, 15] ((Just 11))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [1, 2, 3, 5, 6, 7, 10, (-1), (-2), (-3), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [(-10), (-20), (-30), (-50), (-60), (-70), (-79), (-90), (-100)] ((Just (-90)))
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [5, 9, 8, (-80), 1, 9, (-1), (-10), 0] ((Just (-10)))
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [(-10), (-19), (-61), (-51), (-30), (-40), (-50), (-60), (-70), (-80), 74, (-100), (-110), (-10), (-40)] ((Just (-100)))
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [11, 15, 13, 16, 12, 10, 15, 13, (-51), 16] ((Just 10))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [(-90), 11, 13, (-20), 8, 17, 14, 15] ((Just (-20)))
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [(-10), (-20), (-10), 13, 8, (-60), (-80), (-90), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [(-10), (-40), (-50), (-69), (-70), (-80), (-90), (-100), (-110), (-9)] ((Just (-100)))
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 2, 3, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), 2, 19, (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 3, 4, 6, 7, 9, 10, (-1), (-2), (-3), (-4), (-5), (-7), (-8), (-10), 2] ((Just (-8)))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [11, 15, 12, (-61), 16, 12, 14, 15, 15, 15] ((Just 11))
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [(-10), (-20), (-50), (-61), (-70), (-80), (-69), (-90), (-100), (-110), (-20), (-90)] ((Just (-100)))
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [(-19), 15, 23, 13, 13, 74, 16, 12, 10, 14, 15, 14] ((Just 10))
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [(-5), (-90), 11, 13, 16, (-3), 15, 12, 15, 15, 15] ((Just (-5)))
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), 16, (-110), (-30), (-90)] ((Just (-100)))
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [11, 13, 13, 17, 12, 14] ((Just 12))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [5, 3, 8, 2, 1, (-5), (-1), (-10), 0, 1, 5] ((Just (-5)))
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [15, 12, (-61), 16, 12, 53, 10, 14, 15, 15, 15, 10] ((Just 10))
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-2), (-3), (-4), (-5), (-8), (-6), (-7), (-8), (-10), 2, (-8), (-9), 3, 1] ((Just (-9)))
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 1, 1, 0, 0, (-1), (-1), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [23, (-10), (-30), 8, (-60), (-80), (-7), (-90), (-100), (-110), (-20), (-20)] ((Just (-100)))
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [1, 2, (-3), (-31), 5, 1] ((Just (-3)))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [11, 15, 13, (-20), 14, 16, 15, 12, 10, 14, 15] ((Just 10))
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 1, 1] ((Just (-1)))
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [1, 1, 1, 0, (-1), 12, 2, 1] ((Just 0))
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [(-19), 15, 23, 2, 16, 12, 10, 14, 15] ((Just 2))
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [1, 1, (-1), 1, (-1), 3, (-2), 12, 2, 1, (-2), 1] ((Just (-1)))
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [(-1), (-20), (-9), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 1, 1, 0, 0, (-1), (-1), (-1), 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3] ((Just 0))
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [15, 12, (-61), 16, 12, 53, 10, (-3), 15, 1, 15, 15] ((Just (-3)))
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [11, 15, 13, 16, 12, 10, 14, 15, (-30), 15, 11, 15] ((Just 10))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [(-10), (-20), (-49), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-50), (-30)] ((Just (-90)))
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, (-40), 23, 13, 1] ((Just 1))
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [(-90), 11, 13, 16, 12, 15, 15, 15, 15] ((Just 11))
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [11, 12, 13, 16, 19, 12, 19, (-80), 15, 15, 15, 13, 13] ((Just 11))
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 5, (-6), (-50), 9, 11, 13, 15, 17, 19, 21, 23, 17] ((Just (-6)))
  putStrLn "ok 449 HEP_OK_TOKEN"
  check 450 [(-90), 11, 13, 16, 12, 14, 15, 15, 12] ((Just 11))
  putStrLn "ok 450 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 451 [1, 3, 3, 5, (-7), 7, 4, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [5, (-20), (-30), 8, (-60), (-80), (-90), (-110), (-10), (-60), 5] ((Just (-90)))
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [11, 13, 16, 15, 12, 14, 15, 15, 15, 15, 14, 12] ((Just 12))
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-50), (-30), (-10), (-50)] ((Just (-90)))
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [(-10), (-51), 17, (-40), (-50), (-61), (-70), (-80), (-90), (-100), (-90), (-61)] ((Just (-90)))
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [(-10), (-50), 17, (-40), (-50), (-61), (-70), (-80), (-90), (-100), (-90), (-90)] ((Just (-90)))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [11, (-101), 12, 13, 16, 19, 12, 13, 15, 15, 12] ((Just 11))
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [(-5), (-90), 11, 13, 16, (-3), 15, 12, 0, 15, 15, 15] ((Just (-5)))
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [(-69), 7, 9, (-81), 2, 9, (-1), (-10)] ((Just (-69)))
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [(-10), (-20), (-51), (-60), (-70), (-80), (-90), (-100), (-90), (-20)] ((Just (-90)))
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [(-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [(-10), (-20), (-51), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-2), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [(-100), 1, 1, 0, 0, (-1), (-2), 16, 2, 3, 3, 4, 5, 13, 5, 6, 7, 7, 8, 6, 3, 7] ((Just (-2)))
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [(-2), 1, (-9), 2, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-6), (-3), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-9)))
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [1, 2, 3, 4, 5, 6, 7, 0, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), 2] ((Just (-7)))
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [11, 15, 21, 13, 16, 12, 10, 14, 15, 15] ((Just 11))
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [(-10), (-20), (-51), (-60), (-70), (-90), (-100), (-90), (-20)] ((Just (-90)))
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [1, 2, 1, 0, (-1), (-2), (-2), 15, 2] ((Just (-1)))
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [11, 15, 13, 16, 12, 14, 15, 15, 15, 16] ((Just 12))
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110), (-20), (-80)] ((Just (-100)))
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [(-10), (-51), 17, (-40), (-11), (-50), (-61), (-70), (-80), (-90), (-100), (-90)] ((Just (-90)))
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [(-10), (-20), (-10), 8, (-60), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [(-81), 15, 13, 16, 12, 14, 15, 16] ((Just 12))
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [2, 1, 1, 1, (-3), (-4), 2] ((Just (-3)))
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-10), (-69), (-110), (-89), (-10)] ((Just (-90)))
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [11, 15, 13, 16, 12, 10, 21, 15, 15, 15, 16, 15] ((Just 11))
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), 8, (-8), (-10), 2, 3, (-10), (-5)] ((Just (-8)))
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [(-10), (-20), (-30), (-40), (-50), (-60), (-90), (-100), (-80), (-110), (-50)] ((Just (-100)))
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [(-90), 11, 15, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 15] ((Just 7))
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [(-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-100), (-110), (-10), (-51), (-80)] ((Just (-100)))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [1, 1, 1, 0, (-1), 12, 2, 1, 1] ((Just 0))
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 4, 5, 5, 5, 6, 7, 7, 8, 6] ((Just (-1)))
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [(-61), 11, (-101), 12, 13, 16, 19, 12, 13, 15, 15, 12] ((Just (-61)))
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [(-10), (-20), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-100), (-60), (-110), (-10), (-70), (-60)] ((Just (-100)))
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [(-10), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110), (-20), (-80), (-100)] ((Just (-100)))
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [1, 3, 3, 18, 5, (-7), 7, 9, 10, (-1), (-2), (-3), (-4), (-5), 2, 19, (-6), (-7), (-8), (-10), 2, (-8)] ((Just (-8)))
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [0, (-60), 2, 0, (-89), 0, (-30), 12, 2, 1, (-60)] ((Just (-60)))
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-90), (-100), (-110), (-70)] ((Just (-100)))
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [1, 1, 74, 1, 0, 0, (-1), (-1), 74, (-2), (-2), (-60), 2, 0, 3, 3, 5, 5, 5, 6, 7, 7, 8] ((Just (-2)))
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [15, 12, (-61), 16, 53, 10, (-3), 15, 1, 15, 53] ((Just (-3)))
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [(-69), 3, 9, (-81), 2, 9, (-1), (-10)] ((Just (-69)))
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [1, 1, 2, 1, 0, (-1), (-2), 15, 16, 2, 1] ((Just (-1)))
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [1, 1, 74, 1, 0, 0, (-1), (-1), 74, (-2), (-2), (-60), 2, 0, 3, 3, 5, 5, 5, 6, 7, 7, 8, 74] ((Just (-2)))
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [11, 15, 12, 21, (-61), 16, 12, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [2, 1, 1, 1, (-3), (-4), 2, (-3), (-3), (-3)] ((Just (-3)))
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [1, 1, 0, 74, 1, 0, 0, (-1), (-1), (-2), (-2), 2, (-70), 2, 3, 4, 5, 5, 5, 6, 7, 11, 8, 1] ((Just (-2)))
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [(-10), (-20), (-51), 4, (-69), (-30), (-40), (-50), 10, (-70), (-80), (-90), (-100), (-90), (-50)] ((Just (-90)))
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [(-10), 6, (-109), (-20), (-30), 12, (-61), (-70), (-80), (-90), (-100), (-110), (-110)] ((Just (-109)))
  putStrLn "ok 499 HEP_OK_TOKEN"
  check 500 [(-79), (-21), (-10), (-20), (-30), (-50), (-60), (-70), (-79), (-90), (-100), (-21)] ((Just (-90)))
  putStrLn "ok 500 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 501 [(-10), (-20), (-30), (-50), (-61), (-70), (-80), (-90), (-90), (-100), (-110), (-70), (-90)] ((Just (-100)))
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [5, 3, 7, 8, 8, (-6), 1, 9, (-1), (-10), 0, (-10), 1, (-80), 7, (-6)] ((Just (-10)))
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [5, 3, 7, 8, 2, 1, 9, 10, (-10), 0, (-1)] ((Just (-1)))
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [1, 2, 3, 3, 5, (-7), 7, 9, 10, (-2), (-3), (-4), (-5), (-8), (-6), (-7), (-8), (-10), (-7), 2, (-8), (-9), 3, 1, 9] ((Just (-9)))
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [1, 5, 7, 9, 11, 13, 22, 15, 17, 19, 21, 12, 23, 13, 0] ((Just 1))
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [(-51), (-10), (-20), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-52), (-10)] ((Just (-100)))
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [(-10), 6, (-109), (-20), (-30), 12, (-61), (-10), (-70), (-80), (-90), (-20), (-110), (-110)] ((Just (-109)))
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [14, (-100), (-90), 11, 13, 20, 14, 15, 15, 15] ((Just (-90)))
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [(-10), (-20), (-30), (-40), (-50), (-51), (-60), (-80), (-90), (-100), (-50), (-30)] ((Just (-90)))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [23, 15, 13, 9, 7, 5, 1, 9] ((Just 5))
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 5, 7, 9, 11, 13, 22, 15, 17, 17, 21, 23] ((Just 5))
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [(-11), (-20), (-50), (-61), (-70), (-80), (-90), (-100), (-110), (-20), (-20)] ((Just (-100)))
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [(-10), (-20), 14, (-10), 13, 8, (-60), (-80), (-90), (-100), (-110), (-20)] ((Just (-100)))
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [(-10), (-10), (-101), 8, (-60), (-80), (-90), (-100), 22] ((Just (-100)))
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [(-90), 11, (-70), 13, 14, 13, 14, 15, 15] ((Just (-70)))
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [(-10), (-20), (-60), (-70), (-90), (-100), (-90), (-20)] ((Just (-90)))
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [(-10), (-20), (-9), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-10), (-51)] ((Just (-100)))
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-100), 10, (-110), (-10), (-70)] ((Just (-100)))
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [(-8), (-20), (-30), (-40), (-50), (-60), (-80), (-90), 12, (-100), (-9), (-110), (-50), (-10), (-50)] ((Just (-100)))
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [5, 7, 9, 8, (-81), 2, 9, (-90), (-10), 0] ((Just (-81)))
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [1, 3, 3, 5, 6, 7, (-6), 9, 10, (-2), (-3), (-6), (-7), (-8), (-10), 2, 3, (-10)] ((Just (-8)))
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [(-90), 11, 13, (-90), 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [(-10), (-20), (-30), (-40), (-50), (-60), (-80), (-90), (-100), (-50), (-30), (-51), (-10), (-50)] ((Just (-90)))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [11, 15, (-61), 16, 12, 53, 10, 14, 15, 15, 15] ((Just 10))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 2, 3, 4, 5, 5, 7, 9, 10, (-1), (-2), (-3), (-2), (-101), (-4), (-5), (-6), (-7), (-8), (-10), 2] ((Just (-10)))
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [1, 3, 3, 5, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), 8, (-8), (-10), (-2), 2, 3, (-10), 6] ((Just (-8)))
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [11, 12, 13, 16, 19, 12, 14, 15, 16, 14, 16] ((Just 12))
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [11, 13, 16, 13, 14, 15, 15] ((Just 13))
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [1, 3, 3, 6, 7, 9, 10, (-1), (-2), (-3), (-5), (-6), (-7), 8, (-8), (-10), (-2), 2, 3, (-10)] ((Just (-8)))
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [(-10), (-20), (-5), 13, (-61), (-70), (-10), (-80), (-90), (-100), (-30), (-90)] ((Just (-90)))
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [(-10), (-20), (-30), 8, (-60), (-80), (-90), (-110), (-10), (-60), (-30)] ((Just (-90)))
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [(-10), (-19), 46, (-51), (-30), (-40), (-50), (-60), (-70), (-21), (-80), (-90), (-100), (-110), (-10)] ((Just (-100)))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [1, 1, 5, (-4), 1] ((Just 1))
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [(-9), (-10), (-40), (-50), (-69), (-70), (-80), (-90), (-100), (-110), (-9), (-40)] ((Just (-100)))
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [(-10), (-20), (-30), (-50), (-60), (-70), (-79), (-90), (-100), (-100)] ((Just (-90)))
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [1, 5, (-6), (-50), (-80), 11, 13, 15, 17, 19, 21, 23, 17] ((Just (-50)))
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [(-10), (-20), (-9), (-9), (-51), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-4), (-110), (-10), (-51)] ((Just (-90)))
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [15, 13, 16, (-70), (-109), 12, 14, 15, 15, 15] ((Just (-70)))
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [11, 12, 13, 16, 19, 12, (-80), 15, (-60), 15, 15, 15] ((Just (-60)))
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [1, 1, 1, (-1), 16, 2, 2, 3, 2] ((Just 1))
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [(-10), (-20), (-30), (-50), (-70), (-80), (-90), (-10), (-69), (-110), (-89), (-10)] ((Just (-90)))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 5, (-50), 9, 11, 13, 15, 3, 19, 21, 10, 23, 11, 13] ((Just 1))
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [5, 3, 7, 8, 8, (-6), 1, 9, (-1), (-10), (-10), 1, (-80), 7, (-6)] ((Just (-10)))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [(-5), (-3), (-10), (-7), (-20), (-15)] ((Just (-15)))
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [5] Nothing
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [3, 3, 3, 3, 3] Nothing
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1] Nothing
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [1, 1, 1, 1] Nothing
  putStrLn "ok 549 HEP_OK_TOKEN"
  check 550 [5, 4, 3, 2, 1] ((Just 2))
  putStrLn "ok 550 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 551 [(-1), (-2), (-3), (-4), (-5)] ((Just (-4)))
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [0, 0, 0, 0, 0] Nothing
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [0, 1, 1, 1, 1] ((Just 1))
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5] ((Just 2))
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [23, 21, 17, 15, 13, 11, 9, 7, 5, 1] ((Just 5))
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [23, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 11] ((Just 5))
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [(-10), (-20), (-30), (-40), (-50), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [(-20), 1, 1, 0, (-1), (-2), 2, 4] ((Just (-2)))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-7), (-8), (-9), (-10)] ((Just (-9)))
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [5, 3, 7, 8, (-30), 1, 9, 23, (-10), 0] ((Just (-10)))
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [1, 2, (-3), (-4), 5, (-3)] ((Just (-3)))
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [(-20), 1, 1, 0, (-2), (-1), (-2), 2, 4] ((Just (-2)))
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [5, 3, 7, 8, 2, 1, 9, (-1), 14, 0] ((Just 0))
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0] ((Just (-1)))
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [1, 2, 3, 4, 5, 6, 7, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-8)] ((Just (-9)))
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [(-80), 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8] ((Just (-50)))
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [11, (-4), 15, 13, 16, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [(-20), 1, 1, 1, (-2), (-1), (-2), 2] ((Just (-2)))
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [1, 0, 2, (-7), (-10), (-4), 5, (-3), 1] ((Just (-7)))
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11] ((Just 5))
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [(-20), 1, 1, 1, (-2), (-1), (-2), (-1), (-21), 2] ((Just (-20)))
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [(-4), 15, 13, 16, 12, 14, 15, 15, 15] ((Just 12))
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [23, 21, 19, 17, 15, 13, 11, 9, 6, 5, 1, 19] ((Just 5))
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), (-50), 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6] ((Just (-2)))
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 11, 11] ((Just 5))
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [5, 3, 3, 7, 8, 2, 1, 9, (-1), 14, 0] ((Just 0))
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [1, 2, 3, 4, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-8), 4] ((Just (-9)))
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [(-80), 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 7] ((Just (-50)))
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [1, 1, 1, 0, (-1), (-1), (-2), 2, (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [(-20), 1, 1, 1, (-2), (-1), (-2), (-1), (-21), 2, (-1), 1] ((Just (-20)))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [(-2), (-20), 2, 1, (-2), (-1), (-2), 2, (-2)] ((Just (-2)))
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [(-40), (-20), 2, 1, (-2), (-1), (-2), 2, (-2)] ((Just (-20)))
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [23, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5] ((Just 5))
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [23, 21, 17, 15, 13, 11, 9, 7, (-90), 1] ((Just 1))
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [5, 3, (-110), 8, (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [(-8), 2, (-3), (-4), (-3), 2] ((Just (-4)))
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [22, 21, 19, 17, 15, 13, 11, 9, 6, 5, 1, 19] ((Just 5))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [5, 3, (-110), 8, (-2), (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [23, 14, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5, 7] ((Just 5))
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [1, 5, 9, 13, 17, 19, 21, 23] ((Just 5))
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1] ((Just 5))
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [(-8), 3, (-3), (-4), (-3), 2] ((Just (-4)))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [3, 7, 8, 2, 1, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [5, 3, (-110), 8, 1, (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [23, 21, 19, 17, 15, 12, 11, 9, 7, (-2), 1, 11] ((Just 1))
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [(-8), 2, (-3), (-4), (-3), (-3), 2] ((Just (-4)))
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [1, 1, 0, (-1), (-2), 2, 3] ((Just (-1)))
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [5, 16, (-110), 3, 7, 2, 1, 9, (-1), 14, 0, 1] ((Just (-1)))
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [23, 2, 19, 17, 15, 12, 11, (-2), 9, 7, 5, 0, 11, 5] ((Just 0))
  putStrLn "ok 599 HEP_OK_TOKEN"
  check 600 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, 7] ((Just (-1)))
  putStrLn "ok 600 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 601 [(-10), (-20), (-30), (-40), (-50), (-109), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-109)))
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [(-4), (-20), 15, 13, 16, 12, 14, 15, 15, 15, 14] ((Just (-4)))
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [3, (-20), (-20), (-30), (-40), (-50), (-109), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-109)))
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [(-8), 3, (-3), (-4), (-3), (-3), 2, (-3)] ((Just (-4)))
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19] ((Just 5))
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [1, 2, (-4), 5, (-3)] ((Just (-3)))
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [(-8), 2, (-3), (-4), (-3), (-3), 2, 2] ((Just (-4)))
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [6, 3, 7, 8, 1, 9, (-1), (-10), 0, (-1)] ((Just (-1)))
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10)] ((Just (-9)))
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [(-8), 3, (-3), (-4), 2] ((Just (-4)))
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [(-80), 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 9, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 7] ((Just (-50)))
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [1, 2, 1, 0, (-1), (-2), 2, 3] ((Just (-1)))
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [(-8), 3, (-3), (-5), 2] ((Just (-5)))
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [1, 1, 0, 1, 0, (-1), (-2), 8, 3] ((Just (-1)))
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1, 1, 1, 0, (-1), (-1), (-2), 2, (-2), 2, (-80), 3, 4, 5, 5, 5, (-8), 6, 7, 7, 8] ((Just (-8)))
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [5, 3, 3, 7, 8, 2, 1, (-50), (-1), 14, 0] ((Just (-1)))
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [1, 2, 3, 22, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-8), 4] ((Just (-9)))
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [(-10), (-20), (-30), (-40), (-50), 21, (-70), (-50), (-90), (-100), (-110), (-80)] ((Just (-100)))
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [23, 2, 19, 17, 15, 12, 11, (-2), 9, 7, 5, 0, 11, 5, 7] ((Just 0))
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [(-20), 1, 1, 1, (-1), 2] ((Just (-1)))
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [5, 3, 7, 8, (-30), 1, 9, 23, (-10), 0, (-30)] ((Just (-10)))
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [(-80), 1, 1, 0, 0, (-1), (-1), (-30), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 4] ((Just (-50)))
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 1, 1, 0, (-1), (-2), 8, 3] ((Just (-1)))
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [(-20), 1, 1, 1, (-2), (-1), (-2), (-1), (-21), 2, 6, (-1), 1] ((Just (-20)))
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1, 2, 1, 0, (-1), (-2), 2, 3, (-1)] ((Just (-1)))
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [5, 3, (-110), 8, 1, (-30), 1, 9, 23, (-10), 16, 23] ((Just (-30)))
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [11, (-4), 15, 16, 12, 14, 15, 15] ((Just 11))
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [(-8), (-20), 3, (-3), (-4), 2, 3] ((Just (-8)))
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [(-40), (-20), 2, (-2), (-1), (-2), (-2), 2, (-2), (-2)] ((Just (-20)))
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [1, 5, 9, 13, 17, 19, 21, 23, 23] ((Just 5))
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-7), (-8), (-9), (-10), 9, (-6)] ((Just (-9)))
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [5, 3, 7, 8, (-10), 1, 9, 23, (-10), 0, (-30), 9] ((Just (-10)))
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), 2, 3, 3, 5, 5, 6, 7, 7, 8, 0] ((Just (-1)))
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [(-20), 1, 1, (-2), (-1), (-2), 2, 4] ((Just (-2)))
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [(-2), (-20), 2, 1, (-2), (-1), (-2), 2, (-2), (-2)] ((Just (-2)))
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [23, 21, 17, 15, 13, 11, 9, 7, (-90), 1, 17] ((Just 1))
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [5, 3, (-110), 7, (-2), (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [23, 21, 17, 15, 13, 11, 9, 7, (-90), 1, 17, 9] ((Just 1))
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [11, (-4), 15, 16, 12, (-7), 15, 15] ((Just (-4)))
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 5, 7, 9, 11, 13, 15, 17, 19, 21] ((Just 5))
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), (-50), 3, 3, 4, 5, 6, 5, 6, 7, 7, 8, 0, 6] ((Just (-2)))
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-40)] ((Just (-100)))
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [1, 1, 1, 0, (-1), (-2), 8, 3, (-1)] ((Just (-1)))
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [(-20), 1, 1, 1, (-1), 2, 2] ((Just (-1)))
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [1, 2, 1, 0, (-1), (-2), 2, 3, (-1), 2] ((Just (-1)))
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [1, 1, 0, 1, (-1), (-2), 8, 3] ((Just (-1)))
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [1, 1, 1, (-2), (-1), (-2), (-1), (-21), 2] ((Just (-2)))
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [1, 2, 3, 22, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), (-8), 4, (-10)] ((Just (-8)))
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [5, 3, 8, 2, 1, 10, (-1), (-10), 0, 10] ((Just (-1)))
  putStrLn "ok 649 HEP_OK_TOKEN"
  check 650 [1, 5, 9, 13, 17, 19, 21, 23, 23, 17] ((Just 5))
  putStrLn "ok 650 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 651 [1, 10, 13, 17, 19, 21, 17] ((Just 10))
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 2, (-3), (-4), 5, (-3), 5, 1] ((Just (-3)))
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [(-10), (-20), 21, (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-40)] ((Just (-100)))
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [(-80), 1, 1, 0, 0, (-1), (-1), (-30), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 4, 5] ((Just (-50)))
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [(-10), (-20), (-30), (-40), (-100), (-50), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-100)))
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [(-20), 1, 1, 1, 0, (-2), (-1), (-2), 2, 4] ((Just (-2)))
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [(-10), (-20), (-30), (-40), (-50), 21, (-70), (-50), (-90), (-100), (-110), (-80), (-100)] ((Just (-100)))
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [5, 3, 7, 7, 2, 9, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-50), (-90), (-100), (-110), (-30)] ((Just (-100)))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [(-20), 1, 1, (-2), (-1), (-2), 2, 4, (-20)] ((Just (-2)))
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [2, 5, 3, (-110), 8, 1, (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [(-3), (-8), 2, (-3), (-4), (-3), 2] ((Just (-4)))
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [(-80), 1, 1, 0, 0, (-1), (-29), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8] ((Just (-50)))
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [(-6), 1, (-5), 5, 9, 13, 17, (-80), 21, 23, 23] ((Just (-6)))
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, 21, 15] ((Just 5))
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-50), (-90), (-100), (-110), (-30), (-40)] ((Just (-100)))
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [(-20), 2, 1, 1, 1, (-1), 2, 2] ((Just (-1)))
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [(-4), (-20), 15, 13, 16, 12, 14, 15, 15, 15, 14, 14] ((Just (-4)))
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [(-2), (-20), 2, 1, (-1), (-2), 2, (-2)] ((Just (-2)))
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [(-4), 15, 13, 16, 12, (-1), 15, 14, 15, 15, 15] ((Just (-1)))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [(-10), (-20), (-30), (-40), 2, (-91), (-109), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-109)))
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, (-2)] ((Just (-1)))
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [5, 3, 7, 8, (-10), 1, 9, 23, (-10), 0, (-30), 19] ((Just (-10)))
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [(-8), 3, (-3), (-4), (-3), (-3), 2, (-3), 2] ((Just (-4)))
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [23, 21, 19, 15, 13, 11, 9, 7, 4, 1, 11] ((Just 4))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [(-8), 3, (-3), (-5), 2, 2] ((Just (-5)))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [(-20), 1, 1, 0, 0, (-1), (-2), 2] ((Just (-2)))
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [(-109), 23, 21, 17, 15, 13, 11, 9, 7, (-90), 1, 17, 9] ((Just (-90)))
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [(-8), (-10), (-3), (-4), (-3), (-3), (-4)] ((Just (-8)))
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [1, 5, 7, 8, 11, 13, 15, 17, 19, 21, 23, 21] ((Just 5))
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 0] ((Just (-1)))
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [(-10), (-20), (-30), (-40), (-50), (-80), (-90), (-91), (-110)] ((Just (-91)))
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [(-4), 17, (-20), 15, 13, 16, 12, 14, 15, 15, 15, 14, 14] ((Just (-4)))
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [(-4), (-20), 15, 13, 16, 12, 13, 15, 15, 15, 14, (-20)] ((Just (-4)))
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [0, 1, 2, 1, 0, (-1), (-1), 2, 3] ((Just 0))
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [5, 3, 7, 8, (-30), 1, 9, 23, (-10), 0, 23] ((Just (-10)))
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [1, 1, 1, 15, (-1), (-2), (-1), (-21), 2] ((Just (-2)))
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [23, 2, 19, 17, 15, 12, 11, (-2), 9, 7, 5, 0, 11, 5, 7, 5] ((Just 0))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [(-8), 1, (-3), (-4), (-3), (-3), 2] ((Just (-4)))
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [(-20), 1, 1, 1, (-2), (-1), (-2), 2, (-1), (-21), 2, 6, (-1), 1] ((Just (-20)))
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [22, 21, 19, 17, 15, 13, 11, 9, 5, 1, 19] ((Just 5))
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [1, 2, (-3), (-4), 5, (-3), 5, 1, (-3)] ((Just (-3)))
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-90)] ((Just (-100)))
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [5, 3, 7, 7, 2, (-100), 9, (-1), (-10), 5, 0] ((Just (-10)))
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [2, 5, 3, (-110), 8, 1, 1, 9, 23, (-10), 0, 23] ((Just (-10)))
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [5, 3, 7, 8, (-10), 1, 9, 23, (-11), 0, (-30), 9] ((Just (-11)))
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [23, 4, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 11] ((Just 4))
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [(-61), (-10), (-20), 21, (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-40)] ((Just (-100)))
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [1, 1, 0, (-1), (-2), (-31), 2, 3, (-1), (-2)] ((Just (-2)))
  putStrLn "ok 699 HEP_OK_TOKEN"
  check 700 [2, 0, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10)] ((Just (-9)))
  putStrLn "ok 700 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 701 [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, 21] ((Just 5))
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [1, 2, 1, 0, (-1), (-2), 2, 3, 2] ((Just (-1)))
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [5, 3, 21, 7, 7, 9, (-10), 5, 0] ((Just 0))
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, (-31), 21, 15] ((Just 1))
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [(-20), (-30), (-40), (-50), (-109), 21, (-70), (-80), (-90), (-100), (-110), (-90)] ((Just (-109)))
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [23, 21, 19, 17, 16, 13, 11, 9, 5, 1, 11, 19] ((Just 5))
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [5, 3, (-110), (-1), (-30), 0, 9, 23, (-10), 0, 23, 5] ((Just (-30)))
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [1, 23, 1, 15, (-1), (-2), (-1), (-21), 2] ((Just (-2)))
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-110), (-80), (-90), (-100), (-110), (-90), (-90)] ((Just (-100)))
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [(-8), 0, (-3), (-5), 2] ((Just (-5)))
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [23, 21, 17, 15, 13, 11, 9, 7, 5, 1, 13] ((Just 5))
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [(-4), 15, 13, 16, 12, 14, 15, 15] ((Just 12))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [5, 3, 7, 8, (-10), 1, 9, 23, (-10), 0, (-30)] ((Just (-10)))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [1, (-8), 3, 22, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-10), (-8), 4, (-10)] ((Just (-8)))
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [6, 3, 8, 1, 9, (-1), (-10), 0, (-1), 8] ((Just (-1)))
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [(-80), 1, 1, 0, 0, (-1), (-1), (-30), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 5] ((Just (-50)))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [2, 0, 3, 4, 5, 6, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), 6] ((Just (-9)))
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [(-109), 23, 21, 17, 15, 13, 11, 9, (-109), 7, (-90), 1, 17, 9] ((Just (-90)))
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [6, 3, 8, 1, 9, (-1), (-10), (-10), 0, 0, 8] ((Just (-1)))
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [22, (-11), 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, (-31), 21, 15, 19] ((Just (-11)))
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-8), 3, (-5), 2] ((Just (-5)))
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [23, 4, 21, (-100), 17, 15, 13, 11, 9, 7, 5, 1, 11] ((Just 1))
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [(-20), 1, 1, 1, (-2), (-21), (-2), (-1), (-21), 2, 2] ((Just (-20)))
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [23, 4, 21, 19, 17, 13, 11, 9, 7, 1, 11] ((Just 4))
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [5, 3, 8, 2, 1, (-50), (-1), 14, 0] ((Just (-1)))
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [1, 2, 0, (-2), 2, 17] ((Just 0))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [1, 1, 1, 0, (-1), (-2), 17, 8, 3] ((Just (-1)))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [(-5), (-8), (-20), 3, (-3), (-4), (-11), 3] ((Just (-11)))
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, (-2), 2] ((Just (-1)))
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [6, 3, 7, 8, 9, (-1), (-10), 0, (-1)] ((Just (-1)))
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [5, 3, 8, 2, 1, (-1), 14, 0] ((Just 0))
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [2, (-8), 3, (-5), 2] ((Just (-5)))
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [24, 21, 19, 17, 15, 12, 11, 9, 7, 5, 1, 11, 5] ((Just 5))
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [(-40), (-20), 2, (-2), (-1), (-1), (-2), 2, (-2), (-2)] ((Just (-20)))
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [11, (-4), 15, 23, 16, 12, 14, 15, (-3), 15] ((Just (-3)))
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [(-10), (-20), (-40), 2, (-91), (-109), 21, (-70), (-80), (-90), (-100), (-110), (-109)] ((Just (-109)))
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [(-4), 15, 13, 16, 14, 12, 14, 15, 15] ((Just 12))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [1, 7, 9, 11, 13, 15, 17, 19, 21, 23] ((Just 7))
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-4)] ((Just (-9)))
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [22, 21, 19, 17, 15, 13, 11, 9, 5, 5, 1, 19] ((Just 5))
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [6, 3, 1, 9, (-1), (-10), 0, (-1), 8] ((Just (-1)))
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [(-8), 2, (-3), (-4), (-3), 2, (-3)] ((Just (-4)))
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8, (-2), 2, (-2)] ((Just (-1)))
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [(-40), (-20), 2, (-2), (-1), (-2), (-2), 2, (-2), (-2), (-2)] ((Just (-20)))
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [23, 21, 19, 13, 11, 9, 7, 4, 1, 11] ((Just 4))
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [1, 2, (-3), (-4), 5, (-2)] ((Just (-3)))
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [23, 17, 15, 13, 11, 9, 7, (-90), 1] ((Just 1))
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [1, 2, 3, 4, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-9), (-10), (-8), 4, (-9)] ((Just (-9)))
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-1)] ((Just (-9)))
  putStrLn "ok 749 HEP_OK_TOKEN"
  check 750 [(-20), 1, 1, (-2), (-1), (-2), 1, 4] ((Just (-2)))
  putStrLn "ok 750 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 751 [11, (-4), 4, 16, (-7), 15, 15] ((Just (-4)))
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [(-8), (-10), (-3), (-4), (-4), (-3), (-3), (-4)] ((Just (-8)))
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [5, 3, 7, 8, (-10), 0, 1, 9, 23, (-10), 0, 6, (-30)] ((Just (-10)))
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [22, (-11), 19, 17, 15, 13, 9, 9, 6, 5, 1, 13, 19, (-31), 21, 15, 19] ((Just (-11)))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [5, (-10), (-20), (-30), (-40), 2, (-91), (-109), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-109)))
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [22, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 19, (-31), 21, 15] ((Just 1))
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 758 [2, 3, 4, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-9), (-10), (-8), 23, 4, (-9)] ((Just (-9)))
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [23, 21, 19, 17, 15, 13, 9, (-1), 6, 6, 1, 19, (-31), 21, 15] ((Just (-1)))
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [(-20), 2, 3, 22, 5, 6, 8, 22, (-1), (-2), (-3), (-4), (-5), (-6), (-8), (-10), (-8), 4, (-10)] ((Just (-10)))
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [23, 2, (-90), 17, 15, 12, 11, (-2), 9, 7, 5, (-80), 0, 11, 5, 7, 17] ((Just (-80)))
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [5, 3, (-110), (-1), (-30), 0, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [5, 3, 21, 7, 7, 9, 5, 0] ((Just 3))
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [1, 2, 3, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-5), 14, (-6), (-7), (-7), (-8), (-9), (-10), 9, (-6), (-5)] ((Just (-9)))
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [(-10), (-20), (-30), (-40), (-60), (-70), (-80), (-90), (-100), (-110), (-90)] ((Just (-100)))
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [5, (-110), 8, (-2), (-30), 1, 9, 23, (-10), 0, 23] ((Just (-30)))
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-8)] ((Just (-9)))
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [2, 5, 3, (-110), 8, 1, 1, 9, (-91), (-10), 0, 23] ((Just (-91)))
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [11, (-4), 15, 13, 16, 12, 14, 15] ((Just 11))
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [(-20), (-30), (-40), (-50), (-109), 21, (-70), (-80), (-90), (-100), (-110), (-90), (-70)] ((Just (-109)))
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [1, 5, 22, 9, 13, 17, 19, 21, 23, 23] ((Just 5))
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [1, 20, 1, 0, 1, (-1), (-2), 8, 4] ((Just (-1)))
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [(-80), 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-50), 8, 7, (-1)] ((Just (-50)))
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [21, 19, 17, 15, 13, 11, 9, 5, 1, 19] ((Just 5))
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [(-10), (-20), (-30), (-40), (-50), 21, (-50), (-90), (-100), (-110), (-80), 21] ((Just (-100)))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [(-10), (-20), (-30), (-40), (-50), 21, (-50), (-90), (-100), (-110), (-80), 21, (-50)] ((Just (-100)))
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 1, 1, 0, (-1), (-2), 8, 3, (-1), (-1)] ((Just (-1)))
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 1] ((Just 5))
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [(-10), (-20), (-30), (-40), (-50), (-90), (-21), (-91), (-110)] ((Just (-91)))
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [1, 1, 1, 0, (-1), (-2), 17, 8, 11] ((Just (-1)))
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), 0, (-8), (-9), (-10), (-8)] ((Just (-9)))
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [20, 2, 1, 0, (-1), (-2), 2, 3, (-1)] ((Just (-1)))
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [23, 2, (-90), 17, 15, 12, 11, (-2), 9, 7, 5, (-80), 0, 7, 17, 2] ((Just (-80)))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [23, 19, 21, 17, 15, 13, 11, 9, 7, (-90), 1, (-1)] ((Just (-1)))
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [(-80), 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, (-81), 8] ((Just (-80)))
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [23, 21, 19, 17, 15, 13, 9, 9, 6, 5, 1, 21, 15] ((Just 5))
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [(-60), (-20), 1, 1, 1, (-2), (-1), (-2), (-1), (-21), 2, (-1), 1] ((Just (-21)))
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [23, 21, 19, 17, 15, 12, 11, 9, 7, (-109), 1, 11] ((Just 1))
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [(-5), 1, 1, 2, (-4), 5, (-3)] ((Just (-4)))
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [23, 21, 19, 17, 15, 12, 11, 8, 9, 7, 5, 1, 11, 5] ((Just 5))
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [23, 2, (-90), 17, 15, 12, 11, (-2), 9, 7, 5, (-80), 0, 11, 5, 7, 17, 12, (-90)] ((Just (-80)))
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [1, 2, 1, 0, (-1), (-2), 2, 3, (-1), 2, (-2)] ((Just (-1)))
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [23, 21, 19, 17, (-29), 13, 9, 9, 6, 5, 1, 19, 21] ((Just 1))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [(-10), (-5), (-30), (-40), 2, (-91), (-109), 21, (-70), (-80), (-90), (-100), (-110)] ((Just (-109)))
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [6, 3, 7, 8, 9, (-1), (-10), 1, (-1)] ((Just (-1)))
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [0, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 5, 6, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [1, 9, 3, 4, 5, 6, 8, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-9), (-10), (-8), 4, (-9)] ((Just (-9)))
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [5, 3, 21, 7, 7, 9, (-10), 5, 0, 9] ((Just 0))
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [5, 3, 7, 8, (-30), 1, 9, 23, (-10), 0, 0, (-30), 7] ((Just (-10)))
  putStrLn "ok 799 HEP_OK_TOKEN"
  check 800 [23, 21, 19, 15, 13, 11, 9, 7, 4, 1, 11, 11] ((Just 4))
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [1, 5, 9, 13, 11, 17, 19, 21, 23] ((Just 5))
  putStrLn "ok 801 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 802 [5, 3, 9, 2, 1, 10, (-1), (-10), 0, 10] ((Just (-1)))
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [23, 21, 19, 17, 16, 11, 9, 5, 1, 11, 19] ((Just 5))
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-9), (-5), (-3), (-4), (-5), (-6), (-7), (-8), (-9), (-10), (-1)] ((Just (-9)))
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [1, 1, 1, 0, 0, (-1), (-1), (-3), 3, (-2), (-50), 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6] ((Just (-3)))
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [13, 21, 19, 17, 16, 11, 9, 5, 1, 11, 13, 2, 19] ((Just 2))
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 1, 1, 0, 0, (-1), (-1), (-2), 3, (-2), (-50), 3, 3, 4, 5, 5, 6, 7, 7, 8, 0, 6, 1] ((Just (-2)))
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [1, 2, 1, 0, (-1), (-2), 3, 3, (-1), (-60), (-1), 2, (-2)] ((Just (-2)))
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [11, 14, 13, 16, 12, 14, 15] ((Just 12))
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [(-10), (-20), 21, (-40), (-50), (-60), (-70), (-80), (-90), (-100), (-110), (-90), (-40)] ((Just (-100)))
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [1, 2, 1, 0, (-1), (-2), (-81), 3, (-1)] ((Just (-2)))
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [1, 2, 3, 4, 5, 6, 7, 8, (-20), 10, (-1), (-2), (-9), (-3), (-4), (-5), (-6), 0, (-8), (-9), (-10), (-8)] ((Just (-10)))
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [1, 1, 1, 0, (-1), (-1), (-2), 2, (-2), 2, 3, 3, 4, 5, 5, 5, 7, 7, 8] ((Just (-1)))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-90), (-91), (-100), (-110), (-90)] ((Just (-100)))
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [(-10), (-20), (-30), (-40), (-50), 21, (-70), (-50), (-90), (-100), (-110), (-80), (-100), (-40)] ((Just (-100)))
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [(-10), (-20), (-30), (-40), (-50), (-60), (-70), (-80), (-1), (-90), (-100), (-110), (-40)] ((Just (-100)))
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [5, 3, 7, 8, 2, 1, (-1), (-10), 0] ((Just (-1)))
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [23, 21, 17, 15, 13, 11, 9, 7, 5, 8, 1, 13, 9] ((Just 5))
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [(-8), 3, (-3), (-5), (-3)] ((Just (-5)))
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-1), (-2), (-3), (-4), (-5), (-6), (-7), (-7), (-8), (-9), (-10), (-7)] ((Just (-9)))
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [(-8), (-100), (-10), (-3), (-4), (-4), (-3), (-3), (-4)] ((Just (-10)))
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [(-10), (-20), (-30), (-51), (-40), (-50), (-80), (-91), (-110)] ((Just (-91)))
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [1, 1, 1, 0, 0, (-1), (-1), (-2), (-2), 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 7] ((Just (-1)))
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [1, 1, 1, (-2), (-30), (-1), (-2), (-1), (-21), 2, 1] ((Just (-21)))
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [1, 5, 9, 13, 17, 19, 23, 23] ((Just 5))
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [23, 17, 21, 19, 17, 15, 13, 11, 9, 7, 5, 1, 7] ((Just 5))
  putStrLn "ok 826 HEP_OK_TOKEN"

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
  putStrLn "OK"
