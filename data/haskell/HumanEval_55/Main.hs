module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> IO ()
check c n expected = do
  let result = fib n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 10 55
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 1 1
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 8 21
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 11 89
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 12 144
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 0 0
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 0 0
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 1 1
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 16 987
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 2 1
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 17 1597
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 15 610
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 14 377
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 63 6557470319842
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 64 10610209857723
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 13 233
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 3 2
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 71 308061521170129
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 72 498454011879264
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 70 190392490709135
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 35 9227465
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 62 4052739537881
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 69 117669030460994
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 36 14930352
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 34 5702887
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 61 2504730781961
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 67 44945570212853
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 4 3
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 5 5
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 66 27777890035288
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 65 17167680177565
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 74 1304969544928657
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 73 806515533049393
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 75 2111485077978050
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 44 701408733
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 28 317811
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 18 2584
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 6 8
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 45 1134903170
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 68 72723460248141
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 29 514229
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 7 13
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 27 196418
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 86 420196140727489673
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 60 1548008755920
  putStrLn "ok 44 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  putStrLn "OK"
