module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Bool -> IO ()
check c xs expected = do
  let result = triplesSumToZero xs
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [1, 3, 5, 0] False
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 3, 5, (-1)] False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, 3, (-2), 1] True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, 2, 3, 7] False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [1, 2, 5, 7] False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [2, 4, (-5), 3, 9, 7] True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [1] False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 3, 5, (-100)] False
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [100, 3, 5, (-100)] False
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [0, 0, 0] True
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 1, (-2), (-2)] True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [2, 3, (-5), 0, 1, (-1)] True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [5, (-5), 10, 0, (-10)] True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [1, 2, (-3), (-4), 5, 6] True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [1, 1, 1, (-2), (-2), (-2)] True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 2, 3, (-6), 7, 0, (-1)] True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [1, (-1), 0, 0, 2, (-2)] True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [10, (-20), 30, (-40), 50, (-60)] True
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [1, 2, 3, 4, 5, (-9)] True
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [0, 1, 0, 0] True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [1, 2, 3, (-6), 7, (-1)] True
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [(-2), (-2)] False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [5, (-5), (-60), 0, (-10)] True
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [(-2), (-1)] False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [2, 3, (-5), 0, 4, 1, (-1)] True
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [1, (-2), (-4)] False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [(-2)] False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [10, (-20), 30, (-40), 50, 30, (-60)] True
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [1, 3, (-5), 1, (-1), 2] True
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [1, 2, 3, (-6), 7, 0, (-6), (-1)] True
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, (-2), (-2), 1] True
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [2, 3, (-10), (-5), 0, 4, 1, (-1)] True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [(-1), (-2), 1] False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [1, 2, 3, 4, 5, 2, 4] False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 1, 2, 3, 4, 5, (-9), 1] True
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 1, 2, 3, 4, 5, (-9), 1, 1] True
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [1, 2, 3, 7, (-1)] False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [1, 2, 3, (-6), 7, 0, (-1), 2] True
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [1, 2, 3, 4, 5, 4] False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [5] False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [2, 3, 7, 1] False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 1, 2, 3, 4, 5, (-9), 1, 1, 1] True
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [1, 2, 3, (-6), 4, 7, 0, (-1), 2] True
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [1, 2, 4, 5, (-9), 3] True
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [2, 3, (-10), (-5), 1, 4, 1, (-1)] True
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [7, (-2), (-4)] False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [(-2), (-10), 0, (-2)] False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [5, 5, 5] False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [1, 1, 3, 4, 5, (-9), 1, 1] True
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [1, 1, (-2), 0, (-2)] True
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [10, (-20), 30, (-20), 6, (-40), 50, (-60), (-60), 10] True
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [(-2), 30, 0, (-2)] False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [1, 2, 3, (-6), 7, 0, (-6), (-1), 7] True
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 2, 3, (-6), 7, 0, (-6), (-1), 7, 1] True
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [1, 1, 2, 3, 4, 4, (-9), 1] False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [2, 3, (-10), (-5), 1, 4, 1, (-1), 3] True
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1, 2, 3, 4, 5, 2, 4, 5, 5] False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [1, 1, (-1), 1, (-2)] True
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [1, 2, 3, (-6), 7, 0, 6, (-1), 2] True
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [10, (-20), 30, (-20), 6, (-40), 50, (-60), 10, (-40)] True
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [1, 1, (-2), (-3)] True
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [1, 2, 3, 4, (-9), 4, 2] False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [1, 1, 1, (-2), (-2), (-2), 1] True
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 2, 3, (-6), 7, 0, (-6), (-1), 7, 1, (-1), (-6)] True
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [(-2), 1, 2, 3, 4, 5, (-9), 1] True
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [1, 2, 3, (-6), 0, (-1)] True
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [(-1), (-2), 1, 1] True
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [1, 2, (-3), (-4), 6, 6] True
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [2, 3, 7, 7, 1] False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [10, (-20), 30, (-40), 50, (-60), 30] True
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [1, 2, 3, (-6), 7, 0, (-1), 2, 1] True
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [2, 3, (-6), 0, 0] False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [1, 2, (-3), 2, 6, 6] True
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 2, 3, 7, (-1), 3] False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [1, 1, (-3)] False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [10, (-20), 30, (-40), 50, 30, (-60), 30] True
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [1, 2, 3, (-6), 7, 0, (-6), 2, (-1), 7, 1, (-1), (-6)] True
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [2, 3, (-5), 0, 4, 0, 1, 2, (-1)] True
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [1, 4, 2, 3, (-1), 4, 5, 2, 4] False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [1, 2, 3, (-6), 7, 5, (-1)] True
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 6, 3, (-6), 7, 0, (-6), (-1), 7, 1, (-1), (-6)] True
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [10, (-20), 30, (-39), 31, 50, 30, (-60)] True
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [2, 3, (-5), 0, 3, 0, 1, 2, (-1)] True
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, 31, (-6), 7, 0, (-1), 2, 1, 3] True
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [0, 2, 3, (-6), (-10), 0, (-1), 2, 1, 1] True
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 2, 3, (-6), 7, 0, (-6), (-1), 7, (-6)] True
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [10, (-20), 29, (-20), 6, (-40), 50, (-60), 10, (-40)] True
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [2, 3, 50, 0, 3, 0, 4, 2, (-1), 2] False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [1, 2, 3, (-6), (-6), 7, (-6), (-1)] True
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [2, 5, 3, (-10), (-5), 0, 4, 1, (-1)] True
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [(-10), 1, 1, 2, 3, 4, 5, 5, (-9), 1] True
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [0, 1, (-2), (-3)] False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 2, 3, (-6), 7, 5, (-1), 5] True
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [1, 2, 3, (-6), 7, 5, (-1), 5, 1] True
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [1, 2, 3, 2, 5, 4] False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [2, 3, (-5), 0, (-3), 4, 1, (-1)] True
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [(-3), (-2)] False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [10, (-19), 30, (-40), 50, 30, (-60)] True
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [1, 1, (-1), 6, 1, (-1)] False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [0, 2, 3, (-6), (-10), 0, (-1), 2, 1, 1, (-1)] True
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [1, 1, (-1), 6, 1, (-1), 1] False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [1, 1, (-6), 6, 1, (-1), 1] False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [10, (-20), 30, (-20), 6, (-40), 50, (-60), (-60)] True
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 2, 3, (-6), 7, 0, (-6), (-1), 7, (-1)] True
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 2, (-3), (-4), 5, 6, (-4)] True
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [(-1)] False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [0, 0, 0, 0, 0, 0, 0, 0, 0] True
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [1, 2, 3, 4, (-5), (-6), (-10), 7] True
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [11, 12, 13, 14, (-2), (-3), (-4), (-8)] True
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [100, (-200), 300, (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9] True
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [(-401), 100, (-200), 300, (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7] True
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-10)] True
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 2, 3, 4, 5, 6, 7, (-15), 8, 9, 10, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 7, 7, 14] True
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 7, 2] True
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-3), 1000, (-50), 75] True
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 2, 3, 4, (-5), (-6), 7] True
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-12)] True
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1, 3, 4, (-11), 5, 6, 7, (-15), 14, 9, 10, (-11), (-12), (-13), (-14), (-15), 7, 2, 14] True
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [25, 8, 7, (-5), 33, (-6), 14, 9, 14, 7] False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [1, 2, 3, 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [1, 3, 4, 12, (-11), 5, 6, 7, (-15), 14, 9, 10, (-11), (-12), (-13), (-14), (-15), 7, 2, 14] True
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, 7] True
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [25, 8, (-5), 33, (-6), 14, 9, 14, 7, (-5)] False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [25, (-20), 8, 7, 33, (-6), 14, 9, 7, 7] False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [(-401), 100, (-200), 300, (-400), 11, (-199), (-3), 4] True
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [1, 2, 3, (-800), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [(-20), 8, 7, 33, (-6), 14, 9, 7, 7] False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [25, 8, 7, (-5), 33, (-6), 14, 9, 14, 7, 14] False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [25, (-14), (-5), 33, (-6), 14, 14, 7, (-5)] False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [(-5), 8, 7, (-5), 33, (-6), 14, 9, 14, (-90), 14] False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [1, 2, 3, 4, (-5), (-6), (-15), (-10), 7] True
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 2, 8, 3, 4, 5, 6, 8, 9, 10, (-12), (-13), (-14), (-15)] True
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 8] True
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 8, 14] True
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [1, 2, 3, 4, 5, 6, 7, 8, (-12), 10, (-12), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [25, 33, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 8] True
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [(-20), 8, 7, 33, (-7), (-6), 14, 9, 7, 7] False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 7, 7] False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [1, 1, 3, 4, 5, 6, 7, 8, 9, 11, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [7, 25, (-5), (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-10)] True
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-70), (-800), (-900), (-3), 1000, (-50), 75, 700] True
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 2, (-3), (-8), (-4), 5, 6, (-7), (-8), 9, (-12), (-8)] True
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7, 33] True
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 2, (-3), 5, 6, (-7), (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-70), (-800), (-900), (-3), 1000, (-50), 75, 700, (-60)] True
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 2, (-3), 5, 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, 7, 25, 7] True
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [(-20), 8, (-21), 7, 33, (-6), 14, 14, 7, 7] True
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [10, 20, 30, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [1, 2, 3, 4, (-5), (-6), 3, (-15), (-10), 7] True
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 2, 3, 4, (-5), (-6), 3, (-15), 7] True
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [(-401), 100, (-200), 300, (-400), 11, (-199), (-3), 3] True
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [25, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 7, 8] True
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7, 9] True
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-12)] True
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 8, 3, 4, 5, (-2), 6, 8, 9, 10, (-12), (-13), (-14), (-15)] True
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [12, 13, 14, (-2), (-3), (-4), (-8)] True
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [(-600), (-20), 8, (-20), 7, 33, (-6), 14, 9, 7, 7] False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-12), 5] True
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [25, 32, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 7, 8] True
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [2, (-2), (-4), 5, 6, (-7), (-8), (-6), 9, 10, (-12), (-3)] True
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [1, 2, 3, 4, 5, 6, 8, 9, 10, (-12), (-13), (-14), (-15), 3] True
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [25, 33, 7, (-5), 33, (-6), 14, 9, 14, 7, 8, (-6)] False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [10, 20, 30, 32, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [11, 6, 12, 13, 14, (-2), (-3), (-4), 0, (-8)] True
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [25, 8, 8, (-5), 33, (-6), 14, 9, 7, (-5)] False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [2, 3, 4, (-5), (-6), (-15), (-10), 7, (-5)] True
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 2, (-3), 5, (-50), 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [(-20), 8, (-20), (-200), 33, (-6), 14, 8, 7, 7, (-20)] False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [25, 33, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 33, 8] True
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [25, (-20), 8, 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, 7] True
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [11, 12, 13, 14, (-3), (-9), (-4), (-8), (-4)] True
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 10, 3, (-11), (-12), (-13), (-14), (-15), 7, 2] True
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-91), 100, 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [0, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, 5] True
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 200, 20] True
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [10, 20, 30, (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [1, 2, (-3), (-4), 5, (-7), (-8), 9, 10, (-11), (-12), 2] True
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 700] True
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [1, 2, 3, 3, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [25, (-20), 8, 8, 7, (-5), 33, (-4), 9, 14, 7] True
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [(-21), (-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7, 9] True
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [10, 20, 30, (-40), 75, (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-800), 1000] True
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [1, 2, 3, 4, 5, 6, 7, 8, (-12), 10, (-12), (-4), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [25, 8, 8, (-5), 33, (-6), 14, 7, (-5)] False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [1, 2, (-3), (-4), 5, (-7), (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, 7, (-12), 2] True
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [25, 8, (-5), 5, 14, 9, 7, (-5)] False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 200, 7] False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-600), 700, (-800), (-900), 1000, (-50), 75, (-70)] True
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [1, 2, (-3), (-4), 5, (-8), (-8), 9, 10, (-11), (-12), 2, (-8)] True
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [1, 2, (-3), (-4), 5, 6, 1000, (-8), 9, 10, 7, (-12), 2] True
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [1, 2, (-3), (-4), 5, 6, (-8), 9, 10, (-11), (-11), 6] True
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, (-3), (-4), 5, 6, 1000, (-8), 9, 10, 7, (-12), 2, 10, 6] True
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 8, 9, 10, (-11), (-12), (-91), (-14), (-15), 7] True
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [100, (-200), 300, (-400), (-1), 2, (-3), 4, 4] True
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [100, (-200), 300, (-400), (-1), 2, (-3), 4, (-200)] True
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [(-600), (-21), 8, (-20), 7, 33, (-6), 14, 9, 7, 7] True
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [(-401), (-5), 100, (-200), (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [12, (-11), 13, 14, (-2), (-3), (-4), (-8)] True
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [1, 2, 3, 4, (-5), (-6), (-60), 3, (-15), 7, 3] True
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [25, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 6, 8] True
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 2, 8, 10, 3, 4, 5, 6, 9, 10, (-12), (-13), (-14), (-15)] True
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [1, 2, 3, 1, 4, 5, 6, 7, 8, (-12), 10, (-12), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [25, (-20), 8, 8, 33, (-6), 14, 9, 7, 26, 7] True
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [(-20), 8, (-20), (-200), 33, (-6), 4, 14, 8, 7, 7, (-20)] False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 999, 100, 200, 300, (-400), (-500), (-600), 700, (-70), (-800), (-900), (-3), 1000, (-50), 75, 700] True
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-91), 100, 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 30, (-91)] True
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [25, (-20), 8, (-5), 33, (-6), 14, 9, 7, 7, 14] True
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [25, (-20), 8, 7, 33, (-6), 14, (-7), 7, 7] False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [1, 2, 3, 4, (-5), (-6), 7, (-5)] True
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [25, 8, 7, (-5), 33, (-6), 14, 9, 14, 3] False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 200, 20] True
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, 10, (-12), (-3), 6] True
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [12, 13, 14, (-2), (-3), (-4), (-8), 12] True
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [25, (-20), 8, 8, 33, (-6), 14, 10, 7, 26, 7] True
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [1, 2, (-3), (-4), 5, (-7), (-8), 9, 10, (-11), (-12), (-12)] True
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [0, 0, 100, 0, 0, 12, 0, 0, 0, 0, 0, 100] True
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [25, 8, 700, (-5), 33, (-6), 14, 10, 14, 7] False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [25, 32, 7, (-5), 33, 33, (-6), 14, 9, 14, 7, 8] False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [(-401), 100, (-199), 300, (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [(-5), 8, 7, (-5), 33, (-7), 14, 9, 14, (-90), 14] False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 2, 3, 4, (-5), (-6), 3, (-15), 7, (-5)] True
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [25, (-20), 8, 6, (-5), 33, (-6), 14, 9, 14, 7] True
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 2, 3, (-15), 4, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [(-20), 8, (-20), (-200), 33, (-6), 4, 14, 8, 7, 7, (-20), 33] False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [1, 2, 3, 4, (-5), (-5), (-6), 7] True
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [0, 2, 3, 4, (-800), (-20), (-30), 10, 20, 30, 5] True
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [25, (-20), 7, (-5), 11, 33, (-6), 32, 14, 7, 8, 11, 14, 32] True
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [1, 2, 3, 4, (-5), (-6), (-60), 3, (-15), 7, 3, (-60)] True
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [10, 20, 30, (-40), 75, (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-8), 1000] True
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-10), (-10)] True
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [25, (-20), 8, 7, (-5), 33, (-6), 8, 14, 9, 14, 7, (-10)] True
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 2, 3, 4, (-5), (-6), (-15), 7] True
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [1, 2, 3, 4, (-11), 6, 7, (-15), 2, 14, 8, 9, 10, (-11), (-12), (-14), (-15), 7] True
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [1, 1, 3, 4, 5, 6, 7, 8, 30, 11, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [25, (-20), 8, 8, 7, (-5), 33, (-4), 9, 14, 7, 14] True
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7, 9, 9] True
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, (-900)] True
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [25, 8, 8, (-5), 33, (-6), 14, 25, 9, 7, (-5)] False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 2, (-13), 3, (-800), (-15), 4, 5, 6, 7, (-15), (-14), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [11, 12, 13, 14, (-3), (-9), (-4), (-8)] True
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [1, 2, 3, 4, (-6), (-14), 7] True
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [11, 6, 12, 13, 14, (-2), (-3), (-4), 0, (-8), 6] True
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), 6, (-11)] True
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 8, 8] True
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [1, 3, (-3), (-4), 5, 6, (-8), (-15), 9, 10, (-11), (-11), 6] True
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [1, 2, 3, 4, (-5), (-16), (-6), (-60), 3, (-15), 7, 3, (-60)] True
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 3, 4, 12, (-11), 5, 6, 7, (-15), 14, 9, 10, (-11), (-12), (-13), (-15), 7, 2, 14] True
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [25, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 7, 8, 14] True
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 9] True
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [11, 12, 13, (-30), (-3), (-9), (-4)] True
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [25, 8, 8, (-5), 33, (-6), 14, 9, 7, (-5), (-5)] False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [1, (-3), 4, 5, 6, 9, 10, (-11), (-11), 3, 6] True
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [1, 2, 8, 3, 4, 5, (-2), 6, 8, 9, 10, (-12), (-13), (-14), 5, (-15), 8] True
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [0, 1, 2, 3, 4, 5, (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [1, 2, (-3), (-4), 5, (-6), 75, (-7), (-8), 9, 10, (-13), (-11), (-12), 2] True
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, 2, 3, 4, 5, 6, 8, 10, (-12), (-13), (-14), (-15), 3] True
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [1, 2, (-3), 5, (-50), 6, (-8), 9, 10, (-11)] True
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 1000, 7] False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, 10, (-12), 6] True
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [1, 2, 3, 3, 5, 6, (-15), 9, 11, (-11), (-12), (-13), (-14), (-15)] True
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [25, (-20), 8, 7, (-5), 33, (-6), 32, 14, 9, 14] True
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [0, 12, 1, 2, 3, 4, 5, (-5), (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [25, (-40), 8, 7, (-5), 33, (-6), 32, 14, 14, (-20)] True
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [2, (-2), (-4), 5, 6, (-199), (-7), (-8), (-6), 9, 10, (-12), (-3)] True
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 200, 0, 7] False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [(-20), 8, (-20), 7, 33, (-6), 14, (-9), 200, 7] False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [1, 2, 3, (-800), 4, 5, 6, 7, (-15), 9, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [1, 2, (-3), 5, 6, (-8), 9, 10, (-11), (-12), 1] True
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [8, (-20), 7, 33, (-6), 14, (-9), 200, 7] False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [1, 2, 3, 3, 5, 6, (-15), 9, 11, (-11), (-12), (-13), (-14)] True
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [1, 2, 3, 4, (-200), (-600), (-5), (-6), 3, (-15), 7] True
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-91), 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 30, (-91)] True
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [1, 2, (-3), (-8), 5, 6, (-7), (-8), 9, (-12), (-8)] True
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [(-5), 8, 7, (-5), 33, (-7), 14, 9, 14, (-90), 14, 14] False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [2, (-2), (-4), 5, 6, (-7), (-8), (-6), 9, 10, (-12), (-3), 6] True
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [(-21), (-20), 7, 33, (-7), (-6), 13, 9, 7, 7, (-3)] True
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [25, 8, (-5), 33, (-6), 14, 7, (-5), 25] False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [1, 2, (-7), (-3), (-8), (-4), 5, (-7), (-8), 9, (-12), (-8)] True
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 8, 11] True
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [25, 8, (-5), 14, 9, 7, (-5)] False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [25, (-20), (-19), 8, 7, (-5), 33, (-6), 32, 14, 9, 14] True
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [25, (-20), 12, 8, 8, 33, (-6), 14, 10, 7, 26, 7] True
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [25, 8, (-5), 5, 14, 9, 7, (-5), (-5)] False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [(-60), 0, 12, 1, 2, 3, 4, 5, (-5), (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, (-900)] True
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [(-5), 8, 7, (-5), (-8), 33, (-7), 14, 9, 14, (-19), 14, (-7)] True
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [10, 20, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 2, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75, 10] True
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [11, 12, 13, (-30), 12, (-9), 10, (-4), (-3)] True
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [10, 20, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 2, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75, (-7), 75] True
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [10, 20, 30, (-50), (-60), (-70), (-80), (-90), 100, 200, 300, 5, (-500), 2, (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [2, (-2), (-4), (-400), 6, (-7), (-8), (-6), 9, 10, (-12), (-3)] True
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [1, 2, (-3), 5, 6, (-8), 9, 10, (-11), (-12), (-3), 2, (-8)] True
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [(-8), 1, 2, 3, 4, 5, (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), 100, 200, 300, (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 200, 20] True
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1, 2, (-3), (-4), 5, (-7), (-8), 9, (-6), 10, (-11), (-12), (-12)] True
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [25, (-20), 13, 8, 8, 33, (-6), 14, 10, 7, 26, 7] True
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [25, 8, (-4), 33, (-6), 14, 7, (-5), 33] False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [1, 2, 3, (-5), (-6), (-15), (-10), 7] True
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [1, 2, 3, (-800), 4, 5, 6, 7, (-15), 9, 9, 11, (-11), (-12), (-13), (-40), (-14), (-15), (-11)] True
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [1, 2, 3, 4, (-5), (-6), 3, (-15), 3, 7, (-5)] True
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [(-21), (-20), 7, 33, 7, (-6), 13, 9, 7, 7, (-3)] True
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 2, (-8), 5, 6, (-8), 9, 26, 10, (-11), (-12), (-3), 2, (-8)] True
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [2, (-2), (-4), 6, (-7), (-8), 9, 10, (-12), (-3)] True
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [10, 20, 30, (-40), 75, (-50), (-60), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, (-8), 1000] True
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [10, 20, 30, (-60), (-70), (-80), (-90), 100, 200, 300, 5, (-500), 2, (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [(-21), (-20), 7, 33, 7, 8, (-6), 13, 9, 7, 7, (-3), (-6)] True
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 7, 7, 8] False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [(-2), (-4), 6, (-7), (-8), 9, 10, (-12), (-3)] True
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [(-20), 8, (-20), 7, 33, (-6), 14, (-9), 7] False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [1, 2, 3, 3, 5, 6, (-15), 9, 11, (-11), (-12), (-13), (-14), (-15), (-12)] True
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [11, 12, 13, (-30), (-9), 10, (-4), (-3)] True
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7] True
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [10, 20, 30, (-60), (-70), (-80), (-90), 100, 200, 300, 5, (-500), 2, (-600), 700, (-800), (-900), (-7), 0, (-50), 75, (-900)] True
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [25, 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-6)] False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, 10, (-12), (-3), 6, 6] True
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-12), 9, (-3)] True
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [25, 33, 7, (-5), 33, (-6), 14, 14, 7, 8, 25] False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 9, 13] True
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [1, 2, 3, (-15), 4, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 9] True
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [6, 7, 25, (-5), (-20), 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, 7, (-10)] True
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [2, (-3), 5, (-50), 6, (-8), 9, 10, (-11), (-12), 9] True
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [(-600), (-20), 8, (-20), 7, 33, (-6), 14, 7, 8] False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [1, 1, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 1] True
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [2, (-3), 5, (-50), 6, (-8), 9, 10, (-11), (-6), 9] True
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [1, 2, 3, (-800), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-13), (-15), (-11)] True
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-91), 9, 200, 1000, 300, (-400), (-500), 700, (-800), (-900), (-7), 0, (-50), 75, 30, (-91)] True
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [25, 8, 33, (-6), 14, 7, (-5)] False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [1, 700, 2, (-3), (-4), 5, (-8), (-8), 9, 10, (-11), (-12), 2, (-8)] True
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 700, 300] True
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [(-21), (-20), 7, 33, 1000, (-7), (-6), 13, 9, 7, 7, (-3)] True
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-11)] True
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 7, 7] True
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [(-30), 10, 20, 30, (-40), (-50), (-61), (-70), (-80), (-90), 100, 100, 300, (-500), (-600), (-14), (-800), (-900), (-7), 0, (-50), 75, 200, 20] True
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [25, 8, 8, (-5), 33, (-6), 14, 9, 7, (-5), 8] False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [2, (-2), (-4), 5, 6, (-8), (-12), (-6), 9, 10, (-12), (-3)] True
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [1, 2, 3, 4, 6, 7, 3, 2, 14, 8, 9, 10, (-11), (-12), (-14), (-15), 7] True
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 8, 9, (-11), (-12), (-91), (-14), (-15), 7] True
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-11), 7, (-12), 2] True
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [32, 25, 8, 7, (-5), (-6), 5, 9, 14, 3] False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 11, 11, (-5)] True
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 1, (-3), 5, (-50), 6, (-8), 9, 1000, (-11), (-12)] True
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [0, 0, 100, 0, 0, 12, 0, 0, 0, 0, (-1), 0, 100] True
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [25, (-20), 8, 7, 33, (-6), 14, 9, (-21), 14, 7, (-10), (-10)] True
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [1, 5, 2, 3, 4, 5, 6, 7, 9, 9, 10, (-11), (-12), (-13), (-14), (-11)] True
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [24, (-20), 8, 8, 7, (-5), 33, (-4), 9, 14, 7] True
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [2, (-3), (-3), 5, 6, (-7), (-8), 9, 10, (-12)] True
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [32, 25, 8, 7, (-5), (-6), 5, 9, 14, 3, 32] False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [(-20), 8, (-20), 7, 33, 14, (-6), 14, 8, 7, 7, (-20)] False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [12, 13, 14, (-2), (-10), (-4), 8] True
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [12, 13, 14, (-2), (-3), (-4), 12] False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [2, 2, 3, (-15), 4, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 7] True
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [2, (-2), (-4), 6, (-7), (-8), 9, 10, (-3), 6] True
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [25, (-20), 7, (-5), 11, 33, (-6), 32, 14, 7, 8, 11, 14, 32, 11] True
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), 700, (-14), (-800), (-900), (-7), 0, (-50), 75, 700, 300, (-50)] True
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [1, 2, (-8), 5, 6, (-8), 9, 26, 10, (-11), (-12), 2, (-8)] True
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, (-12), (-3), 6] True
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [24, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-10), (-10)] False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-13), (-14), (-11), (-13)] True
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [(-600), (-20), 8, (-20), 7, 33, (-6), 14, 9, 7, 7, 9] False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [2, (-2), (-4), 5, 6, (-199), (-7), (-8), (-6), 9, 10, (-12), (-3), (-8)] True
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, (-800), 25] True
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [0, 0, 100, 0, 0, 12, 12, 0, 0, 0, 0, (-1), 0, 100] True
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [(-500), 2, (-2), (-4), 6, (-7), (-8), 9, 10, (-3), 6] True
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [1, 2, 3, (-800), 4, 5, 6, 7, 9, 9, 11, (-11), (-12), (-13), (-40), (-14), (-15), (-11)] True
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [1, 2, 8, 3, 4, 5, (-2), 6, 8, 9, 10, (-12), (-13), (-14), (-15), (-2)] True
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [1, 2, (-3), 5, 6, (-8), 9, 10, (-61), (-12)] True
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [(-20), 8, 7, 33, (-7), 13, 9, 7, 9] True
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [(-21), (-20), 7, 33, (-7), (-6), 999, 13, 9, 7, 7, (-3), 7] True
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [1, 5, 2, 3, 4, 5, 6, 7, 9, 9, 10, (-11), (-12), (-13), (-11)] True
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [20, 25, (-20), 8, (-5), 33, (-6), 14, 9, 7, 7, 14] True
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [(-2), (-4), 6, (-7), (-8), 9, 6, (-12), (-3)] True
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [2, (-2), (-4), (-400), (-7), (-8), 9, 10, (-3), 6, 6] True
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [1, 2, 3, 5, 6, 7, 8, (-12), (-12), (-6), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [11, 6, 13, 9, 14, (-3), (-4), 0, (-8)] True
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [1, 2, (-3), 5, 6, (-8), 9, (-12), (-11), (-12)] True
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [32, 25, 8, 7, (-5), (-6), 5, 9, 14, 3, 3] True
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [(-60), 0, 12, 1, 2, 3, 5, (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 2, (-3), (-4), 5, 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [1, 2, (-3), 5, 6, (-8), 9, 10, (-11), (-12), (-8)] True
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [1, 2, (-8), 5, 6, (-8), 26, 10, (-11), (-12), 2, (-8)] True
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [1, 2, 3, 4, 5, 6, 7, 8, (-12), 10, (-12), (-4), (-11), (-12), (-13), (-14), (-15), 7, (-12)] True
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [1, 2, 8, 3, 4, 4, (-2), 6, 8, 9, 10, (-12), (-13), (-14), (-15), (-14)] True
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [1, 2, 3, 4, 7, 3, 14, 8, 9, 10, 2, (-12), (-14), (-15), 7, (-12)] True
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [10, 20, 30, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 300, (-400), (-500), (-600), 3, (-800), (-900), (-501), 1000, (-50), 75] True
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [25, 33, 7, 33, (-7), 14, 9, 14, 7, 8, (-6)] False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [25, (-20), 14, 8, 8, 33, (-6), 14, 10, 7, 26, 7] True
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [1, 2, 3, 1, 4, 5, 6, 7, 8, 10, (-12), (-11), (-12), (-13), (-14), (-15), 7, (-13)] True
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [1, 2, (-4), 3, 4, (-5), (-6), (-15), 7] True
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [10, 20, 30, (-50), (-60), (-70), (-61), (-90), 100, 200, 300, (-400), (-500), 700, (-800), (-900), (-7), 0, (-50), 75, 700] True
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [1, 2, 3, 4, 5, 6, 7, 8, (-12), 10, (-500), (-12), (-4), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [25, (-20), 8, 7, (-5), 33, (-6), 32, 14, 9, 14, 25, 33] True
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [1, 25, (-3), (-4), 5, 6, 1000, (-91), (-8), 9, 10, 7, (-12), 2] True
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [25, 9, 8, 7, (-5), 33, (-6), 14, 9, 14, 7] False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [1, 2, (-3), 5, (-50), 6, (-8), 9, 10, (-12)] True
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [(-401), (-5), 100, (-200), (-400), (-1), 2, (-3), 4, 100] True
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75] True
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [25, (-20), 8, 7, 33, (-6), 14, 7, 7] False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [2, (-7), (-3), (-8), (-4), 5, (-8), 9, (-12), (-8)] True
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [(-401), 100, (-400), (-200), 300, (-400), 11, (-199), 4] True
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [25, 7, (-14), (-5), 33, 8, 14, 14, 7, (-5)] True
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [25, (-20), 8, (-5), 33, (-6), 15, 9, 7, 7, 14] True
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [6, 7, 25, (-5), (-20), 8, (-5), 33, (-6), 14, (-4), 9, 14, 7, (-10)] True
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 200, 20, 700] True
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [2, (-2), (-4), 5, (-7), (-8), (-6), 9, 10, (-12), (-3)] True
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [(-401), (-5), 100, (-200), (-1), 2, (-3), 4, (-401)] True
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [1, 2, 3, (-800), 4, 5, 6, 7, (-15), 9, 9, 11, (-11), (-12), (-13), (-40), (-41), (-14), (-15), (-11)] True
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [25, (-20), 8, 8, 33, (-6), 14, 9, 7, 26, 7, 26] True
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [(-800), 1, 2, 3, (-800), 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-11), (-11)] True
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [25, 33, (-20), 7, (-10), (-5), 11, 33, (-6), 14, 9, 14, 7, 33, 8] True
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [(-800), 1, 2, 3, 1, 4, 5, 6, 7, 8, (-12), 10, (-13), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [2, (-2), (-80), 6, (-7), (-8), (-6), 9, (-12), (-3), 6] True
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [1, 2, (-3), 5, 4, 6, (-8), 9, 10, (-61), (-12)] True
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-15), 75] True
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 1] True
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-900), (-7), 0, (-50), 75, 700] True
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-4), (-7), 9, 14, 7, 25, 7, (-4)] True
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [25, (-20), (-401), 7, (-5), 11, 33, 300, (-6), 14, 9, 14, 7, 8] True
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 2, 3, (-5), (-6), (-15), 7] True
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, 33, 3, 4, (-5), (-6), (-10), 7] True
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [1, 2, (-13), (-11), (-800), (-70), (-15), 4, 5, 6, 7, (-15), (-14), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 1, (-11)] True
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [2, (-2), (-4), 5, 6, (-7), (-8), (-6), 9, 10, (-12), (-600), (-3)] True
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [26, 32, 7, (-5), 33, 33, 13, (-6), 14, 9, 14, 7, 8] False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [(-20), (-20), (-200), 33, 4, (-20), 14, 8, 7, 7, (-20), 33] False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [10, 20, 30, (-40), (-50), (-8), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 200, 20, 700, (-90)] True
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [20, 25, (-20), (-14), 8, (-5), 33, (-6), 14, 9, 7, 7, 14, 7] True
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 3, (-5), (-6), (-15), (-10), 7] True
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [25, 8, 8, (-5), (-50), 33, (-6), 14, 9, 200, 7, (-5), 7] False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [1, 2, 3, (-6), (-6), (-15), (-10), 7, (-15)] True
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [2, 8, 10, 3, 4, 5, 6, 9, 10, (-12), (-13), (-14), (-15), 8] True
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [1, 2, 3, (-6), (-6), (-15), (-7), (-10), 7, (-15)] True
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [(-20), 8, (-20), (-200), 33, 33, (-6), 14, 8, 7, 7, (-20)] False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [25, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 8, 7, 8, 14, 9] True
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [2, 3, 4, (-5), (-6), (-60), 3, (-15), 7, 3] True
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [25, (-14), (-5), 33, (-6), 14, 14, (-41), 7, (-5)] False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [1, 34, 3, 4, (-5), (-6), (-10), (-21), 7] True
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [1, 2, 5, 6, (-8), 9, (-12), (-11), (-12)] True
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [1, 2, (-3), (-4), 5, 6, (-20), (-8), 9, 10, (-12)] True
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [25, (-20), 8, 7, (-5), 33, (-6), 32, 14, 9, 14, 25, 33, 25, 7] True
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [1, 2, 3, 4, 5, 6, 7, (-15), (-80), 9, 11, (-11), (-12), (-13), (-14), (-15), (-11)] True
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-91), 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-7), 0, (-50), 75, 30, (-91), (-7)] True
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [(-20), 8, 7, 33, (-7), (-6), 13, 7, 9] True
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [8, (-5), 5, 14, 9, 7, (-5), (-5)] False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [25, (-20), 8, (-5), 8, (-6), 8, 14, 14, 7, (-10)] True
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [1, 2, (-13), (-11), (-800), (-70), (-15), 4, 5, 6, 7, (-15), (-14), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 4, (-15)] True
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [2, (-3), (-51), 5, (-50), 6, (-8), 9, 32, 10, (-12)] True
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 7, 9] True
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [2, (-2), (-4), 5, 6, (-7), (-8), 9, 10, (-12), (-3), 6] True
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [10, 20, 30, 32, (-40), (-50), (-60), (-20), (-70), 100, 200, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [2, 8, 10, 3, 4, 5, 6, 9, 10, (-12), (-13), (-14), (-15), 8, 8] True
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [2, (-3), 5, (-50), 6, (-8), 9, 10, (-11), (-6), 9, 9] True
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [1, 3, 4, (-6), (-14), 7, 2, 2] True
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [2, (-4), 6, (-7), (-8), 9, 10, (-12), (-3), (-8)] True
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), 100, 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, 30, (-91)] True
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [1, 2, 8, 3, 4, 5, (-2), 6, 8, 9, 10, (-12), (-13), (-14), (-15), (-2), 4] True
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [0, 0, 0, 0, 0, 0, 0, (-9), 0, 0] True
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, 10, (-12), (-600), (-3), 6] True
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [10, 20, 30, 32, 75, (-40), (-50), (-60), (-20), (-70), (-80), 100, 200, 300, (-400), (-500), (-600), 3, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 1, 2] True
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [2, (-2), (-4), 5, (-7), (-8), 9, 10, (-12), (-3), 6] True
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), (-7), 0, (-50), 75, (-900), (-70)] True
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 2, (-3), 5, 6, (-8), 9, 10, (-11)] True
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [7, 25, (-5), (-20), 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-20)] True
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [(-60), 0, 12, 1, 2, 3, 5, (-10), 10, (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [10, 30, (-40), (-50), (-60), (-70), (-80), (-90), 999, 100, 200, 300, (-400), (-500), (-600), 700, (-70), (-800), (-900), (-3), 1000, (-50), 75, 700] True
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [2, (-4), 6, (-7), (-8), 9, 10, (-12), (-500), (-8)] True
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [1, (-3), (-4), 5, (-7), (-8), 9, 10, (-12), (-12)] True
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [(-199), 2, 3, 1, 4, 5, 6, 7, 8, 10, (-12), (-11), (-12), (-13), (-14), (-15), 8, 7, (-13), 7] True
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [(-5), 8, 7, (-5), 33, 33, (-7), 14, 9, 14, (-90), 15] False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [(-20), 8, 7, 33, (-7), (-6), 13, 7, 7, 33] True
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [11, 6, 12, 13, 14, (-2), (-3), (-4), 0, (-8), 14] True
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [4, 0, 2, 3, 4, (-800), (-20), (-30), 20, 30, 5] True
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [25, 32, (-20), 7, (-5), 33, 33, (-6), 14, 9, 14, 7, 8, 33] True
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [11, 6, 12, 13, 14, (-3), (-4), 0, (-8), (-8)] True
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [2, (-3), (-8), (-4), 5, (-8), 9, 3, (-12), (-8)] True
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [100, (-200), 300, (-400), (-1), 2, (-3), 4, 5, 100, (-200)] True
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [25, (-20), 7, (-5), 11, 33, (-6), 14, 9, 14, 7, 11, 11, (-5), 11] True
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [10, 20, 30, (-40), 75, (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1001, (-50), 75, (-8), 1000] True
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [(-199), 2, 3, 1, 4, 5, 6, 7, 8, 10, (-14), (-11), (-12), (-13), (-14), (-15), 8, 7, (-13), 7] True
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [2, (-2), (-4), (-80), 6, (-7), (-8), (-401), 9, 10, (-12), (-3), 6, 6] True
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 2, (-3), (-4), 4, 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [(-20), 8, (-20), 7, 33, 14, 15, (-6), 14, 8, 7, 7, (-21), (-20), (-20)] True
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [25, 8, (-5), 5, 14, 7, (-5)] False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [1, 2, (-3), (-4), 5, (-7), (-8), 9, (-6), 10, (-11), (-12), (-6)] True
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [8, (-20), 7, 33, (-6), 14, (-9), 7, (-6)] False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 2, (-3), (-4), 5, (-6), 75, (-7), (-8), 9, 9, (-13), (-11), (-12), 2] True
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 5, 2, 3, 4, 5, 6, (-2), 9, 9, 10, (-11), (-12), (-13), (-14), (-11)] True
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [(-20), 8, (-20), (-200), 33, (-6), 4, 14, 8, 7, 32, 7, (-20), 33, (-6)] False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [2, (-2), (-4), 6, (-7), (-8), 9, 10, (-12), (-3), (-8)] True
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [25, (-40), 8, 7, (-5), 33, (-6), 32, 14, 14, (-20), 8] True
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [(-21), (-20), 7, 33, 7, 8, (-6), 13, 9, 7, 7, (-3), (-6), 33] True
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [1, 2, 3, (-2), (-5), (-6), (-15), 7, (-15)] True
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [(-20), 8, (-20), 7, 33, (-6), 14, (-9), 7, 33] False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [2, 8, 10, 3, 4, 5, 6, (-70), 9, 10, (-13), (-14), (-15), 8] True
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [1, 2, 3, 4, 5, 6, 7, (-15), (-80), 9, 11, (-11), (-12), (-13), (-15), (-11)] True
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [25, (-20), (-5), 11, 33, (-6), 14, 9, 14, 7, 8, 11] True
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [2, (-2), (-80), 6, (-7), (-8), 9, 10, (-12), (-3), 6, (-12)] True
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [100, (-400), (-1), 2, (-400), 4, (-9), 100, (-200)] True
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [25, (-20), 7, (-61), 11, 33, (-6), 14, 9, 14, 7, 8, 11] True
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [(-20), 8, 7, 33, (-7), (-6), 13, 9, 7, 7, 33, 7, (-6)] True
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [0, 0, 100, 10, 0, 12, 0, 0, 0, 0, 0, 100] True
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, 2, 3, (-5), (-6), (-15), (-10), 7, 7] True
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [12, 13, 14, (-2), (-3), (-4), (-8), 12, 12] True
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [2, (-3), (-4), 5, (-13), (-7), (-8), 9, 10, (-12)] True
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [1, 3, 4, 5, 6, 7, (-15), 14, 9, 10, (-11), (-12), (-13), 14, (-15), 7, 2, 14, 1] True
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 1, 3, (-800), (-15), 4, 5, 6, 7, (-15), 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 9, 1] True
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [25, 9, 8, 7, (-5), 33, (-6), 14, (-21), 14, 7, 14] True
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [2, (-2), (-4), 5, 6, (-199), (-7), (-8), (-6), 9, 10, (-3), (-6)] True
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [1, 2, (-13), (-200), 3, (-800), (-15), 4, 5, 6, 7, (-15), (-14), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), (-14)] True
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [(-21), (-20), 7, 33, (-4), (-6), 13, 9, 7, 7, (-3)] True
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [1, 2, 9, 3, 3, 5, 6, (-15), 9, 11, (-11), (-12), (-13), (-14), (-15), (-12)] True
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [(-20), (-20), (-200), 33, 4, (-20), 14, 32, 7, 7, (-20), 33] False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1, 2, (-7), (-3), (-8), (-4), (-6), 5, (-7), (-8), 9, (-12), (-8)] True
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [1, (-3), (-4), 5, 9, (-7), (-8), 9, 10, (-11), 7, (-12), 2] True
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [25, 8, (-5), (-10), (-6), 14, 7, (-5), 25] False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [12, 13, 14, 12, (-2), (-3), (-4), (-8)] True
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [25, 12, (-20), 8, (-5), 33, (-6), 14, 9, 7, 7] True
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [1, (-90), 2, (-3), 5, 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [25, 33, (-6), 14, 7, (-5)] False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [25, (-20), 7, (-5), 11, 33, (-7), 14, 9, 14, 7, 11, 11, (-5), 11] True
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [(-20), 8, (-20), 7, 33, (-5), 14, (-9), 7, 33] True
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-600), 700, (-800), (-51), (-900), 1000, (-50), 75, (-70), (-80)] True
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [25, (-20), 8, (-5), 33, (-6), 9, 7, 7, 14] True
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [2, (-4), 6, (-7), (-8), 9, 10, (-12), (-3), (-8), (-8)] True
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [0, (-1), 0, 100, 0, 0, 12, 0, 0, 0, 0, (-1), 0, 100, 0] True
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [13, 14, (-2), (-4), 12] False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [1, 2, 3, (-800), 4, 5, 6, 7, 9, 9, 12, (-11), (-12), (-13), (-40), (-14), (-15), (-11)] True
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 2, (-12), 3, 4, 5, 6, 7, 8, (-12), 10, (-12), (-11), (-12), (-13), (-14), (-15), 7] True
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [1, 2, 3, 4, (-5), 4, (-6), 3, (-15), 3, 7, (-5)] True
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [25, 7, (-5), 11, 33, (-6), 14, 9, 7, 11, 33, 11, (-200), 11] True
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 2, 3, 4, (-11), 5, 6, 7, (-15), 14, 8, 9, 5, 10, 3, (-11), (-12), (-13), (-14), (-15), (-20), 2] True
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [13, 7, 25, (-5), 75, (-20), 8, 7, (-5), 33, (-6), 14, (-4), 9, 14, 7, (-10)] True
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [(-600), (-20), 8, (-20), 7, 33, (-7), 14, 9, 7, 9, 9] False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [25, (-20), 7, (-5), 11, 33, (-6), (-21), 14, 9, 14, 7, 11, 11, (-5), 11] True
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [1, 2, (-13), (-200), 3, (-800), (-15), 4, 5, 6, 7, (-15), (-14), 8, 9, (-11), (-12), (-13), (-14), (-15), (-11), (-14)] True
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [(-21), (-20), 7, 33, 7, (-6), 13, 7, (-3)] True
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [0, 12, 1, 2, 3, 3, 4, 5, (-5), (-10), (-6), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [25, (-20), 999, 8, 7, (-5), 33, (-6), 14, 9, 7, 7, 14] True
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [10, 20, 30, 32, 75, (-40), (-50), (-20), (-70), 100, 200, 300, (-400), (-500), (-600), (-80), 3, (-800), (-900), 1000, (-50), 75, (-80)] True
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [25, (-20), 8, 7, (-5), 33, (-6), 32, 14, 9, 14, 25, 33, 25, 7, 14] True
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [1, 2, 3, 4, (-5), 7] True
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [1, 2, 3, 4, (-11), 6, 7, (-15), 2, 14, 8, 9, 10, (-11), (-12), (-14), (-15), 7, 3] True
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [2, 8, 10, 3, 4, 5, 6, 9, 10, 9, (-14), (-12), (-13), (-14), (-15), 8] True
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [25, 9, 8, 7, (-5), 33, (-60), 14, (-21), 14, 7, 14] True
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [25, (-14), (-5), 33, (-6), 14, 14, (-41), 7, (-5), 33] False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [1, 2, 3, (-800), (-15), 4, 5, (-16), 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-16), (-11)] True
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [(-20), 8, (-20), (-200), 33, 33, (-6), 6, 14, 8, 7, 7, 10] True
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [2, (-2), (-4), (-80), 6, (-7), (-8), 9, 10, (-12), (-3), 6, 6] True
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 2, (-3), 13, 6, (-8), 9, (-12), (-11), (-12)] True
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [11, 6, 13, 14, (-2), (-3), (-4), 0, (-8), 6] True
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [8, 10, 3, 4, 5, 6, 9, 10, (-12), (-13), (-14), (-15), 8, 8] True
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [1, (-90), 2, (-3), 5, (-8), 9, 10, (-11), (-12), (-8)] True
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [(-20), 8, (-20), 7, 33, (-6), 14, 8, 7, 7, 8, (-6)] False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [10, 20, 30, (-40), 75, (-50), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-8), 1000] True
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [(-20), 8, (-20), (-21), 7, 33, (-6), 14, 8, 7, 7] True
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [99, 0, 0, 100, 0, 0, 12, 12, 0, 0, 0, (-1), 0, 100] True
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [1, 2, (-3), (-4), 5, 6, (-20), (-8), 9, (-12)] True
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [1, 2, 2, (-10), 5, 6, (-8), 9, 10, (-11), (-12), 1] True
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), 100, 200, 1000, 300, (-400), (-500), (-600), 700, (-800), (-501), (-7), 0, (-50), 75, 30, (-91), 300] True
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [1, 33, 3, 4, (-5), (-500), (-10), 7] True
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [1, 2, (-3), (-20), 5, 6, (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [25, 8, (-5), (-10), (-6), 14, 7, 25] False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [25, (-20), 8, 7, (-20), (-5), 33, (-6), 14, 9, 7, 7, 14] True
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [(-900), 1, 2, 3, 4, (-11), 6, 7, (-15), 2, 14, 8, 9, 10, (-11), (-12), (-14), (-15), 7] True
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [11, 12, 13, (-9), 10, (-4), (-3)] True
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [6, 7, 25, (-5), (-20), 8, (-5), 33, (-6), 14, (-4), 9, 15, 7, (-10)] True
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [2, (-3), (-3), 5, (-11), 6, (-7), (-800), (-8), 9, 10, (-12)] True
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [(-800), 1, 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-13), (-14), (-15), (-11), 9] True
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [2, (-2), (-4), (-80), 6, (-7), (-8), (-6), 9, 10, (-12), (-600), (-90), (-3), 6] True
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [1, 2, 8, 3, 4, 5, (-2), 6, 8, 9, 10, (-12), (-14), (-15), (-2), 4] True
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [1, 2, 3, 3, 5, 6, 7, (-15), 8, 9, 11, (-11), (-12), (-80), (-14), (-15)] True
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [1, (-500), 2, (-3), 5, 4, 6, (-8), 9, 10, (-61), (-12)] True
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [25, 33, 7, 33, (-7), 14, 9, 14, 7, 8, (-6), (-6), (-5), (-6), (-6)] False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [1, 2, 3, (-800), 4, (-9), 5, 6, 7, (-15), 9, 9, 11, (-11), (-12), (-13), (-40), (-41), (-14), (-15), (-11), (-11)] True
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [(-600), 1, 2, 3, 4, 7, (-5), (-6), 7, (-5)] True
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-11), (-11), 9] True
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [1, 700, 2, (-3), (-4), 5, (-8), (-8), 9, 10, (-11), (-2), 2, (-8), (-11)] True
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [1, 2, 3, 1, (-2), (-5), (-15), 7, (-15)] True
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [32, 7, 8, 7, (-5), (-6), (-91), 5, 9, 14, 3] False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [(-800), 1, (-30), 2, 3, (-800), (-15), 4, 5, 6, 7, (-15), 8, 24, 9, 11, (-11), (-12), (-14), (-15), (-11), 1] True
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [(-401), (-5), (-199), 100, (-200), (-400), (-1), 2, (-3), (-14), 100] True
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0] True
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [25, (-20), 7, (-5), 11, 33, (-7), 14, 9, 14, 7, 11, 11, (-5), 11, (-5)] True
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [25, 8, 7, (-5), 33, (-6), 14, 9, 14, 7, (-6), (-6)] False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [24, (-20), 8, 8, 7, (-5), (-91), 33, (-4), 9, 14, 7, 7] True
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [1, 2, 3, 5, 4, 7, 3, 14, 8, 9, 10, 2, (-12), (-14), (-15), 7, (-12)] True
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [(-20), 8, 7, 33, (-6), 14, 8, 7, 7, 8, (-6)] False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [1, 2, 1000, 4, 5, 6, 7, (-15), (-80), 9, 11, (-11), (-12), (-13), (-15), (-11), 2] True
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [10, 20, 30, (-40), (-50), (-60), (-20), (-70), (-80), 100, 20, 200, 300, (-400), (-500), (-599), 3, (-800), (-900), (-501), 1000, (-50), 75] True
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [(-6), 25, 7, (-5), 33, (-6), 14, 7, 25] False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [] False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [1, (-1)] False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [2, 2, 2] False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [(-1), 0, 1, 2, (-2), (-1)] True
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [1, 2] False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [1, 2, 3] False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [(-1), 0, 1] True
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, 2, 3, 4, 5] False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [(-1), (-2), (-3), (-4), (-5)] False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [0, 0, 0, (-20), 0, 0, (-7), 0, 0] True
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, (-10)] True
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14] True
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14] True
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-15), 1] True
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [25, (-20), 8, 0, 7, (-5), 33, (-6), 14, 9, 14] True
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [100, 200, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75] True
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [0, 0, (-20), 0, 0, (-14), 0, 0] True
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), 2, (-15), 1, (-12), 2] True
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 100] True
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [100, (-200), 300, (-400), (-1), 2, 0, (-3), 4, (-1)] True
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [25, (-20), 8, 0, 7, (-5), 33, (-6), 14, 9, 14, 14] True
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [1, 2, (-3), (-4), 6, (-7), (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20)] True
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [100, 300, (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [11, 12, 13, 14, (-2), (-3), 14, (-4), 11, 11] False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [25, (-20), 8, 7, (-5), 33, 14, 9] True
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [25, 7, (-5), 33, (-6), 14, 9, 14] False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [100, 200, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 300] True
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [7, (-20), 8, 7, (-5), 33, (-6), 14, 9, 14] False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, 75] True
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [(-12), (-200), 300, (-400), (-1), 2, 0, (-3), 4, (-1)] True
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-90), 1, (-13), 2, (-15), 1] True
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [0, 0, 0, (-20), 0, 0, (-40), (-7), 0, 0] True
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [10, 12, 13, 14, (-2), (-3), (-4), 11] False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [0, 0, (-20), 0, 0, (-14), 0, (-11)] True
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [25, (-20), 8, 0, 7, (-5), 33, (-6), 14, 9, 14, 14, 25] True
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 2] True
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 7, 100] True
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [100, (-200), 300, (-1), 2, (-3), 300, 4] True
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), 9] True
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 10, (-11), (-12), (-8)] True
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 100] True
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 2] True
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [0, 0, 0, 0, 0, (-12), 0, 0, 0, 0] True
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [0, 0, 0, 0, 0, (-7), 0, 0, 0] True
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), 2, (-15), 1, (-12), 2, (-12)] True
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [0, 1, 25, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [1, 2, 2, (-4), 6, (-7), (-8), 9, 10, (-11), (-12)] True
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 2, 6] True
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-10), (-12), (-13), (-2), 2, (-15), 1] True
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [100, (-200), 300, (-1), 2, (-3), 300, (-10)] False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [25, (-20), 8, 7, (-5), 33, (-6), 14, 4, 9, 14] True
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [100, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, 1000] True
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [25, (-20), 8, 0, 7, (-5), 33, (-6), 14, 9, 14, 8] True
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [10, 12, 13, 14, (-2), (-3), (-4), 11, 75] False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), 9, 9] True
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [10, 100, 199, 300, (-400), (-500), 300, 14, 700, (-800), 1000, 75] True
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [25, (-20), 8, 0, 1, 7, 33, (-6), 14] False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 100, (-11), (-12), (-8)] True
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [25, (-20), 8, 7, (-5), 33, (-6), 9, (-5)] True
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [0, 0, 0, (-20), 0, (-40), (-7), 0, 0, 0] True
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [100, (-200), 300, (-1), (-3), 300, (-10)] False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [100, (-40), (-400), (-1), 2, (-3), 4, 4] True
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20)] True
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [100, (-40), (-400), (-1), 2, (-3), (-13), 4] True
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [100, 200, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500)] True
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [0, 0, 0, 0, 0, (-1), (-12), 0, 0, 0, 0] True
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [1, 2, 3, 4, 0, (-5), (-6), (-10), 7] True
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2] True
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [100, 300, (-400), (-1), 4] True
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [(-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20)] False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [10, 200, 20, 30, (-40), (-41), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 100] True
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [200, 300, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500)] True
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-13), (-12), (-13), 2, (-15), 1, (-12), 2, 3] True
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [0, (-1), 0, (-20), 0, 0, (-14), 0, 0] True
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [1, 2, 3, 4, 0, (-5), (-6), (-10), (-40), 7, 3] True
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20), (-20)] True
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [(-12), (-200), 300, (-400), (-1), 2, 0, (-3), 4, (-1), 300] True
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [25, (-20), 8, 7, 33, (-6), 9] False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [100, 200, 299, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 300] True
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [0, 1, 2, 3, 4, 5, (-41), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [0, (-1), 0, 0, (-20), 0, 0, (-14), 0, 0] True
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [25, (-20), (-12), 9, 7, (-5), 33, (-6), 9, (-5), 2, 9] True
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [100, 200, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [100, 200, 300, (-400), 74, (-500), (-600), 700, (-800), 1000, (-50), 75, 75] True
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [25, (-20), 8, 0, (-12), 7, (-5), 33, (-6), 14, 9, 14, 14, 25] True
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [0, 0, 0, 0, 0, (-1), (-12), 0, 0, 1, 0] True
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [200, 300, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 1000] True
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-41), (-500), (-600), 700, (-800), (-900), 1000, (-50), 7, 100] True
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [100, 200, 300, (-400), (-500), 300, 10, 700, (-800), (-900), 1000, 75, (-500), 300] True
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [25, (-20), 8, 7, 3, 33, (-6), 9, (-5)] True
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [(-12), (-200), 300, (-400), (-1), 0, (-3), 4, (-1), 300] True
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 700] True
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [100, (-199), 300, (-199), (-400), (-1), 2, (-3), 4] True
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [10, 12, 13, 14, (-2), (-3), 12, (-4), 11] False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [100, 200, 300, (-400), (-500), (-601), 700, (-800), 1000, (-50), 75, 75] True
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [25, (-20), (-12), 9, 7, (-5), 33, (-6), 9, (-5), 2, 9, (-20)] True
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 6] True
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [200, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500)] True
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [100, 200, 299, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 300, 700] True
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [11, 13, 14, (-2), (-3), (-4), (-8)] True
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [25, (-20), 8, (-5), 33, (-6), 14, 9, 34, 14, (-50), (-20), 9, (-50)] True
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [0, 1, 2, 3, 4, 5, (-41), (-20), (-30), 10, 20, 29] True
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [(-70), (-200), 300, (-400), (-1), 2, 0, (-3), 4, (-1)] True
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [25, 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20)] True
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [100, 200, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 300, (-500)] True
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [0, 1, 1000, 25, 4, 5, 0, (-20), (-30), 20, 30, 0] True
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [25, (-20), 8, 0, (-12), 7, (-5), 33, (-6), 9, 14, 14, 25] True
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [25, 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), 8] True
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [0, 1, 1000, 25, 4, 5, 0, (-20), (-30), 20, 30, (-199), 0] True
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-51), (-20), 9, 33, (-20)] True
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [10, 20, 30, (-40), (-50), (-60), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 700] True
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 2] True
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 700, (-900), (-70)] True
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-10), (-12), (-13), (-2), 2, (-15), 1, (-10)] True
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20), 9] False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 2, (-11)] True
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [0, 0, 0, 0, (-12), 0, 0, 0, 0] True
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1, 2, 3, 4, 5, 6, (-13), 8, 9, 10, (-11), (-12), (-13), 2, 1, 2, 4] True
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [100, 300, (-400), (-1), (-400), 4] True
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [100, 300, (-400), (-400), 4, 100] True
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [10, 20, 30, (-40), (-50), (-60), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), (-800), (-900), 1000, (-50), 75, 700] True
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [1, 2, (-3), (-4), 6, (-7), (-8), 9, 10, (-11), (-12), (-7)] True
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [25, (-20), 8, (-5), 1, 33, (-6), 14, 9, 14, (-50), (-20)] True
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [200, 300, (-399), (-500), 300, 14, 700, 299, (-900), 1000, 75, (-500), 1000] True
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75] True
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [(-12), (-200), 300, (-1), 0, (-3), 4, (-1), 300] True
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [26, 32, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20)] True
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [25, (-12), (-200), 300, (-400), (-1), 2, 0, (-3), 4, (-1)] True
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [10, 12, 13, 14, (-2), (-3), 12, (-4), 11, (-2)] False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [100, 300, (-400), 2, (-3), 4] True
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [200, 300, (-399), (-500), 300, 14, 700, 301, (-800), (-900), 1000, 75, (-500), 300] True
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [100, 300, (-400), (-3), 4] True
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-7), (-14), (-15), 2, (-11)] True
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [25, (-20), 8, 7, (-5), 33, (-6), 14, 9, 33] True
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [100, 200, 300, 74, (-500), (-600), 700, (-800), 1000, (-50), 75, 75, (-800)] True
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [(-12), (-200), 300, (-400), (-1), 0, (-3), (-1), 300] False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [0, 0, 0, (-20), 0, (-7), 0, 0] True
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, 75, (-800)] True
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-10), (-12), (-13), (-2), 2, (-14), 1] True
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [0, 0, (-20), 0, (-40), (-7), 0, 0, 0] True
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [201, 300, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 1000] True
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [200, 300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75] True
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [201, 300, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), 1000, (-500)] True
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [10, 12, 13, 14, (-2), (-3), (-4), (-2)] False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [1, 2, 3, 4, 5, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 2] True
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [0, 1, 1000, 25, 4, 5, 0, (-20), (-30), 20, 30, (-12), (-199), 0, 0] True
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [0, 1, 2, 3, 4, 5, (-41), (-20), (-2), (-30), 10, 20, 29] True
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), 2, (-15), 1, (-12), (-11), 2, (-12)] True
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [(-2), 11, 12, 13, 14, (-2), (-3), 14, (-4), 11, 11] False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-60), 9] True
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-50)] True
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, 2, (-11), (-12), (-13), 2, (-14), 1, 2] True
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [200, 300, 74, (-500), (-600), 700, (-800), 1000, (-50), 75, 75, (-800)] True
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [200, 300, (-399), (-500), 14, 700, 299, (-900), 1000, 75, (-500), 1000] True
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-600), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 7, 100] True
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, (-10), (-30), 10, 4] True
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [10, 12, 13, 14, (-2), (-3), 11, 12, (-4), 11, (-3)] False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [0, 0, 0, 0, 0, (-1), (-12), 0, (-1), 0, 0, 0] True
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [10, 12, 13, 14, (-2), (-3), (-4), 3, 11, 75] False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [10, (-14), 12, 13, 14, (-2), (-3), 12, (-4), 11, 13] False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [100, (-200), 300, (-1), (-3), 300, (-10), (-1)] False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, (-10), (-30), 10, 4, 20] True
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [100, 200, 300, (-400), (-600), (-400), 700, (-800), (-900), 1000, (-50), 75] True
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [1, 2, 3, 199, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 2] True
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 20, 30, (-10), (-30), 10, 4] True
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [25, (-20), 8, (-5), 33, (-6), 14, 2, 34, 14, (-50), (-20), 9, (-50)] True
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [0, 1, 2, 3, 4, 5, (-41), (-20), (-2), (-30), 10, 20, 29, 29] True
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [(-2), 11, 12, 13, 14, (-2), (-3), 14, (-4), 11] False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [25, (-20), 8, 8, (-5), 33, (-6), 14, 9, 14] True
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [10, 12, 13, 14, (-2), (-4), 11, 75] False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [0, 1, 2, 2, 4, 5, (-10), (-20), (-30), 10, 20, 30] True
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [200, (-399), (-500), 300, (-50), 700, (-800), 199, (-900), 1000, 75, (-500)] True
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [25, (-20), 0, (-12), 7, (-5), 33, (-6), 9, 14, 14, 25, 25] True
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [0, 0, 0, (-20), 0, 0, (-40), (-7), 0, 0, 0, 0] True
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [(-12), (-200), 301, (-400), (-1), 0, (-3), 4, (-1), 300] True
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-20), 9, 33, (-20), 25] True
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 2, 10, 20, 30, (-10), (-30), 10, 4, 20] True
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [100, (-200), 300, (-1), 2, (-3), 300, 4, 100] True
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [25, (-20), 8, (-6), 0, (-4), 7, (-5), 200, (-6), 14, 9, 14] True
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [10, 12, 13, 14, (-2), (-3), 12, (-4), 11, (-8), 13] True
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [100, 300, (-400), 14, (-3), 4] True
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 2, 3, 4, 0, (-5), (-6), (-10), (-40), 8, 3, (-40)] True
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [25, (-20), 8, (-5), 1, 33, 7, 14, 9, 14, (-50), (-20)] True
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [(-12), (-200), 300, (-400), (-1), 0, (-200), (-3), 4, (-1), 300] True
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [25, (-20), 8, 13, (-5), 33, (-6), 14, 9, 14, (-50), (-20), 9] True
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [100, 200, 74, (-500), (-600), 700, (-800), 6, 1000, (-50), 99, 75, 75, (-800), 200] True
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [0, (-1), 0, (-20), 0, 0, (-15), 0, 0] True
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [25, (-20), 9, 74, (-5), 33, (-6), 14, 4, 9, 14] True
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [25, 8, 0, (-12), 7, (-5), 33, (-6), 14, 14, 25] False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [10, 100, 199, 20, (-400), (-500), 300, 14, 700, 9, (-800), 1000, 75] True
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [1, 2, 3, 4, (-5), (-6), 34, (-10), 7] True
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-39), (-15), 1] True
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, (-800)] True
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [0, 0, 0, (-20), 0, 0, (-40), (-7), 1, 0, 0] True
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [10, 11, 13, 14, (-2), (-3), 12, (-4), 11, (-2), 12] False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, 76, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 700, (-40)] True
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [(-600), (-20), (-30), 8, 7, 34, (-6), 9, 8] False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [0, 13, 2, 3, 4, 5, (-10), (-20), (-30), 20, 30, (-10), (-30), 10, 4] True
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), (-500), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-500)] True
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2, 6] True
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 2, 3, 4, (-5), (-6), 34, (-10), 7, (-6)] True
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [25, 8, 7, (-5), 33, 14, 9] False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [100, 200, 300, 74, (-500), (-600), 700, (-800), 1000, 75, 75, (-800)] True
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [10, 20, 30, (-40), (-50), (-60), (-69), (-80), (-90), 100, 200, 700, 300, 76, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 700, (-40)] True
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [0, 1, 2, 3, 4, (-10), (-20), (-31), 9, 20, 2, 30] True
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [0, (-1), 0, 0, (-20), 0, (-14), 0, (-14), 0, 0] True
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [25, (-20), 8, 8, (-5), 33, (-6), 14, 9, 14, (-5)] True
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [100, 300, (-400), (-1), 2, (-3), (-400), 4] True
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [100, 200, 300, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, 75, (-800), (-50)] True
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [200, 300, (-400), (-500), 300, 14, (-800), (-900), 1000, 75] True
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [(-70), (-200), 300, (-400), (-1), 2, 0, (-3), 4] True
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [(-600), (-20), (-30), 8, 7, 34, (-6), 9, 8, 8] False
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [25, 5, (-20), 8, 7, (-5), 33, (-6), 14, (-60), 9] True
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [0, 1, 2, 3, 4, (-10), (-20), (-31), 9, 20, 2] True
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [100, 200, 300, (-400), (-500), (-600), 700, 4, 1000, (-50), 25, (-800), 100] True
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-600), 700, (-800), (-900), 999, (-50), 75, 700, (-900), (-70)] True
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [10, 200, 20, 30, (-40), (-41), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), 10, (-900), 1000, (-50), 100] True
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [25, 5, (-20), 8, 7, (-5), 33, (-6), (-10), (-60), 9] True
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [25, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-20), 9, 33, 25, 14] True
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [200, 299, (-399), (-500), 300, (-10), 301, (-800), (-900), 1000, 75, (-500), 300] True
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [1, 2, 3, 4, (-5), (-6), 34, (-10), (-6), (-6)] True
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [1, (-30), 3, 4, 5, 6, (-13), 8, 9, 10, (-11), (-12), (-13), 2, 1, 2, 4] True
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [100, (-200), 300, (-1), (-3), (-10), (-11), (-1)] False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [200, 300, (-399), (-500), 300, 14, 700, 301, (-800), (-900), 1000, 75, (-500), 300, (-800)] True
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [26, (-6), 32, (-20), 8, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20)] True
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [(-2), 11, (-11), 13, 14, (-2), (-3), 14, (-4), 11, 11, 14] True
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [1, 2, (-3), (-4), 5, (-7), (-8), 9, 10, (-11), (-12), (-8)] True
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [100, (-40), (-400), (-1), 2, 2, (-3), 4, 4] True
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, (-10), (-30), 10, 7, 75] True
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [25, (-20), 8, (-5), 100, 33, (-6), 14, 9, 13, (-50), 9, (-20), 14] True
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [25, (-20), 8, 7, 33, (-2), (-7)] False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [0, 0, 0, (-20), 0, (-7), 0, 0, 0] True
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [0, 1, 2, 3, 1, 4, 5, (-41), (-20), (-2), (-30), 20, 29, 29] True
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-60)] True
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [0, 1, 25, 3, 4, 5, (-1), (-10), (-20), 20, (-30), 10, 20, 30] True
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-90), 1, (-13), 1, (-15), 1, (-40)] True
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [(-20), (-5), 33, (-6), 14, 9, 14, (-20), (-20), 9] False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [0, (-1), 0, 0, (-20), 0, 0, 1, (-14), 0, 0] True
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [1, 2, 3, 4, (-800), 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2, 6] True
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [(-12), (-200), 300, (-1), (-1), (-3), 4, (-1)] True
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 999, (-50), 75, 75] True
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [1, 2, 3, 5, (-5), (-6), 34, (-10), 7] True
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [0, 1, 25, 3, 4, 5, (-9), (-20), (-30), 10, 20, 30, 4] True
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [0, 0, 0, (-20), 0, 0, 0, 0] True
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [25, 8, 0, (-12), 7, (-5), (-6), 14, 14, 25, 7] False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [100, 300, 5, (-400), 0, (-1), 4] True
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [10, 200, 20, 30, (-40), (-399), (-50), (-60), (-70), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 100] True
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [25, (-20), 8, (-5), 9, 33, (-6), 14, 9, 34, 14, (-50), (-20), 9, (-50)] True
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [200, 300, (-399), (-500), 300, 14, 700, 301, (-800), (-900), 1000, (-500), 300, (-800), (-900)] True
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 3, (-12), (-13), 2, (-15), 1, (-12), 2, 3] True
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [(-12), (-200), 300, (-1), (-3), 4, (-1), 300, (-12)] True
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [25, (-20), 8, 7, (-5), 33, 14, 9, 8] True
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [100, (-200), 300, (-400), (-1), 2, 0, 4, (-1)] True
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [25, (-20), 8, 0, 7, (-5), 33, (-6), 14, 9, 14, 8, (-5)] True
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [100, (-200), 300, (-3), (-1), 201, 2, (-3), 300, 4, 100] True
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [100, (-200), 300, 2, (-3), 300, (-10)] False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [10, 12, 13, (-2), (-3), 12, (-4), 11, 12] False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [10, 100, 199, 20, (-400), (-500), 300, 14, 700, 9, (-800), 1000, 75, 20] True
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [200, 300, (-399), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), (-501), (-800), 14] True
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [25, 5, (-20), 7, (-5), 33, (-6), 14, (-60), 9] True
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [0, 0, 0, (-6), 0, 0, 0, (-12), 0, 0, 0, 0] True
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 200] True
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [(-600), (-20), (-30), 8, 7, 34, (-6), 9, 8, 34] False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [0, (-1), 0, 0, (-20), 100, 0, 0, (-14), 0, 0] True
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [100, 200, 300, (-400), (-500), (-601), 700, (-800), 1000, (-50), 75, (-49), 75] True
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [(-70), (-200), 300, (-400), (-1), (-69), 0, (-3), 4, 300, (-1)] True
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [1, (-800), 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 2] True
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [(-399), 7, (-5), 33, (-6), 14, 9, 14] False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-90), 1, (-13), 1, 1, (-40)] True
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [0, 0, 0, 0, 0, (-1), (-12), (-1), 0, 0, 0] True
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [1, 2, 2, (-4), 6, (-7), (-9), 9, 10, (-11), (-12)] True
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [25, (-20), 7, (-5), 33, (-6), 14, 2, 34, 14, (-50), (-20), 9, (-50)] True
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [(-20), (-5), 33, (-6), 14, 9, 14, (-20), (-20), 9, (-20)] False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [(-20), 8, 7, (-5), 33, 14, 9] False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, (-400), (-41), (-500), (-600), 700, (-800), (-900), 1000, (-50), 7, 100] True
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [25, (-20), 7, (-5), 33, (-6), (-10), (-60), 9, (-60)] True
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [1, (-10), 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-16), 2] True
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [(-20), 8, 7, (-5), 33, 14, 9, 33] False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [0, 76, 25, 3, 4, 5, (-1), (-10), (-20), 20, (-30), 10, 20, 30] True
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [(-399), (-5), 33, (-6), 14, 9, 14] False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-600), 700, (-800), (-900), 999, (-50), 75, 700, (-900), (-70), 700] True
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [10, (-14), 12, 13, (-69), 14, (-2), (-3), 12, (-4), 11, 13] False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [0, 0, 0, (-19), 0, (-7), 0, 0, 0] True
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [7, (-20), 8, 7, 200, (-5), (-6), 14, 9, 14] False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 10, 20, 30, (-10), (-30), 10, 4, 1] True
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [25, (-20), 8, (-5), 33, 14, 9, 26, 14, (-20), 9, 33, (-20), 25] True
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [10, 200, 20, 30, (-40), (-50), (-60), (-70), (-600), (-80), (-90), 100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 7, 100, (-50)] True
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1001, (-50), 75, 700, (-900), 13, (-70)] True
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 9, 10, (-10), (-12), (-13), (-2), 2, (-15), 1, (-10)] True
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [0, 0, 0, 0, 0, 0, 0, 0] True
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [25, 5, (-20), 8, 7, (-5), 33, (-6), (-60), 9] True
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [10, 12, 13, (-2), (-3), 12, (-4), 11, 11, (-2)] False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [(-2), 11, 15, 12, 13, 14, (-2), (-3), 14, (-4), 11] False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [100, 200, 300, 74, (-500), (-600), 700, (-800), 1000, (-50), 75, 75, (-800), 300] True
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [25, (-20), 26, 13, (-5), 33, (-6), 14, 9, 14, (-50), (-20), 9] True
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [1, (-10), 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-16), (-13)] True
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [1, 2, (-3), (-4), 5, 6, (-7), (-8), 9, 100, (-11), (-8)] True
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [1, 2, 3, 4, (-5), (-6), 34, (-15), (-10), 7, (-6)] True
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [1, 2, 3, 4, 5, 7, 8, 9, (-40), 10, (-11), (-12), (-90), 1, (-13), 2, (-15), 1] True
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [200, 300, (-399), (-500), 14, 700, 299, (-900), 1000, 75, (-500), 1000, (-500)] True
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, 100] True
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [(-70), (-200), 300, (-400), (-2), (-1), 2, 0, (-3), 4, (-1)] True
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [24, (-20), 8, 7, (-5), 33, (-6), 14, 9] False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [100, 300, (-400), (-400), 4, 100, 100] True
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [25, (-20), 8, 7, 3, 33, (-6), 9, (-5), (-20), 3] True
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [25, (-20), 8, (-5), 33, (-6), 14, 2, 34, 14, (-50), (-20), (-19), 9, (-50)] True
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [1, 2, 3, 4, 5, 6, 8, 8, 9, (-40), 10, (-11), (-12), (-90), 1, (-13), 1, 1, (-40)] True
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [25, (-20), 7, 33, (-2), (-7)] False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [1, 2, (-13), 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-6), 3, 1, 2] True
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [100, 300, (-400), (-400), 4, 100, 300] True
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [1, (-4), 2, 3, 5, (-5), (-6), 34, 7, (-10), 7, (-10)] True
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [100, 200, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-50)] True
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [100, 200, 299, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500), (-30), 300, 700] True
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [300, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, 1000] False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [100, 200, 300, 201, (-400), (-500), (-600), 700, (-800), 1000, (-50), 75, 75, 200] True
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [0, (-1), 0, 0, (-20), 0, 0, 1, (-14), 0, 0, (-14)] True
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [25, 5, (-20), 7, (-5), 75, 33, (-6), 14, (-60), 9] True
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [25, (-20), 8, 7, (-5), (-50), 14, 9] True
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [100, 200, 300, (-400), (-500), (-601), 700, (-800), 1000, (-50), 75, 75, (-800)] True
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [100, 300, (-400), (-500), (-600), 700, 4, 1000, (-50), 25, (-800), 100] True
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), 2, (-14), 1, 2, 9] True
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [(-12), (-200), 301, (-400), (-1), 0, 4, (-1), 300] False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [0] False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2, 6, 8] True
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [0, 1, 2, 3, 4, 5, (-41), (-20), (-2), (-30), 10, 20, 29, 29, 3] True
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [0, 1, 2, 3, 4, 5, (-10), (-20), (-30), 2, (-2), 20, 30, (-10), (-30), 10, 4, 20] True
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [10, 12, 13, 199, (-2), 12, (-3), 12, (-4), 11, 12] False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [1, 2, 3, 5, 6, 7, 8, 9, (-40), 9, 10, (-10), (-12), (-13), (-2), 2, (-15), 1, (-10)] True
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [0, 1, 2, 3, 4, 5, (-10), (-30), 10, 20, 30, (-10)] True
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [(-12), 25, (-20), (-12), 9, 7, (-5), 33, (-6), 9, (-5), 2, 10, (-20)] True
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 2, 2, (-4), 6, (-7), (-8), 9, (-14), (-11), (-12), (-7)] True
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [10, 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1001, (-50), 75, 700, (-900), 13, (-70), (-900)] True
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [0, 0, 0, 0, (-1), (-12), 0, (-1), 0, 0, 0] True
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [10, 11, 13, 10, 14, (-2), (-3), 12, (-4), 11, (-2), 12] False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [0, (-1), 1, 0, 0, (-20), 0, 0, 1, (-14), 0, 0] True
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [0, 1, 2, 3, 4, 5, (-10), (-30), 10, 20, 31, 30, (-10)] True
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [10, (-601), 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-600), 700, (-900), 999, (-50), 75, 700, (-900), (-70), 700, (-70)] True
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2, 6] True
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [25, (-20), 8, 7, (-5), 33, (-6), (-1), 4, 9, 14, 33] True
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [1, 2, 3, 5, (-3), 6, 7, 8, 9, (-40), 9, 10, (-10), (-12), (-12), (-2), 2, (-15), 1, (-10)] True
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [100, 200, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, 75, 100] True
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-90), 1, (-13), 1, 1, (-40)] True
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 1, 2] True
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [(-12), (-200), 300, (-400), (-1), 0, (-3), 4, (-1)] True
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [25, (-20), 8, 7, (-5), 33, 14, 10, 9] True
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [0, 0, (-20), 0, 0, (-40), (-7), 1, 0, 0] True
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [100, 199, 20, (-400), (-500), 300, 14, 700, 9, (-800), 1000, 75, 20] True
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [25, 12, (-20), 8, 7, (-5), 33, (-6), 14, 9] True
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [1001, 1, 2, 3, 4, 5, (-41), (-20), (-30), 10, 20, 29] True
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [1, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-15), 2] True
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [(-200), 300, (-1), 2, (-3), 300, (-10)] False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [0, 1, 1001, 1000, 25, 4, 5, 0, (-20), (-30), 20, 30, (-12), (-199), 0, 0] True
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [100, 300, (-400), (-400), 4, 100, 100, (-400), (-400)] True
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [10, 20, 30, (-40), (-50), (-60), (-80), (-90), 200, 700, 300, (-400), (-500), (-600), 700, (-800), (-900), 1000, (-50), 75, (-50)] True
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [0, (-1), 0, (-20), 0, 0, 1, (-14), 0, 0] True
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [25, 8, 0, 1, 7, 33, (-6), 14] False
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [(-12), 25, (-20), (-12), 7, (-5), 33, (-6), 9, (-5), 2, 10, (-20)] True
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [10, (-601), 20, 30, (-40), (-50), (-60), (-70), (-80), (-90), 100, 200, 700, 300, (-400), (-600), 700, (-900), 999, (-50), 75, 700, (-900), (-70), 700, (-70), 300] True
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [1, 2, 3, 4, 5, 7, 8, 9, (-40), 10, (-10), (-12), (-600), (-2), 2, (-15), 1, (-10), (-600)] True
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [1, 2, 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-10), (-12), (-13), (-2), 2, (-15), 1, (-10), (-13)] True
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [200, (-400), (-500), 300, 14, 700, (-800), (-900), 1000, 75, (-500)] True
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [(-80), (-199), 300, (-199), (-400), (-1), 2, 7, (-3), 4] True
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [0, 0, 0, (-20), 0, 0, (-15), 0, 0] True
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [25, 12, (-20), 8, 7, (-5), 33, 0, (-6), 14, 9] True
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), 2, (-15), 4, 1, (-12), 2, (-12)] True
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [(-60), 100, (-40), (-400), 5, 3, (-1), 2, (-3), (-13), 4] True
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [25, (-20), 8, 7, (-5), 33, (-6), 14, (-60), 9, 7] True
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [0, 0, (-20), 0, 0, (-14), 0, (-11), (-11)] True
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [(-2), 11, (-11), 13, 14, (-2), (-3), 14, (-4), 11, 11, 14, 11] True
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [2, 3, 4, 5, 6, 6, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 2, 6] True
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [7, 14, (-20), 8, 7, 199, (-5), (-6), 31, 14, 9, 14] False
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [25, (-12), (-200), 300, (-400), (-1), 2, 0, 11, 4, (-1)] True
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [1, 2, (-13), 3, 4, 5, 6, 7, 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-6), 4, 1, 2, 1] True
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [1, (-10), 2, 3, 5, 4, 5, 6, 7, 8, 9, 10, (-11), (-12), (-13), (-14), (-16), (-13), 9] True
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [100, (-40), (-400), (-1), 2, 2, (-3), 4, 4, 2] True
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [1, 2, 3, 4, (-13), 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, (-14), 1, 2] True
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [1, 2, 3, 4, (-5), (-6), 34, (-10), 7, (-6), 7] True
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [200, 300, 74, (-500), (-600), 700, (-800), 1000, (-50), 75, (-801), 75, (-800)] True
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [25, (-20), 8, (-5), 1, 33, (-6), 14, 9, (-8), 14, (-50), (-20)] True
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [1, 2, 3, 4, 5, 6, 7, (-13), 8, 9, (-40), 10, (-11), (-12), (-13), 2, 1, 6] True
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [25, (-20), 8, 14, (-5), 33, (-6), 14, 9, 14, (-50), (-20), (-20)] True
  putStrLn "ok 987 HEP_OK_TOKEN"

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
