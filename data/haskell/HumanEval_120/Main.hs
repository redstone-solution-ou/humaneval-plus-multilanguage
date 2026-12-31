module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> Int -> [Int] -> IO ()
check c arr k expected = do
  let result = Solution.maximum arr k
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [(-3), (-4), 5] 3 [(-4), (-3), 5]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [4, (-4), 4] 2 [4, 4]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [(-3), 2, 1, 2, (-1), (-2), 1] 1 [2]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [123, (-123), 20, 0, 1, 2, (-3)] 3 [2, 20, 123]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [(-123), 20, 0, 1, 2, (-3)] 4 [0, 1, 2, 20]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [5, 15, 0, 3, (-13), (-8), 0] 7 [(-13), (-8), 0, 0, 3, 5, 15]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [(-1), 0, 2, 5, 3, (-10)] 2 [3, 5]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [1, 0, 5, (-7)] 1 [5]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [4, (-4)] 2 [(-4), 4]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [(-10), 10] 2 [(-10), 10]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 2, 3, (-23), 243, (-400), 0] 0 []
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [1, 2, 3, 4, 5] 3 [3, 4, 5]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [(-1), (-2), (-3), (-4), (-5)] 2 [(-2), (-1)]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [2, 2, 2, 2, 2] 3 [2, 2, 2]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [0, 0, 0, 0, 0, 0] 4 [0, 0, 0, 0]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [1, 2, 3] 1 [3]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [1] 0 []
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [0] 1 [0]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [(-2), 5, 10, 3, 8] 4 [3, 5, 8, 10]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [(-1000), 0, 1000] 3 [(-1000), 0, 1000]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [5, 2, 1] 1 [5]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [(-2), 5, 4, 10, 3, 8] 4 [4, 5, 8, 10]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [2, 2, 2, 2, 2, 2] 3 [2, 2, 2]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [1, 4, 4] 1 [4]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [1, 1] 0 []
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [2, 2, 2, 2, 2] 2 [2, 2]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 2, (-3), 2] 1 [2]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [2, 2, 2, 2, 2, 2] 2 [2, 2]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [1, 1, 1] 0 []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [2, 2, 2, 2, 2, 2] 1 [2]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, 1, 1] 1 [1]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [1, 2, 3] 2 [2, 3]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [(-1), (-3), (-2), (-3), (-4), 10, (-5)] 2 [(-1), 10]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [2, 2, 2, 2, 2] 1 [2]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [2, 3, 2, 2, 2] 1 [3]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [1, 2, 3, 3] 1 [3]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [2, 2, 2, 2, 2] 0 []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [(-1), (-2), (-3), (-3), 10, (-5)] 3 [(-2), (-1), 10]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [2, 2, 8, 2, 2, 2] 2 [2, 8]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [0, 0, 0, 0, 0, 0, 0] 5 [0, 0, 0, 0, 0]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [0, 0, 0, 0, 0] 4 [0, 0, 0, 0]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 4, 4, 4] 1 [4]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [(-3), 1] 0 []
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [(-3)] 0 []
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [0, (-3), 1, (-3)] 0 []
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [2, 3, 2, 2, 2] 2 [2, 3]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [(-1), (-2), (-3), (-4), (-5), (-4)] 2 [(-2), (-1)]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [2, 3] 2 [2, 3]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [0, 0, 0, 0] 4 [0, 0, 0, 0]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [(-3), 1] 1 [1]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [0, 1, 4, 4] 2 [4, 4]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [1, 4, 4, 1] 1 [4]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [1, 2, 2, 3, 4, 5] 3 [3, 4, 5]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [0] 0 []
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [(-4), (-3), 1] 1 [1]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [(-2), 5, 4, 10, 3, 8, 3] 3 [5, 8, 10]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [1] 1 [1]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [(-1), 5, 4, 4, 4] 1 [5]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [5, 2, 1] 2 [2, 5]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [0, 1000, 0, 0] 4 [0, 0, 0, 1000]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [2, 3, 2, 3, 2] 2 [3, 3]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [2, 2, 2, 2, 2, 2, 2] 5 [2, 2, 2, 2, 2]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [1, 10, 4, 4] 1 [10]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [2, 3, 2, 3, 2, 2] 2 [3, 3]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [0, 0] 0 []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [0, (-3), 1, (-3), (-3)] 0 []
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [(-2), (-3), (-3), 10, (-5)] 4 [(-3), (-3), (-2), 10]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [1, 2, (-3)] 1 [2]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [1, 2, 3, 3] 0 []
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [(-1), (-2), (-3), 10, (-5)] 3 [(-2), (-1), 10]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [0, 0, 0, 0, 0, 0, 0] 4 [0, 0, 0, 0]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [(-1), (-2), (-3), 10, (-5)] 2 [(-1), 10]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [2, 2, 2, (-999), 2] 0 []
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 1] 1 [1]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [(-1000), 0, 1000] 1 [1000]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 2, (-3), 2, 2] 2 [2, 2]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [2, 0, 0, 0, 0, 0] 0 []
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [1, 10, 4] 1 [10]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [2, 2, 2, 2, 2, 2, 2] 4 [2, 2, 2, 2]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [(-1), (-2), (-3), (-3), 10, 10, (-5)] 3 [(-1), 10, 10]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [(-3), (-3)] 0 []
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [(-1), 11, (-2), (-3), 10, (-5)] 3 [(-1), 10, 11]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [(-2), (-3), (-4), (-5)] 2 [(-3), (-2)]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [0, 0] 1 [0]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [1, 4] 1 [4]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [1, 2, 2, 3, 4, 5] 4 [2, 3, 4, 5]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [(-2), 5, 4, 10, 3, 8, 3, 8] 3 [8, 8, 10]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [2, 2, 2, 2] 0 []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [(-2), 5, 4, 10, 3, 8, 3, 8, 8] 3 [8, 8, 10]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [(-1), (-2), (-3), (-3), 10, 10, (-5)] 5 [(-3), (-2), (-1), 10, 10]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [1, 0, 1000, 0, 0] 4 [0, 0, 1, 1000]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [(-1), (-2), (-3), 8, (-5)] 2 [(-1), 8]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 1, 3] 1 [3]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [(-2), 5, 4, 10, 3, 8] 3 [5, 8, 10]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [1, 4, 4, 4] 2 [4, 4]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [5, 2, 0] 2 [2, 5]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [2, 3, 2, 2, 2, 2] 1 [3]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [1, 2, (-3), (-2)] 1 [2]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [1, 4, 4, 1] 0 []
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [3, 4, 5] 3 [3, 4, 5]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [2, 2, 2, 2] 2 [2, 2]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [2, 2, 2, 2] 1 [2]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [1, 2, 2, 3, 5, 2] 3 [2, 3, 5]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [(-1000), (-4), 1000] 1 [1000]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 1] 2 [1, 1]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [(-3), 1, (-3)] 0 []
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [(-2), (-3), (-3), 10, (-5), (-5)] 4 [(-3), (-3), (-2), 10]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [(-3), 1, (-3), 1] 0 []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [0, 0, 0, 0, 0, 1] 5 [0, 0, 0, 0, 1]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [1, 4] 0 []
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [0, 0, 0, 0, 0, 0, 0, 0] 5 [0, 0, 0, 0, 0]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [10, (-20), 30, (-40), 50, (-60)] 3 [10, 30, 50]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [4, 2, 5, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 2, 3, (-23), 243, (-400), (-400), 0] 2 [3, 243]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [1000, (-1000)] 2 [(-1000), 1000]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-1), 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [1, 2, 3, (-23), 243, (-399), (-400), (-400), 0] 2 [3, 243]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [10, (-20), 30, (-40), 50, (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 2, 3, (-23), 243, (-400), (-400), 0, (-400)] 1 [243]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [10, (-20), 30, (-40), 50, (-60), (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 2, 3, (-23), 243, (-400), (-400), 4, 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 11 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [1000, (-1000), (-1000)] 2 [(-1000), 1000]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [3, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-1), 0, 0, 1, 3, 1000, 1000]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [1, 2, 3, (-23), 243, (-400), (-400), 0, 1] 2 [3, 243]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [2, 5, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [10, (-20), 30, (-40), 50, (-60)] 2 [30, 50]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [999, (-1000)] 2 [(-1000), 999]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [10, (-20), 30, (-40), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [11] 1 [11]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [2, 3, (-23), 243, (-400), (-400), 0, 1] 2 [3, 243]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [(-1), 0] 0 []
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [11, 11] 1 [11]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 2, 3, (-23), 243, (-400), (-400), 0] 3 [2, 3, 243]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 2, 3, (-23), 243, (-400), (-400), 0] 6 [(-23), 0, 1, 2, 3, 243]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 2 [243, 243]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [10, (-20), 30, (-40), 50, (-59)] 2 [30, 50]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 6 [5, 5, 5, 5, 5, 5]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [2, 3, (-23), 243, (-400), (-400), 0, 1] 3 [2, 3, 243]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), 7, (-5), (-5), (-5), 5] 4 [5, 5, 5, 7]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [10, (-20), 30, (-60), (-40), 50, (-60), (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [100, (-100), 100, 30, (-100), 100, (-100), 100, (-100)] 5 [30, 100, 100, 100, 100]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [1, 2, 3, (-23), 243, (-400), (-400), 0, 1] 8 [(-400), (-23), 0, 1, 1, 2, 3, 243]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [10, (-20), 30, (-40), 50, (-60), 50] 2 [50, 50]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [999, (-1000)] 1 [999]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [10, (-20), 30, (-40), 50, (-59), 10] 2 [30, 50]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [10, 30, (-40), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [10, (-20), 30, (-40), 50, (-60), 50] 3 [30, 50, 50]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [1, 2, 3, (-23), 243, 3, (-400), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [7] 1 [7]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), (-400)] 2 [243, 243]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [10, (-20), 30, (-40), 50, (-60), (-20)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [(-401), 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-401), (-1), 0, 0, 1, 1000, 1000]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 2, 3, (-23), 243, (-400), (-400), 0] 0 []
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [11, 11] 0 []
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [998, 999, (-1000)] 1 [999]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [50, 1] 1 [50]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 3, (-23), 243, 100, (-400), (-400), 0, (-400)] 6 [0, 1, 2, 3, 100, 243]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [1, 2, 3, (-23), 243, (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [1, (-399), 2, 3, (-23), 243, (-400), (-400), 0, 1, 3] 1 [243]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [10, (-20), 30, (-40), 50, (-60), (-40)] 2 [30, 50]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [2, 5, 6, 7, 4, 8, 4] 2 [7, 8]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [1, 2, 3, (-23), 243, (-400), (-400), 0, 1] 7 [(-23), 0, 1, 1, 2, 3, 243]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [10, (-100), 30, (-40), 50, (-60), (-40)] 2 [30, 50]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [(-401), 100, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-401), (-1), 0, 1, 100, 1000, 1000]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 5]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [10, (-20), 30, 1000, (-40), 50, (-59), 10] 2 [50, 1000]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 5]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1000, (-1000), (-1000), (-1000)] 2 [(-1000), 1000]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 2, 3, (-23), (-5), (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [10, (-20), 30, (-40), 1, (-60), (-40), (-40)] 2 [10, 30]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [2, 3, (-23), 243, (-400), (-400), 0, 1] 8 [(-400), (-400), (-23), 0, 1, 2, 3, 243]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 30, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 30]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [2, 5, 6, 7, 4, 100, 8, 4] 3 [7, 8, 100]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [5, 5, 5, 4, 5, 5, 5, 5, (-1000), 5, 30, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 30]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [2, (-23), 243, (-400), (-400), 0, 1] 2 [2, 243]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [1, 2, 3, 243, (-400), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [1, 2, 3, (-22), 243, (-400), (-400), 0] 7 [(-400), (-22), 0, 1, 2, 3, 243]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [1, 0] 1 [1]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [10, (-20), (-40), 50, (-60)] 3 [(-20), 10, 50]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [100, 2, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1000, (-1000), (-1000)] 1 [1000]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [10, 30, (-40), 50, (-60), (-1), (-40)] 3 [10, 30, 50]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243, (-400)] 3 [3, 243, 243]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [10, (-20), 30, (-40), 50, 50] 1 [50]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [(-100), 30, (-40), 50, (-60), (-40)] 2 [30, 50]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [10, (-20), 30, (-40), 1, (-59), (-40), (-40)] 2 [10, 30]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [8, 1, 2, 3, (-23), 243, 8, (-400), 0, (-400)] 1 [243]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [1, 2, 3, (-23), 243, (-22), (-400), (-400), 0, (-400)] 6 [(-22), 0, 1, 2, 3, 243]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [(-401), (-1000), (-1000)] 1 [(-401)]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [(-100), 30, (-40), 50, (-60), (-40)] 1 [50]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [(-40), 30, (-40), 1, (-60), (-40), (-40)] 2 [1, 30]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [11] 0 []
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), (-400)] 7 [0, 1, 2, 3, 3, 243, 243]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [10, (-20), (-40), 50, (-59), 10] 2 [10, 50]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [10, (-20), 6, 30, (-40), 50, (-60)] 3 [10, 30, 50]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [10, (-20), 30, 1000, (-40), 50, (-59), 10] 1 [1000]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [10, (-20), 30, (-40), 50, (-59)] 3 [10, 30, 50]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 8 [5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [999, (-20), (-1000)] 2 [(-20), 999]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [1, 2, (-20), 4, 243, (-400), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [10, (-20), 30, (-40), 30, 50, (-60)] 3 [30, 30, 50]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [1, 2, 3, (-22), 243, (-400), (-400), 0, 1] 6 [0, 1, 1, 2, 3, 243]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [10, (-20), 30, (-40), (-59), 10] 2 [10, 30]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [100, (-100), 100, 30, (-100), 100, (-100), 100, (-100), 30] 5 [30, 100, 100, 100, 100]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [1, 2, 3, (-23), 243, (-400), (-400), 243, (-400), 243] 3 [243, 243, 243]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [10, (-20), 6, 30, (-40), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), 7, (-5), (-5), (-5), 5] 9 [5, 5, 5, 5, 5, 5, 5, 5, 7]
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [1, 2, 3, 243, (-400), (-400), 0, 243, 7] 1 [243]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [9, 0] 0 []
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [2, 3, (-23), 243, (-400), (-400), 0, 1] 7 [(-400), (-23), 0, 1, 2, 3, 243]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [10, (-20), 30, (-40), 50, (-60), 50] 4 [10, 30, 50, 50]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [10, (-20), 30, (-40), 50, (-60), (-40), (-40)] 3 [10, 30, 50]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [5, 5, 5, 5, (-22), 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 9 [(-5), 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [3, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 6 [0, 0, 1, 3, 1000, 1000]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [(-1000), (-1000)] 1 [(-1000)]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [1, 2, 3, 244, 3, (-400), (-400), 0, 243, (-400), (-400)] 7 [0, 1, 2, 3, 3, 243, 244]
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [10, (-20), 30, (-40), 10] 2 [10, 30]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [(-20), 30, (-40), 50, (-60), (-20)] 4 [(-20), (-20), 30, 50]
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [(-1000), 10] 1 [10]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [9, 2, 5, 6, 6, 4, 8, 4] 1 [9]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243] 0 []
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [2, 5, 7, 4, 8, 4] 3 [5, 7, 8]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 2, 3, 243, (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [10, (-20), 50, 6, 30, (-40), 50, (-60), (-40)] 3 [30, 50, 50]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 2, 3, 243, (-400), (-400), 0, 243, 7, (-400)] 1 [243]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [5, 5, 5, 5, 5, 5, 5, 5, 6, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 6]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [5, 5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243] 9 [(-400), (-400), (-23), 0, 1, 2, 3, 243, 243]
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [10, (-20), 30, (-40), 50, 10] 2 [30, 50]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [100, (-401), 2, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [(-99), 100, (-100), 100, 30, (-100), 100, (-100), 100, (-100)] 5 [30, 100, 100, 100, 100]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [10, (-20), 30, (-40), 50, (-61), (-40)] 3 [10, 30, 50]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [10, (-20), 30, (-40), 1, (-60), (-40)] 2 [10, 30]
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [1, 2, 3, 1000, 243, (-400), (-400), 0] 7 [(-400), 0, 1, 2, 3, 243, 1000]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [1, 2, 3, (-23), 243, (-400), (-400), 243, (-400), 243] 2 [243, 243]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [5, 5, 5, 4, 5, 5, 5, 5, (-1000), 5, 30, (-5), (-5), 0, (-5), (-5), (-5), 5] 4 [5, 5, 5, 30]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [2, 5, 6, 4, 8, 4] 3 [5, 6, 8]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 3, (-23), 243, (-399), (-400), (-400), 0, (-23)] 2 [3, 243]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [999, (-20)] 2 [(-20), 999]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [10, (-20), 30, (-20), 50, (-60), (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [(-400), 1] 1 [1]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [1, 2, 3, (-23), 30, (-400), (-400), 243, (-400), 243] 4 [3, 30, 243, 243]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [100, 2, 5, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [2, 5, 7, 4, 8, 4, 4] 3 [5, 7, 8]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [1, 2, 3, (-23), 243, (-22), (-400), 0, 0, (-400)] 6 [0, 0, 1, 2, 3, 243]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [(-61), (-20), 30, 1000, (-40), 50, (-59), 10, 30] 2 [50, 1000]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [10, (-20), 30, 50, (-60), 49, (-21), 50] 4 [30, 49, 50, 50]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [(-19), 999, (-20), (-1000)] 2 [(-19), 999]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [1, 2, 3, (-23), 243, (-400), (-400), 0, 1, (-400)] 8 [(-400), (-23), 0, 1, 1, 2, 3, 243]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 2, 3, (-23), 243, 8, (-400), 0, (-401)] 1 [243]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 9 [5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [2, 3, (-22), 243, (-400), (-400), 0] 7 [(-400), (-400), (-22), 0, 2, 3, 243]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [2, 5, 6, 7, 4, 8, 4] 4 [5, 6, 7, 8]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [1, (-399), 3, (-23), 243, (-61), (-400), 0, (-400)] 0 []
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [29, 10, 30, (-20), 30, 1000, (-40), 50, (-59), 10] 1 [1000]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [(-400), 1] 0 []
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 2, 3, (-23), 243, (-400), (-61), (-400), 0, 1, (-400)] 8 [(-61), (-23), 0, 1, 1, 2, 3, 243]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [(-20), 30, (-40), 50, (-60), 50] 4 [(-20), 30, 50, 50]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 5]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [(-99), 10, 30, (-40), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [3, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), (-1)] 8 [(-1), (-1), 0, 0, 1, 3, 1000, 1000]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 8 [5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [1, 2, 3, (-23), 243, 3, (-400), (-400), 0, 242, (-400)] 2 [242, 243]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [(-21), 10, (-20), 6, 30, (-40), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [10, (-1), (-20), 30, (-40), 50, (-61), (-40)] 3 [10, 30, 50]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [2, 5, 6, 7, 29, 4, 8, 4] 2 [8, 29]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [999, (-1000), 999] 1 [999]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [1, 2, 3, (-22), 243, (-400), (-400), 0] 6 [(-22), 0, 1, 2, 3, 243]
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [10, (-21), 30, (-40), 50, (-60)] 2 [30, 50]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [(-1), 0] 1 [0]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [1, 2, 3, 243, (-400), (-400), 0, 243, (-1)] 1 [243]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [(-99), 100, (-100), 100, 31, 30, (-100), 100, (-100), 100, (-100)] 5 [31, 100, 100, 100, 100]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [1, 2, 3, (-23), 243, 8, (-400), 0, 49] 2 [49, 243]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [10, (-5), 50, (-60), (-40), (-40)] 3 [(-5), 10, 50]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [10, (-20), 30, (-59), (-40), 50, (-59)] 2 [30, 50]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [10, (-20), 30, (-401), (-40), 50, (-60), 50] 3 [30, 50, 50]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [(-100), 30, (-40), 50, (-60), (-40), (-100)] 3 [(-40), 30, 50]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [1, (-19), 3, (-23), 243, (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [100, 2, 5, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 5 [3, 5, 100, 243, 243]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 2, 3, 243, 3, 243, (-400), (-400), 0, 243, (-400), (-400)] 2 [243, 243]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [10, (-20), 6, 100, (-40), 50, (-60)] 3 [10, 50, 100]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [999, 7] 1 [999]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 998, (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 998]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [1, 2, 3, 999, 243, (-400), (-400), 0, 243, 7, (-400)] 1 [999]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [1, 2, 3, (-23), 30, (-400), (-400), 243, (-400), 243] 5 [2, 3, 30, 243, 243]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [10, (-20), 30, (-40), 30, 50, (-60), 30, (-20)] 3 [30, 30, 50]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [1, 2, 3, 244, 3, (-400), (-400), 0, 243, (-400), (-400), 3] 7 [1, 2, 3, 3, 3, 243, 244]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [2, 6, 7, 4, 8, 4] 2 [7, 8]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [8, 1, 2, 3, (-23), 243, 8, (-400), (-400)] 1 [243]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [10, (-20), 30, 9, (-40), 50, (-60), (-60)] 4 [9, 10, 30, 50]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [999, (-20)] 1 [999]
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [999, (-20), (-1000)] 1 [999]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [1, 2, 3, 1000, 243, (-401), (-400), (-400), 0, 2] 7 [0, 1, 2, 2, 3, 243, 1000]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [1000, 1, 2, 3, (-23), 243, 8, (-400), (-400)] 1 [1000]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [2, 3, (-22), 243, (-400), (-400), 0] 6 [(-400), (-22), 0, 2, 3, 243]
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [10, (-20), 30, (-40), 50, 10] 1 [50]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-1000), (-1), 0, 0, 1, 1000, 1000]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [1, 2, 3, 244, 3, (-400), (-400), 0, 243, (-400), (-400), 50] 7 [1, 2, 3, 3, 50, 243, 244]
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [(-100), 30, (-40), 50, (-60), (-40), 50] 2 [50, 50]
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [10, (-20), 30, (-40), 50, (-60), 50] 5 [(-20), 10, 30, 50, 50]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [100, 99, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [999, (-20), 999] 1 [999]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [(-40), 30, (-40), 1, (-60), (-40), (-40), (-40)] 2 [1, 30]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [(-40), 30, (-40), 1, (-60), (-40), (-40)] 7 [(-60), (-40), (-40), (-40), (-40), 1, 30]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [100, 99, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [2, 3, (-23), 243, (-400), (-400), 0] 2 [3, 243]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [10, 30, (-40), 50, (-60), (-40)] 4 [(-40), 10, 30, 50]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [(-401), 0, 30, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-401), (-1), 0, 1, 30, 1000, 1000]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [1, 2, (-20), 4, 243, (-400), (-400), 0, 243, (-400)] 1 [243]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [10, (-20), 30, 999, (-40), 50, (-59), 10] 0 []
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [10, 30, (-40), 30, 50, (-60), 30, (-20)] 3 [30, 30, 50]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [10, 9, 30, (-40), 30, 50, (-60), 30, (-20)] 3 [30, 30, 50]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [(-18), 1, (-19), 3, (-23), 243, (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [(-401), 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-401), (-1), 0, 0, 1, 1000, 1000]
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [(-401), 100, 0, 1, (-1), 1000, 1000, (-1000)] 7 [(-401), (-1), 0, 1, 100, 1000, 1000]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [(-100), 30, (-40), 50, (-60), (-40), 50] 1 [50]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [3, 0, 0, 1, (-1), 1000, (-1000), (-1), 1000, (-1000)] 6 [0, 0, 1, 3, 1000, 1000]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [(-401), 0, 30, 1, (-1), 1000, (-1000), 1000, 10, (-1000)] 7 [(-1), 0, 1, 10, 30, 1000, 1000]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [100, 99, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 7 [(-100), 99, 100, 100, 100, 100, 100]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), 242, (-400)] 2 [243, 243]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [100, 2, 3, 6, 0, 243, (-400), (-23)] 3 [6, 100, 243]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [1, 2, 3, (-23), 243, (-22), (-400), (-400), 0, (-400), (-23)] 6 [(-22), 0, 1, 2, 3, 243]
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, 998, (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 998]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 0] 7 [(-1), 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [10, (-5), 50, (-60), (-40), (-59), (-40)] 3 [(-5), 10, 50]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243] 1 [243]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [10, (-20), 30, 1000, (-40), 50, (-59), 10, (-40), 10, (-59)] 2 [50, 1000]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [(-5), 0] 1 [0]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), 7, (-5), (-5), (-5), 5] 5 [5, 5, 5, 5, 7]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [(-99), 100, (-100), (-99), 100, 31, 30, (-100), 100, (-100), 100, (-100)] 5 [31, 100, 100, 100, 100]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [10, 243, (-20), 30, (-40), 50, 10] 2 [50, 243]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 5, 6, 5, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 6, 6]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [0, 244, 1, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-1000), (-1), 0, 1, 244, 1000, 1000]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [1000, (-1000), (-1000), (-1000)] 1 [1000]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [10, 30, (-40), 50, (-60), (-1), (-40), (-60)] 3 [10, 30, 50]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [1, 2, 3, (-23), (-5), (-400), (-400), 9, 0, (-400)] 0 []
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [5, 5, 5, 5, 99, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 99]
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [9, (-20), 30, (-40), (-59)] 3 [(-20), 9, 30]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [4, 2, 3, 5, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [2, 5, 6, 7, 4, 100, 8, 4] 4 [6, 7, 8, 100]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [10, (-20), 30, (-59), (-40), 50, 242, 50] 3 [50, 50, 242]
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [100, 99, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 8 [(-100), (-100), 99, 100, 100, 100, 100, 100]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [1, 2, 3, (-23), (-5), (-400), 0, (-400)] 0 []
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 0, 1] 7 [0, 0, 0, 1, 1, 1000, 1000]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [100, 1, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 6 [0, 1, 1, 100, 1000, 1000]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [2, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [1, 2, 3, 1000, 243, (-401), (-400), 0, 2] 7 [0, 1, 2, 2, 3, 243, 1000]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [1, 2, 3, (-23), 243, (-400), (-400), 243, 100, (-400), 243] 2 [243, 243]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [5, 5, 5, 5, 5, 2, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [10, (-20), 30, (-40), 29, (-60)] 4 [(-20), 10, 29, 30]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [100, 99, (-100), 100, (-100), 100, 100, (-100), 100, (-100)] 4 [100, 100, 100, 100]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [1, 2, 9, (-23), 243, (-400), (-400), 243, (-400), 243] 3 [243, 243, 243]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [10, (-20), 30, (-40), 50, (-59), 10] 1 [50]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [2, 5, 6, 7, 4, 4, 8, 4] 4 [5, 6, 7, 8]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [999, 999] 1 [999]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [2, 3, (-23), 243, (-400), (-400), 0] 7 [(-400), (-400), (-23), 0, 2, 3, 243]
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [10, (-20), 30, 1000, (-40), 50, 243, 10] 2 [243, 1000]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, (-5)] 3 [5, 5, 5]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [10, (-20), 30, (-59), (-40), 50, (-59), 30] 2 [30, 50]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [10, (-20), 30, 1000, (-40), 50, (-59), 10] 3 [30, 50, 1000]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [1, 2, 3, 243, (-400), (-400), 0, 1, (-400), 243] 0 []
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [100, 1, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 2 [1000, 1000]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [1, 243, 2, 3, (-23), 243, (-400), (-400), 0, 1, 3] 1 [243]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [10, (-20), 30, (-40), 51, 10] 2 [30, 51]
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [10, (-20), 30, (-40), 1, (-59), (-40), (-40), 30] 2 [30, 30]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [5, 5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 6, (-5)] 4 [5, 5, 5, 6]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [1, 3, 999, 243, (-400), (-400), 0, 243, 7, (-400)] 1 [999]
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [4, 2, 5, 6, 7, 4, 8, 4] 4 [5, 6, 7, 8]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [1, 3, 999, 243, (-400), (-400), 0, 243, 998, 7, (-400)] 1 [999]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [10, (-20), 30, (-40), 50, (-60), 50, 50] 4 [30, 50, 50, 50]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-4), (-5), (-5), 5] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [100, 2, 5, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 6 [2, 3, 5, 100, 243, 243]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 2, 3, (-23), 243, (-400), (-61), (-400), 0, (-400)] 8 [(-400), (-61), (-23), 0, 1, 2, 3, 243]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [100, 99, (-100), 100, (-100), 100, 100, (-100), 100, (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [(-20)] 1 [(-20)]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [10, 30, (-40), 50, (-60), (-40)] 5 [(-40), (-40), 10, 30, 50]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [30, 1, 2, 3, (-23), 243, (-400), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [5, 5, 5, 4, 5, 5, 5, 5, (-1000), 5, 30, (-5), (-5), (-5), (-5), (-5), 5, 4] 4 [5, 5, 5, 30]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [(-401), 101, 0, 1, (-1), 1000, 1000, (-1000)] 7 [(-401), (-1), 0, 1, 101, 1000, 1000]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [1, 2, 3, 243, 3, (-400), (-400), 0, 242, (-400)] 4 [3, 3, 242, 243]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [1, 2, 3, 244, 3, (-400), (-400), 0, 243, (-400), (-400), 50] 6 [2, 3, 3, 50, 243, 244]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [2, 3, (-23), (-400), 243, (-400), 0] 7 [(-400), (-400), (-23), 0, 2, 3, 243]
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [1, 2, 9, (-23), 243, (-23), (-400), (-400), 243, (-400), 243] 4 [9, 243, 243, 243]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [10, (-20), 30, (-40), 1, (-59), (-40), (-40), 30, 30] 2 [30, 30]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [(-1000), 10, 10] 1 [10]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 5]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 998, (-5), (-5), (-5), (-5), (-5), 5, 5] 3 [5, 5, 998]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [1, 2, 3, 243, (-400), (-400), 0, 243, 8] 1 [243]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [10, 243, 30, (-40), 50, 10] 2 [50, 243]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [10, 30, (-40), 30, 50, (-60), 30, (-20)] 2 [30, 50]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243, 3] 1 [243]
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [10, (-20), 30, 1000, (-40), 50, 9, 243, 10, 30, 10] 2 [243, 1000]
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [10, 0, 30, (-40), 50, (-59)] 2 [30, 50]
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [2, 3, (-23), 243, (-400), (-400), 0, 2, (-23)] 3 [2, 3, 243]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [5, 5, 5, 5, 2, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [(-61), (-20), 30, 49, 1000, (-40), 50, (-59), 10, 30] 2 [50, 1000]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 2, 3, 243, (-400), (-400), 0, (-400), 243] 1 [243]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 5]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [1, 2, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [10, (-20), 30, 9, (-21), (-40), 50, (-60), (-60)] 4 [9, 10, 30, 50]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [1, 2, 3, 244, 3, 2, (-399), 0, 243, (-400), (-400), 50] 5 [3, 3, 50, 243, 244]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [10, (-20), 30, (-40), 50, (-60), (-40), (-40)] 2 [30, 50]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [10, (-20), 30, (-59), (-40), 50, 242, 50, 50] 3 [50, 50, 242]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [5, 5, 5, 5, 99, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, (-5)] 4 [5, 5, 5, 99]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [999, 999, (-20)] 2 [999, 999]
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [10, (-5), 50, (-60), (-40), (-59), (-40)] 5 [(-40), (-40), (-5), 10, 50]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 2, 3, (-23), 30, (-400), (-400), 243, 999, 243] 4 [30, 243, 243, 999]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [3, 0, 0, 1, (-1), 1000, (-1000), (-1), 1000, (-1000)] 5 [0, 1, 3, 1000, 1000]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [10, (-20), 30, (-59), 50, 242, 50] 3 [50, 50, 242]
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [0, (-400), 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), (-1)] 7 [(-1), 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [(-5), 50, (-60), (-40), (-40)] 3 [(-40), (-5), 50]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 5]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 7 [(-100), (-100), 100, 100, 100, 100, 100]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [10, (-21), 30, (-40), 50, (-60)] 3 [10, 30, 50]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [10, (-40), (-20), 30, 999, (-40), 50, (-59), 10] 1 [999]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [10, (-20), 30, (-40), 50] 1 [50]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [1000, (-999), (-1000), (-1000)] 2 [(-999), 1000]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [10, (-19), 30, (-20), 50, (-60), (-60)] 4 [(-19), 10, 30, 50]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1000, 1, 2, 3, (-23), 243, 8, (-400), (-400)] 7 [(-23), 1, 2, 3, 8, 243, 1000]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [10, (-20), 30, (-40), 50, (-61), (-40)] 2 [30, 50]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, (-5)] 2 [5, 5]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 2, 3, (-22), 243, (-400), (-400), 1] 6 [(-22), 1, 1, 2, 3, 243]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 1, 998, (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 998]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [(-20), 30, 1000, 50, 9, 243, 10, 30, (-59)] 2 [243, 1000]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [1, 2, 3, (-23), 243, 99, (-22), (-400), (-400), 0, (-400), (-23)] 6 [0, 1, 2, 3, 99, 243]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [10, (-20), 30, (-40), 50, (-60)] 5 [(-40), (-20), 10, 30, 50]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), 6, (-5), (-5), (-5)] 5 [5, 5, 5, 5, 6]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [5, 5, 5, 5, 5, 5, 5, 6, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 6]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [(-20), 30, (-40), 50, 10] 1 [50]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [1, 2, 3, (-23), 243, (-400), (-400), 3, 0] 6 [0, 1, 2, 3, 3, 243]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [(-401), 101, 0, 1, (-1), 1000, (-1000)] 7 [(-1000), (-401), (-1), 0, 1, 101, 1000]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-6)] 4 [5, 5, 5, 5]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [10, (-20), (-59), (-40), 50, 242, 50] 3 [50, 50, 242]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [999, (-21)] 1 [999]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [(-61), (-20), 30, 49, 1000, (-40), 50, (-59), 10, 30] 3 [49, 50, 1000]
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [999, (-20), 998, 999] 1 [999]
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-6)] 8 [5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [5, 2, 5, 6, 7, 4, 8, 4] 3 [6, 7, 8]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [5, 5, 5, 5, 5, 5, 5, 5, 5, 998, (-5), (-5), (-5), (-5), (-5), (-5), 5] 3 [5, 5, 998]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [10, (-20), 30, (-40), 50, (-60), 50, 10] 3 [30, 50, 50]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [10, 30, (-41), 50, (-60), (-40)] 4 [(-40), 10, 30, 50]
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [100, (-100), 100, 30, (-399), (-100), 100, (-100), 100, (-100), 30] 5 [30, 100, 100, 100, 100]
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [5, 5, 5, 5, 5, 6, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 6]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [10, (-20), 30, (-41), (-40), 30, 50, (-60)] 3 [30, 30, 50]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [1000, (-1000), (-999), 1000] 2 [1000, 1000]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [1, 2, 3, (-23), 243, (-400), 243, 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [1, 2, 3, (-23), 243, (-400), 243, 0, 243, (-400), (-23)] 2 [243, 243]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [(-5), 0] 2 [(-5), 0]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [1, 2, 3, (-23), 243, 8, (-400), 0, (-401)] 0 []
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [1, 2, 3, (-23), 243, 8, (-400), 0, (-400)] 1 [243]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [5, 2, 5, 6, 7, 4, (-1), 8, 4] 3 [6, 7, 8]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [10, (-20), 30, (-40), 1, (-60), (-59), (-40), (-40), 30] 2 [30, 30]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [1, 2, 3, 1000, 243, (-400), (-400), 0] 8 [(-400), (-400), 0, 1, 2, 3, 243, 1000]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [100, (-401), 2, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [10, (-5), 51, 30, (-40), (-59), (-40)] 3 [10, 30, 51]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-6)] 7 [5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [10, (-40), (-20), 30, 999, (-40), 50, 50, 10] 1 [999]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [2, 5, 7, 4, 8, 4, 7] 3 [7, 7, 8]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [10, (-5), 50, (-60), (-40), (-59), (-40)] 6 [(-59), (-40), (-40), (-5), 10, 50]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [2, 3, (-23), (-400), 0, 243, 3] 1 [243]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [(-400), 0] 0 []
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [10, (-20), 30, (-20), 50, (-60), (-60), 50] 4 [10, 30, 50, 50]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [10, (-19), 30, (-20), (-4), (-60), (-60)] 4 [(-19), (-4), 10, 30]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [10, 30, (-40), 50, (-60), (-40), (-60)] 2 [30, 50]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [10, (-20), (-40), 50, (-60)] 2 [10, 50]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5), 5] 9 [5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [(-1000), 10, (-1000)] 1 [10]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [1, 2, 3, 999, 243, (-400), (-400), 0, 0, 243, 7, (-400), 2] 1 [999]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [2, 5, 7, 4, 8, 8, 4, 4] 3 [7, 8, 8]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [1, 2, 3, (-23), 243, (-400), (-400), 0, 243] 4 [2, 3, 243, 243]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [10, (-40), (-20), 30, 999, (-40), 50, 50, 10] 0 []
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [10, (-20), 244, 30, (-40), 50, (-61), (-40)] 3 [30, 50, 244]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [1, 2, 3, 243, (-400), (-400), 0, 243, (-1)] 5 [1, 2, 3, 243, 243]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [10, (-20), 30, (-40), 29, (-60), 10, 10] 4 [10, 10, 29, 30]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [3, 0, 0, (-1), 1000, (-1000), 1000, (-1000)] 7 [(-1000), (-1), 0, 0, 3, 1000, 1000]
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [5, 100, 5, 5, 2, 5, 5, 243, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 100, 243]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [10, (-20), 30, (-40), 50, (-59), 10] 0 []
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 3, 999, 243, (-400), (-400), 0, 243, 244, 998, 7, (-400)] 1 [999]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [10, (-20), 30, (-60), (-40), (-39), 50, (-60), (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [100, 2, 3, (-23), 243, (-400), 0, 243, (-400), 5] 3 [100, 243, 243]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [3, 0, 0, (-1), 1000, (-1000), 1000, (-1000), 1000] 7 [(-1), 0, 0, 3, 1000, 1000, 1000]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [5, 5, 5, 5, 5, 5, 4, 5, 5, (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [(-4), 2, 3, 1000, 243, (-400), (-400), 0, 3] 7 [(-4), 0, 2, 3, 3, 243, 1000]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [(-100), 30, (-40), 50, (-60), (-40), (-20), (-100)] 3 [(-20), 30, 50]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [2, 5, 6, 7, 4, 8, 4, 2] 2 [7, 8]
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [4] 1 [4]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [10, (-20), 30, (-40), 51, 10, (-40)] 2 [30, 51]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [2, 7, 4, 8, 4] 3 [4, 7, 8]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 8 [5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), 242, (-400), 1] 2 [243, 243]
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [5, 5, 5, 5, 5, 5, 5, (-5), 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 6 [5, 5, 5, 5, 5, 5]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [10, 30, (-40), 50, (-60), (-40)] 6 [(-60), (-40), (-40), 10, 30, 50]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [3, 3, (-23), 243, (-400), (-400), 0, 1] 7 [(-400), (-23), 0, 1, 3, 3, 243]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 2, 3, (-23), 243, 3, (-400), (-1), (-400), 0, 243, (-400)] 2 [243, 243]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 2, 3, 243, (-400), (-400), 243, (-400)] 2 [243, 243]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [5, 100, 5, 5, 2, 5, (-4), 5, (-40), 243, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 100, 243]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [10, 30, (-40), 50, (-60), 50] 1 [50]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [2, 5, 7, 4, 100, 8, 4] 3 [7, 8, 100]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [(-21), 10, (-20), 30, (-40), 50, (-60), (-40)] 2 [30, 50]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [5, 5, 5, 5, 2, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 6 [5, 5, 5, 5, 5, 5]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [2, 3, (-23), 243, (-400), (-400), 1] 4 [1, 2, 3, 243]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [3, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), (-1), 1] 7 [0, 0, 1, 1, 3, 1000, 1000]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [5, (-1), 5, 5, (-22), 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 8 [(-1), 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [1, 2, 3, (-23), 243, (-400), 0] 3 [2, 3, 243]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [2, 5, (-60), 6, 7, 4, 100, 8, 4] 3 [7, 8, 100]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [10, (-19), 30, (-20), 100, (-4), (-60), (-60), 10] 4 [10, 10, 30, 100]
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [(-1), 0, (-1)] 0 []
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [10, (-5), 50, (-60), (-399), (-40)] 3 [(-5), 10, 50]
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [100, 1, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 6 [0, 1, 1, 100, 1000, 1000]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [10, (-20), 244, 30, 50, (-40), (-40)] 3 [30, 50, 244]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5)] 8 [5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [10, 30, (-40), (-61), 50, (-60), (-1), (-40), (-60)] 3 [10, 30, 50]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [10, (-20), 6, 30, (-40), 50, (-60)] 4 [6, 10, 30, 50]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [30, 1, 2, 3, (-23), 243, (-400), (-400), 0, 29, 243, (-400)] 2 [243, 243]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [10, (-20), 30, 50, (-60), 49, 5, (-21), 50] 4 [30, 49, 50, 50]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [5, 5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), 5] 4 [5, 5, 5, 5]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [10, 30, (-40), 49, 50, (-40), 50] 1 [50]
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [1000, (-1000), (-999), 1000, (-999)] 2 [1000, 1000]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [10, 5, 30, (-40), 50, (-60)] 5 [(-40), 5, 10, 30, 50]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [1000, (-999), (-1000), (-1000)] 1 [1000]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [10, (-20), 6, 30, (-40), 50, (-60)] 2 [30, 50]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [10, (-40), (-20), 30, (-40), 10, 10] 2 [10, 30]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [2, 3, (-23), 243, 243, (-400), 0] 2 [243, 243]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [10, (-20), 30, (-40), 1, (-60), (-40), (-40)] 3 [1, 10, 30]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 2, 3, (-22), 243, (-400), (-400), 1] 7 [(-400), (-22), 1, 1, 2, 3, 243]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [998, 999, (-21)] 1 [999]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), 7, (-5), (-5), (-5), 5] 6 [5, 5, 5, 5, 5, 7]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 2, (-23), 243, 3, (-400), (-400), 0, 243, (-400), 243] 2 [243, 243]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [10, (-5), 50, (-60), (-40), (-40)] 4 [(-40), (-5), 10, 50]
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1000, 1, 2, 3, (-23), 243, 8, (-400), (-400)] 4 [3, 8, 243, 1000]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), (-400)] 3 [3, 243, 243]
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [2, 3, (-23), (-400), (-400), 0, 1] 7 [(-400), (-400), (-23), 0, 1, 2, 3]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [5, (-1), 5, 5, (-22), 5, 5, 5, 5, (-5), (-4), (-5), (-5), (-5), (-5), (-5)] 8 [(-1), 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [10, (-20), 30, (-40), 30, 50, (-60)] 4 [10, 30, 30, 50]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [10, (-20), 30, (-40), 1, (-60), (-40), (-40), (-40)] 1 [30]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [4, (-20), 30, (-40), 50, (-60), 50, 10] 3 [30, 50, 50]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [1, 2, 3, (-23), 243, (-400), (-400), 0] 4 [1, 2, 3, 243]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [1, 2, 3, 243, (-400), (-400), 0, 1, (-400), 243, (-400)] 2 [243, 243]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [0, 0, 0, 0] 0 []
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 2, 3, 243, 3, (-400), (-400), 0, 243, (-400), (-400), 3, 243] 3 [243, 243, 243]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [29, 10, 30, (-20), 30, 1000, (-40), 50, (-59), 10] 2 [50, 1000]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [10, (-20), 29, (-40), (-60), 50] 2 [29, 50]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 11 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [100, 1, 0, 0, 1, (-1), 1000, (-1000), 1000] 2 [1000, 1000]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [5, 5, 5, 4, 5, 5, 5, 5, (-1000), 5, 30, (-5), (-5), (-5), (-5), (-5), 5] 5 [5, 5, 5, 5, 30]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [0, 1, 0, 0] 0 []
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [2, 3, (-23), 243, (-400), (-400), 0, 1] 1 [243]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [10, (-20), 244, 30, (-40), (-62), 50, (-61), (-40)] 3 [30, 50, 244]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [30, (-40), 50, (-60), 51] 3 [30, 50, 51]
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [1, 2, 3, 1000, 243, (-400), (-400), 0, 2] 7 [0, 1, 2, 2, 3, 243, 1000]
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [1000, 1, 2, 3, (-23), 243, 8, (-400)] 7 [(-23), 1, 2, 3, 8, 243, 1000]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [100, 3, 5, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [3, 0, 0, 1, (-1), 1000, (-1000), (-1), 1000, (-1000)] 4 [1, 3, 1000, 1000]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [10, (-20), 30, (-40), 50, (-60), 51] 3 [30, 50, 51]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [(-6), 10, (-20), 30, (-59), (-40), 50, (-59), 30] 2 [30, 50]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [1, 2, 3, (-23), 243, (-400), 0, (-400), (-23)] 2 [3, 243]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [10, 30, (-41), 50, (-60), (-40)] 3 [10, 30, 50]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [4, 11, (-20), 30, (-40), 50, (-60), 50, 10] 3 [30, 50, 50]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), 5, (-5)] 11 [(-5), (-5), 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [5, 5, 5, 5, 5, 2, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 5]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [1, 2, 3, (-23), 243, 99, (-22), (-400), (-400), 0, (-400), (-23)] 7 [(-22), 0, 1, 2, 3, 99, 243]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [1, 2, 3, 243, (-400), (-400), 0, (-400)] 1 [243]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [1, 2, (-20), 4, 243, (-400), (-400), 0, 243, (-400)] 0 []
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [9, (-20), 30, (-40), (-59)] 2 [9, 30]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [(-99), (-1000), (-1000), (-1000)] 1 [(-99)]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [10, (-20), 30, 1000, (-40), 50, 243, 10] 1 [1000]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 5]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [10, (-20), 30, (-40), 50, (-60), (-20), (-60)] 4 [(-20), 10, 30, 50]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [999, 3] 1 [999]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [1, 2, 3, (-23), 243, 3, (-400), (-1), (-400), 0, 243, (-400)] 3 [3, 243, 243]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [(-5), 50, (-60), 51, (-40), (-40)] 3 [(-5), 50, 51]
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [10, (-40), (-20), 30, 999, 50, 50, 10] 1 [999]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [2, 3, (-23), 243, 8, (-400), 0, (-400)] 1 [243]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [10, (-20), 30, (-40), 51, 10, (-40)] 4 [10, 10, 30, 51]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [10, (-20), 30, 1000, (-40), 50, (-59), 10, 1000] 2 [1000, 1000]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [5, 5, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), 7, (-5), (-5), (-5), 5] 6 [5, 5, 5, 5, 5, 7]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [5, 5, 5, 5, 5, 5, 5, 6, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 0 []
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [(-61), (-20), 30, 1000, (-40), 50, (-59), 10, 30, 30] 2 [50, 1000]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [30, (-40), 50, (-60), 51] 2 [50, 51]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [100, 2, 3, 6, 0, 243, (-400), (-23), (-23)] 3 [6, 100, 243]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [1, 3, (-23), 243, (-399), (-400), (-400), 0, (-23)] 5 [(-23), 0, 1, 3, 243]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [2, 10, 6, 4, 8, 4] 3 [6, 8, 10]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [10, (-20), 6, 30, (-40), 51, 50, (-60)] 3 [30, 50, 51]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [(-61), (-20), 30, 49, 1000, (-40), 50, (-59), 30] 2 [50, 1000]
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [1000, (-21), 244, (-1000), (-1000)] 2 [244, 1000]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [1, 2, 3, (-23), 243, (-400), (-400), 0, (-23)] 3 [2, 3, 243]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [100, 2, 1, 3, (-23), 243, (-400), 0, 243, (-400), (-23)] 3 [100, 243, 243]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [3, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 6 [(-1), 0, 1, 3, 1000, 1000]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [(-19), 999, (-20), (-1000), (-1000)] 2 [(-19), 999]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [10, (-20), 30, (-59), 50, (-60), 50] 5 [(-20), 10, 30, 50, 50]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [5, 5, 5, 2, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), 5] 5 [5, 5, 5, 5, 5]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [2, 7, 4, 100, 4] 3 [4, 7, 100]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, (-19), 2, (-23), 243, (-400), (-400), 0, (-400)] 0 []
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [3, 0, 0, (-1), 1000, (-1000), 1000, (-1000), 1000] 8 [(-1000), (-1), 0, 0, 3, 1000, 1000, 1000]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [10, (-20), 30, (-20), (-40), 50, (-61), (-40)] 2 [30, 50]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [(-5), (-10), (-15)] 2 [(-10), (-5)]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [10, 20, 30] 1 [30]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [5, 10, 5, 7] 2 [7, 10]
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 2, 3] 0 []
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [(-1), 0, 1] 0 []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [5, 5, 5, 5] 2 [5, 5]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [(-3), (-4), (-1), (-2)] 2 [(-2), (-1)]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [(-1000), 1000, (-999), 999] 2 [999, 1000]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [(-5), (-10), (-15)] 1 [(-5)]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1000, (-1000)] 1 [1000]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [4, 2, 5, 6, 243, 4, 8, 4] 3 [6, 8, 243]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [80, (-1)] 2 [(-1), 80]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [(-1000)] 0 []
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), (-100)] 6 [(-100), 100, 100, 100, 100, 100]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [1000, 999, (-999)] 2 [999, 1000]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [2, 4, 2, 5, 6, 7, 4, 4] 3 [5, 6, 7]
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [4, 2, 5, 6, 7, 4, 8, 4, 4] 3 [6, 7, 8]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [10, (-20), 30, (-40), 50] 4 [(-20), 10, 30, 50]
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 2, 80, 3, (-23), 243, (-400), (-400), 0] 2 [80, 243]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [2, 5, 6, 243, 4, 8, 4] 3 [6, 8, 243]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [10, 30, (-40), (-60)] 3 [(-40), 10, 30]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [(-100), 2, 5, 6, 243, 4, 8, 4] 3 [6, 8, 243]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-5)] 5 [(-5), 100, 100, 100, 100]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5)] 5 [(-5), 100, 100, 100, 100]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [4, 2, 5, 6, 7, 4, 8, 4, 4] 2 [7, 8]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [80, (-1), 80] 2 [80, 80]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [(-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5)] 6 [(-5), 30, 100, 100, 100, 100]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [1000, 999] 2 [999, 1000]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [6, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 6]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [6, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 6]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [10, (-20), 30, 9, 50, (-60)] 3 [10, 30, 50]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [10, 49, (-20), 30, (-40), 50, (-60)] 3 [30, 49, 50]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [4, 2, 5, 6, 243, 4, 8, 4] 4 [5, 6, 8, 243]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-1), 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [80, (-1), 6, 80] 2 [80, 80]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [10, (-20), 30, 9, 49, (-60)] 4 [9, 10, 30, 49]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 5 [(-5), 100, 100, 100, 100]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [(-60), (-1), 6, 80] 2 [6, 80]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [10, (-1000), (-20), 30, (-40), 50, 10] 4 [10, 10, 30, 50]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [(-60), 10, (-1), 6, 80] 2 [10, 80]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, 0] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5] 3 [6, 7, 8]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, 999] 5 [100, 100, 100, 100, 999]
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [80, (-40), (-1), 80] 2 [80, 80]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, 0] 7 [0, 80, 100, 100, 100, 100, 100]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [4, 2, 5, 6, 7, 9, 4, 8, 4, 4] 3 [7, 8, 9]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [80, (-1), 6, 80, 81, (-2)] 2 [80, 81]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [80, (-1), (-1), (-1)] 2 [(-1), 80]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [80, (-1), 6, 80, 80] 2 [80, 80]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [(-100), 100, (-100), 100, (-5), 1, 101, (-100), 30, 100, (-5)] 6 [1, 30, 100, 100, 100, 101]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 4 [100, 100, 100, 100]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [80, (-1), 80, 6, 80, 80] 2 [80, 80]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [1000, 49] 1 [1000]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [3, 3, 5, 6, 7, 4, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [10, 49, (-20), 30, (-40), 50] 3 [30, 49, 50]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [0, (-1000), 0, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-1000), (-1), 0, 0, 1, 1000, 1000]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5] 3 [6, 7, 8]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [1000, 999, (-999)] 3 [(-999), 999, 1000]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 2 [5, 5]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [2, 4, 2, 5, 6, 7, 4, 4, 4, 4] 3 [5, 6, 7]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [9, 49, (-20), 30, (-40), 50] 3 [30, 49, 50]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5, 4] 2 [7, 8]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [(-1), (-1000), 0, 4, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-1), (-1), 0, 1, 4, 1000, 1000]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [8, (-60), 10, (-1), 6, 10, 80] 2 [10, 80]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [(-1)] 1 [(-1)]
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [10, (-20), 30, 1000, 50, (-60)] 3 [30, 50, 1000]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [80, (-1), 6, 80, 81, (-2)] 1 [81]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 0] 7 [0, 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [(-1), (-1000), 0, 5, 4, 1, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1), (-1), 0, 1, 4, 5, 1000, 1000]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [(-100), 2, 5, 6, 243, 8, 4] 3 [6, 8, 243]
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5), 100] 4 [100, 100, 100, 100]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [11, 49, (-20), 30, (-40), 50, (-60)] 4 [11, 30, 49, 50]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [3, 3, 5, 6, 7, 4, 8, 4, 4] 2 [7, 8]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [80, (-1), (-1), (-1)] 3 [(-1), (-1), 80]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [8, (-60), (-1), 6, 10, 80] 2 [10, 80]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-5)] 6 [(-100), (-5), 100, 100, 100, 100]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [10, (-20), 30, 30, 49, (-60)] 5 [(-20), 10, 30, 30, 49]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [(-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [(-100), 100, 100, 100, 100]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [80, (-1), (-1), (-1)] 4 [(-1), (-1), (-1), 80]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [4, 2, 5, 5, 4, 8, 4, 4, 5, 5, 4] 2 [5, 8]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [4, 2, 5, 6, 242, 4, 8, 4] 4 [5, 6, 8, 242]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [4, 2, 5, 6, 7, 5, 8, (-400), 4, 4] 3 [6, 7, 8]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [(-100), 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-5), 100] 4 [100, 100, 100, 100]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [4, 2, 5, 6, 7, 5, 8, (-400), 4, 4] 2 [7, 8]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [(-100), 100, (-100), 101, (-5), 100, (-100), (-60), 100, (-5)] 5 [(-5), 100, 100, 100, 101]
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [2, 4, 2, 5, 6, 7, 5, 4] 3 [5, 6, 7]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [(-1)] 0 []
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [7, 8, (-60), (-1), 6, 10, 80] 2 [10, 80]
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [(-20), 51, 30, (-40), 50, (-60), 50, 30] 4 [30, 50, 50, 51]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [7, 8, 101, (-60), (-1), 6, 80] 2 [80, 101]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 2 [5, 5]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [2, 4, 2, 5, 6, 7, 4, 4] 2 [6, 7]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [80, (-1), (-1)] 3 [(-1), (-1), 80]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [79, 80, (-1), (-1)] 3 [(-1), 79, 80]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [(-1), (-1)] 1 [(-1)]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [4, 2, 5, 6, 7, 4, 8, 4, 4] 4 [5, 6, 7, 8]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [10, (-1000), (-20), 30, 50, 10] 4 [10, 10, 30, 50]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 10 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [(-100), 2, 5, 6, 3, 243, 4, 8, 4] 3 [6, 8, 243]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [(-100), 100, (-100), 101, (-5), 100, (-100), (-60), 100, (-5)] 6 [(-5), (-5), 100, 100, 100, 101]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [(-100), 100, (-100), 101, (-5), 100, (-100), 100, (-5)] 5 [(-5), 100, 100, 100, 101]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [80, (-1), 6, 80, 81, (-1), (-2)] 2 [80, 81]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1000, (-1000), 1000] 1 [1000]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [8, (-60), 10, (-1), 6, 10, 80] 3 [10, 10, 80]
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [(-100), 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-6), 100] 4 [100, 100, 100, 100]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [10, (-1000), (-20), 30, (-40), 50, 10, 10] 4 [10, 10, 30, 50]
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [(-100), 100, (-101), 100, (-5), 100, (-100), 30, 100, (-5)] 6 [(-5), 30, 100, 100, 100, 100]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [8, (-60), 10, (-1), 6, 10, 79] 3 [10, 10, 79]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [999, 9, 49, (-20), 30, (-40), 50] 3 [49, 50, 999]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 5 [(-100), 100, 100, 100, 100]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [6, 5, 5, 5, 5, 5, 999, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 6, 999]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [(-99), 99, 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-6), 100] 4 [100, 100, 100, 100]
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [100, 80, (-100), 100, (-100), 100, (-99), (-100), 100, (-100), 100, 0] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [1, 0, 0] 1 [1]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [(-100), 100, (-100), 100, (-5), 100, (-100), 99, 999] 5 [99, 100, 100, 100, 999]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [100, 80, (-100), 242, (-100), 100, (-100), 100, (-100), 100, (-100)] 5 [100, 100, 100, 100, 242]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [7, 8, 101, (-60), (-1), 6, 80, 6] 2 [80, 101]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [100, 80, (-100), 100, (-100), 100, (-99), (-100), (-100), 100, 0] 6 [0, 80, 100, 100, 100, 100]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [80, 243, (-1), 6, 80] 3 [80, 80, 243]
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [999, 9, 49, (-20), 29, 49, (-40), 50] 3 [49, 50, 999]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [6, 5, 5, 5, 8, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 6, 8]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [6, 5, 5, 5, 5, 5, 999, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, 5] 9 [5, 5, 5, 5, 5, 5, 5, 6, 999]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-5), 100] 6 [(-5), 100, 100, 100, 100, 100]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [4, 5, 6, 7, 4, 8, 4, 4] 1 [8]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [80, (-2), (-1)] 2 [(-1), 80]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4, 8] 2 [8, 8]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [2, 4, 2, 5, 6, 7, 4, 4, 6] 2 [6, 7]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [81, (-1000)] 0 []
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [80, (-101), (-1), 6, (-60), 80, 81, (-2)] 1 [81]
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [80, (-1), 6, 80, 81, 79, (-1), (-2)] 2 [80, 81]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [3, 3, 5, 6, 7, 4, 8, 5, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [80, (-1), 6, 80, 81, 79, (-1), (-2)] 1 [81]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [80, (-1), 6, 80, 80] 1 [80]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [10, 49, (-20), 30, (-40), (-20), 50] 3 [30, 49, 50]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [2, 5, 2, 5, 6, 7, 5, 4] 3 [5, 6, 7]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [(-100), 100, (-100), 100, (-5), 100, (-101), 100, (-5), (-5)] 4 [100, 100, 100, 100]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [5, 5, 6, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 4 [5, 5, 5, 6]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [80, 6, 80, 81, (-1), (-2)] 2 [80, 81]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [80, (-1), 6, 80, 81, (-2), (-2)] 2 [80, 81]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-5), 100] 7 [(-100), (-5), 100, 100, 100, 100, 100]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [1, 0, 0, 1] 1 [1]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [80, (-101), (-1), 6, (-60), 80, 81, (-2), 80] 1 [81]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [3, 3, 5, 6, 7, 5, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [6, 5, 5, 5, 50, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 6, 50]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 10 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 10 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [(-1), 80, (-101), (-1), 6, (-60), 80, 81, (-2), 80] 1 [81]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [999, 9, 49, (-20), 30, 50, (-40)] 3 [49, 50, 999]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [6, 5, 5, 5, (-400), 4, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 5, 6]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5)] 6 [(-5), 30, 100, 100, 100, 100]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [(-5), 0, (-5)] 1 [0]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [10, 49, (-20), 30, (-40), (-60)] 3 [10, 30, 49]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [(-100), 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 3 [100, 100, 100]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [1, 10, 0, 1] 1 [10]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [(-100), 2, 5, 6, 243, 4, 8, 4] 2 [8, 243]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [7, 8, 101, (-60), (-1), 6, 80] 1 [101]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 0] 8 [(-1), 0, 0, 0, 0, 1, 1000, 1000]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [(-100), 2, 5, 6, 243, 4, 8, 4] 4 [5, 6, 8, 243]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [4, 2, 5, 81, 6, 7, 4, 8, 4, 4, 4, 8] 2 [8, 81]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [7, 8, 101, (-60), (-1), 6, 80, 6, 7] 2 [80, 101]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [2, 4, 2, 5, 6, 7, 4, 4, 4, 4, 4] 3 [5, 6, 7]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4] 3 [6, 7, 8]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [8, (-60), 10, (-1), 6, (-1), 10, 80] 3 [10, 10, 80]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4] 9 [4, 4, 4, 4, 4, 5, 6, 7, 8]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [4, 2, 5, 6, 7, 5, 8, (-400), 4, 4, 5] 4 [5, 6, 7, 8]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [3, 3, 5, 6, 7, 4, 8, 4, 4, 4, 5] 2 [7, 8]
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [6, 5, 5, 5, 8, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 6, 8]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [80, 29, 6, 81, (-2)] 1 [81]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [(-40), 9, 49, (-20), 30, (-40), 50] 3 [30, 49, 50]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [7, (-60), (-1), 6, 10, 80] 2 [10, 80]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [(-100), 2, 5, 6, 244, 3, 243, 4, 8, 4, 4] 3 [8, 243, 244]
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [4, 51, 4, 2, 5, 6, 7, 4, 4, 4, 4, 4] 3 [6, 7, 51]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [10, (-20), 30, 30, 49, (-60), 30] 5 [10, 30, 30, 30, 49]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [100, 80, (-100), 100, (-100), 100, (-99), (-100), (-1), (-100), 100, 0] 6 [0, 80, 100, 100, 100, 100]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [(-5)] 1 [(-5)]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [(-100), 100, (-100), 100, (-5), 100, 3, (-100), 100, 999] 4 [100, 100, 100, 999]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [4, (-2), 5, 6, 7, 4, 8, 4, 4, 5] 3 [6, 7, 8]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [80, (-1), 6, 80, 81, 79, (-1), (-2)] 6 [(-1), 6, 79, 80, 80, 81]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [82, (-6)] 0 []
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [100, 80, (-100), 100, (-100), 100, (-99), (-100), (-99), 100, (-100), 100, 0] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [100, 80, (-100), 100, (-100), 100, (-99), (-100), (-99), 100, (-100), 100, 0] 10 [(-100), (-99), (-99), 0, 80, 100, 100, 100, 100, 100]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [100, 80, (-100), (-5), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [6, 5, 5, 5, 5, 5, 999, 5, 5, (-101), 5, (-5), (-5), (-5), (-5), (-5)] 9 [5, 5, 5, 5, 5, 5, 5, 6, 999]
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, 999, 100] 5 [100, 100, 100, 100, 999]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [10, (-19), 30, 30, 49, (-60), 30] 5 [10, 30, 30, 30, 49]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [80, 6, 80, 81, 79, (-1), (-2)] 1 [81]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [(-5), 0, (-5)] 0 []
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [2, 10, 0, 1] 1 [10]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [4, 2, 5, 6, 7, 4, 8, 4, 4, 4, 8] 6 [4, 5, 6, 7, 8, 8]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [100, 80, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 7 [(-100), 80, 100, 100, 100, 100, 100]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [(-100), 100, (-1), (-4), (-100), 100, (-5), 100, 999, 100, (-5), (-5), 100] 5 [100, 100, 100, 100, 999]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [1, 2, 3, (-23), 243, (-400), (-400), 0, 3] 2 [3, 243]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [4, 2, 5, 6, 242, 4, 8, 4, 8] 4 [6, 8, 8, 242]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [4, (-2), 5, 6, 4, 8, 4, 4, 5] 3 [5, 6, 8]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [100, (-100), 100, (-5), 101, (-100), 100, 999, 100] 5 [100, 100, 100, 101, 999]
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [80, (-1), 6, 80, 81, 78, (-1), (-2)] 1 [81]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [4, (-2), 5, 30, 6, 4, 8, 4, 4, 5] 3 [6, 8, 30]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [243, 2, 5, 6, 7, 4, 8, 4, 243, 4, 4] 2 [243, 243]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [100, 5, (-100), (-5), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [4, 51, 4, 2, 5, 6, 7, 4, 4, 101, 4, 4] 3 [7, 51, 101]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [80, 80, (-40), (-1), 82] 2 [80, 82]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5)] 5 [30, 100, 100, 100, 100]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [3, 3, 6, 7, 4, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [100, 80, (-100), 100, (-100), (-100), 100, 100, 100, (-100)] 7 [(-100), 80, 100, 100, 100, 100, 100]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [3, 3, 6, 7, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [(-100), 100, (-101), (-100), 100, (-5), 100, 3, (-100), 100, 999] 4 [100, 100, 100, 999]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), 5, (-5), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [100, 80, (-100), 100, (-100), 100, (-100), 999, 100, (-100), 100, (-100)] 6 [100, 100, 100, 100, 100, 999]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [999, (-60), 9, 49, (-20), 30, (-40), 50] 3 [49, 50, 999]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [100, 80, (-100), 5, (-100), 100, (-100), 100, (-100), 100, (-100)] 6 [5, 80, 100, 100, 100, 100]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [80, (-1), 6, 80, 81, (-2)] 0 []
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [4, 5, 2, 5, 5, 4, 8, 4, 4, 5, 5, 4, 5] 2 [5, 8]
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 1] 8 [(-1), 0, 0, 0, 1, 1, 1000, 1000]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [4, 2, 6, 7, 4, 4, 4] 2 [6, 7]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [2, 5, 6, 7, 4, 8, 4, 4, 4] 9 [2, 4, 4, 4, 4, 5, 6, 7, 8]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [4, 4, 2, 5, 6, 7, 4, 8, 4, 4, 4] 9 [4, 4, 4, 4, 4, 5, 6, 7, 8]
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [80, (-1), 6, 80, 80, 80] 1 [80]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [49, (-20), 30, (-40), 50, (-60)] 3 [30, 49, 50]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [1000, 49] 0 []
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [2, 10, 10, 0, 1] 1 [10]
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [4, 2, 5, 6, 9, 4, 8, 4, 4] 3 [6, 8, 9]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [79, 80, (-1), (-1), (-1)] 3 [(-1), 79, 80]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [10, (-20), 30, 30, 49, (-60), (-20)] 3 [30, 30, 49]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-100)] 5 [(-5), 100, 100, 100, 100]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [51, 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5)] 6 [30, 51, 100, 100, 100, 100]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [3, 3, 5, 6, 7, 4, 8, 6, 4, 4] 2 [7, 8]
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [8, (-60), 10, (-1), 10, 79] 3 [10, 10, 79]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [2, 51, 10, 0, 1] 2 [10, 51]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [80, (-1), 6, 80, 81, (-1), (-2)] 3 [80, 80, 81]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [(-999), 80, 80, (-40), (-1), 82] 2 [80, 82]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [(-5), (-5)] 0 []
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [(-100), 100, (-100), 100, (-5), 100, (-101), 100, (-5), (-5), 100] 0 []
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [80, (-1), 6, 80, 81, 78, (-1), (-2)] 2 [80, 81]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [3, 243, 3, 5, 6, 7, 5, 8, 4, 4, 4] 2 [8, 243]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [4, (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5), (-100)] 4 [100, 100, 100, 100]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [4, 5, 6, 7, 5, 8, 5, (-400), 4, 4, 4] 3 [6, 7, 8]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [(-100), 100, (-101), (-100), 100, (-5), 100, 3, (-100), 79, 999] 4 [100, 100, 100, 999]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [80, (-1), 81, (-1), (-1)] 3 [(-1), 80, 81]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [100, 5, (-100), (-5), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 6 [100, 100, 100, 100, 100, 100]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5] 11 [2, 4, 4, 4, 4, 5, 5, 5, 6, 7, 8]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [1, 2, 80, 3, (-23), 243, (-400), (-400), 0, 1] 2 [80, 243]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [(-100), 100, (-100), 100, 101, (-5), 100, (-100), 99, 999, 999] 5 [100, 100, 101, 999, 999]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [(-100), 2, 5, 6, 3, 243, 4, 8, 4] 4 [5, 6, 8, 243]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [10, 49, 30, (-40), 50, 30] 3 [30, 49, 50]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 3 [100, 100, 100]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [4, 2, 5, 6, 7, 4, 8, 4, 4, 29, 2] 3 [7, 8, 29]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [(-100), 100, (-100), 100, (-5), 99, 100, (-100), 100, (-5), (-5)] 4 [100, 100, 100, 100]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [(-20), 51, 30, (-40), (-60), 50, 30] 4 [30, 30, 50, 51]
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [6, 5, 5, 5, 5, 5, 999, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 8 [5, 5, 5, 5, 5, 5, 6, 999]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5, 5] 3 [5, 5, 5]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [(-1), (-1), (-1)] 2 [(-1), (-1)]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [(-100), 101, 101, (-100), 100, (-100), 101, (-5), 100, (-100), (-60), 100, (-5)] 4 [100, 101, 101, 101]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [(-5), (-5), 0, (-5)] 1 [0]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [80, (-1), 7, 80, 81, 79, (-1), (-2)] 2 [80, 81]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5] 5 [5, 5, 6, 7, 8]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [(-100), 100, (-101), (-100), 100, (-5), 100, 3, (-100), 79, 999, 999] 4 [100, 100, 999, 999]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [3, 3, 5, 6, 7, 4, 8, 5, 4, 4, 4] 4 [5, 6, 7, 8]
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [8, (-60), 10, (-1), 6, 10, 80] 6 [(-1), 6, 8, 10, 10, 80]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [(-1), (-1), (-1)] 3 [(-1), (-1), (-1)]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5), (-5)] 6 [(-5), 30, 100, 100, 100, 100]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [4, 51, 4, 2, 5, 6, 7, 4, 4, 4, 4, 4] 5 [4, 5, 6, 7, 51]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [(-100), 100, (-100), 100, 100, (-100), 99, 999] 5 [99, 100, 100, 100, 999]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [2, 3, (-23), 243, (-400), (-400), 0] 3 [2, 3, 243]
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [(-20), 30, (-40), (-60), 50, 30] 4 [(-20), 30, 30, 50]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), 101, (-5)] 4 [5, 5, 5, 101]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [0, 0, 0, (-1), 1000, (-1000), 1000, (-1000), 0] 8 [(-1000), (-1), 0, 0, 0, 0, 1000, 1000]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [1, 2, 80, 3, 243, (-400), (-400), 0] 2 [80, 243]
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [4, 4, 2, 5, 6, 7, 4, 8, 4, 4, 4, 4] 9 [4, 4, 4, 4, 4, 5, 6, 7, 8]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [4, 5, 6, 242, 4, 8, 4] 4 [5, 6, 8, 242]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [(-100), 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-6), 100] 3 [100, 100, 100]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [4, 2, 5, 6, 7, 4, 8, 4, 4, 29, 2] 2 [8, 29]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [(-1), (-1000), 0, 4, (-1), 1000, (-1000), 1000, (-1000)] 8 [(-1000), (-1000), (-1), (-1), 0, 4, 1000, 1000]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [80, (-1), 6, 80, 81, 78, (-1)] 2 [80, 81]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [10, (-20), 11, 30, (-40), 50, (-60)] 3 [11, 30, 50]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [(-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5), (-100)] 3 [100, 100, 100]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [(-20), 51, 30, (-40), 50, (-60), 50, (-40)] 3 [50, 50, 51]
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [5, 5, 6, 5, (-6), 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 6]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [4, 2, 99, 81, 6, 2, 4, 8, 4, 4, 4, 8] 2 [81, 99]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [5, 5, 5, 5, 5, 5, 5, 5, 5, 51, (-5), (-5), (-5), (-5), (-5), (-5)] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 51]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [2, 4, 2, 5, 6, 7, 4, 4, 2] 3 [5, 6, 7]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [7, 8, 101, 101, (-60), (-1), 6, 80] 1 [101]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [100, 80, (-100), (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [0, 100, 80, (-100), 100, (-100), 100, (-99), (-100), (-99), 100, (-100), 100, 0, (-99)] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [(-100), 100, (-100), 99, (-5), 100, (-100), 100, (-5)] 5 [(-5), 99, 100, 100, 100]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [(-40), (-1000)] 2 [(-1000), (-40)]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-60), (-5), (-5), (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [4, 2, 30, 5, 6, 7, 5, 8, (-400), 4, 4] 3 [7, 8, 30]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [2, 4, 2, 5, 6, 7, 4, 4, 4, 4, 4] 4 [4, 5, 6, 7]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5)] 11 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [1000, (-1000)] 0 []
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [3, 3, 5, 7, 4, 8, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [(-100), 2, 5, 6, 243, 4, 8, 4, 4] 4 [5, 6, 8, 243]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [1, 3, (-23), 243, (-400), (-400), 0, 3, 3] 2 [3, 243]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [4, 2, 5, 6, 242, 4, 8, 4] 5 [4, 5, 6, 8, 242]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [7, (-60), (-1), 6, 10, 80] 3 [7, 10, 80]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [(-100), 100, (-100), 100, 101, (-5), 100, (-101), 100, (-5), (-5)] 4 [100, 100, 100, 101]
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [4, 5, 6, 7, 4, 4, 4] 2 [6, 7]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [(-1), (-1)] 0 []
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5), (-5)] 2 [100, 100]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [80, 6, 80, 81, (-1), (-2)] 3 [80, 80, 81]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [2, 4, 2, 5, 6, 7, 5, 4, 4, 4, 4, 4] 3 [5, 6, 7]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5), 100] 3 [100, 100, 100]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [(-100), 100, (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 6 [(-5), (-5), 100, 100, 100, 100]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [(-100), 100, (-1), (-100), 100, (-5), 100, (-100), 100, (-5), (-5)] 2 [100, 100]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [1, 0, 0, 0] 1 [1]
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [(-6), (-5)] 0 []
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), 5] 11 [(-5), 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [(-100), 100, (-100), 101, (-5), 100, (-100), (-60), 100, (-5), (-100)] 6 [(-5), (-5), 100, 100, 100, 101]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), 5] 3 [5, 5, 5]
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5] 10 [4, 4, 4, 4, 5, 5, 5, 6, 7, 8]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [6, 5, 5, 4, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 5 [5, 5, 5, 5, 6]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [100, 80, (-100), 100, (-100), 100, (-99), (-100), (-100), 100, 0, (-100)] 6 [0, 80, 100, 100, 100, 100]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [3, 3, 5, 6, 7, 4, 4, 5, 4, 4, 4] 5 [4, 5, 5, 6, 7]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [1, 10, 0, 1, 0] 1 [10]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [5, 80, (-1), 6, 80, 81, 79, (-1), (-2)] 1 [81]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [243, 2, 5, 6, 83, 7, 4, 8, 4, 243, 29, 4, 4] 2 [243, 243]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [80, (-1), 80, (-1000)] 0 []
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [80, 6, 80, 81, (-1), (-2), (-2)] 3 [80, 80, 81]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [100, 80, (-100), 100, (-100), 100, (-99), (-100), 100, (-100), 100, 0] 7 [0, 80, 100, 100, 100, 100, 100]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [80, 6, 80, 80, 80] 1 [80]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), 5, (-5), (-5), (-5), 4, (-5), (-5)] 3 [5, 5, 5]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5), (-5), (-5)] 10 [(-5), (-5), 5, 5, 5, 5, 5, 5, 5, 5]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [100, 80, (-100), 100, (-100), 100, 79, (-99), (-100), 100, (-100), 100, 0] 6 [80, 100, 100, 100, 100, 100]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5), (-5), (-5)] 6 [(-5), 30, 100, 100, 100, 100]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [(-1), (-1000), 0, 4, 1, (-1), 1000, (-1000), 1000, (-1000), 0] 8 [(-1), (-1), 0, 0, 1, 4, 1000, 1000]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [2, 10, 10, 0, 100] 1 [100]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [(-2), 5, 6, 7, 4, 8, 4, 4, 5] 9 [(-2), 4, 4, 4, 5, 5, 6, 7, 8]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [1, 1, 10, 0, 1] 1 [10]
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [3, 3, 5, 6, 7, 4, 8, 5, 4, 4, 4] 1 [8]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [(-100), 100, (-101), (-100), 100, (-5), 100, 3, (-100), 79, (-99), 999] 4 [100, 100, 100, 999]
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [(-100), 9, 100, (-101), (-100), 100, (-5), 100, 3, (-100), (-99), 999, 3] 4 [100, 100, 100, 999]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [80, (-1), 80, 6, 80, 81, 80, 80] 2 [80, 81]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [100, 80, 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100] 5 [100, 100, 100, 100, 100]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [(-100), 2, 7, 5, 6, 243, 8, 4] 3 [7, 8, 243]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [(-20), 30, (-40), (-60), 50, 30] 3 [30, 30, 50]
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [10, 30, 9, 49, (-60)] 4 [9, 10, 30, 49]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [2, 5, 2, 5, 6, 7, 4, 4] 2 [6, 7]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), (-100)] 7 [(-100), (-100), 100, 100, 100, 100, 100]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [80, (-1), 6, 80, 80] 0 []
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [100, (-100), (-100), 100, (-100), 100, (-100), 100, (-100), (-100)] 6 [(-100), (-100), 100, 100, 100, 100]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [4, 2, 30, 5, 6, 7, 5, 8, 4, 4] 3 [7, 8, 30]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [10, (-1000), (-20), 30, (-40), 50, 10, 10, 10] 4 [10, 10, 30, 50]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [3, 3, 6, 7, 8, 4, 4, 4, 7] 2 [7, 8]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [(-100), 100, (-100), 100, (-100), 100, (-100), 100, (-6), 100] 6 [(-6), 100, 100, 100, 100, 100]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [49] 1 [49]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [3, 3, 6, 7, 4, 8, 4, 4, 4] 1 [8]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [(-23), (-1), (-1), (-1)] 2 [(-1), (-1)]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [5, 5, 10, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), (-5), (-5)] 10 [5, 5, 5, 5, 5, 5, 5, 5, 5, 10]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [4, 2, 5, 6, 7, 4, 8, 4, 4, 5, 5, 4, 8] 2 [8, 8]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [(-1), 0, 4, 1, (-1), 1000, (-1000), 1000, (-1000)] 4 [1, 4, 1000, 1000]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [80, (-1), (-1), (-1)] 1 [80]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [80, 79, (-1), 6, 80, 80] 0 []
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [1000, 999, (-999), 999, (-999)] 2 [999, 1000]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [2, 4, 2, 5, 6, 7, 5, 4, 4, 4, 4, 4, 4] 3 [5, 6, 7]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [3, 3, 5, 6, 7, 4, 8, 5, 4, 4, 4, 4] 2 [7, 8]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100), 100, (-100)] 4 [100, 100, 100, 100]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [10, 49, (-20), 30, (-40), 50] 5 [(-20), 10, 30, 49, 50]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 1] 6 [0, 0, 1, 1, 1000, 1000]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [(-100), 100, (-100), 100, 101, (-5), 100, 82, (-100), 99, 999, 999, (-100)] 5 [100, 100, 101, 999, 999]
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [80, (-1), 6, 80, 82] 0 []
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [(-1000), (-100), 100, (-100), 100, (-5), 100, (-100), 30, 100, (-5)] 4 [100, 100, 100, 100]
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [999, 9, 49, 50, (-20), 30, (-40), 50] 3 [50, 50, 999]
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [11, 49, (-20), 30, (-40), 50, (-60)] 7 [(-60), (-40), (-20), 11, 30, 49, 50]
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), 6, (-5), (-5), (-5), (-5)] 10 [(-5), (-5), 5, 5, 5, 5, 5, 5, 5, 6]
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [100, (-100), 100, (-5), 100, (-100), 100, (-5)] 4 [100, 100, 100, 100]
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [3, 3, 5, 7, 4, 8, 4, 4, 4] 3 [5, 7, 8]
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [4, 51, 4, 2, 5, 6, 7, 4, 4, 4, 4, 4] 4 [5, 6, 7, 51]
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [(-59), 10, (-20), 30, 9, 50, (-60)] 2 [30, 50]
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [80, (-1), 6, 80, 78, 81, 79, (-1), (-2), (-1)] 2 [80, 81]
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [(-100), 100, (-101), (-100), 100, (-5), 100, 3, (-100), 79, 999, (-100)] 4 [100, 100, 100, 999]
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [244] 0 []
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [49, (-20), 100, (-40), 50, (-60)] 3 [49, 50, 100]
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [(-100), 100, (-100), 101, (-5), 100, (-100), (-60), 100, 99, (-5)] 6 [(-5), 99, 100, 100, 100, 101]
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, (-5), (-5), (-5), 101, (-5)] 0 []
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [80, (-1), (-2), (-1)] 1 [80]
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [(-5), 0, (-5), (-5), (-5)] 1 [0]
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [0, 0, 0, 1, (-1), 1000, (-1000), 1000, (-1000), 1] 9 [(-1000), (-1), 0, 0, 0, 1, 1, 1000, 1000]
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 [100, 83, 100, (-5), 101, (-100), 100, 999, 100] 5 [100, 100, 100, 101, 999]
  putStrLn "ok 1005 HEP_OK_TOKEN"
  check 1006 [0, 0, 0, (-1), 83, 1000, (-1000), 1000, (-1000), 0, 0] 9 [(-1), 0, 0, 0, 0, 0, 83, 1000, 1000]
  putStrLn "ok 1006 HEP_OK_TOKEN"
  check 1007 [3, 3, 5, 7, 4, 8, 4, 4, 4] 4 [4, 5, 7, 8]
  putStrLn "ok 1007 HEP_OK_TOKEN"
  check 1008 [80, (-2), (-1), (-2)] 2 [(-1), 80]
  putStrLn "ok 1008 HEP_OK_TOKEN"
  check 1009 [1, (-6), 3, (-23), 243, (-400), (-400), 3, 3] 2 [3, 243]
  putStrLn "ok 1009 HEP_OK_TOKEN"
  check 1010 [8, (-60), 10, (-1), 6, 10, 80] 7 [(-60), (-1), 6, 8, 10, 10, 80]
  putStrLn "ok 1010 HEP_OK_TOKEN"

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
