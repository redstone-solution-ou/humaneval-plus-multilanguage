module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> [Int] -> IO ()
check c n expected = do
  let result = factorize n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 2 [2]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 4 [2, 2]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 8 [2, 2, 2]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 57 [3, 19]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 3249 [3, 3, 19, 19]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 185193 [3, 3, 3, 19, 19, 19]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 20577 [3, 19, 19, 19]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 18 [2, 3, 3]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 10 [2, 5]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 15 [3, 5]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 28 [2, 2, 7]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 1024 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 131 [131]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 33 [3, 11]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 1000 [2, 2, 2, 5, 5, 5]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 100 [2, 2, 5, 5]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 123456789 [3, 3, 3607, 3803]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 987654321 [3, 3, 17, 17, 379721]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 1025 [5, 5, 41]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 11 [11]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 1026 [2, 3, 3, 3, 19]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 29 [29]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 1027 [13, 79]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 14 [2, 7]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 34 [2, 17]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 13 [13]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 99 [3, 3, 11]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 132 [2, 2, 3, 11]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 123456790 [2, 5, 37, 333667]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 1023 [3, 11, 31]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 123456788 [2, 2, 7, 13, 17, 71, 281]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 32 [2, 2, 2, 2, 2]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 31 [31]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 1022 [2, 7, 73]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 987654320 [2, 2, 2, 2, 5, 37, 333667]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 123456791 [123456791]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 1028 [2, 2, 257]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 123456787 [31, 31, 128467]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 123456792 [2, 2, 2, 3, 59, 87187]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 27 [3, 3, 3]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 39 [3, 13]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 12 [2, 2, 3]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 30 [2, 3, 5]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 2147483647 [2147483647]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 1207943 [11, 11, 67, 149]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 112234369 [13, 8633413]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 999983 [999983]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 1003001001 [3, 31, 10784957]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 43121192843 [26731, 1613153]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 1073741789 [1073741789]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 9999999967 [9999999967]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 1003001000 [2, 2, 2, 5, 5, 5, 1003001]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 112234370 [2, 5, 11223437]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 56 [2, 2, 2, 7]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 9999999966 [2, 3, 11, 457, 331543]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 2147483646 [2, 3, 3, 7, 11, 31, 151, 331]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 1003000999 [7, 11, 13, 41, 24439]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 1207942 [2, 41, 14731]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 999984 [2, 2, 2, 2, 3, 83, 251]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 79 [79]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 80 [2, 2, 2, 2, 5]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 1003001002 [2, 181, 631, 4391]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 78 [2, 3, 13]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 77 [7, 11]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 112234368 [2, 2, 2, 2, 2, 2, 2, 3, 19, 15383]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 9999999965 [5, 29, 1327, 51971]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 83 [83]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 76 [2, 2, 19]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 75 [3, 5, 5]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 112234367 [7, 16033481]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 52 [2, 2, 13]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 112234371 [3, 37411457]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 2147483645 [5, 19, 22605091]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 53 [53]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 9999999964 [2, 2, 17, 17, 31, 173, 1613]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 112234372 [2, 2, 28058593]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 1003001004 [2, 2, 3, 3, 27861139]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 101 [101]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 6 [2, 3]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 1003001005 [5, 200600201]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 1073741788 [2, 2, 7, 2341, 16381]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 67 [67]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 123456786 [2, 3, 20576131]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 1003001003 [17, 59, 101, 9901]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 47 [47]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 58 [2, 29]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 26 [2, 13]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 51 [3, 17]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 55 [5, 11]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 38 [2, 19]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 37 [37]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 17 [17]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 125 [5, 5, 5]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 7919 [7919]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 987654322 [2, 701, 704461]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 43121192841 [3, 3, 131, 1237, 29567]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 43121192844 [2, 2, 3, 3593432737]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 987654323 [987654323]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 43121192842 [2, 7, 13, 5717, 41443]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 123456785 [5, 24691357]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 112234366 [2, 56117183]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 999982 [2, 79, 6329]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 112234365 [3, 3, 5, 23, 108439]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 43121192845 [5, 8624238569]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 2147483644 [2, 2, 233, 1103, 2089]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 1207944 [2, 2, 2, 3, 3, 19, 883]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 1073741790 [2, 3, 5, 11, 47, 107, 647]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 1073741791 [29, 97, 381707]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 9999999969 [3, 3333333323]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 2147483643 [3, 715827881]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 1207945 [5, 241589]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 43121192840 [2, 2, 2, 5, 11, 98002711]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 1207946 [2, 31, 19483]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 1003000998 [2, 3, 167, 1000999]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 43121192839 [239, 180423401]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 112234364 [2, 2, 11, 643, 3967]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 9999999968 [2, 2, 2, 2, 2, 7, 7, 6377551]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 987654324 [2, 2, 3, 443, 185789]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 1207947 [3, 13, 47, 659]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 999980 [2, 2, 5, 49999]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 999979 [999979]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 999981 [3, 3, 111109]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 43121192838 [2, 3, 7186865473]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 987654319 [987654319]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 999985 [5, 7, 28571]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 2147483642 [2, 23, 46684427]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 2147483641 [2699, 795659]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 46 [2, 23]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 43121192837 [769, 2383, 23531]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 999987 [3, 257, 1297]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 987654325 [5, 5, 7, 337, 16747]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 1003000997 [23, 317, 137567]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 987654326 [2, 131, 3769673]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 1207948 [2, 2, 7, 7, 6163]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 999986 [2, 13, 38461]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 987654327 [3, 11, 31, 163, 5923]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 50 [2, 5, 5]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 999978 [2, 3, 7, 29, 821]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 999988 [2, 2, 11, 22727]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 999977 [11, 90907]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 999989 [19, 52631]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 9999999963 [3, 3, 3, 370370369]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 44 [2, 2, 11]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 43 [43]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 42 [2, 3, 7]
  putStrLn "ok 144 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  putStrLn "OK"
