module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Bool -> IO ()
check c n expected = do
  let result = isEqualToSumEven n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (4) False
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (6) False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (8) True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (10) True
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (11) False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (12) True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (13) False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (16) True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (20) True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (22) True
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (24) True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (30) True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (36) True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (40) True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (42) True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (48) True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (50) True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (28) True
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (41) False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (21) False
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (39) False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (23) False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (25) False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (35) False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (19) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (49) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (51) False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (52) True
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (47) False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (37) False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (34) True
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ((-79)) False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (29) False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (53) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (57) False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (56) True
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ((-2)) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (0) False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (2) False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (5) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (9) False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (15) False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (27) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (100) True
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (105) False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ((-3)) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (76) True
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (101) False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (98) True
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (3) False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (97) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (7) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (1) False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (99) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ((-50)) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (102) True
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ((-71)) False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ((-1)) False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ((-72)) False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ((-27)) False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (104) True
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (96) True
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ((-26)) False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ((-39)) False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 ((-55)) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ((-29)) False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ((-66)) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (14) True
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ((-42)) False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (77) False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ((-38)) False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 ((-30)) False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ((-25)) False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ((-34)) False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (78) True
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (103) False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 ((-65)) False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ((-49)) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ((-18)) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ((-7)) False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (75) False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ((-37)) False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ((-73)) False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 ((-51)) False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (106) True
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (64) True
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ((-52)) False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ((-8)) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ((-6)) False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 ((-10)) False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (107) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (26) True
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (18) True
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (108) True
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (109) False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (17) False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (110) True
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (31) False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ((-98)) False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ((-87)) False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ((-5)) False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ((-40)) False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ((-88)) False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ((-4)) False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (55) False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ((-86)) False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (32) True
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (54) True
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ((-68)) False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 ((-90)) False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 ((-91)) False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ((-78)) False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ((-80)) False
  putStrLn "ok 112 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  putStrLn "OK"
