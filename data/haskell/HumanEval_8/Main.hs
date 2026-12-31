module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> (Int, Int) -> IO ()
check c numbers expected = do
  let result = sumProduct numbers
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] (0, 1)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [1, 1, 1] (3, 1)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [100, 0] (100, 0)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [3, 5, 7] (15, 105)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [10] (10, 10)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [2, 4, 6, 8, 10] (30, 3840)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [0, 1, 2, 3, 4, 5] (15, 0)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [(-1), 1, (-2), 2, (-3), 3] (0, (-36))
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [2, 3, 5, 7, 11, 13] (41, 30030)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1, 2, 4, 8, 16, 32] (63, 32768)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [1, 2, 3, 4, 5] (15, 120)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [0, 0, 0, 0] (0, 0)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [2, 4, 8, 16] (30, 1024)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [(-1), (-2), (-3)] ((-6), (-6))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [10, 20, 30, 40, 50] (150, 12000000)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [(-1), (-3)] ((-4), 3)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [(-1), 1, 0, 2, (-3), 3] (2, 0)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [2, 4, 8, 16, 16, 4] (50, 65536)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [0, 1, 2, 3, 4, 5, 0] (15, 0)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [0, 0, 0, 0, (-1)] ((-1), 0)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [2, 3, 13, 7, 11, 13] (49, 78078)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [3, 3, 5, 13, 0] (24, 0)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [1, 2, 3, 4, 5, 4] (19, 480)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [3, 3, 5, 0, 5] (16, 0)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [2, 3, 13, 7, 11, 13, 2] (51, 156156)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [10, 20, 30, 40] (100, 240000)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [10, 20, 30, 40, 49] (149, 11760000)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [3, 3, 5, 13, 0, 14] (38, 0)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [0, 0, 0, 0, 0] (0, 0)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [1, 2, 4, 5, 11, 2] (25, 880)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [2, 3, 5, 7, 10, 13, 5] (45, 136500)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [10, 20, 30, 40, 0] (100, 0)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [30, 30, 40, 50] (150, 1800000)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [2, 4, 8, 16, 16, 4, 16, 16, 5] (87, 83886080)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [0, 0, 0, 0, 0, 16] (16, 0)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [3, 3, 5, 13, 1] (25, 585)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [2, 4, 8, 16, 16, 4, 40] (90, 2621440)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [(-2), (-3)] ((-5), 6)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [0, 1, 2, 4] (7, 0)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [2, 49, 8, 16, 49] (124, 614656)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [2, 13, 7, 11, 13, 49] (95, 1275274)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [2, 4, 8, 16, 4] (34, 4096)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [20, 30, 40, 49] (139, 1176000)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [2, 3, 5, 7, 11, 14] (42, 32340)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [0, 1, 2, 3, 4, 5, 4] (19, 0)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [(-1), (-3), 4, (-3)] ((-3), (-36))
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [30, 30] (60, 900)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [(-3), (-3)] ((-6), 9)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [13, 20, 5, 40, 49] (127, 2548000)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [2, 49, 16, 49] (116, 76832)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [3, 3, 5, 32, 1, 14, 3] (61, 60480)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1)] (86, (-83886080))
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [2, 4, 8] (14, 64)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [1, 4, 8, 16, 32] (61, 16384)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [13, 5, 40, 49] (107, 127400)
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [2, 3, 7, 11, 14] (37, 6468)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [20, 30, 40, 49, 49] (188, 57624000)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [(-2)] ((-2), (-2))
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1), 4] (90, (-335544320))
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [2, 4, 13, 7, 11, 13, 2, 3] (55, 624624)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1), 2, 4, 16] (108, (-10737418240))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [2, (-2), 2, (-3)] ((-1), 24)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [2, 13, 7, 11, 13, 49, 16] (111, 20404384)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1), 4, 16] (106, (-5368709120))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [1, 4, 8, 16, 32, 8, 50] (119, 6553600)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [2, 4, 8, 16, 4, 16, 16, 5, (-1), 4, 16] (90, (-335544320))
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [0, 1, 2, 4, 5, 0] (12, 0)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [2, 3, 13, 7, 11, 13, 2, 1] (52, 156156)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [2, 4, 8, 16, 16, 3, 40] (89, 1966080)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [4, 8, 16, 16, 4, 4] (52, 131072)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [2, 4, 8, 16, 16, 4, 16, 5] (71, 5242880)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [0, 1, 3, 4, 5] (13, 0)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [0, 2, 3, 4, 5, 0, (-1)] (13, 0)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [13, 5, 40, 49, 49] (156, 6242600)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [1, 2, 3, 3, 5, 3] (17, 270)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [2, 4, 8, 1, 16, 4, 16, 16, 5, (-1), 2, 4, 16, 10, 8] (111, (-53687091200))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [(-1), (-2)] ((-3), 2)
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [0, 0, 0, 0, 0, 0] (0, 0)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [2, (-2), 2, (-3), 2] (1, 48)
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [2, 4, 8, 16, 4, 8, 8] (50, 262144)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [3, 3, 5, 33, 1, 14, 3] (62, 62370)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [1, 2, 3, 4, 5, 2, 0, 0] (17, 0)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [2, 49, 0, 16, 49, 49, 0] (165, 0)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, 4, 4, 11, 2, 4, 3] (31, 8448)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1), 2, 4, 16, 4, 4] (116, (-171798691840))
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [2, 4, 8, 16, 16, 4, 16, 16, 5, (-1), 2, 4, 16, 4, 4, 2] (118, (-343597383680))
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [0, 2, 3] (5, 0)
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [0, 0, 0, 0, 0, 16, (-1)] (15, 0)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [0, 0, 0, 0, 0, 1, 1, 1, 1] (4, 0)
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [3, 3, 5, 13, 1, 5, 14] (44, 40950)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [2, 4, 8, 16, 4, 16, 16, 5, (-1), 4, 20, 20, 11] (125, (-92274688000))
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [2, 8, 17, 2, 17] (46, 9248)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [1, 4, 16, 32] (53, 2048)
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [3, 3, 5, 13, 0, 0] (24, 0)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [2, (-2), 2, (-3), (-2)] ((-3), (-48))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [0, 0, 0, 0, 0, 1, 1, 1, 1, 0] (4, 0)
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [3, 3, 5, 13, 0, 14, 13] (51, 0)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [2, 8, 16, 16, 4, 30] (76, 491520)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [2, 3, 5, 7, 11, 14, 5] (47, 161700)
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [3, 5, 13, 14, 13, 40] (88, 1419600)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [(-3)] ((-3), (-3))
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [0, 1, 2, 4, (-2)] (5, 0)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [0, (-3)] ((-3), 0)
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [1, 0, 2, (-3), 3] (3, 0)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [1, 2, 8, 16, 32] (59, 8192)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [2, 4, (-6), 0, 8, (-10)] ((-2), 0)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [1, 2, 3, 10, 20, 30] (66, 36000)
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [0, 2, 5, 8, (-3), (-5)] (7, 0)
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [1, (-1), 1, (-1), 1, (-1)] (0, (-1))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [6, 1, 0, 4, 7, 3, 2] (23, 0)
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [(-2), 5, (-10), 5, (-2)] ((-4), (-1000))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [2, 10, (-5), 3, 0, (-8)] (2, 0)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (60, 1)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [2, 10, (-5), 3, 0, (-8), 10] (12, 0)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [2, 10, (-5), 30, 0, (-8), 30, 10] (69, 0)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [0, 8, 0, 0, 0, 0, 0, 8] (16, 0)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [1, 2, 3, 10, 20, 30, 10] (76, 360000)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [0, 0, 0, 0, 1, 0] (1, 0)
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [1, 1, 0, 0, 0, 0] (2, 0)
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [2, 10, 3, (-5), 3, 0, (-8)] (5, 0)
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [3, 4, (-6), 0, 8, (-10)] ((-1), 0)
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [20, 0, 0, 0, 1, 0, 0] (21, 0)
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [10, (-5), 30, 0, (-8), 30, 10] (67, 0)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 1, (-8), 0, 0, 0] ((-6), 0)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [4, (-6), 0, 8, (-10)] ((-4), 0)
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [20, 0, 0, 2, 0, 0] (22, 0)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [0, 0, 0, 0, 3, 0, 0, 0] (3, 0)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [(-10), 0, 10, 5, 8, (-3), (-5)] (5, 0)
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [0, 0, 0, 1, 0] (1, 0)
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [0, 0, 0, 0, 0, 0, 0] (0, 0)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [(-10), 0, 10, 5, 8, (-5)] (8, 0)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [4, (-6), (-8), 9, (-10)] ((-11), (-17280))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [1, (-1), 1, 1, (-2), 1, (-1)] (0, (-2))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (61, 1)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [0, 0, 0, 1, 0, 1, 0] (2, 0)
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, 2, 3, 10, 3, 20, 30] (69, 108000)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [10, 30, 0, (-8), 30] (62, 0)
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [1, 1, (-8), (-8), 0, 0, 0] ((-14), 0)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [0, 0, 1, 0, 1, 0] (2, 0)
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [0, 0, 1, 0, 1, 0, 0] (2, 0)
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [(-10), 0, 10, 5, 9, 8, (-5)] (17, 0)
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [8, (-10), 0, 10, 5, 8, (-5), 8, 8] (32, 0)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [1, 1, (-8), (-8), 0, 0, 0, 0] ((-14), 0)
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [(-9), 4, (-10), (-6), 0, 8, (-10)] ((-23), 0)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [20, 0, 0, 0, 0, 0] (20, 0)
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [0, 8, 0, 0, 0, 0, 8] (16, 0)
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (57, 1)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [1, 1, 0, 0, 0, 0, 0] (2, 0)
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [(-10), 0, 10, (-1), 8, 10, 10] (27, 0)
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [2, 3, (-5), 3, 0, (-8)] ((-5), 0)
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [10, (-5), 30, (-10), 0, (-8), 30, 10] (57, 0)
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [0, 8, 0, (-1), 0, 0, 0, 8] (15, 0)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [1, 0, 2, 5, 8, (-3), (-5)] (8, 0)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [(-9), 4, (-11), (-6), 0, 8, (-10)] ((-24), 0)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [(-10), 0, 9, 5, 8, (-3), (-5)] (4, 0)
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [8, (-10), 0, 10, 5, (-5), 8, 8] (24, 0)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [2, (-9), 10, 3, (-5), 3, 0, (-8)] ((-4), 0)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [1, 2, 3, 10, 3, 20, 30, 3] (72, 324000)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [2, 10, (-5), 0, (-8), 10] (9, 0)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [(-2), 5, (-10), 10, (-2)] (1, (-2000))
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (47, (-10))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [2, 10, (-5), 30, 0, (-8), 31, 10, 0] (70, 0)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (59, 1)
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [20, 0, 0, 2, 0] (22, 0)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [2, 10, (-5), 30, 0, (-8), 10, (-5)] (34, 0)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [(-6), 2, 4, (-6), 0, 8, (-10)] ((-8), 0)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [0, 0, 0, 1, (-2), 0, 0] ((-1), 0)
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [(-10), 0, 9, 1, 5, 8, (-3), (-5)] (5, 0)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [2, 5, (-5), 30, 0, (-8), 30, 10] (64, 0)
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [0, 0, 0, 7, 31, 0] (38, 0)
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [1, (-1), (-1), 1] (0, 1)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (61, 2)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [20, 0, 0, 0, 8, 0] (28, 0)
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [2, (-9), 4, 10, 3, (-5), 3, 0, (-8)] (0, 0)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [2, (-9), 4, 10, 3, (-5), 3, 0, (-8), 3] (3, 0)
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [1, 1, 0, 0, 0, (-1), 0, 0, 0] (1, 0)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [6, 1, 0, 7, 3, 2] (19, 0)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [10, (-5), 30, 0, 30, (-8), 30, 10] (97, 0)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [(-10), (-9), 4, (-11), (-6), 0, 8, (-11)] ((-35), 0)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [10, (-5), 30, (-10), 0, (-8), 11, 30, 10, 30, (-8)] (90, 0)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (64, 4)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [0, 0, 0, 1, 0, 1] (2, 0)
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 1)
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [2, (-9), 10, (-4), 3, (-5), 3, 0, (-8)] ((-8), 0)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [(-1), 20, 0, 0, 0, 0, 0, 0] (19, 0)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [(-6), (-4), 8, 4, (-6), 0, 8, (-10), 4] ((-2), 0)
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [(-10), 1, 10, 5, 9, 8, (-5)] (18, 180000)
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [2, 10, (-6), 3, 0, (-8), 10] (11, 0)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [2, (-9), 10, 2, (-4), 3, (-5), 3, 0, (-8), (-4)] ((-10), 0)
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [(-6), (-4), 7, 4, (-6), 0, 8, (-10), 4, 8, 0] (5, 0)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [1, 1, (-8), 0, 0, 0, 0] ((-6), 0)
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [(-10), 0, 10, (-1), 8, 10, (-10)] (7, 0)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (60, 2)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [31, (-10), 1, 10, 5, 9, 8, (-5), 10] (59, 55800000)
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [6, 1, 0, (-4), 3, 2] (8, 0)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [(-9), 4, (-10), (-6), 5, 0, 8, (-10)] ((-18), 0)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [0, 2, 5, 8, (-3), (-6), (-3)] (3, 0)
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [2, 10, 30, 0, 3, (-8), 10, (-5), 10, 0] (52, 0)
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [1, 8, 3, 20, 30] (62, 14400)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [(-9), 3, (-5), 3, 0, (-8), 3] ((-13), 0)
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [10, 2, 10, 30, 0, 3, (-8), 10, (-5), 10, 0] (62, 0)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [10, (-5), 30, 0, 30, 10] (75, 0)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [(-9), 4, (-10), (-6), 0, 8, (-10), (-6)] ((-29), 0)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [(-9), 3, (-5), 0, 3] ((-8), 0)
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [2, (-1), 1, (-1), 1, (-1)] (1, (-2))
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, 1)
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [1, 1, 0, 0, 0, (-11), 0] ((-9), 0)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [2, 10, (-5), 3, (-3), (-8)] ((-1), (-7200))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [20, 0, 0, 1, 0, 0] (21, 0)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [1, 1, 0, 0, (-1), 0, 0] (1, 0)
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [(-10), 9, 1, 5, 8, (-3), (-5)] (5, (-54000))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [10, (-5), 30, 0, (-8), 10] (37, 0)
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [(-2), 5, (-10), 10, (-2), (-2)] ((-1), 4000)
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [0, 9, 8, 0, 0, 0, 0, 8] (25, 0)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [(-2), 5, (-10), 0, (-2)] ((-9), 0)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [1, 3, 20, 30, 30] (84, 54000)
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [(-6), (-4), 8, 3, (-6), 0, 8, (-10), 4] ((-3), 0)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [1, 0, 8, 30, 30] (69, 0)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [1, (-1), 1, (-1), 1] (1, 1)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [(-9), 3, (-5), (-11), 0, (-8), 3] ((-27), 0)
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [2, 10, (-5), 3, (-3), (-8), 10] (9, (-72000))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [(-10), 0, 7, 0, 2, 2, 2] (3, 0)
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [(-10), 1, 10, 5, 9, 8, (-5), (-5)] (13, (-900000))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [2, 3, 10, 3, 20, 30] (68, 108000)
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [9, 10, (-5), (-10), 0, (-8), 30, 10] (36, 0)
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [2, 10, 2, (-4), 3, (-5), 3, 0, (-8), (-4), 10] (9, 0)
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [6, 1, 0, (-4), 2, 3, 2] (10, 0)
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [0, (-1), 1, (-1), 30, 1] (30, 0)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [(-6), 2, 4, (-6), 0, 8, (-10), (-10)] ((-18), 0)
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [8, 0, 0, 0, 0] (8, 0)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (64, 4)
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [0, 0, 0, 0, 0, 0, 0, 0] (0, 0)
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [20, 0, 0, (-10), 0, 0] (10, 0)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [2, 10, (-5), 3, (-3), (-8), (-8), 10, 10] (11, 5760000)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, 2, 3, 3, 10, 3, 20, 30] (72, 324000)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [10, (-5), 30, 0, (-8), (-6), 30, 10] (61, 0)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [(-10), 1, 10, 5, 9, 8, (-5), 11, (-5), (-10)] (14, 99000000)
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [0, 1, 10, 20, 0, 8, 10, (-10)] (39, 0)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (55, (-120))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [20, 0, 0, 0, (-9), 0, 0, 0] (11, 0)
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [1, 1, (-1), 0, 0, (-11), 0] ((-10), 0)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [2, 10, (-5), 30, 0, (-8), 31, 0] (60, 0)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [10, (-5), 30, 0, (-8), (-6), 30, 10, 10, 10] (81, 0)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [2, 10, (-5), 0, 8, (-8), 10, (-8)] (9, 0)
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [10, (-5), 0, (-8), (-6), (-7), 30, 10] (24, 0)
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [0, (-1), (-1), 30, 1] (29, 0)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [(-9), 5, (-11), (-6), 0, 8, (-10)] ((-23), 0)
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [1, 8, 29, 3, 20, 30] (91, 417600)
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [2, (-9), 4, 10, 3, (-10), (-5), 3, 0, (-8), 3] ((-7), 0)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [(-3), 1, 1, 0, 0, 0, 0] ((-1), 0)
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [2, (-9), 10, (-4), 3, (-5), 3, 0, (-8), (-9)] ((-17), 0)
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [1, 1, (-8), 0, 0, 0, 0, 0] ((-6), 0)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [(-6), 1, (-4), 7, 4, (-6), 0, 8, (-10), 4, 8, 0] (6, 0)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1] (61, 0)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [(-9), 3, (-5), 3, 0, (-8), 3, (-9)] ((-22), 0)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [1, 1, 0, (-8), 0, 0, 0, 1] ((-5), 0)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [2, 10, 3, 0, (-8)] (7, 0)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 2)
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [(-5), 30, 0, (-8), 10] (27, 0)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [2, 10, (-5), 30, 0, (-8), 31, (-8)] (52, 0)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [2, (-9), 10, 3, (-5), 3, 0, (-8), (-9)] ((-13), 0)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 0)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [21, 0, 0, 8, 0] (29, 0)
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [(-6), 1, (-4), 7, 4, (-6), 0, 8, (-11), 4, 8, 0] (5, 0)
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [0, 8, 0, 0, 21, 0, 0, 8] (37, 0)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [2, 1, 4, 0, 8, (-10)] (5, 0)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [(-10), 0, 7, 2, 2] (1, 0)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [1, 1, (-8), 1, (-8), 0, 0] ((-13), 0)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [10, (-10), (-5), 30, (-10), 0, (-8), 11, 30, (-5), 10, 30, (-8)] (75, 0)
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [8, 8, 20, 0, 0, 0, 8, 0] (44, 0)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, (-9), 4, (-11), (-6), 0, 8, (-10)] ((-23), 0)
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [(-10), 0, 6, 10, 5, 9, 8, (-5)] (23, 0)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [1, 1, 0, 0, 1, 0, 0, 0] (3, 0)
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [2, 30, 10, 3, 20, 30] (95, 1080000)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [10, (-5), 30, (-10), 0, (-8), 11, 30, 10, 30, (-8), 0, 30, (-8)] (112, 0)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (50, (-6))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [(-10), 1, 10, 5, 9, 8, (-5), (-5), 9] (22, (-8100000))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [(-6), (-4), 8, 3, (-6), 0, 8, (-10)] ((-7), 0)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [2, 10, 3, (-5), 2, (-1), (-8)] (3, (-4800))
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [(-3), 1, 1, 0, 0, 0, 1, 0] (0, 0)
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [1, 1, (-8), 0, 0, 0, 1, 0, 0] ((-5), 0)
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [2, 2, (-4), 3, (-5), 3, 0, (-6), (-3), 10] (2, 0)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [2, (-9), 4, 10, 3, (-5), 3, 0, 3] (11, 0)
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [1, 0, (-8), 0, 0, 0] ((-7), 0)
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [10, 9, 1, 5, 8, (-3), (-5)] (25, 54000)
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [1, 0, (-8), 0, 0, 0, 1, (-8), 0] ((-14), 0)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [9, 10, (-5), (-10), 0, (-8), 30, 10, 10] (46, 0)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [2, (-1), 1, 1, (-1), 1, (-1)] (2, (-2))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [2, (-9), (-5), 10, (-4), 3, (-5), 3, 0, (-8), 2] ((-11), 0)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (65, 4)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 0)
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [2, (-9), 10, 3, (-5), 3, 0, (-8), (-9), 10, 2] ((-1), 0)
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [(-2), (-10), 5, (-2)] ((-9), (-200))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [(-5), 30, (-8), 10] (27, 12000)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [0, 2, 5, 8, (-7), (-3), (-6), (-3)] ((-4), 0)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [1, 2, (-5), 30, 0, (-8), 30, 10] (60, 0)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [(-5), 30, 0, (-8), 9, (-6), 30, 10, 10, 10] (80, 0)
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [2, 8, 3, 20, 30] (63, 28800)
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [10, 30, 0, (-8), 30, (-8)] (54, 0)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [(-1), 20, 30, 0, 0, 0, 0, 0, 0] (49, 0)
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [0, 0, 0, 1, 0, 0] (1, 0)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (63, 1)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [(-6), 1, (-4), 7, 4, (-6), 0, 8, (-10), 4, 8, 0, 4] (10, 0)
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1] (62, 0)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [2, (-9), 10, 3, 7, (-5), 3, (-8), (-9), (-5)] ((-11), (-20412000))
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [5, (-5), 30, 0, (-8), 30, 10] (62, 0)
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [10, 30, (-2), (-8), (-6), 30, 10, 10, 10] (84, (-864000000))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (59, 0)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [2, 10, (-5), (-6), 30, 0, (-8), 30, 10, (-8)] (55, 0)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [(-2), 31, 5, (-10), 0, 21] (45, 0)
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [0, 0, 1, 0, 0, 0] (1, 0)
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [1, (-1), 1, (-1), 1, 1] (2, 1)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [10, (-5), 30, (-10), 0, (-8), 11, 30, 10, 30, (-8), (-8)] (82, 0)
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [2, 30, 10, (-3), 3, 20, 30, 2] (94, (-6480000))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [2, (-9), 10, (-5), 3, 21, (-8), (-9), 10] (15, 40824000)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [10, (-1), (-5), 30, (-10), 0, (-8), 11, 30, 10, 30, (-8), (-8)] (81, 0)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 2, 3, 10, 3, 30, 3] (52, 16200)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [(-9), 4, (-10), (-6), 8, (-6)] ((-19), 103680)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [2, 2, (-4), 3, (-5), 3, 0, (-3), 10] (8, 0)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [20, 0, 0, (-9), 0, 0, 0] (11, 0)
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [(-10), 0, 5, 8, (-5)] ((-2), 0)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [10, (-10), (-5), 30, 0, (-8), 11, 30, (-5), 10, 30, (-8)] (85, 0)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [2, 10, (-5), (-6), 30, 0, (-8), 30, 10, (-8), 2] (57, 0)
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [(-6), (-4), 8, 3, (-6), 0, 8, (-10), (-6)] ((-13), 0)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [2, 5, (-5), 30, 0, (-8), 30] (54, 0)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [2, 8, 3, 20, 30, (-11), 30] (82, (-9504000))
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [2, 10, (-5), 30, 0, (-7), 31, 10] (71, 0)
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [2, 3, (-5), 0, 20, 2] (22, 0)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [2, 3, 10, (-4), 3, 4, 30] (48, (-86400))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [1, 20, 0, 0, 1, 0, 0] (22, 0)
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, (-7), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1] (54, 0)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [2, 4, (-6), 0, 8, (-10), (-10), (-6)] ((-18), 0)
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [(-2), 5, (-10), (-2), (-2), (-2)] ((-13), (-800))
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [(-8), 2, 4, (-6), 0, 8, (-10)] ((-10), 0)
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [(-2), 5, (-10), (-2), (-2)] ((-11), 400)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [2, 10, (-5), 30, 0, (-7), (-7), 31, 10] (64, 0)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [2, 20, 0, 0, 1, 0, 0] (23, 0)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [(-2), 5, (-10), 5, (-2), (-2)] ((-6), 2000)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 1, 8] (10, 8)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [2, (-9), 4, 10, 3, (-5), 3, 0, 3, 3] (14, 0)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [(-6), 2, (-4), 8, 4, (-6), 0, 0, 8, (-10), 4, (-6)] ((-6), 0)
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [10, 2, (-9), 10, (-5), 3, 21, (-8), (-9), 10] (25, 408240000)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [20, 0, 0, 2, 1, 0, 0, 20] (43, 0)
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [(-10), 0, 2, 2] ((-6), 0)
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [(-10), 0, 2, 2, 2] ((-4), 0)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [(-6), 2, 4, (-6), 0, 8, (-10), (-6)] ((-14), 0)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [0, 7, 0, 0, 21, 0, 0, 8] (36, 0)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [2, (-9), 10, (-5), 3, 21, (-8), (-9), 10, (-8), 2] (9, (-653184000))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [1, (-1), 1, (-1), 1, 1, (-1)] (1, (-1))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (59, 2)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [2, (-1), 11, (-5), 30, 0, (-8), 30] (59, 0)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [20, 0, 1, 0, 0] (21, 0)
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [(-6), (-4), 8, 4, (-6), 0, 8, (-10)] ((-6), 0)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [2, 10, (-6), 3, 0, 10] (19, 0)
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [8, (-10), 0, 10, 5, (-5), (-5), 8, 8] (19, 0)
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [(-8), 2, 4, (-6), 0, 7, (-10), 8] ((-3), 0)
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [3, 3, 10, 3, 20, 30] (69, 162000)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [1, (-1), 0, (-1), 0, (-11), 0] ((-12), 0)
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [6, 2, 10, (-6), 3, 0, (-8), 10, 3] (20, 0)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [3, 2, 8, 3, 20, 2, 30] (68, 172800)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, (-9), 4, (-11), (-6), 0, 8, 4, (-9)] ((-18), 0)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [1, 0, 2, 4, 8, (-3), (-5)] (7, 0)
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (45, 60)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [2, 10, 2, (-4), 3, (-4), 3, 0, (-8), (-4), 10] (10, 0)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [10, 5, (-10), 0, (-2)] (3, 0)
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [20, 0, 0, 1, (-9), 0, 0, 0] (12, 0)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [0, 1, 0, 0, 0, 0, 0, 0, 0] (1, 0)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [1, 1, 0, 0, 0, (-1), 0, 0, 0, 0, 0] (1, 0)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [10, 30, 3, (-8), 30] (65, (-216000))
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (64, (-1080))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [4, (-6), 1, 8, (-10)] ((-3), 1920)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [2, (-9), (-9), 10, 3, (-5), 3, 0, (-8), (-5)] ((-18), 0)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [1, (-9), 4, (-11), (-6), 0, (-9), 8, 4, (-9), 1] ((-26), 0)
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [1, 1, (-8), 0, 20, 0, 0, 0] (14, 0)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 0, 30, 30] (61, 0)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (52, 0)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [30, 0, 5, 8, (-5)] (38, 0)
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 4)
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [0, 8, 0, (-1), 0, (-1), 0, 8, 0, 0] (14, 0)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [(-2), 5, (-10), 21, 5, (-2), 5] (22, (-105000))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [6, 6, 1, 0, 7, 2, 2] (24, 0)
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [2, 10, (-5), 30, 0, (-7), (-7), (-11), 10, 30] (52, 0)
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [(-10), 0, 10, 5, 9, 8, (-5), 8] (25, 0)
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [10, 30, 3, 30] (73, 27000)
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [(-10), 0, 7, 0, 2, 2, 2, 2, 2] (7, 0)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [2, (-9), 10, 2, (-4), 3, (-5), 3, 0, (-8), (-4), (-4)] ((-14), 0)
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [21, 8, 0] (29, 0)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [2, 20, (-7), 0, 1, 0, 0] (16, 0)
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [0, 1, 0, 0, 0, (-9), 0, 0] ((-8), 0)
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [6, (-1), 1, 1, 0, 0, (-10), 0, 0] ((-3), 0)
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [(-1), 20, 0, 0, 0, 29, 0, 0, 0] (48, 0)
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (59, 0)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, 0)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [(-9), 4, (-10), (-6), 5, 8, (-10)] ((-18), 864000)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [8, 8, 20, (-1), 0, 0, 8, 0] (43, 0)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [(-2), 5, (-10), 5, (-2), (-2), 5] ((-1), 10000)
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [(-6), 1, (-4), 7, 4, (-6), 8, (-11), (-5), 4, 8, 0, (-4)] ((-4), 0)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [10, (-5), 30, (-10), 0, (-8), 30, 11, 10] (68, 0)
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [1, 0, 0, 0, (-1), 0, 0, 0, 0] (0, 0)
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [8, (-10), 0, 10, (-5), (-5), (-5), 8, 8] (9, 0)
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [(-6), 2, 4, (-6), 5, 0, 8, (-10), 2] ((-1), 0)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (64, 1)
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [2, 10, (-5), (-6), 30, 0, (-8), 30, 10, (-8), (-8)] (47, 0)
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [2, 10, 2, (-4), 3, (-4), 3, 0, (-8), (-4), 10, 2, (-8)] (4, 0)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [10, (-5), 30, 0, (-7), (-6), 30, 10, 10, 10, 10] (92, 0)
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, 1, 0, 0, (-4), (-1), 0, 0, 0] ((-3), 0)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [(-3), 2, 3, 10, 3, 20, 30] (65, (-324000))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [1, 2, 3, 3, 10, 3, 20, 30, 2] (74, 648000)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [(-6), (-4), 8, 3, (-6), 0, 8, (-3), (-10)] ((-10), 0)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [2, 3, 10, (-5), (-9), 3, (-3), (-8)] ((-7), 194400)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [20, (-8), 0, 0, 2, 0] (14, 0)
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [30, 0, (-8), 30] (52, 0)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [2, (-9), 10, 2, (-4), 3, (-5), 3, 0, (-8), (-4), (-8)] ((-18), 0)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [0, 0, 1, (-9), 0, 0, 0] ((-8), 0)
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [2, (-9), 10, 2, 3, (-5), 3, 0, (-8), (-4), (-8)] ((-14), 0)
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [(-2), (-1), 31, 5, (-10), 0, 21] (44, 0)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [0, 1, 0, 1, 0] (2, 0)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [3, 3, (-6), 8, (-10)] ((-2), 4320)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [10, (-1), (-5), 30, (-10), 0, (-8), 11, 30, 10, 30, (-8), 12, (-8)] (93, 0)
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [10, 30, 0, (-7), (-6), 30, 10, 10, 10, 10] (97, 0)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [(-5), 30, 0, 30, 30] (85, 0)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [0, 1, 10, 20, 0, 8, 10, 0, 1] (50, 0)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 1)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [2, 10, (-5), 0, 8, (-8), 10, (-8), 10] (19, 0)
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [2, 10, 2, 0, (-4), 3, (-5), 3, 0, (-8), (-4), 10] (9, 0)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (64, 8)
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [10, 2, 9, 30, 0, 3, (-8), 10, (-5), 10, 0] (61, 0)
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [20, 0, (-2), 0, 0, 0] (18, 0)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [0, 1, 10, 20, 0, 8, 10, 0, 0, 1] (50, 0)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [0, 0, (-1), 1, 0, 0, 11, 0] (11, 0)
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [10, (-5), (-10), 0, (-8), 30, 10] (27, 0)
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [4, (-1), (-6), 0, 8, 21, (-10)] (16, 0)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [(-6), 2, 3, (-6), 0, 8, (-10)] ((-9), 0)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [1, 1, 0, 0, (-4), (-1), 0, 0, 11] (8, 0)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [(-1), 2, (-5), 30, 0, (-8), 31, (-8)] (41, 0)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [2, (-6), 4, (-6), 0, (-10), (-10), (-6)] ((-32), 0)
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [2, 2, (-4), 3, (-5), 3, 0, (-3), 10, 3] (11, 0)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 9, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (95, 4320)
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [0, 1, 10, 20, 0, 8, 0, 0, 1] (40, 0)
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [1, 1, 1, 1, (-6), 1, 1, 0, 1, 1, 1, 7, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (52, 0)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [2, 10, (-5), (-6), 30, 0, (-8), 30, 10, (-8), 10] (65, 0)
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (60, 2)
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, (-9), 4, (-11), 3, (-6), 0, (-10)] ((-28), 0)
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [20, 0, 0, 1, (-9), 0, 0, 0, 0] (12, 0)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [1, 1, 1, 7, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 29, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (96, 812)
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [10, 0, (-7), (-6), 30, (-7), 10, 10, 10] (50, 0)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [2, 10, (-5), 30, 0, (-8), (-7), (-7), (-11), 10, 30, 0, 30] (74, 0)
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [(-10), 9, 0, 5, 8, (-5)] (7, 0)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [10, (-5), (-8), 0, (-8), (-6), (-7), 30, 10] (16, 0)
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 10, 5, 9, 8, (-5), 11, (-5), (-10)] (24, (-9900000))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [(-10), 0, 2, 1] ((-7), 0)
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 452 [2, (-9), 10, (-4), 3, (-5), 0, (-8)] ((-11), 0)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [(-8), 2, 4, 0, 8, (-10)] ((-4), 0)
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [0, 0, 0, (-9), 0, 0, 0] ((-9), 0)
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [2, (-7), (-9), 10, 3, (-5), 3, 0, (-8), (-9)] ((-20), 0)
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [10, 3, (-8), 30] (35, (-7200))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [20, 0, 0, 2, 1, 6, 0, 20] (49, 0)
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [(-6), (-4), 8, 3, (-6), 0, (-3), 8, (-10), (-6)] ((-16), 0)
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [10, (-5), 30, 0, 30, (-8), 30, 10, (-8)] (89, 0)
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [0, (-1), (-1), 30, (-8)] (20, 0)
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [0, 1, 10, 20, 0, 8, 10, 0, 0] (49, 0)
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [20, 0, 0, 2, 1, 0, 13, 0, 12, 20] (68, 0)
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [(-6), (-4), 8, 4, (-6), 0, 8, (-10), 4, (-6), (-10)] ((-18), 0)
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [1, 1, 0, 0, 0] (2, 0)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [1, 1, 0, 0, 0, 29, (-1), 0, 0, 0, 0, 0] (30, 0)
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [1, 2, 3, 10, 19, 30, 10, 10, 1] (86, 3420000)
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [(-1), 20, 0, 0, 0, 29, 0, 0, 0, 0, 20] (68, 0)
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [1, 1, (-1), 0, 0, 0, 1, 1] (3, 0)
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [(-6), 1, (-4), 7, 4, (-6), 9, (-11), (-5), 4, 8, 0, (-4)] ((-3), 0)
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 21, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (77, 0)
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [8, (-10), 0, 10, 5, (-5), (-5)] (3, 0)
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [0, 0, 0, 21, 0, 0] (21, 0)
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [(-2), 5, (-10), 10, (-2), 10] (11, (-20000))
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [10, 0, (-7), (-6), 30, (-7), 10, 10, 10, 10] (60, 0)
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [11, 2, 10, (-4), 3, (-5), 0, (-8), (-9)] (0, 0)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [1, 2, 3, 10, 19, 30, 10, 10, 1, 19] (105, 64980000)
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [2, 4, (-5), 0, 8, (-10)] ((-1), 0)
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [2, 10, (-4), 3, (-5), 3, 0, (-8), (-4), 10] (7, 0)
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [10, 21, 3, (-8), 30] (56, (-151200))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [20, 0, 0, 1, (-9), 0, (-1), (-4)] (7, 0)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [13, 2, (-1), 1, (-1), 1, (-1)] (14, (-26))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [8, (-10), 0, 10, 5, (-5), (-9), 8, (-9)] ((-2), 0)
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [21, 0, 8, 0] (29, 0)
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [20, 0, 0, (-9), 0, 0, 0, 0] (11, 0)
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [1, 1, 0, 0, 0, (-11), 0, 0] ((-9), 0)
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [2, (-9), 10, 2, (-4), 3, (-5), 3, 0, (-8), (-4), (-4), (-5)] ((-19), 0)
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [0, 0, 0, 1, 0, 0, 0] (1, 0)
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [(-10), 0, 9, 1, 5, 8, (-2), (-5)] (6, 0)
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 2)
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [5, (-5), 30, 0, (-8), 30, 11] (63, 0)
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [9, (-5), 8, (-10), 0, (-8), 30, 10] (34, 0)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [10, (-4), (-5), (-8), 0, (-8), (-6), (-7), 30, 10] (12, 0)
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [(-7), 2, (-6), 4, (-6), 0, (-10), (-10), (-6)] ((-39), 0)
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [(-6), 1, (-4), 7, 4, (-6), 0, (-11), 4, 8, 0] ((-3), 0)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [0, 1, 10, (-1), 20, 0, 8, 0, 0, 1, 20] (59, 0)
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [1, 1, (-8), 1, (-8), 0, 0, 0] ((-13), 0)
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [21, 1, 0, 0, 8, 0] (30, 0)
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [4, 4, (-6), 0, 8, (-10), 4] (4, 0)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [(-5), 30, 0, 30, 30, 30] (115, 0)
  putStrLn "ok 499 HEP_OK_TOKEN"
  check 500 [(-1), 20, 30, 0, 0, 0, 0, 0] (49, 0)
  putStrLn "ok 500 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 501 [(-3), 1, 1, 9, 0, 0, 0] (8, 0)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [1, 1, (-1), 0, 0, 2, 0, 1, 1] (5, 0)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [1, 1, (-8), 1, (-8), 0, 0, 1] ((-12), 0)
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [(-1), 1, 1, 0, 0, 0, 0, 0] (1, 0)
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [(-9), 4, (-10), (-6), 6, 0, 8, (-10), 8, 8] ((-1), 0)
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [2, 10, 2, (-4), 3, (-5), 3, 0, (-7), (-4), 10] (10, 0)
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [9, 0, 5, 6, 8] (28, 0)
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [3, 2, 8, 3, 20, 13, (-2), 2, 2] (51, (-299520))
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [10, (-5), (-10), 30, 10, (-5)] (30, (-750000))
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [1, 1, 2, 2, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, (-480))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [6, (-1), 1, 1, 0, 0, (-10), (-9), 0, 0, 0] ((-12), 0)
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [1, 2, 3, 10, 3, 3] (22, 540)
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [1, 1, 0, 0, 1, 0, 0, (-7)] ((-4), 0)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [21, 0, 8, 0, 21] (50, 0)
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [0, 10, (-8), 20, 0, 8, 10, 0, 0] (40, 0)
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [2, 10, (-4), 3, (-3), (-8), (-8), 10, 10, (-8)] (4, (-36864000))
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [1, 1, (-8), 1, (-8), 0] ((-13), 0)
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [10, (-5), 30, (-10), 0, (-8), 11, 30, 10, (-8), (-8)] (52, 0)
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [0, 0, 0, 21, 0, 0, (-1), 0] (20, 0)
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [1, 1, (-8), 1, (-8), 0, 0, 0, (-8), (-8)] ((-29), 0)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 9, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (96, 4320)
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [8, 8, 9, (-1), 0, 0, 8, 0] (32, 0)
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [(-5), 30, 6, 10] (41, (-9000))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [8, (-1), 1, (-2), 1] (7, 16)
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [(-10), 1, 10, 5, 9, (-5), (-5)] (5, (-112500))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [0, 0, 0, 31, 0, 0] (31, 0)
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [0, (-5), 0, 1, 0, 1] ((-3), 0)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [(-8), 2, (-5), 4, (-6), 8, 20, (-10)] (5, 3072000)
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [0, 8, 0, 0, 12, 21, 0, 0, 8] (49, 0)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [10, (-5), 0, (-8), (-6), (-7), 30, (-3)] (11, 0)
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [21, (-11), 8, 0, 21] (39, 0)
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [(-6), 1, (-4), 7, 4, (-6), 8, (-11), (-5), 8, 0, (-4)] ((-8), 0)
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [2, (-9), 10, 2, (-4), 3, (-5), 3, 0, (-8), (-6), (-4), (-4), (-5)] ((-25), 0)
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [2, (-9), 10, (-4), 3, (-9), (-5), 3, 0, (-8), (-9), 10, 10, 3] ((-3), 0)
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [1, 1, (-1), 0, (-1), 0, 1, 1, 1, 0] (3, 0)
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [2, 2, (-4), 3, (-5), 0, 30, 10] (38, 0)
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [10, (-5), (-10), 0, (-8), 30, 10, (-5)] (22, 0)
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [20, 0, 0, 0, (-9), 0, 0, 0, 0] (11, 0)
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [0, 0, 0, 1, (-2), 0, 0, 1] (0, 0)
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [1, 1, 1, 1, 1, 4, 6, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (67, 0)
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [(-6), (-4), (-4), 7, 4, (-6), 0, 8, (-10), 4, 8, 0] (1, 0)
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [(-2), 5, (-10), (-2), (-1), (-2)] ((-12), (-400))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [2, 10, 2, (-4), 3, 3, 0, (-8), (-4), 10, 10] (24, 0)
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [2, 10, (-5), 3, (-3), (-8), 3] (2, (-21600))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [2, (-9), 10, 3, (-5), 3, (-8), (-9), (-5)] ((-18), (-2916000))
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 2)
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [1, 1, 1, 1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 6)
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 1, 1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, (-120))
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [20, 0, (-10), 0, 0] (10, 0)
  putStrLn "ok 549 HEP_OK_TOKEN"
  check 550 [1, 0, 0, 0, (-1), 0, 0, 0] (0, 0)
  putStrLn "ok 550 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 551 [1, 1, 1, 1, 1, 1, 1, (-7), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1] (55, 0)
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [9, 10, (-5), (-10), 0, (-8), 30] (26, 0)
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [1, 1, 1, 0, 0, (-1), 0, 0] (2, 0)
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [(-6), (-9), (-10), 1, (-4), 7, 4, (-6), 9, (-11), (-5), 4, 8, 0, (-4)] ((-22), 0)
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [2, 10, 2, (-4), 3, 3, 0, (-8), (-4), 10] (14, 0)
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [2, 5, (-5), 30, 0, (-8), 30, 30] (84, 0)
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [(-10), 1, 10, 5, (-8), 8, 6, (-5), (-5), 9] (11, 43200000)
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [10, 30, 30, (-8)] (62, (-72000))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [0, 6, 0, (-9), 0, 0, 0] ((-3), 0)
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [2, 2, (-4), 3, (-5), 3, 0, 10, 3] (14, 0)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [13, 30, 30, (-8)] (65, (-93600))
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [21, 0, 0, 8, 0, 0] (29, 0)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [10, 6, 30, 0, (-7), 31, 10] (80, 0)
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [1, 1, (-6), 2, 2, 1, 1, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (53, 5760)
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [(-5), 30, (-10), 0, (-8), 30, 10] (47, 0)
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [2, 10, (-4), 0, 8, (-8), 10, (-8), 10] (20, 0)
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [(-3), (-7), 1, (-4), 0, 0, 0, 0] ((-13), 0)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [(-10), 0, 1, 0, 0, 0, (-9), 0, 0] ((-18), 0)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [2, (-9), 10, 2, (-4), 2, (-5), 3, 0, (-8), (-4), (-4)] ((-15), 0)
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [(-6), 2, 4, (-6), 0, 8, (-6), (-10)] ((-14), 0)
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [6, 1, 0, 30, (-4), 3, 2, (-4)] (34, 0)
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [1, 1, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, 0)
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [20, 0, 0, 0, 0, 0, 0] (20, 0)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [3, 4, (-6), 0, 8, (-10), (-6)] ((-7), 0)
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [(-4), 30, 0, (-8), 9, (-6), 30, 10, 8] (69, 0)
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [0, 0, 0] (0, 0)
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [2, (-9), (-5), 10, (-4), (-3), 3, (-5), 3, 0, (-8), (-9), 2] ((-23), 0)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [9, 0, 5, 6, 8, 5] (33, 0)
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [(-2), (-10), 10, (-2), (-2)] ((-6), 800)
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [(-1), 20, 0, 0, 0, 29, 0, 0, 0, 0, 20, 0, 0] (68, 0)
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [1, 0, 0, 0, 0] (1, 0)
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [0, (-1), 0, 0, 0, 0, 0] ((-1), 0)
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [(-2), 5, (-9), 10, (-2), 10] (12, (-18000))
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [0, 0, 0, 0, 1, 0, 0, 0] (1, 0)
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [9, 0, 5, 4, 8] (26, 0)
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 31, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (94, 31)
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-10), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (47, (-10))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [2, (-5), 30, 0, (-8), 31, (-8)] (42, 0)
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [5, (-5), 30, 0, (-8), 30, 4] (56, 0)
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [10, (-5), 30, (-10), 0, (-8), 30, 10, 10, (-10)] (57, 0)
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [8, (-10), 0, 10, 5, (-5), (-5), 8, (-9), 8] (10, 0)
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [1, (-8), 1, 20, 30, 30] (74, (-144000))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [0, 20, (-1), 1, (-1), 30, 1] (50, 0)
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [8, 0, 0, 0] (8, 0)
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [(-10), 0, 7, 0, 2, 2, 2, 7] (10, 0)
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [2, 10, (-5), 0, 8, (-8), 10, (-8), (-5)] (4, 0)
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [(-3), (-7), 8, 1, (-4), 0, 0, 0, 0] ((-5), 0)
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [(-9), 4, (-10), (-6), 5, 0, (-10), 8, (-10), 4] ((-24), 0)
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [(-1), 20, 30, 0, 0, 0, 0] (49, 0)
  putStrLn "ok 599 HEP_OK_TOKEN"
  check 601 [0, 9, 1, 10, 19, 0, 8, 10, (-10)] (47, 0)
  putStrLn "ok 601 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 602 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 31, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (95, 31)
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [1, 1, 0, 0, 0, 1, 0, 0] (3, 0)
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [8, (-10), 10, 5, (-5), (-9), 8, (-9)] ((-2), 12960000)
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [(-9), (-2), 4, (-10), (-6), 5, 0, 8, 9] ((-1), 0)
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [(-5), 30, (-4), 0, 30, 30, 30, 30] (141, 0)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [(-3), 2, 10, 20, 20, 20, 30] (99, (-14400000))
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [10, (-5), 30, 0, (-8), 30, 10, 10] (77, 0)
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [10, 6, 30, 0, (-7), 30, 10] (79, 0)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [2, (-9), 10, 2, (-4), 2, (-5), 3, 0, (-8), (-4), (-5)] ((-16), 0)
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [(-6), (-4), 7, 4, (-6), 0, 8, (-11), (-10), 4, 8] ((-6), 0)
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [0] (0, 0)
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [1, 0] (1, 0)
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [0, 1, 2, 3, 4] (10, 0)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [(-5)] ((-5), (-5))
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [1] (1, 1)
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [(-1)] ((-1), (-1))
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [2, 0, (-3)] ((-1), 0)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (30, 1)
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [2147483647, (-2147483648)] ((-1), (-4611686016279904256))
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [6, 1, 0, 4, 7, 3, 7, 2] (30, 0)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [6, 1, 0, 4, 3, 7, 2] (23, 0)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (61, 2)
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [2, 3, 10, (-5), (-10), 0, (-8)] ((-8), 0)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (52, 0)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (55, (-18))
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [6, 1, 0, 4, 7, 3, 7, 2, 2] (32, 0)
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [6, 30, 0, 4, 3, 7, 2] (52, 0)
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (47, 108)
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [30, 0, 4, 3, 3, 7, 2] (49, 0)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [2, 10, 4, 3, 0, (-8)] (11, 0)
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [6, 0, 7, 3, 7, 2, 2] (27, 0)
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [2, 4, (-6), 0, 8] (8, 0)
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, (-36))
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [0, 2, 0, 0, 0, 0] (2, 0)
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [1, 2, 4, (-6), 0, 8] (9, 0)
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [0, 2, 5, 8, (-3), (-5), (-5)] (2, 0)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [2, 4, (-6), 0, 8, (-10), 4] (2, 0)
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [6, 1, 0, 4, 8, 4, 7, 3, 7, 2, 2] (44, 0)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 2, 4, 0, 8, 1] (16, 0)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [0, 0, 0, 0, 1, (-1), (-3), 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [0, 0, 0, 0, 0, 1, (-1), (-3), 0, 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [5, 1, 0, 4, 3, 7, 2] (22, 0)
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [1, 2, 4, (-3), 0, 8, 1] (13, 0)
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [1, 2, 4, (-6), 0, 8, 8] (17, 0)
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [0, 0, 0, 0, 0, (-1)] ((-1), 0)
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [2, 10, (-5), 3, 4, 0, (-8)] (6, 0)
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [1, (-1), (-1), 0, (-1)] ((-2), 0)
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [0, 2, 5, 0, 0, 0] (7, 0)
  putStrLn "ok 649 HEP_OK_TOKEN"
  check 650 [4, 0, 5, 0, 0, 0, 5] (14, 0)
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [(-1), 6, 1, 0, 4, 8, 4, 7, 3, 7, 2, (-2), (-1)] (38, 0)
  putStrLn "ok 651 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 652 [1, 2, 4, (-3), 0, (-3), 8] (9, 0)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [0, 0, 0, 0, 0, (-6), 1, (-1), (-3), 0, 0, 0, 0, 0, 0] ((-9), 0)
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [0, (-8), 5, 0, 0, 0] ((-3), 0)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [6, 7, 1, 0, 4, 7, 3, 7, 2, 2] (39, 0)
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [1, 2, (-6), 0, 8, 8, (-6)] (7, 0)
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [1, 2, 6, 10, 20, 30] (69, 72000)
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [1, 2, 4, (-6), 0, 5, 8] (14, 0)
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [6, 20, 1, 0, 4, 7, 3, 7, 2] (50, 0)
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [1, 2, (-8), 8, 8, (-6)] (5, 6144)
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [4, 3, 0, (-8), (-8), (-8)] ((-17), 0)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [2, 10, 0, (-8)] (4, 0)
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [0, 0, 0, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0] ((-20), 0)
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [5, 3, 1, 0, 4, 6, 7, 3, 2, 2] (33, 0)
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [1, 2, 10, 20, 30] (63, 12000)
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [6, 20, 1, 0, 7, 3, 7, 2, 7] (53, 0)
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [5, 2, 3, 1, 0, 4, 6, 7, 3, 2, 2, 7] (42, 0)
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [2, 5, 8, (-3), (-5)] (7, 1200)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (65, (-180))
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [(-3), 0, 2, 5, 8, (-3), (-5), (-5)] ((-1), 0)
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [0, (-1), 0, 0, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0] ((-21), 0)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [1, 2, (-6), (-6), 0, 8] ((-1), 0)
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [0, 0, 0, 1, (-1), (-3), 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1] (47, 0)
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [1, 2, 4, (-3), 0, (-3), 8, 8] (17, 0)
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1] (58, (-72))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [3, 7, 1, 0, 4, 7, 3, 7, 2, 2] (36, 0)
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1] (53, 360)
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [0, 2, 0, 10, 0, 0] (12, 0)
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1] (53, 0)
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (66, (-180))
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [2, 10, (-5), 3, 0, (-8), 2] (4, 0)
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [0, 0, 2, 0, 0, 1, 0, 0] (3, 0)
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [5, 3, 0, 4, 3, 7, 2] (24, 0)
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [3, 7, 1, 0, 4, 7, 3, 2] (27, 0)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [0, 0, 2, 0, 0, 1, 0] (3, 0)
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [0, 0, 0, 0, 1, (-3), 0, 0, 0, 0] ((-2), 0)
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [2, 5, 8, (-3)] (12, (-240))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [1, 1, 1, 1, 1, 1, 1, 2, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (49, 216)
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-1), 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (63, 180)
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [6, 20, 1, 0, 4, 7, 3, 7, 1, 2] (51, 0)
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [5, 3, 1, 4, 6, 7, 3, 2, 2] (33, 30240)
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [3, 7, 1, 0, 4, 7, 3, 7, 2, 2, (-8)] (28, 0)
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [4, (-6), (-1), 8, (-10)] ((-5), (-1920))
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [1, 2, 4, (-6), 0, 8, 8, 0, (-6)] (11, 0)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1] (58, 0)
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [1, 2, 6, (-1), 20, 30] (58, (-7200))
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [6, 2, 3, 1, 0, 4, 6, 7, 3, 2, 2, 7] (43, 0)
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [1, 1, (-1), 1, (-1)] (1, 1)
  putStrLn "ok 699 HEP_OK_TOKEN"
  check 700 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (52, 0)
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [0, 2, 5, 8, (-3), (-5), (-5), 2] (4, 0)
  putStrLn "ok 701 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 702 [2, 0, 10, (-5), 3, 0, (-8), 2] (4, 0)
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [0, 0, 0, 0, 1, (-3), 0, 0, 0, 0, 0] ((-2), 0)
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [5, 3, 4, 6, 7, 3, 2, 2] (32, 30240)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [6, 1, 0, 4, 7, 3, 2, 2] (25, 0)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [3, 7, 1, 0, 4, 7, 3, 3, 2, 0, 3] (33, 0)
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [3, 7, 1, 0, 4, 7, 3, 7, (-2), 2, (-8)] (24, 0)
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [0, 2, 5, 8, (-3), (-5), 2] (9, 0)
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [0, 0, 0, 0, 0, (-6), (-5), 1, (-1), (-3), 0, 0, 0, 0, 0, 0] ((-14), 0)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, (-18))
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [1, 1, 0, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 7, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 0)
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [2, 10, (-5), 3, (-1), (-8)] (1, (-2400))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [1, 1, 1, (-2), 1, 1, 1, 1, 2, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 5] (51, (-2160))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-1), 1, 2, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (65, 360)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [(-2), 0, 2, 5, 7, 8, 8, (-3), (-5), (-5)] (15, 0)
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [2, (-5), 3, 1, (-8), 10, (-5)] ((-2), (-12000))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [2, 4, (-6), 0, 8, (-5), (-10), 4, 4] (1, 0)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [5, 3, 4, 6, 7, 3, 1, 2, 2, 10] (43, 302400)
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [0, 0, 0, 1, 0, 0, (-6), (-5), 1, (-1), (-3), 0, 0, 0, 0, 0, 0] ((-13), 0)
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [3, 7, 1, 0, 4, 7, 4, 7, (-2), 2, (-8)] (25, 0)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [0, (-1), 0, 0, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0, 0] ((-21), 0)
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [1, 5, (-1), 1, (-1)] (5, 5)
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [2, 0, 10, (-5), 3, 0, (-7), 2] (5, 0)
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1] (57, (-72))
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1] (54, 360)
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [(-2), (-10), (-2)] ((-14), (-40))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [1, 5, (-1), 1, (-1), (-1)] (4, (-5))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [6, 1, 0, 4, 10, 3, 7, 2] (33, 0)
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (41, (-540))
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [3, 7, 1, 0, 4, 7, 3, 7, 3, 2, (-8)] (29, 0)
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [2, 4, 0, (-6), (-10), 4, 4] ((-2), 0)
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [0, 2, 5, 8, (-5), 2] (12, 0)
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [4, (-6), (-7), (-1), 30, (-10)] (10, 50400)
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [1] (1, 1)
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [5, 1, 0, 4, 30, 3, 7, 2] (52, 0)
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [1, 4, (-3), 0, 8, 1] (11, 0)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [6, (-1), 4, 7, 3, 7, 2] (28, (-7056))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [6, 2, 4, 1, 0, 4, 6, 7, 3, 2, 2, 7] (44, 0)
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [6, 2, 4, 1, 0, 4, 6, 7, 3, 2, 7] (42, 0)
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [0, 10, 0, 0, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0, 0] ((-10), 0)
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [5, 1, 1, 4, 3, 7, 2, 1] (24, 840)
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [0, (-1), 0, 0, 0, 0, 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0, 0] ((-15), 0)
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [2, 10, 0, (-10)] (2, 0)
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [6, (-2), 1, 0, 4, 10, 3, 7, 2, 2] (33, 0)
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [(-1), 6, 1, 0, 4, 8, 4, 7, 3, 7, 8, 2, 30, (-1), 6, 8] (92, 0)
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [6, 20, 0, 2, 4, 7, 3, 7, 2] (51, 0)
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [1, 2, 4, (-6), 3, 0, 8, 0, (-6)] (6, 0)
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, (-1), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 72)
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (53, 0)
  putStrLn "ok 749 HEP_OK_TOKEN"
  check 750 [6, 30, 0, 4, 7, 2] (49, 0)
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [1, 2, (-2), 4, (-3), 0, 8, 1] (11, 0)
  putStrLn "ok 751 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 752 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (55, 0)
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [2, (-5), 3, 1, (-8), 10, (-5), 3] (1, (-36000))
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [6, 6, (-3)] (9, (-108))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [6, 30, 0, 4, 3, 2] (45, 0)
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [6, 1, 0, 4, 10, 3, 7] (31, 0)
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [1, (-1), 1, (-1), 1, (-1), 1, 1, (-1)] (1, 1)
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [0, 2, 5, 8, (-3)] (12, 0)
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [6, 1, 0, 4, 3, 7, 2, 4] (27, 0)
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [6, 6, 4, 4] (20, 576)
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [2, 10, 0, (-8), (-8)] ((-4), 0)
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [6, 30, 0, 4, 7, 1] (48, 0)
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [1, 2, (-6), (-6), 0, (-10)] ((-19), 0)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [2, (-6), 0, 8, (-10), 4] ((-2), 0)
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [0, 5, 8, (-3), (-5), 2] (7, 0)
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [2, 10, (-5), (-3), 3, 0, (-8), (-3)] ((-4), 0)
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [2, 5, (-10), 8, (-3), (-5)] ((-3), (-12000))
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [5, 1, 4, 30, 3, 7, 2] (52, 25200)
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [1, 4, 30, 3, 7, 2, 30] (77, 151200)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [3, 7, 1, 0, 4, 7, 3, 2, 2] (29, 0)
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [2, 8, (-3)] (7, (-48))
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [1, 2, 4, (-3), 0, (-2), 8, 8, 0] (18, 0)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [2, 4, 0, (-6), (-10), 4, 4, 2] (0, 0)
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [10, (-8), (-8)] ((-6), 640)
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (53, 0)
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [0, 0, 30, 0, 0, 1, 0] (31, 0)
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [6, 7, 1, 0, 4, 3, 4, 7, 2, 7] (41, 0)
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [6, 20, 1, 6, 0, 8, 7, 2, 7, 8] (65, 0)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [2, 4, (-6), 0] (0, 0)
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 7, 1] (58, 0)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [2, 4, (-6), 0, (-6)] ((-6), 0)
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [0, (-8), 5, 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [1, 2, 4, (-3), 8, 1] (13, (-192))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [5, 1, 1, 4, 3, 7, 2] (23, 840)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [0, 30, 0, 0, 1, 0] (31, 0)
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [0, 0, 1, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0] ((-19), 0)
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [4, 0, (-6), (-10), 4, 2] ((-6), 0)
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, (-8), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (49, 144)
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [4, 0, (-6), (-10), 4, 2, (-10)] ((-16), 0)
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [2, 10, 9, 0, (-8), (-8)] (5, 0)
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [0, 0, 0, 0, 0, (-1), (-6), 1, (-1), (-3), 1, 0, 0, 0, 0, 0, 0] ((-9), 0)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [1, 2, 4, (-6), 0, 5] (6, 0)
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [4, (-6), (-7), (-1), 30, (-10), (-10)] (0, (-504000))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [0, 0, 1, 0, 0, (-6), (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, (-7), 0] ((-32), 0)
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 4, 1, 1, 1, 1, 1, 1] (59, 0)
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [0, 2, 4, 8, (-3), (-5), (-5), 2] (3, 0)
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [5, 1, 4, 30, 3, 7, 2, 7] (59, 176400)
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [0, 2, 0, 10, 0, 0, 0] (12, 0)
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [0, 0, 0, 0, 0, (-6), (-5), 1, (-1), (-3), 0, 0, 0, 0, (-1), 0] ((-15), 0)
  putStrLn "ok 799 HEP_OK_TOKEN"
  check 800 [4, 0, 5, 0, 0, 0, 5, 5] (19, 0)
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [3, 7, 2, 1, 0, 4, 7, 3, 2, 2] (31, 0)
  putStrLn "ok 801 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 802 [(-1), 1, 5, (-1), 1, (-1)] (4, (-5))
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [3, 7, 0, (-2), (-3), 3, 2] (10, 0)
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [2, 0, (-4), 10, (-5), 3, 0, (-8), 2] (0, 0)
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1] (61, 2)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [0, 0, 4, 0, 1, (-1), (-3), 0, 0, 0, 0] (1, 0)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 0, (-10)] ((-9), 0)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [(-2), 0, 2, 5, 7, 8, 8, (-3), (-5), (-5), 8] (23, 0)
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [6, 20, 1, 0, 7, 3, 7, 2, 7, 1] (54, 0)
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [6, 1, 0, 4, 3, 7, 2, 4, 3] (30, 0)
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [(-2), 1, (-1), (-1), 1, (-1)] ((-3), 2)
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [6, 30, 7, 0, 4, 3, 2, 0] (52, 0)
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [1, 2, (-8), (-7), 8, 8, (-6)] ((-2), (-43008))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [(-3), 0, 2, 5, 8, (-3), (-5), (-5), (-5)] ((-6), 0)
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [1, 2, (-6), 0, 0, 8, (-6)] ((-1), 0)
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [4, (-6), (-7), (-1), 1, 30, (-10)] (11, 50400)
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (54, 0)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [6, 20, 1, 0, 4, 7, 3, 7, 1, 1, 2] (52, 0)
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [0, (-8), 5, 0, 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [0, 5, 0, 0, 0, 0] (5, 0)
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [3, 7, 1, 0, 4, 7, 3, 7, 2, 30, 2] (66, 0)
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [6, 6, 4, 4, 6] (26, 3456)
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [6, 7, 2, 3, 1, 0, 4, 6, 7, 3, 2, 2, 7] (50, 0)
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, (-1), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (58, 0)
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [2, 4, 0] (6, 0)
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [2, 10, (-5), 3, 4, (-8)] (6, 9600)
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [2, 5, 0, (-6), (-10), 4, 4] ((-1), 0)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [(-1), 0, 0, 0, 0, 0, (-6), 1, (-1), (-3), 0, 0, (-8), 0, 0, 0, 0] ((-18), 0)
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [(-6), (-7), (-1), 1, 30, (-10)] (7, 12600)
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (55, 0)
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5)] (50, 0)
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [2, 4, (-6), (-4), 8, (-10), 4, 4] (2, (-245760))
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [0, 0, 0, 0, 0, (-6), 1, (-1), (-3), 0, 0, 0, 0, 0, 0, 0] ((-9), 0)
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [(-3), 10, 0, (-10)] ((-3), 0)
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [0, 4, 8, (-3), (-5), (-5), 2] (1, 0)
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [20, 7, 1, 0, 4, 6, 3, 4, 7, 2, 7] (61, 0)
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [1, 2, 4, (-3), 0, (-3), 8, 1] (10, 0)
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [5, 1, 1, (-10), 4, 3, 7, 2] (13, (-8400))
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [0, 4, (-3), (-5), 2] ((-2), 0)
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [6, 0, 0, 4, 10, 3, 7, 2] (32, 0)
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [2, 4, (-8), (-6), (-5), 0, (-6), (-5)] ((-24), 0)
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [1, 4, (-3), 0, 8, 1, 8] (19, 0)
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 0, 1] (46, 0)
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [2, 10, 4, 3, 3, 0, (-2), (-8)] (12, 0)
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [5, 1, 20, 4, 3, 7, 2] (42, 16800)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [6, 0, 0, 4, 10, 3, 7, 2, 3] (35, 0)
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [5, 1, 1, 7, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-1), 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (74, 6300)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [5, 1, 3, (-10), 3, 4, 3, 7, 2] (18, (-75600))
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [1, 2, (-6), 0, 8, (-6)] ((-1), 0)
  putStrLn "ok 849 HEP_OK_TOKEN"
  check 850 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, (-18))
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [0, 0, 0, 0, 0, 0, (-6), (-5), 1, (-1), (-3), 0, 0, 0, 0, 0, 0] ((-14), 0)
  putStrLn "ok 851 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 852 [2, 10, 0, (-8), 10] (14, 0)
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [1, 2, 3, 10, 20, 30, 3] (69, 108000)
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [(-7), (-2)] ((-9), 14)
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [0, (-2), 5, 5, (-2)] (6, 0)
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [6, 0, 0, 4, 3, 7, 2, 3] (25, 0)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [3, 1, 4, 6, 3, 2, 2] (21, 864)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [0, 2, 0, (-7), 0, 0] ((-5), 0)
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (52, 0)
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (56, 0)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [6, 20, 1, 0, 7, 3, 7, 2, 7, 1, 1] (55, 0)
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [1, 1, 1, (-2), 1, 1, 1, 1, 2, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-2), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 5] (51, 8640)
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [2, 0, 10, 0, 0, 0] (12, 0)
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [10, 0, (-8), (-8)] ((-6), 0)
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [1, (-1), 1, (-1), 1, (-1), 1] (1, (-1))
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [0, 0, 4, 1, (-1), (-3), 0, 0, 0, 0] (1, 0)
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [2, 3, 4, 4, 0, (-6), (-10), 4, 4, 2] (7, 0)
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (51, 0)
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [0, 2, 0, 8, 0] (10, 0)
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [5, 1, 1, 4, 3, 7, (-2)] (19, (-840))
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [0, 0, 0, 0, 0, 0, (-6), 1, (-1), (-3), 0, 0, 0, 0, 0, 0] ((-9), 0)
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [(-8), 0, 0, 1, 0, 0, (-6), (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, (-7), 0, (-8)] ((-48), 0)
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [6, 1, 4, 30, 2] (43, 1440)
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [0, 2, 0, 8, 0, 0] (10, 0)
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [0, 0, 0, 0, 0, 0, (-6), 1, (-4), (-1), (-3), 0, 0, 0, 0, 0, 0] ((-13), 0)
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [4, 1, 2, 4, (-3), 8, 1] (17, (-768))
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [2, 10, 4, 3, (-4), (-8)] (7, 7680)
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [3, 7, 1, 0, 4, 7, 3, 7, 1, 2, 2, (-6), (-8)] (23, 0)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [3, 7, 1, 1, 0, 4, 7, 3, 2] (28, 0)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [6, 0, 1, 3, 7, 2, 2] (21, 0)
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [0, 0, (-1), 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0] ((-21), 0)
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [0, (-6), 2, 0, (-7), 0, 0] ((-11), 0)
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [6, 1, 0, 4, 10, 2, 3, 7, 3, 3] (39, 0)
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [(-10), 0, 10, (-5), 3, 0, (-8), 2] ((-8), 0)
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [5, 1, 4, 3, 7, 2, 1] (23, 840)
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [1, 2, 0, 10, 0, 0] (13, 0)
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [3, 7, 1, 0, 4, 7, 3, 7, 2, 0, 2] (36, 0)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [1, (-2), (-6), (-1), 0, (-1)] ((-9), 0)
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [(-2), 0, 2, 5, 7, 8, 8, (-3), (-5), (-5), 8, 8] (31, 0)
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (62, 2)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [(-2), 2, 5, 0, (-6), (-10), 4, 4] ((-3), 0)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [1, 4, (-3), 8, 1, 8] (19, (-768))
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [0, 0, 1, 0, 0, (-6), (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, (-7)] ((-32), 0)
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [1, 4, (-3), 0, 0, 8, 1, 0] (11, 0)
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [6, 20, 1, (-6), 4, 7, 3, 7, 2, 6] (50, (-5080320))
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [6, 2, 3, 1, 0, 4, 6, 7, 3, 2, 2] (36, 0)
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 4, 1, 1, 1, 1, 1, 1] (60, 0)
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [6, 6, 1, 7, 0, 4, 10, 3, 7, 10] (54, 0)
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [2, 4, 0, (-6)] (0, 0)
  putStrLn "ok 899 HEP_OK_TOKEN"
  check 900 [3, 7, 1, 4, 7, 3, 2, 7, 7] (41, 172872)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [(-1), 6, 1, 0, 4, 8, 4, 7, 2, 3, 7, 2, (-2), (-1)] (40, 0)
  putStrLn "ok 901 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 902 [1, 2, (-8), 7, 8, 8, (-6)] (12, 43008)
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [2, 6, 10, 20, 30] (68, 72000)
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [78, (-77), 91, (-36), 6, (-2), (-74), 20, 27, 93] (126, 877442962556160)
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [(-2), (-10), (-2), (-2), (-2)] ((-18), (-160))
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [10, 0, (-8), (-8), (-8)] ((-14), 0)
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1] (65, 0)
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [2, 0, 10, (-5), 3, 0, 2, 2] (14, 0)
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [(-8), 1, 4, (-3), 8, 1, 8] (11, 6144)
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [3, 7, 1, 0, 4, 7, 3, 7, 3, 2, 4] (41, 0)
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0] (53, 0)
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (54, (-18))
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [6, 20, 0, 2, 4, 7, 3, 6, 7] (55, 0)
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [2, 27, (-6), 6, 0, 8, (-10), 4, 2] (33, 0)
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [6, 30, (-3), 0, 4, 7, 2] (46, 0)
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [5, 1, (-1), (-1)] (4, 5)
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [1, 1, 4, (-3), 0, 8, 1, 0] (12, 0)
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [1, (-3), 8, 1, 8] (15, (-192))
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [0, 0, 0, 0, 1, (-1), (-3), 0, 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [0, 0, 30, 0, 1, 0] (31, 0)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1] (57, 0)
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [1, 5, (-1), (-36), (-1), (-2), (-1), (-1)] ((-36), 360)
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [6, 0, 0, 4, 10, 3, 7, 91, 2, 3] (126, 0)
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [(-2), 3, 7, 0, (-2), (-3), 3, 2, 0] (8, 0)
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [6, 7, 2, 4, 1, 0, 4, 6, 7, 3, 2, 2, 7] (51, 0)
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [1, 2, 4, (-6), 3, 0, 8, 0, (-6), 3] (9, 0)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [5, 1, 1, 4, 3, (-2), 1] (13, (-120))
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [1, 2, (-2), 4, (-3), 0, 8, 1, 1] (12, 0)
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [1, (-1), 7, (-1), (-1), 0] (5, 0)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [(-1), 6, 1, 0, 4, 8, 4, 7, 7, 2, (-2), (-1)] (35, 0)
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [2, 1, 2, (-2), 4, (-3), 0, 8, 1, 1] (14, 0)
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [3, 7, 1, 4, 20, 8, 3, 2, 7, 7, 7] (69, 27659520)
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [0, 4, 8, (-3), (-5), 8, 2] (14, 0)
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [0, (-1), 5, 0, 0, 0, 0] (4, 0)
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [6, 2, 4, 1, 0, 4, 6, 7, 3, 2, 7, 7, 6] (55, 0)
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1] (57, (-72))
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 4, (-3), 0, 8, 1, 0] (11, 0)
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [2, 0, (-4), (-6), 10, (-5), 3, 0, (-8), 2] ((-6), 0)
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [1, 2, 4, (-3), 0, 8, 1, 1] (14, 0)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [4, 0, 0, 0, 0, 5] (9, 0)
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [4, (-6), (-7), (-1), 30, (-10), (-10), (-6)] ((-6), 3024000)
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [6, 1, 0, 4, 10, (-4), 3, 7, 3, 3] (33, 0)
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [2, 10, (-5), 2, 0, (-8)] (1, 0)
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [0, 0, 0, 0, 0, 1, (-74), (-1), (-3), 0, 0, 0, 0, 0, 0] ((-77), 0)
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [6, 30, 0, 4, 2, 7, 2] (51, 0)
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [6, 0, 0, 4, 10, 3, 7, 91, 2, 3, 4, 6] (136, 0)
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [0, (-6), 2, 0, (-7), 0, 0, 0] ((-11), 0)
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [0, 4, 2, 0, (-36), (-7), 0, 0, 0] ((-37), 0)
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [78, (-77), 91, (-36), 6, (-2), (-74), 20, 93, 20] (119, 649957750041600)
  putStrLn "ok 949 HEP_OK_TOKEN"
  check 950 [1, (-1), 0, (-2)] ((-2), 0)
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [0, (-1), 1, 0, 0, 0, 0, (-6), 1, (-1), (-6), (-8), 0, 0, 0, 0, 0, 0] ((-20), 0)
  putStrLn "ok 951 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 952 [78, (-77), 91, (-36), 6, (-2), (-74), 20, 27, 93, (-77)] (49, (-67563108116824320))
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [0, 30, 0, 1, 0] (31, 0)
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (67, (-360))
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [2, (-5), 3, 1, 10, (-5)] (6, 1500)
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [2, 0, (-6), 10, (-5), 3, 0, (-8), 2] ((-2), 0)
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [2, 10, 3, 3, (-4), 2, (-8), 3] (11, 34560)
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [5, 1, 1, (-10), 4, 3, 7, 2, 1] (14, (-8400))
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [6, 2, 4, 1, 0, 6, 7, 3, 2, 7, 7, 6] (51, 0)
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [0, 0, 0, 0, 0, (-6), 1, (-1), (-3), 0, 6, 0, 0, 0, 0, 0] ((-3), 0)
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [1, 2, 4, (-3), 0, 1, 1, 0, (-3)] (3, 0)
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [0, 0, 0, 0, 0, (-1), 0] ((-1), 0)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [2, (-5), 3, 10, (-5)] (5, 1500)
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [2, 4, (-6), 8, (-5), (-10), 4, 4] (1, (-307200))
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [0, 0, 0, 1, (-3), 0, 0, 0, 0, 0] ((-2), 0)
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [(-9), 2, 5, (-10), 8, 91, (-5)] (82, (-3276000))
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [2, 5, 27, (-6), 6, 0, 8, (-10), 4, 2] (38, 0)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [5, 1, (-2), (-1)] (3, 10)
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [6, 1, 10, 2, 3, 7, 3, 3] (35, 22680)
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [5, 3, 4, 6, 7, 3, 2, 2, 7] (39, 211680)
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [4, 0, 5, 0, 0, 0, 5, 5, 5] (24, 0)
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [(-1), 6, 1, 0, 4, 8, 4, 7, 7, 2, (-2), (-1), 7, 7] (49, 0)
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [2, 4, (-6), 0, 8, (-10), 4, 8] (10, 0)
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [0, 1, 0, 0, 0, 0] (1, 0)
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [6, 1, 0, 3, 2, 0] (12, 0)
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [0, 2, 0, 10, 0, (-1), 0] (11, 0)
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [1, (-1), (-1), 1, (-1)] ((-1), (-1))
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [1, 2, 4, (-3), 0, (-2), 8, 8, 0, 0] (18, 0)
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [0, 2, 4, 7, (-3), (-5), (-5), 2] (2, 0)
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [3, 5, (-10), 8, (-3), (-5)] ((-2), (-18000))
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [1, 1, 1, 1, 1, 1, 1, 1, 1, (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1] (59, (-72))
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [2, 4, (-6), 1, 8, (-5), (-10), 4, 4] (2, (-307200))
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [2, 91, 4, 0, (-6)] (91, 0)
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [5, 0, 1, (-2), (-1)] (3, 0)
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1] (62, 2)
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [6, 7, 2, 3, 1, 0, 4, 6, 7, 3, 2, 2, 7, 6] (56, 0)
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [3, 7, 1, 0, 4, 7, 3, 7, (-74), 3, 2, 4] ((-33), 0)
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [5, 3, 1, 4, 6, 7, 3, 2, 2, 7, 5] (45, 1058400)
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [0, 3, 0, 30, 0, 0, 1, 0] (34, 0)
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [6, 20, 1, 0, 4, 7, 3, 7, 2, 7] (57, 0)
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [1, (-74), (-10)] ((-83), 740)
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (55, 0)
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [(-2), (-10), (-2), (-10)] ((-24), 400)
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [1, 1, 1, (-2), 1, 1, 1, 1, 2, 1, (-6), (-6), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, (-3), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 5] (52, 25920)
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [1, 2, 3, 10, 20, 30, 1] (67, 36000)
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [0, 0, 0, 0, 0, 1, 1, (-74), (-1), (-3), 0, 0, 0, 0, 0, 0] ((-76), 0)
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [2, (-77), (-6), 10, (-5), 3, (-7), 0, (-8), 2] ((-86), 0)
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [10, (-5), (-3), 3, 0, (-8), (-3)] ((-6), 0)
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [0, 2, (-6), (-6), 0, 8, 8, 0] (6, 0)
  putStrLn "ok 999 HEP_OK_TOKEN"
  check 1000 [(-8), 0, 0, 1, 0, 0, (-6), (-6), 1, (-1), (-6), (-8), 0, 0, 0, (-1), 0, (-7), 0, (-8)] ((-49), 0)
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [5, 1, 1, (-10), 4, 3, 7] (11, (-4200))
  putStrLn "ok 1001 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1002 [1, 1, 1, 1, 1, (-5), 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] (54, 0)
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [3, 7, 1, 8, 4, 7, 3, 2, 3, 3] (41, 254016)
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [1, 2, (-6), 0, 5] (2, 0)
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
