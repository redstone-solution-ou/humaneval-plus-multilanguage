module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Bool -> IO ()
check c a expected = do
  let result = isMultiplyPrime a
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 5 False
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 30 True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 8 True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 10 False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 33 False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 49 False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 77 False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 91 False
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 99 True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 6 False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 90 False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 98 True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 25 False
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 21 False
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 48 False
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 20 True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 22 False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 32 False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 26 False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 78 True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 19 False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 47 False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 31 False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 29 False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (-98) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (-37) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (-38) False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 28 True
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 18 True
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 23 False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (-92) False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (-2) False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 57 False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (-99) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 58 False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 56 False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (-1) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 92 True
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 1 False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (-80) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 34 False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (-75) False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (-100) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (-95) False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 16 False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (-94) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 17 False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 59 False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (-7) False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 93 False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (-82) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (-15) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (-81) False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (-96) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (-74) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 2 False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 3 False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 7 False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 97 False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 42 True
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (-101) False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 43 False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 44 True
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 45 True
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (-56) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 60 False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (-55) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 46 False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 62 False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 55 False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 61 False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 41 False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 40 False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (-57) False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 63 True
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (-102) False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 52 True
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (-72) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (-97) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 94 False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 12 True
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 89 False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 53 False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 0 False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 64 False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (-58) False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 65 False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (-71) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 95 False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 35 False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (-70) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 96 False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (-59) False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 15 False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (-33) False
  putStrLn "ok 94 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  putStrLn "OK"
