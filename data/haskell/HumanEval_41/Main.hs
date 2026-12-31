module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> IO ()
check c n expected = do
  let result = carRaceCollision n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 2 4
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 3 9
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 4 16
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 8 64
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 10 100
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 5 25
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 6 36
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 12 144
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 15 225
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 20 400
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 1 1
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 25 625
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 7 49
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 100 10000
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 500 250000
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 24 576
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 101 10201
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 14 196
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 99 9801
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 23 529
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 19 361
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 47 2209
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 48 2304
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 46 2116
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 26 676
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 499 249001
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 27 729
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 98 9604
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 28 784
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 18 324
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 45 2025
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 498 248004
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 13 169
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 102 10404
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 11 121
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 17 289
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 501 251001
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 68 4624
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 21 441
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 30 900
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 10000 100000000
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 987654 975460423716
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 1000 1000000
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 1002 1004004
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 97 9409
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 9999 99980001
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 987653 975458448409
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 22 484
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 29 841
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 10001 100020001
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 16 256
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 31 961
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 9998 99960004
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 89 7921
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 44 1936
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 9997 99940009
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 1003 1006009
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 83 6889
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 43 1849
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 84 7056
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 100000 10000000000
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 1000000000 1000000000000000000
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 59 3481
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 58 3364
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 999 998001
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 987652 975456473104
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 998 996004
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 57 3249
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 997 994009
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 996 992016
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 56 3136
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 9 81
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 55 3025
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 92 8464
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 50 2500
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 42 1764
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 54 2916
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 53 2809
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 87 7569
  putStrLn "ok 78 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  putStrLn "OK"
