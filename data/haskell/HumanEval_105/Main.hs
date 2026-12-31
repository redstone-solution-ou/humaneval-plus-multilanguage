module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Int] -> [String] -> IO ()
check c arr expected = do
  let result = byLength arr
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [2, 1, 1, 4, 5, 8, 2, 3] ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [] []
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [1, (-1), 55] ["One"]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [1, (-1), 3, 2] ["Three", "Two", "One"]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [9, 4, 8] ["Nine", "Eight", "Four"]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [9, 8, 7, 6, 5, 4, 3, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [(-1), 0, 5, 6, 10] ["Six", "Five"]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [9, 5, 2, 1, 1, 5, 6, 8] ["Nine", "Eight", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [8, 9, 7, 5, 4, 3, 2, 1, 0] ["Nine", "Eight", "Seven", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [1, 2, 3, 4, 5, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [9, 9, 9, 8, 8, 8, 7, 7, 7, 1, 1, 1] ["Nine", "Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "One", "One", "One"]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [5, 3, 2, 1, 9, 8, 7, 6] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [4, 8, 15, 6, 7, 21, 9] ["Nine", "Eight", "Seven", "Six", "Four"]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [6, 3, 3, 3, 3] ["Six", "Three", "Three", "Three", "Three"]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [4, 3, 2, 1, 9, 8, 7, 6] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [1, 2, 3, 5, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [8, 9, 7, 5, 4, 3, 2, 1, 5] ["Nine", "Eight", "Seven", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [9, 5, 2, 1, 1, 5, 6, 0, 8] ["Nine", "Eight", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [9, 5, 2, 1, 1, 8, 5, 6, 0, 8] ["Nine", "Eight", "Eight", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [9, 8, 7, 6, 5, 5, 4, 3, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [9, 5, 2, 1, 1, 5, 21, 6, 8] ["Nine", "Eight", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [4, 3, 2, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [9, 5, 2, 0, 1, 1, 5, 6, 0, 8] ["Nine", "Eight", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [9, 5, 2, 1, 1, 5, 6, 0, 8, 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [1, 6, 4, 5, 10, 6, 7, 7, 8, 9] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Four", "One"]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [1, 2, 3, 4, 6, 21, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [9, 8, 5, 4, 4, 3, 2, 1, 2] ["Nine", "Eight", "Five", "Four", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [4, 8, 7, 6, 5, 4, 3, 1] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [1, 22, 2, 3, 4, 6, 21, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [4, 2, 2, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "Two", "Two", "One"]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [1, 2, 3, 4, 5, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [4, 2, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "Two", "One"]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [1, 2, 3, 4, 6, 21, 7, 8, 9, 10, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [2, 2, 3, 5, 6, 2, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "Two", "Two"]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [4, 8, 3, 4, 7, 6, 5, 4, 3, 1] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [4, 3, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [9, 5, 2, 1, 5, 8, 8] ["Nine", "Eight", "Eight", "Five", "Five", "Two", "One"]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [1, 2, 3, 6, 21, 7, 8, 9, 10, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Three", "Two", "One"]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [1, 2, 3, 6, 21, 7, 8, 9, 10, 10, 8, 2] ["Nine", "Eight", "Eight", "Seven", "Six", "Three", "Two", "Two", "One"]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [1, 2, 3, 4, 5, 6, 7, 8, 9, 4, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [4, 2, 2, 1, 9, 7, 7, 6, 2] ["Nine", "Seven", "Seven", "Six", "Four", "Two", "Two", "Two", "One"]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [9, 9, 9, 8, 8, 8, 9, 7, 9, 7, 1, 1, 1] ["Nine", "Nine", "Nine", "Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "One", "One", "One"]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [4, 3, 3, 2, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [8, 7, 5, 4, 3, 2, 1, 5] ["Eight", "Seven", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [9, 9, 6, 8, 8, 8, 7, 7, 7, 1, 1, 1] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "One", "One", "One"]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [8, 7, 5, 4, 3, 2, 1, 5, 4] ["Eight", "Seven", "Five", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [4, 2, 2, 22, 9, 8, 7, 6, 2, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Four", "Two", "Two", "Two"]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [4, 2, 1, 9, 8, 7, 6, 3] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [4, 3, 1, 9, 8, 7, 6] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "One"]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [8, 5, 7, 2, 1, 7, 1, 6, 8] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Two", "One", "One"]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [9, 5, 2, 1, 5, 6, 8] ["Nine", "Eight", "Six", "Five", "Five", "Two", "One"]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [9, 8, 7, 3, 6, 5, 5, 4, 3, 2, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Two", "One"]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [4, 8, 4, 7, 6, 5, 4, 3, 1, 6] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [9, 9, 9, 3, 8, 8, 7, 7, 7, 1, 1, 1] ["Nine", "Nine", "Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Three", "One", "One", "One"]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [4, 8, 4, 4, 7, 6, (-1), 4, 3, 1, 6] ["Eight", "Seven", "Six", "Six", "Four", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [4, 8, 15, 6, 7, 21, 9, 4] ["Nine", "Eight", "Seven", "Six", "Four", "Four"]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [8, 3, 4, 7, 6, 5, 4, 3, 1] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [1, 0, 22, 2, 3, 4, 6, 21, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [9, 8, 7, 3, 6, 3, 5, 5, 4, 3, 2, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Two", "One"]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [9, 5, 2, 1, 5, 21, 8] ["Nine", "Eight", "Five", "Five", "Two", "One"]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [1, 2, 3, 4, 5, 6, 1, 8, 9, 10] ["Nine", "Eight", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [1, 22, 2, 3, 4, 6, 21, 7, 8, 2, 9, 10, 21] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [9, 8, 4, 4, 4, 3, 1, 2] ["Nine", "Eight", "Four", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [1, 22, 2, 3, 4, 6, 21, 7, 9, 10] ["Nine", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [4, 2, 1, 9, 8, 7, 6, 2, 4] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Two", "Two", "One"]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [4, 8, 4, 4, 7, 6, (-1), 4, 10, 3, 1, 6] ["Eight", "Seven", "Six", "Six", "Four", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [(-1), 3, 2, 2, 1, 9, 9, 7, 6] ["Nine", "Nine", "Seven", "Six", "Three", "Two", "Two", "One"]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [4, 8, 3, 4, 7, 5, 4, 3, 1] ["Eight", "Seven", "Five", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [3, 3, 1, 9, 8, 7, 6] ["Nine", "Eight", "Seven", "Six", "Three", "Three", "One"]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [8, 7, 5, 5, 4, 3, 2, 1, 5] ["Eight", "Seven", "Five", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [(-1), 5, 6, 10] ["Six", "Five"]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [1, 6, 4, 5, 10, 6, 7, 15, 7, 8, 9] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Four", "One"]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [3, 9, 8, 7, 3, 6, 3, 5, 5, 4, 3, 2, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Three", "Two", "One"]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [1, 6, 4, 10, 6, 7, 15, 2, 7, 8, 9] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Four", "Two", "One"]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [4, 8, 10, 15, 6, 7, 21, 9] ["Nine", "Eight", "Seven", "Six", "Four"]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [9, 9, 6, 8, 8, 8, 7, 7, 7, 10, 1, 1, 1, 7] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "One", "One", "One"]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [4, 8, 3, 4, 7, 5, 4, 3, 1, 7] ["Eight", "Seven", "Seven", "Five", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [4, 8, 5, 4, 7, 6, 5, 4, 3, 1, 6] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [1, 22, 2, (-1), 3, 4, 6, 21, 7, 9, 10] ["Nine", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [9, 8, 4, 3, 4, 3, 1, 4] ["Nine", "Eight", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [9, 8, 4, 3, 4, 4, 3, 1, 5, 4] ["Nine", "Eight", "Five", "Four", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [1, 2, 3, 6, 21, 7, 8, 9, 10, 10, 0] ["Nine", "Eight", "Seven", "Six", "Three", "Two", "One"]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [4, 3, 1, 9, 9, 8, 7, 5] ["Nine", "Nine", "Eight", "Seven", "Five", "Four", "Three", "One"]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [4, 3, 3, 2, 9, 8, 7, 6, 3] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Three", "Three", "Two"]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [3, 9, 8, 7, 3, 6, 3, 5, 5, 4, 3, 2, 1, 3, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Three", "Two", "One"]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [9, 5, 2, 1, 1, 5, 6, 0, 8, 5, 8] ["Nine", "Eight", "Eight", "Six", "Five", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [2, 2, 3, 5, 6, 2, 7, 10, 8, 6, 9] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Three", "Two", "Two", "Two"]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [10, 5, 4, 8, 4, 4, 7, 6, (-1), 4, 3, 2, 6] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Four", "Four", "Three", "Two"]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [9, 5, 2, 1, 9, 5, 6, 0, 8] ["Nine", "Nine", "Eight", "Six", "Five", "Five", "Two", "One"]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [1, 2, 4, 6, 21, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "One"]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [8, 4, 7, 5, 5, 4, 3, 2, 1, 5] ["Eight", "Seven", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [9, 8, 7, 6, 5, 5, 4, 3, 2, 1, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [9, 5, 2, 1, 1, 5, (-1), 6, 0, 8, 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [4, 2, 1, 1, 9, 8, 7, 6, 2] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "Two", "One", "One"]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [4, 8, 10, 15, 6, 7, 21, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Four"]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [9, 8, 7, 3, 6, 3, 5, 5, 4, 1, 3, 2, 1, 3, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [1, 2, 3, 6, 21, 7, 8, 9, 10, 10, 10, 2] ["Nine", "Eight", "Seven", "Six", "Three", "Two", "Two", "One"]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [22, 9, 9, 8, 8, 8, 7, 7, 7, 1, 1, 1, 7] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "One", "One", "One"]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [4, 8, 15, 6, 4, 10, 4] ["Eight", "Six", "Four", "Four", "Four"]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [9, 8, 7, 6, 5, 4, 2, 1, 4, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [9, 6, 5, 2, 1, 9, 5, 6, 0, 8] ["Nine", "Nine", "Eight", "Six", "Six", "Five", "Five", "Two", "One"]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [9, 9, 6, 1, 8, 8, 8, 7, 7, 7, 1, 1, 1] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "One", "One", "One", "One"]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [3, 3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [(-1), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5)] []
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [1, 3, 3, 4, 5, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [9, 8, 7, 2, 6, 5, 4, 3, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [0, 10, 11, 12, 13, 14, 11, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 16] []
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [3, 3, 3, 3, 4, 3, 3, 3, 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [100000, 2, 3, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [9, 8, 7, 2, 6, 3, 5, 4, 3, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, (-4)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [1, 3, 3, 4, 5, 6, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [1, 3, 3, 5, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [1, 3, 3, 4, 5, 25, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [100000, (-1000), 4, 2, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [1, 2, 3, 4, 5, 6, 7, 8, 30] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 300] []
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [10, 8, 7, 6, 5, 7, 4, 3, 2, 1] ["Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 25, 200, 300] []
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [0, 1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [0, 1, 2, 3, (-1000), 5, 6, 7, 8, 9, (-4)] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [1, 2, 3, 4, 5, 6, 8, 9] ["Nine", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [8, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [1, 3, 3, 4, 6, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-30), 7, 8, 9, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 13, 14, 15, 16, (-4), 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [1, 3, 3, 4, 5, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [1, 2, 3, 4, 5, 6, 8, 8] ["Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [3, 3, 3, 100, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [1, 2, 3, 4, 5, 6, 7, 8, 9, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9, 3] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [0, 1, 2, 3, 5, 4, 5, 6, 7, 8, (-4)] ["Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [9, 8, 7, 2, 6, 7, 3, 5, 4, 3, 2, 6] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Four", "Three", "Three", "Two", "Two"]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [0, 1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 20, 25, 30, 25, 200, 300] []
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [1, 3, 3, 5, 6, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [1, 300, 3, 3, 5, 7, 8, 9] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "One"]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [(-1), (-2), (-3), (-4), (-5), (-20), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 6, (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [100000, (-1000), 4, 2, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 17] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [1, 2, 3, 4, 5, 6, 8, 8, 5, 8] ["Eight", "Eight", "Eight", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [0, 1, 8, 2, 3, 7, 4, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [100000, (-1000), 4, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three"]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [(-1000), 8, 8, 2, 6, 3, 5, 4, 3, 2, 5] ["Eight", "Eight", "Six", "Five", "Five", "Four", "Three", "Three", "Two", "Two"]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [3, 3, 2, 100, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [1, 1, 2, 2, 3, 2, 4, 4, 7, 5, 5, 6, (-20), (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [100000, (-1000), 2, 8, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Eight", "Seven", "Six", "Five", "Two"]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [1, 3, 3, 4, 5, 6, 9, 9, 3] ["Nine", "Nine", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [1, 3, 3, 4, 4, 25, 6, 7, (-20), 9, 3, (-20)] ["Nine", "Seven", "Six", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [1, 2, 3, 4, 5, (-20), 8, 8] ["Eight", "Eight", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [0, 10, 11, 12, 13, 7, 15, 16, (-1), (-5), 20, 25, 30, 100, 300, 16, 0] ["Seven"]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [1, 2, 3, 4, 5, 6, 7, 31, 8, 30] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [0, 10, 11, 12, 13, 14, 11, 15, 16, 0, (-1), (-9), 20, 25, 30, 100, 200, 300, (-5), 16, 0] []
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [9, 8, 7, 2, 8, 4, 3, 2, 1, 8, 2] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [0, 1, 8, 3, 3, 7, 4, 4, 5, 6, 7, 8, 9] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [(-1), (-2), (-3), 0, (-4), (-5), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [9, 8, 7, 2, 6, 5, 4, 3, 5, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [1, 1, 2, 2, 3, 3, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 1, 3, 2] ["Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [0, 10, 11, 12, 13, (-1000), 15, 16, (-1), (-5), 20, 25, 30, 100, 300] []
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [1, 300, 3, 3, 3, 5, 7, 8, 9] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 7, 8, 9, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [1, 2, 3, 4, 5, (-7), 7, 8, 30] ["Eight", "Seven", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One"]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [9, 8, 7, 2, 6, 3, 5, 4, 3, 6, 1, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [0, 1, 8, 3, 3, 7, 4, 4, 5, 6, 7, 8, 9, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [1, 2, 3, 4, 5, 6, 8, 5] ["Eight", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [3, (-2), 3, 3, 3, 4, 3, 3, (-3), 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [3, 3, 2, 100, 3, 3, 3, 3, 100, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [10, 8, 7, 6, 5, 4, 3, 1, 1, 2] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [0, 1, 8, 2, 3, 13, 7, 4, 5, 6, 7, 8, 9, 10, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [(-1), 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 300, 8, 9, 1, 3] ["Nine", "Eight", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [8, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 4] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [1, 3, 3, 4, 5, 6, 7, 8, 9, 3, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [1, 3, 3, 4, 5, 6, 8, 9] ["Nine", "Eight", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [1, 18, 1, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [1, 18, 1, 2, 3, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [1, 2, 4, 5, (-7), 7, 8, 30] ["Eight", "Seven", "Five", "Four", "Two", "One"]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 13] []
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8, 16] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10] []
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [0, 10, 11, 12, 13, 7, 15, 16, (-1), (-5), 20, 25, 30, 100, 300, 16, 0, 30, 16] ["Seven"]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 2, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [100000, (-1000), 4, 2, 8, 1, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8, 16] ["Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [1, 2, 3, 4, 5, 6, 8, 8, 3] ["Eight", "Eight", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, (-4), 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [100000, (-1000), 4, 2, 8, 1, 9, 18, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8, 16] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [(-1), 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 300, 8, 9, 1, 3, 5, 3, (-1)] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [0, 10, 11, 12, 13, (-1000), 15, 16, (-1), (-5), 20, 25, 30, 100, 300, 16] []
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [100000, 2, 3, 4, 5, 7, 8, 9, 6, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [(-8), 0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10] []
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 14] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 300, (-1)] []
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [8, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 5] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [1, 2, 3, 4, 5, 6, 8, 4, 5] ["Eight", "Six", "Five", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 16] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100] []
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [3, 3, 2, 100, 3, 3, 3, 100, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [0, 1, 8, 2, 3, 13, 7, 4, 5, 6, 7, 8, 9, 10, 7, 5] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [0, 10, 11, 12, 13, 14, 11, (-10), 16, 0, (-1), (-9), 20, 25, 30, 100, 200, 300, (-5), 16, 0, 100, (-9)] []
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [3, 3, 2, 100, 3, 3, 3, 100, 3, 2] ["Three", "Three", "Three", "Three", "Three", "Three", "Two", "Two"]
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [1, 2, 4, 5, 8, 5, 6, 8, 5] ["Eight", "Eight", "Six", "Five", "Five", "Five", "Four", "Two", "One"]
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [1, 3, 3, 4, 5, 6, 7, 9, 9] ["Nine", "Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [9, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [1, 3, 3, 4, 4, (-7), 6, 7, (-20), 9, 3, (-20), 6] ["Nine", "Seven", "Six", "Six", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [0, 10, 11, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100] []
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [1, 2, 17, (-8), (-7), 7, 8, 30] ["Eight", "Seven", "Two", "One"]
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [1, 18, 1, 2, 2, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3, 6, 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [0, 15, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100] []
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [3, 11, 3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 20, 25, 12, 30, 25, 200, 300] []
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [0, 1, 8, 2, 3, 13, 7, 4, 5, 6, 7, 8, 9, 10, 7, 5, 8] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), (-10), 1, 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [1, 18, 1, 2, 2, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 2, 1, 3, 6, 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [1, 2, 4, 4, 5, 7, 8, 9, 5] ["Nine", "Eight", "Seven", "Five", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [1, 3, 3, 4, 5, 6, 7, 8, 3, 5, 5] ["Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [100000, (-1000), 4, 2, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 17, 12] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [1, 2, 3, 4, 5, (-29), 8, 4, (-4)] ["Eight", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [3, 11, 3, 3, 3, 3, 3, 3, 4, 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [(-1), (-3), (-1), 0, (-4), (-5), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [(-1), 1, 7, 2, 3, 20, 4, 5, 6, 7, 8, 9, 10, 10] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [9, 8, 7, 2, 8, 4, 3, 2, 1, 2] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [1, 3, 4, 5, 6, 14, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [1, 3, 3, 5, 6, 7, 8, 9, 3, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [1, 2, 2, 4, 5, 6, 7, 8, 9, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [(-1), 1, 1, 2, 2, 3, 2, 4, 4, 5, 5, 6, (-20), (-30), 300, 8, 9, 1, 3] ["Nine", "Eight", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 25] []
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [(-1), 1, 3, 4, 5, 6, 7, 8, 10, 10] ["Eight", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 9, 1, 2] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [0, 1, 2, 3, 4, 5, 6, 7, 8, (-4), 6, 8] ["Eight", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [9, 8, 7, 8, 4, 3, 2, 1, 2] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [9, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [1, 3, 3, 4, 4, 25, 6, 7, (-20), 9, 3] ["Nine", "Seven", "Six", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [3, 3, 100, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [2, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 9, 1, 2] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 18, 18, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [1, 3, 3, 5, 6, 7, 8, 9, 3, 7, 9] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [1, 3, 3, 5, 6, (-3), 12, 8, 9] ["Nine", "Eight", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 3, 100] ["Three"]
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [1, 3, 3, 4, 5, 6, 7, 8, 3, 5, 5, 1] ["Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [1, 1, 2, 2, 3, 2, 4, 7, 5, 5, 6, (-20), (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [1, 3, 3, 4, 5, 6, 7, 8, 9, 3, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [1, 3, 4, 5, 6, 14, 7, 9, 4] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [0, 10, 11, 30, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 3, 100] ["Three"]
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [1, 1, 2, 2, 4, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [(-3), 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two"]
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 9, 9, 1, 3] ["Nine", "Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [1, 1, 2, 2, 1, 4, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), 1, 3, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [1, 2, 17, (-8), (-7), 7, 8, 30, 30] ["Eight", "Seven", "Two", "One"]
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [1, 3, 3, 4, 5, 4, 6, 9, 9, 3] ["Nine", "Nine", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [1, 3, 3, 5, 7, (-3), 12, 8, 9] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "One"]
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 9, 7, 5, 6, 0, 11, 13, 13, 14, 15, 16, (-4), 18, 19, 20, 18, (-4)] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [100000, (-1000), 4, 2, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 17, 16] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [100000, (-1000), 4, 2, 8, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 17, 12] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [0, 10, 11, 12, 13, 7, 15, 16, (-1), (-5), 20, 25, 31, 100, 300, 16, 0, 30, 16, 10] ["Seven"]
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [1, 1, 2, 2, 3, 2, 4, 7, 5, 5, 6, (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [(-3), (-1), (-2), (-3), (-4), (-5), (-20), (-7), (-8), (-9), (-2)] []
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [10, 8, 7, 6, 7, 100, 3, 1, 6] ["Eight", "Seven", "Seven", "Six", "Six", "Three", "One"]
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [(-1000), 8, 8, 2, 6, (-4), 5, 4, 3, 2, 5] ["Eight", "Eight", "Six", "Five", "Five", "Four", "Three", "Two", "Two"]
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [1, 300, 3, 3, 5, 7, 8, 9, 1] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "One", "One"]
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [0, 1, 8, 2, 3, 13, 7, 4, 5, 6, 7, 8, 9, 10, 7, 13, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [1, 2, 5, 3, 4, 5, 6, 8, 8, 5, 8] ["Eight", "Eight", "Eight", "Six", "Five", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 14] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One"]
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [1, 3, 3, 4, 6, 9, 9, 3] ["Nine", "Nine", "Six", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [1, 300, 3, 3, 3, 5, 7, 8, 9, 9, 1] ["Nine", "Nine", "Eight", "Seven", "Five", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [9, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1, (-9)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [1, 1, 2, 2, 2, 3, 3, 4, 4, 5, 5, 6, 8, (-10), (-20), (-30), 7, 8, 9, 1, 6, (-10), 2] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [9, 1, 8, 7, 2, 8, 4, 3, 2, 1, 8, 2] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [1, 2, 2, 3, (-29), 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [1, 0, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [100000, (-1000), 4, 2, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 3, 13] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [8, 1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 7, 8, 9, 1] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, (-9), 16, 17, 18, 20, 18, 16, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [1, 6, 3, 3, 4, 5, 6, 7, 8, 3, 5, 5, 1] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [3, 3, 100, 3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [100000, (-1000), 4, 2, 8, 1, 9, 7, 4, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Two", "One"]
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [9, 8, 7, 8, 4, 3, 2, 1, 2, 2] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [0, 10, 11, 12, 13, (-1000), (-7), 16, (-1), (-5), 20, 25, 30, 100, 300, 20] []
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [1, 3, 3, 4, 4, (-7), 5, 7, (-20), 9, 3, (-20), 6] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [100000, (-1000), 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [(-1), (-3), 1, (-1), 0, (-4), (-5), (-6), (-7), (-8), 1, (-9), 0] ["One", "One"]
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 200, 300, (-5), 25, (-5)] []
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [100000, (-1000), 4, 2, 8, 1, 9, 7, 4, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 20, 14] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Two", "One"]
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [0, 1, 2, 3, 5, 5, 6, 300, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Three", "Three", "Two", "One"]
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, (-4), 25, 200, 300, 13] []
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [30, 0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 300] []
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [9, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [1, 1, 2, 2, 3, 2, 4, 7, 5, 5, 6, (-30), 7, (-4), 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [100000, (-1000), 2, 8, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Two"]
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [1, 3, 3, 5, 7, 8, 9] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "One"]
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [1, 3, 3, 4, 4, 25, 6, 7, (-20), 9, 3, (-20), (-20)] ["Nine", "Seven", "Six", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [100000, (-1000), 15, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 16, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Two", "One"]
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 16, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 1] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One", "One"]
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 17, 11, 13, 14, 15, 16, (-4), 18, 6, 19, 20, 18, 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [8, 1, 2, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 7, 8, 9, 1] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [100000, (-1000), 4, 2, 8, 1, 9, 7, 6, 0, 11, 20, 12, 13, 14, 15, 16, 18, 18, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "One"]
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 20, 25, 12, 30, (-2), 200, 300] []
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9, (-20)] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [100000, (-1000), 4, 0, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, 18, 19, 20, 18, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [1, 300, 3, 3, 5, 16, 8, 9, 1] ["Nine", "Eight", "Five", "Three", "Three", "One", "One"]
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [(-8), 0, 10, 11, 12, 13, 14, 15, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 25] []
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [1, 8, 2, 200, 7, 4, 5, 6, 7, 8, 10, 3] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 6, (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [100000, (-1000), 15, 2, 8, 1, 9, 7, 4, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "One"]
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [8, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 5, (-30)] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [1, 7, 3, 3, 4, 5, 25, 6, 7, 19, 8, 9, 4] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [1, (-29), 1, 2, 2, 3, 4, 4, 5, 5, 1, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, (-8), 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, (-6), 100, 300] []
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [1, 3, 3, 5, 6, 7, 8, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [1, 20, 3, 3, 4, 5, 25, 5, 7, 8, 9] ["Nine", "Eight", "Seven", "Five", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [1, 6, 3, 3, 4, 5, 6, 7, 8, 3, 5, 5, 1, 6] ["Eight", "Seven", "Six", "Six", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [1, 6, 3, 6, 3, 4, 5, 6, 7, 8, 3, 5, 5, 1] ["Eight", "Seven", "Six", "Six", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [1, 3, 3, 4, 4, (-7), 5, 7, (-20), 9, 3, (-20), 6, (-20)] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [1, 3, 3, 5, 7, (-3), 12, 8, 9, 12] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "One"]
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [1, 1, 2, 2, 2, 3, 3, 4, (-10), 4, 5, 5, 6, 8, (-10), (-20), (-30), 7, 8, 9, 1, 6, (-10), 2] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [1, 2, 3, 4, 6, 7, 31, 8, 30] ["Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [1, 300, 3, 3, 3, 5, 7, 8, 9, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Five", "Three", "Three", "Three", "One", "One", "One"]
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [3, 3, 100, 2, 100, 3, 3, 3, 3, 3, 2] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two", "Two"]
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [2, 3, 4, 5, 6, 8, 3, 5] ["Eight", "Six", "Five", "Five", "Four", "Three", "Three", "Two"]
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [1, 2, 17, (-8), (-7), 7, 8, 30, 8, 17] ["Eight", "Eight", "Seven", "Two", "One"]
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [9, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [10, 8, 7, 6, 9, 7, 4, 3, 2, 1, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [0, 10, 11, 12, 13, (-1000), (-7), 16, (-1), (-5), 20, 25, 13, 30, 100, 300, 20, (-7)] []
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9, 3, 4] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [1, 1, 2, 2, 3, 2, 4, 7, 5, 6, (-20), (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [1, 18, 1, 2, 3, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3, 6, 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [0, 10, 11, 12, 13, (-1000), (-7), (-1), (-5), 20, 25, 30, 100, 300, 20] []
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [1, 1, 8, 2, 3, 13, 7, 5, 19, 6, 7, 8, 9, 10, 7, 13, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One", "One"]
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [100000, (-1000), 2, 8, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 20] ["Eight", "Seven", "Six", "Five", "Two"]
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [1, 1, 2, 2, 3, 2, 4, 4, 7, 5, 6, (-20), (-30), 7, 8, 8, 1] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [1, 1, 8, 2, 3, 8, 13, 7, 5, 19, 6, 7, 8, 9, 10, 7, 7, 13, 7] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One", "One"]
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [2, 3, 5, 6, 7, 8, 9, 10, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Three", "Two"]
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [100000, (-1000), 2, 8, 0, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 14] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One"]
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [100000, (-1000), (-29), 2, 8, 1, 9, (-3), 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 5, 17, 18, 19, 20, 18, 1, (-2), 14] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [0, 1, 8, 2, 3, 7, 4, 4, 5, 6, 7, 8, 9, 10, 2] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 16, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 1, 16, 9] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One", "One"]
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [1, 2, 3, 4, 5, 6, 8, 8, 6] ["Eight", "Eight", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [100000, (-1000), 4, 2, 8, 9, 3, 7, 100000, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 17, 12] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [1, 1, 8, 2, 3, 13, 7, 5, 19, 6, 7, 8, 9, 10, 7, 13, 12, 7, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [9, 8, 8, 8, 4, 3, 2, 1, 2, 2] ["Nine", "Eight", "Eight", "Eight", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [1, 18, 1, 2, 3, 3, 4, 4, 5, 17, 6, (-20), (-30), 7, 8, 9, 1, 7, 6] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [10, 0, 10, 11, 12, 13, (-1000), (-7), 16, (-1), (-5), 20, 25, 13, 30, 100, 300, 20, (-7)] []
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), 3, 3, 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [0, 1, 2, 20, 5, 5, 6, 300, 8, 9, 3] ["Nine", "Eight", "Six", "Five", "Five", "Three", "Two", "One"]
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [1, 1, 2, 2, 3, 3, 4, 12, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [1, 3, 100000, 5, 25, 6, 7, (-20), 9, 3, 4] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [1, 8, 2, 3, 200, 7, 4, 5, 6, 7, 8, 10, 3] ["Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [100000, (-30), (-1000), 2, 8, 0, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 14, 18] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One"]
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [1, 3, 3, 4, 5, 6, 9, 9, 3, 3] ["Nine", "Nine", "Six", "Five", "Four", "Three", "Three", "Three", "Three", "One"]
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [0, 15, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100, 12] []
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [1, 6, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 6] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [9, 7, 7, 2, 6, 7, 3, 5, 4, 3, 2, 6, 5] ["Nine", "Seven", "Seven", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Three", "Two", "Two"]
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [0, 10, 11, 12, 13, (-1000), (-1), (-5), 20, 25, 30, 100, 300, 20] []
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [1, 1, 2, 2, 2, 3, 3, 5, 5, 6, 8, (-10), (-20), (-30), 7, 8, 9, 1, 6, (-10), 2] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Five", "Three", "Three", "Two", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [10, 8, 7, 3, 2, 6, 5, 4, 3, 2, 1, 1] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [9, 8, 8, 8, 4, 3, 2, 1, 2] ["Nine", "Eight", "Eight", "Eight", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [100000, (-1000), 2, 8, 7, 5, 6, 0, 11, 31, 12, 13, 14, 15, 16, 17, 18, 19, 20, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Two"]
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [100000, (-30), (-1000), (-5), 18, 8, 0, 9, 7, 5, 6, 0, 6, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 14, 18, 20] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "One"]
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [1, 3, 3, 5, 6, 7, 8, 9, 3, 7, 9, 7] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [0, (-8), 11, 12, 13, (-1000), (-7), 16, (-1), (-5), 20, 25, 30, 100, 300, 20] []
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 1, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8, 16] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [100000, (-1000), 4, 2, 8, 1, 9, 7, 4, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 5, 19, 20, 14] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 7, 8, 0, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [1, 18, 1, 2, 2, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3, 6, 18] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 1, 11, 13, 14, 15, 16, (-4), 19, 20, 18, 8, 16] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [(-29), (-1000), (-29), 15, 2, 8, 1, 9, (-3), 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 5, 17, 19, 20, 18, 1, (-2), 14, (-29)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Two", "One", "One"]
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [10, 8, 13, 6, 7, 100, 3, 1, 6, 1] ["Eight", "Seven", "Six", "Six", "Three", "One", "One"]
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [(-3), (-1), (-2), (-3), (-4), (-5), (-7), (-8), (-9), (-2)] []
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [9, 8, 7, 2, 8, 4, 3, 100, 2, 1, 8, 2] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [100000, 2, (-11), 3, 4, 5, 7, 8, 9, (-10), 6, 2, 10, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "Two"]
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [1, 3, 3, 5, 7, 8, 9, 3, 7] ["Nine", "Eight", "Seven", "Seven", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [3, (-2), 3, 3, 3, 4, 3, 3, 4, (-3), 3] ["Four", "Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [1, 20, 3, 100000, 5, 25, 6, 7, (-20), 9, 3, 4, 3] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [1, 3, 3, 4, 5, 6, 7, (-30), 8, 9, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [1, 3, 3, 4, 4, (-7), 5, 7, (-20), 9, 9, 3, (-20), 6, (-20)] ["Nine", "Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [1, 18, 1, 2, 3, 3, 4, 4, 5, 17, (-20), (-30), 8, 9, 1, 7, 6] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [0, 10, 11, 12, 13, 14, 15, (-4), 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100, 14] []
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [(-3), (-1), 0, (-4), (-5), (-6), (-7), (-11), (-8), (-9), (-5)] []
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [10, 0, 10, 11, 12, 13, (-1000), (-7), 16, (-1), (-5), 20, 13, 30, 100, 300, 20, (-7)] []
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [10, 8, 13, 6, 7, 100, 3, 1, (-10), 1] ["Eight", "Seven", "Six", "Three", "One", "One"]
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [(-8), 0, 10, 11, 12, 13, 14, 15, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, 13, (-5), 10, 10, 25, 13, (-1)] []
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [100000, (-1000), 2, 8, 7, 5, 6, 0, 11, 31, 14, 12, 12, 13, 14, 15, 16, 17, 18, 19, 20, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Two"]
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [1, 5, 3, 3, 4, 4, (-7), 5, 7, (-20), 9, 3, (-20), 6, (-20), 6] ["Nine", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [1, 6, 8, 2, 3, 7, 4, 5, 14, 7, 8, 9, 10, 6, 6] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 18, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [1, 3, 3, 31, 5, 6, 8, 9] ["Nine", "Eight", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [1, 7, 3, 3, 4, 5, 25, 6, (-4), 7, 19, 8, 9, 4] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [100000, (-1000), 15, 2, 8, 1, 9, 7, 4, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 31, 20, 14, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Four", "Two", "One"]
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [1, 20, 3, 3, 4, 16, 25, 5, 9, 8, 9] ["Nine", "Nine", "Eight", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [1, 2, 17, (-8), (-7), 7, (-29), 8, 30] ["Eight", "Seven", "Two", "One"]
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [(-8), 0, 10, 11, 13, 14, 15, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 25, 200] []
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [1, 2, 3, 4, 5, 6, 8, 8, 9, 10] ["Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [1, 1, 2, 100, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 6, 8, 9, 1] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [1, 2, 17, 7, (-8), (-7), 7, 8, 30, 30] ["Eight", "Seven", "Seven", "Two", "One"]
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [0, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100, 13] []
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [1, 3, 3, 4, 5, 4, 6, 9, 5, 10, 9, 3] ["Nine", "Nine", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [100000, (-1000), (-1), 2, 8, 1, 9, 4, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 3, 19, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [100000, (-1000), 1, 8, 7, 5, 6, 0, 11, 31, 12, 13, 14, 15, 16, 17, 18, 19, 20, 8] ["Eight", "Eight", "Seven", "Six", "Five", "One"]
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [1, 2, 3, 5, 6, 8, 8, 3] ["Eight", "Eight", "Six", "Five", "Three", "Three", "Two", "One"]
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [18, 1, 3, 3, 7, 4, 4, 5, 5, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Seven", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [100000, (-1000), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Two", "One", "One"]
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [10, 8, 7, (-8), 31, 7, 100, 3, 1, 6] ["Eight", "Seven", "Seven", "Six", "Three", "One"]
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 1, 18, 19, 20, 18, 1, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One", "One"]
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [9, 8, 7, 8, 4, 3, 2, 1, 2, 2, 2] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two", "Two", "Two", "One"]
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [1, 300, 3, 4, 5, 7, 4, 9] ["Nine", "Seven", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [100000, (-1000), 4, 2, 8, 1, 9, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 19, 19, 20, 18, 7, 8, 0, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 16, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 8, 1, 16, 9, 18, 9] ["Nine", "Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One", "One"]
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [1, 2, 17, (-8), (-7), (-1000), 8, 30, 8, 17] ["Eight", "Eight", "Two", "One"]
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [1, 3, 3, 4, 4, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [1, 3, 4, 4, 5, 6, 7, 8, 9, 3, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "One", "One"]
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [1, 3, 3, 4, 5, 4, 6, 6, 9, 9, 3] ["Nine", "Nine", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [1, 1, 8, 2, 3, 13, 7, 5, 19, 6, 7, 8, 9, 10, 7, 13, 7, 7, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One", "One"]
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [1, 2, (-3), 5, 8, 5, 6, 8, 5, 6] ["Eight", "Eight", "Six", "Six", "Five", "Five", "Five", "Two", "One"]
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [2, 3, 4, 5, 6, 8, 3, 5, 5] ["Eight", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Two"]
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [9, 8, 8, 8, 4, 8, 3, 2, 1, 2] ["Nine", "Eight", "Eight", "Eight", "Eight", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [(-1), 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-20), (-30), 300, 8, 9, 1, 3, 5, 3, (-1)] ["Nine", "Eight", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [3, 3, 100, 3, 3, 3, 3, 3, 2, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [100000, (-1000), 1, 8, 7, 5, 6, 0, 11, 31, 12, 13, 14, 15, 16, 17, 19, 3, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Three", "One"]
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [0, 0, 2, 3, 5, 5, 6, 300, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Three", "Three", "Two"]
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [1, 2, 4, 5, (-7), 7, 8] ["Eight", "Seven", "Five", "Four", "Two", "One"]
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [0, 10, 11, 12, 13, (-1000), (-7), (-1), (-5), 18, 25, 30, 100, 300, 20, (-7)] []
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [10, 0, 10, 11, 13, (-1000), (-7), 16, (-1), (-5), 20, 25, 13, 30, 100, 300, 20, (-7)] []
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [10, 8, 13, 6, 7, (-20), 100, 5, 3, 1, (-1), 1, 7] ["Eight", "Seven", "Seven", "Six", "Five", "Three", "One", "One"]
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [1, 2, 17, 8, (-8), (-7), 7, 8, 30, 30] ["Eight", "Eight", "Seven", "Two", "One"]
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 14] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [1, 1, 2, 2, 3, 3, 4, 12, 5, 6, (-10), (-30), 6, 8, 9, 1, 6, (-10), (-10)] ["Nine", "Eight", "Six", "Six", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [1, 6, 3, 6, 3, 4, 5, 20, 7, 8, 3, 5, 5, 1] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Four", "Three", "Three", "Three", "One", "One"]
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [0, 10, 11, 12, 13, 14, 11, (-10), 100, 0, (-1), (-9), 20, 25, 30, 100, 200, 300, (-5), 16, 0, 100, (-9)] []
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [(-1), (-2), (-3), (-4), (-5), (-20), (-6), (-7), (-8), (-9), (-9)] []
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [8, 1, 2, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 4, 1] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [0, 1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [100000, (-1000), 4, 2, 8, 1, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, (-4), 18, 19, 20, 18, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [1, 20, 3, 100000, (-20), 25, 6, 7, (-20), 9, 3, 4, 3] ["Nine", "Seven", "Six", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [9, 8, 7, 8, 4, 19, 2, 1, 2] ["Nine", "Eight", "Eight", "Seven", "Four", "Two", "Two", "One"]
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [100000, (-1000), 4, 2, 9, 1, 9, 4, 3, 7, 5, 6, 0, 13, 14, 15, 16, (-4), 18, (-11), 20, 18, 8] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [100000, 31, 4, 2, 1, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 14, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [1, 1, 2, 2, 3, 3, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), 3, 3, 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [1, 8, 2, 200, 7, 4, 5, 6, 7, 10, 3, 2] ["Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [(-1), 1, 7, 2, 3, 20, 11, 4, 5, 6, 7, 8, 9, 10, 10] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [3, 0, 3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [1, 3, 3, 4, 6, 9, 9, 3, 3] ["Nine", "Nine", "Six", "Four", "Three", "Three", "Three", "Three", "One"]
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [1, 10, 1, 2, 2, 3, 3, 4, 12, 5, 6, (-10), (-30), 8, 9, 1, 6, (-10), (-10), 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [9, 8, 3, 2, 6, 5, 4, 3, 2, 1, 1] ["Nine", "Eight", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [1, 1, 2, 2, 3, 2, 4, 7, 5, 5, 6, (-30), 7, (-4), 8, 8, 6, 1, 2] ["Eight", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [1, 3, 2, 4, 5, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [9, 8, 8, 8, 4, 3, 2, 2, 2] ["Nine", "Eight", "Eight", "Eight", "Four", "Three", "Two", "Two", "Two"]
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [1, 3, 4, 5, 8, 7, (-3), 12, 8, 9, (-3)] ["Nine", "Eight", "Eight", "Seven", "Five", "Four", "Three", "One"]
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [1, 17, 30, 7, 1, (-20), (-7), 7, 8, 30, 30] ["Eight", "Seven", "Seven", "One", "One"]
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [100000, (-30), (-1000), (-5), 18, 8, 0, 9, 7, 5, 6, 0, 6, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 8, 14, 18, 20] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five"]
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [1, 2, 4, 5, 8, 5, 6, (-6), 5] ["Eight", "Six", "Five", "Five", "Five", "Four", "Two", "One"]
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [3, (-2), 3, 3, 3, 4, 3, 3, (-3), 3, (-2)] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9, 7, 3] ["Nine", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [100000, (-1000), 4, 2, 8, 1, 4, 3, 7, 5, 6, 0, 11, 13, 14, 15, (-5), (-4), 18, 19, 20, 18, 8] ["Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [0, 0, 2, 3, 5, 300, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Five", "Three", "Three", "Two"]
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [1, 3, 3, 4, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [0, 8, 2, 3, 7, 4, 5, 15, 6, (-30), 7, 8, 9, 10, 7] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [3, 3, 3, 100, 3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [9, 8, 7, (-29), 4, 3, 2, 1, 2] ["Nine", "Eight", "Seven", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [1, 2, 6, 3, 4, 5, 6, 8, 8, 5, 8, 8] ["Eight", "Eight", "Eight", "Eight", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [1, 1, 2, 2, 3, 3, 4, 12, 5, 6, (-10), (-30), 7, 8, 9, 1, 6, (-10), (-10), 3] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [1, 3, 3, 4, 5, 25, 6, 7, (-20), 9, 3, 4, 3] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "One"]
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [1, 5, 3, 4, 5, 6, 8, 8, 9, 10] ["Nine", "Eight", "Eight", "Six", "Five", "Five", "Four", "Three", "One"]
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [0, 10, 11, 12, 13, 14, 11, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 16, 0, 16] []
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [1, 8, 2, 7, 4, 5, 6, 3, 10, 3, 2] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [1, 3, 4, 4, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [1, 3, 3, 5, 4, 6, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [10, 8, 7, 3, 2, 6, 5, 1, 4, 3, 1, 1] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [100000, (-1000), 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11, 100000] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [1, 3, 3, 4, 5, 6, 7, 9, 9, 3, 7, 5, 7] ["Nine", "Nine", "Seven", "Seven", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [1, 3, 100000, 5, 25, 6, 7, (-20), 9, 4] ["Nine", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [1, 3, 3, (-30), 4, (-7), 5, 7, (-20), 9, 3, (-20), 6] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [1, 3, 3, 4, 6, 9, 9, 3, 3, 3] ["Nine", "Nine", "Six", "Four", "Three", "Three", "Three", "Three", "Three", "One"]
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [0, 1, 8, 2, 3, 7, 4, 5, 6, 7, 8, 9, 10, 8, 0, 1] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [(-8), 0, 11, 12, 13, 14, 15, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, (-9), 25] []
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [1, 3, 11, 4, 4, 25, (-21), 6, 7, (-20), 9, 3, (-20)] ["Nine", "Seven", "Six", "Four", "Four", "Three", "Three", "One"]
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [0, 1, 8, 2, 3, 13, 1, 7, 4, 5, 6, 7, 8, 9, 10, 7, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [200, 3, 100000, 5, 25, 6, 7, (-20), 9, 4] ["Nine", "Seven", "Six", "Five", "Four", "Three"]
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [100000, (-1000), (-29), 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 1, 18, 19, 20, 18, 1, 8, 1] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Two", "One", "One", "One", "One"]
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [0, 10, 11, 12, 13, 14, 15, 16, 12, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100] []
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [100000, (-1000), 2, 8, 1, 9, 7, 5, (-5), 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 1, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Two", "One", "One"]
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [3, (-2), 3, 3, 3, 100000, 4, 3, 3, 4, (-3), 3] ["Four", "Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [1, 3, 100000, 5, 25, 9, 6, 7, (-20), 9, 100000, 3, 4] ["Nine", "Nine", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [100000, 2, 4, 4, 5, 8, 9, 6, 10] ["Nine", "Eight", "Six", "Five", "Four", "Four", "Two"]
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, (-9), 16, 17, 18, 20, 18, 16] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [1, 3, 3, 4, 4, (-7), 5, (-1000), 7, (-20), 9, 3, (-20), 6] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "One"]
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [(-3), 1, (-1), 0, (-4), (-5), (-6), (-7), (-8), 1, (-9), 0] ["One", "One"]
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [1, 18, 1, 2, 3, 4, (-8), 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [0, 1, 2, 3, 5, 4, 5, 6, 7, 8, (-4), 8] ["Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [100000, (-1000), 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 4, 17, 18, 19, 20, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [(-1000), 8, 8, 6, (-4), 5, 4, 3, 2, 13, 5, 8] ["Eight", "Eight", "Eight", "Six", "Five", "Five", "Four", "Three", "Two"]
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [8, 1, 2, 2, 2, 2, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 8, 9, 1, 3, 1] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [1, 1, 2, 2, 3, 3, 4, 5, 6, (-10), (-30), 7, 8, 9, (-21), 6, (-10), 3, 3, 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [1, 3, 5, 6, 14, 7, 9, 4] ["Nine", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [1, 2, 3, 4, (-10), 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [0, 10, 11, 12, 14, 16, (-1), (-5), 20, 10, 30, 25, 200, 300] []
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [1, 1, 2, 2, 1, 4, 16, 3, 2, 4, 4, 5, 5, 6, (-20), (-30), 7, 8, 9, 1, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [0, 10, 11, (-6), 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5)] []
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [3, 3, 3, 3, 3, 3, 3, 4] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [1, 2, 2, 4, 5, 6, 7, 8, 9, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [1, 3, 5, 6, 14, 7, 9, 4, 14] ["Nine", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [1, 3, 4, 5, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [100000, 2, (-11), 3, 4, 5, 7, 8, 9, (-10), 6, 2, 20, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "Two"]
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [1, (-1), 4, 4, 24, 25, 6, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Four", "Four", "Four", "One"]
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [1, 3, 4, 4, 25, 6, 8, 7, 8, 9, 4] ["Nine", "Eight", "Eight", "Seven", "Six", "Four", "Four", "Four", "Three", "One"]
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [3, 100000, (-1000), 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 4, 17, 18, 19, 20, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [0, 15, 10, 11, 12, 13, 14, 15, 16, 0, (-1), (-5), 20, 25, 30, 100, 200, 300, (-5), 10, 10, 100, 12, 25] []
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [1, 3, 4, 5, 6, 14, 7, 8, 9, 4, 14, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [3, 100000, (-1000), 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 4, 17, 18, 19, 20, 11, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [(-1), 1, 2, 2, 3, (-29), 3, 4, 4, 5, 6, (-10), (-30), 7, 8, 9, 1, 18, 6, (-10), (-10)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [100000, (-1000), 4, 2, 8, 1, 9, 7, 5, 6, 0, 11, 20, 12, 13, 14, 15, 16, 17, 18, 19, 20, 18, 14, 15] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [1, 20, 3, 3, 4, 5, 25, 5, (-21), 0, 9] ["Nine", "Five", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [1, 1, 2, 2, 3, 3, 4, 4, 7, 5, 5, 6, (-20), (-29), 8, (-1), 9, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [10, 7, 7, 3, 2, 6, 5, 1, 4, 3, 1, 1] ["Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [1, 3, 3, 5, 19, 6, 7, 8, 9, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Three", "Three", "One"]
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [9, 8, 7, 8, 4, (-5), 9, 1, 2] ["Nine", "Nine", "Eight", "Eight", "Seven", "Four", "Two", "One"]
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 10, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [2, 71, 1, 64, 90, 24, 41] ["Two", "One"]
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [(-1), (-2), (-3), (-4), (-5), (-20), (-6), (-10), (-7), (-8), (-9), (-9), (-9), (-5)] []
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [1, 8, 3, 7, 4, 5, 6, 7, 8, 9, 10, 3] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Three", "One"]
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [14, 25, 19, 31] []
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [(-5), 0, 11, 20, 100] []
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [9, 4, 3, 1, 1, 9, 2, 8, 6, 5, 7, 2] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [7] ["Seven"]
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [9, 8, 7, 6, 5, 4, 3, 2, 9, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [0, 1, 2, 3, 4, (-3), 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [9, 8, 7, 6, 5, 4, 4, 4, 2, 9, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [10, 8, 7, 6, 5, 4, 3, 2, 1] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [3, 3, 3, 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [0, 10, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [9, 8, 7, 6, 5, 7, 4, 14, 2, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [9, 8, 7, 6, 5, 7, 4, (-2), 14, 2, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, (-1000), 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 30, 100, 200, 300] []
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [0, 10, 11, 12, 17, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [1, 1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 16, (-30), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 16, (-30), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [9, 7, 6, 5, 7, 4, (-2), 14, 2, 9, 1, 1] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [1, 2, 100, 4, 5, 6, 101, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [1, 2, 3, 4, 5, 6, (-2), 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [9, 8, 7, 6, 5, 7, 4, 14, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, 9, 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [3, 3, 3, 3, 200, 3] ["Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 100000, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [0, 1, 2, 3, 4, (-3), (-4), 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), (-30), 7, 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [3, 3, 3, 3, 200, 3, 200] ["Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [8, 7, 6, 5, 7, 4, 14, 9, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [1, 2, 3, 4, 5, 6, 7, 8, 6] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [0, 1, 2, 3, 4, 5, 6, 3, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [3, 3, 3, (-1000), 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [1, 1, (-29), 2, 14, 2, 3, 3, 4, 4, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 16] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 101, 200, 300] []
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [9, 8, 7, 6, 5, 4, 4, 4, 2, 9, 1, 4] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [200, 8, 7, 6, 5, 4, 3, 2, 0] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [3, 1, 1, 2, 18, 14, 3, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [200, 8, 7, 6, 5, 4, (-10), 2, 0] ["Eight", "Seven", "Six", "Five", "Four", "Two"]
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 7, 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 30, 200, 300] []
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [10, 8, 7, 6, 5, 4, 3, 2, 1, 1] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [0, 1, 2, 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [1, 2, 3, 4, 18, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [3, 1, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [1, 1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 21, 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [0, 21, 2, 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [3, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [9, 8, 7, 6, 5, 4, 3, 2, 9, 1, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [1, 2, 100, 4, 5, 6, 1, 101, 7, 8, 9, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [1, 4, 2, 3, (-1000), 0, 5, 6, 7, 8, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [3, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [9, 8, 7, 6, 5, 4, 3, (-9), 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [0, 1, 2, 3, 3, (-3), 6, 7, 8, 9, 10, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Three", "Three", "Two", "One"]
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [1, 2, 100, 4, 5, 6, 1, 101, 7, 8, (-1), 9, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [1, 2, 3, 4, 5, 6, 7, 8, 4, 6] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [9, 8, 7, 6, 5, 4, 4, 4, 2, 18, 9, 1, 4] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [(-1), 9, 8, 7, 5, 7, 4, (-2), 2, 9, (-1000), 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [100000, 25, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, (-1000), 1, 1, 14, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [(-1), (-2), (-3), (-4), (-5), (-6), (-5), (-8), (-9)] []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [1, 2, 200, 100, 4, 5, 6, 101, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [1, 1, 2, 2, 3, 3, 5, 4, 4, 100, 5, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [3, 1, 2, 18, 14, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 11, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 14, 16, 17, 18, 19, 100000, 20, 17] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [0, 1, 2, 3, 4, 5, (-3), 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [9, 8, 7, 6, 5, 4, 3, 2, 6, 9, 1, 2] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [9, 8, 7, 6, 5, 4, 3, 2, 1, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [3, 1, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 3, 8, 9, 1, (-30), 12, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [8, 7, 7, 6, 5, 7, 4, 14, 9, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [3, 1, 2, 18, 14, 3, 4, 4, 5, 6, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 11, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [0, 30, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-19), (-30), 7, 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [(-1), (-2), (-3), (-4), (-5), (-6), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [(-1), 9, 8, 7, 5, 17, 4, (-2), 2, 9, (-1000), 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [300, 10, 8, 7, 6, 6, 5, 4, 3, 2] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [9, 8, 3, 7, 6, 5, 4, 4, 4, 2, 9, 1, 4] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [9, 8, 7, 6, 5, 4, 4, 4, 2, 9, 1, 4, 2] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "Four", "Two", "Two", "One"]
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 17, (-30), 8, 9, 1, (-30), 5, 0] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [3, 1, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 16] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [3, 1, 2, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [2, 3, 4, 5, 6, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [1, 2, 3, 4, 12, 5, 6, 7, 8, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [9, 8, 7, 6, 5, 4, 3, (-9), 1, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [0, 1, 2, 3, 4, 5, 6, 14, 3, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [2, 10, 8, 7, 6, 6, 5, 4, 3, 2] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "Two"]
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [2, 3, 4, 5, 6, (-2), 7, 8, 9, (-3)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [9, 6, 7, 6, (-19), 7, 4, (-2), 14, 2, 9, 1, 1, (-2)] ["Nine", "Nine", "Seven", "Seven", "Six", "Six", "Four", "Two", "One", "One"]
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [9, 8, 7, 6, 5, 4, 14, 9, 1, 1, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [(-9), (-2), (-3), (-4), (-5), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), (-30), 7, 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [3, 3, 3, (-1000), 3, 2, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [1, 1, 2, 3, 3, 3, 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30), 3] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [12, 8, 7, 6, 5, 6, 4, 14, 2, 9, 1, 1] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [3, 3, 300, 3, 3, 200, 3] ["Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [1, 1, 3, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 5, (-30), 7, 8, 9, 1, (-30), 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [0, 1, 2, (-9), 4, 5, 6, 14, 3, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [1, 2, 3, 4, 5, 6, 7, 8, 10] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [10, 8, 7, 6, 4, 3, 2, 1, 1] ["Eight", "Seven", "Six", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [3, 1, 2, 18, 14, 3, 4, 4, 5, 6, (-1000), 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 11, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-6), (-5), 20, 25, 30, 101, 200, 300] []
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [8, 7, 6, 5, 7, (-7), 4, 14, 9, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [8, 7, 6, 4, 7, (-7), 4, 14, 9, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Four", "Four", "One", "One"]
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [1, 2, 3, 4, (-3), 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [0, 21, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [9, 6, 7, 6, (-19), 7, 4, (-2), 14, 2, 9, 1, 1, (-2), 7] ["Nine", "Nine", "Seven", "Seven", "Seven", "Six", "Six", "Four", "Two", "One", "One"]
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [(-1), 9, 8, 7, 5, 4, (-2), 2, 9, (-1000), 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [1, 4, 5, 2, 3, (-1000), 0, 5, 6, 7, 8, 6] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [3, 5, 1, 2, 18, 14, 3, 4, 4, 5, 6, 6, (-10), 16, (-30), 7, 8, 9, 1, 11, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [9, 8, 7, 6, 16, 4, 3, 2, 6, 9, 1, 2, 6] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Six", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [0, 1, 2, 3, 4, 5, 6, 3, 7, 8, 9, 10, 0] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [3, 3, 3, 300, 3, 3, 200, 100000, 3] ["Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [2, 3, 4, 5, 6, 7, 8, 10] ["Eight", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [8, 8, 7, 6, 5, 4, 3, 2, 6, 9, 1, 2, 5] ["Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [9, 8, 7, 6, 5, 4, 3, (-9), (-1000)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three"]
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [0, 2, 10, 11, 12, 13, 14, 15, 16, (-1), (-6), (-5), 20, 25, 30, 101, 200, 300] ["Two"]
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [100000, 25, (-1000), 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "Two", "One"]
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [9, 7, 6, 5, 4, 3, 2, 1, 4] ["Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [3, 3, 3, (-1000), 3, 3, 3, 4, 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [0, 30, 10, 11, 12, 13, 14, 15, 16, 301, (-1), (-5), 20, 25, 30, 100, 200, 300, 12] []
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [9, 8, 7, 5, 7, (-3), 4, 14, 2, 9, 1, 1, 14, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One", "One"]
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [8, 7, 7, 6, 5, 7, 4, 14, 9, 1, 0] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [2, 100, 1, 4, 5, 6, 101, 7, 8, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [(-1), (-2), (-3), (-4), (-6), (-6), (-7), (-8), (-9), (-6)] []
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [0, 1, 2, 3, 3, (-3), 6, 7, 8, 9, 10, 7, 6] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Three", "Three", "Two", "One"]
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [0, 1, 2, 3, 4, 7, 5, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [(-1), (-2), (-5), (-6), (-5), (-1000), (-8), (-9)] []
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [9, 8, 7, 5, 7, (-3), 4, 14, 2, 3, 1, 1, 14, 1] ["Nine", "Eight", "Seven", "Seven", "Five", "Four", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 14, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [1, 1, 2, 2, 6, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [0, 21, 2, 3, 4, (-3), (-4), 7, (-4), 8, 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 2, (-10), 16, 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 301, 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 9, 1, 4] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [0, 21, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8, 21] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [2, 100, 1, 4, 5, 9, 6, 101, 7, 8, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [9, 8, 8, 6, 5, 4, 3, (-9), (-1000), 9] ["Nine", "Nine", "Eight", "Eight", "Six", "Five", "Four", "Three"]
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [100000, 25, 15, (-1000), 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "Two", "One"]
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [0, 1, 2, 3, 3, 6, 7, 8, 9, 10, 7, 6, 2] ["Nine", "Eight", "Seven", "Seven", "Six", "Six", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [0, 10, (-30), 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 30, 200, 300] []
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [9, 7, 6, 5, 7, 4, 14, 2, 9, 1] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [1, 2, 100, 4, 5, 6, 7, 101, 7, 8, 9, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [0, 12, 10, 11, 12, 17, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300] []
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [3, 1, 2, 18, 14, 3, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [0, 10, 7, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 101, 200, 200] ["Seven"]
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 16, 17, 18, 19, 20, 100000] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [(-8), 1, 2, 18, 14, 3, 4, 4, 5, 5, (-10), 16, (-30), 7, 8, 9, 3, 1, (-30), 11, 5] ["Nine", "Eight", "Seven", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [0, 1, (-9), 2, 3, 4, 5, 6, 3, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [9, 8, 8, 6, 5, 4, (-9), (-1000), 9] ["Nine", "Nine", "Eight", "Eight", "Six", "Five", "Four"]
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [8, 7, 6, 5, 4, 3, 2, 1, 4] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [1, 1, 3, 2, 0, 3, 3, 4, 4, 5, 5, 6, (-10), 5, (-30), 7, 8, (-30), 3] ["Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [1, 1, 2, 2, 3, 100, 4, 6, 4, 5, 5, 6, (-10), 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 13, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [0, 21, 2, 11, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Four", "Two"]
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [9, 10, 8, 7, 6, 5, 4, 3, 10, 2, 1, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [8, 7, 6, 5, 7, 4, 14, 9, 12, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [5, 9, 8, 7, 6, 16, 4, 3, 2, 6, 9, 1, 2, 6] ["Nine", "Nine", "Eight", "Seven", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 0, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200, 300, 14] []
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [0, 1, (-9), 2, 3, 4, 5, 6, 3, 7, 8, 9, 10, (-9)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [(-1), (-2), (-3), (-5), (-5), (-6), (-7), (-8)] []
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [(-9), 0, (-3), (-4), (-5), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [5, 9, 8, 7, 6, 5, 4, 14, 9, 1, 1, 8, 8] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Four", "One", "One"]
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [200, 8, 7, 6, 5, 7, 4, 3, 2, 0] ["Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, 9, 1, 1, 14, 6] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 200, 300] []
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [2, 3, 4, (-3), 6, 7, 7, 9, 10] ["Nine", "Seven", "Seven", "Six", "Four", "Three", "Two"]
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [10, 8, 7, 6, 5, 3, 3, 2, 1] ["Eight", "Seven", "Six", "Five", "Three", "Three", "Two", "One"]
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [1, 1, 2, 14, 2, 3, 3, 6, 4, 5, 5, (-5), 6, 5, (-10), 16, (-29), (-30), 7, 8, 9, 1, (-30), 5, 2] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Five", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, (-30), 12, 14, 15, 16, 17, 18, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [1, 2, 4, 18, 6, 7, 9] ["Nine", "Seven", "Six", "Four", "Two", "One"]
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 21, 20, 25, 30, 8, 100, 200, 300] ["Eight"]
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [(-1), (-2), (-3), (-4), (-6), (-7), (-8), (-9), (-6)] []
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [1, 1, 2, 2, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 301, 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [9, 1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [9, 8, 13, 6, 7, (-3), 4, 14, 2, 9, 1, 1, 14, 1, (-3)] ["Nine", "Nine", "Eight", "Seven", "Six", "Four", "Two", "One", "One", "One"]
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [8, 7, 6, 4, 7, (-7), 4, 9, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Four", "Four", "One", "One"]
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, 9, 1, 9, 14] ["Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [9, 8, 7, 5, 4, 4, 4, 2, 1] ["Nine", "Eight", "Seven", "Five", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [1, 2, 3, 4, 5, 6, 7, 8, 6, 6] ["Eight", "Seven", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [11, 3, 4, (-1000), 3, 3, 3, 3, 3, (-1000)] ["Four", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [0, 10, 11, 13, 14, 15, 16, (-1), (-5), 20, 25, 29, 100, 200, 300, 25] []
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [1, 2, 100, 4, 5, 6, 101, 7, 8, 9, 101, 101] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [9, 8, 8, 6, 5, 4, 3, 2, 1, 4, 7] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [1, 2, 3, 3, (-3), 6, 7, 8, 9, 10, 7, 8] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Three", "Three", "Two", "One"]
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [8, 7, 6, 5, 7, (-7), (-1), 4, 0, (-6), 14, 9, 25, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [2, 100, 1, 4, 5, 6, 101, 7, 8, 9, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [8, 7, 7, 6, 5, 7, 4, 14, 9, 1, 0, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 8, 5, 6, 0, 11, 12, 13, 14, 16, 17, 18, 19, 20, 100000, 9] ["Nine", "Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [1, 2, 3, 4, 18, 7, 7, 8, 9] ["Nine", "Eight", "Seven", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 4, (-30), 5, (-10), 2] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [12, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [200, 8, 7, 6, 5, 7, 4, 21, 2] ["Eight", "Seven", "Seven", "Six", "Five", "Four", "Two"]
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [0, 10, 11, 12, 15, 16, (-1), (-5), 21, 20, 25, 30, 8, 100, 200, 300] ["Eight"]
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [9, 8, 7, 6, 5, 7, (-2), 14, 9, 1, 1, 5] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "One", "One"]
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [12, 8, 7, 6, 5, 6, 4, 14, 2, 9, 1, 1, 4] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Two", "One", "One"]
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30), 3] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [8, 7, 7, 5, 5, 7, 4, 14, 9, 1, 0] ["Nine", "Eight", "Seven", "Seven", "Seven", "Five", "Five", "Four", "One"]
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [9, 8, 7, 5, 7, (-3), 4, 14, 2, 9, 1, 1, 14, 1, 3] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [4, 1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 17, (-30), 8, 9, 1, (-30), 5, 0] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [(-1), 9, 8, 7, 5, 17, 4, (-2), 2, 9, (-1000), 1, 1, 14, 9] ["Nine", "Nine", "Nine", "Eight", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [1, 2, 3, 3, (-3), 4, 6, 7, 8, 9, 10, 7, 8] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [9, 7, 6, 5, 4, 3, 2, 1, 4, 9] ["Nine", "Nine", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [9, 7, 6, 5, 6, 4, 3, 2, 1, 4] ["Nine", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [0, 2, 10, 11, 13, 14, 15, 16, (-1), (-6), (-5), 20, 25, 30, 101, 200, 300] ["Two"]
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [3, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [8, 7, 6, 4, 7, (-7), 4, 9, 9, 1, 1, 9] ["Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Four", "Four", "One", "One"]
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [0, 30, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 100, 200] []
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [9, 8, 7, 6, 5, 4, 3, 1, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "One"]
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, (-2), 1, 9, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 5] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 5, 2, 6, 1] ["Nine", "Eight", "Seven", "Six", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [8, 7, 5, 4, 4, 4, 2, 1] ["Eight", "Seven", "Five", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [9, 7, 6, 5, 7, 4, (-2), 14, 2, 9, 1, 2] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [1, 4, 5, 2, 3, (-1000), 5, 6, 7, 8, (-19), 6] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [3, 3, 300, 3, 3, 2, 3] ["Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 13, (-10), 16, 7, 8, 9, 1, (-30), 5, 9, 16] ["Nine", "Nine", "Eight", "Seven", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [3, 3, 3, 300, 3, 3, 200, 3] ["Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [8, 7, 6, 5, 7, (-7), 4, 14, 9, 1, 0] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [9, 8, 6, 5, 4, 3, 2, 8, 1] ["Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [1, 1, (-6), 2, 14, 2, (-9), 3, 3, 18, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 0, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-9), 15, 5, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 101, 17, 18, 19, 20, 13] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [0, 10, 11, 12, 13, 14, 15, 16, (-1), 20, 25, 13, 30, 101, 200, 300] []
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [10, 8, 7, 6, 5, 3, (-4), 2, 1] ["Eight", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [9, 8, 5, 4, 3, 2, 8, 1, 4] ["Nine", "Eight", "Eight", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [1, 1, 2, 5, 2, 3, 100, 4, 6, 4, 5, 5, 6, (-10), 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [(-1), (-2), (-3), 18, (-4), (-5), (-6), (-6), (-7), (-8), (-9)] []
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [1, 1, 2, 2, 3, 100, 4, 4, 5, 5, 6, (-10), 1, 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [1, 4, 5, 2, 3, (-1000), 5, 6, 7, 8, 6] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [1, 2, 3, 4, 18, 7, 7, 9, 9] ["Nine", "Nine", "Seven", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [9, 7, 7, 6, 7, 14, 9, 1, 1, 7] ["Nine", "Nine", "Seven", "Seven", "Seven", "Seven", "Six", "One", "One"]
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), (-10), 8, 9, 4, (-30), 5, (-10), 2] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [1, 1, 2, 2, 3, 4, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 4, (-30), 5, (-10), 2] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [9, 10, 8, 7, 6, 5, 4, 3, 10, 2, 1, 1, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-6), (-5), 20, 25, 30, 200, 300] []
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [3, 1, 2, 18, 14, 3, 4, 4, 5, (-30), 6, (-1000), 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 11, 5, 5, (-30)] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, 9, (-2), 1, 9, 14] ["Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [(-1), 3, 3, (-1000), 3, 3, 3, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [3, 3, 3, 3, (-1000), 200, 3, 3] ["Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 7, (-20), 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [1, 1, 2, 3, 3, 3, 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [9, 8, 7, 5, 4, 4, 4, 18, 1, 5] ["Nine", "Eight", "Seven", "Five", "Five", "Four", "Four", "Four", "One"]
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [1, 2, 100, 4, 5, 6, 1, 101, 7, 8, 9, 25] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [0, 14, 10, 7, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 101, 200, 200] ["Seven"]
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [8, 7, 6, 5, 7, (-7), 4, 14, 9, 1, (-2)] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [12, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [0, 10, 11, 13, (-1), 15, 16, (-1), (-5), 20, 25, 29, 100, 200, 300, 25] []
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-30), 7, 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [9, 8, 17, 6, 5, 4, 3, 2, 8, 1] ["Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, 9, (-2), 1, 9, 14, 9] ["Nine", "Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-6), (-5), 20, 25, 30, 200, 300, (-5)] []
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [8, 7, 6, 5, 7, (-7), 4, 14, 4, 9, 1, 1] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Four", "One", "One"]
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [100, 2, 10, 8, 7, 6, 6, 5, 4, 3, 2] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "Two"]
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [1, 2, 100, 3, 5, 6, 7, 101, 7, 8, 9, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [0, 14, 10, 7, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 101, 200, 200, 12, (-5)] ["Seven"]
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 1, 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [100000, 25, (-1000), 4, 14, 2, 8, (-1), 1, 9, 3, 7, 5, 6, 0, (-30), 12, 14, 15, 16, 17, 18, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9, 8, 5] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, (-1000), (-30)] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [9, 8, 7, 6, 5, 4, 4, 4, 2, 9, 1, 4, 5, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Four", "Two", "One", "One"]
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [8, 13, 6, 7, (-3), 4, 14, 2, 9, 1, 1, 14, 1, (-3)] ["Nine", "Eight", "Seven", "Six", "Four", "Two", "One", "One", "One"]
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [9, 8, 7, 6, 5, 7, 4, 14, 2, 8, 1] ["Nine", "Eight", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [0, 21, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8, 8, (-4)] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [0, 10, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 200, 300, 15] []
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [0, 1, 2, 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8, (-4)] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [1, 2, 100, 4, 5, 6, 7, 101, 7, 8, 9, 7, 2] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [1, 4, 6, 2, 3, (-1000), 5, 6, 6, 8, (-19), 6] ["Eight", "Six", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-30), 7, (-30), 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [(-1), (-2), (-5), (-6), (-5), (-1000), (-8), (-9), (-8)] []
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [8, 7, 7, 6, 5, 18, 4, 14, 9, 1, 0, 14] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [10, 8, 7, 6, 5, 3, 3, 1] ["Eight", "Seven", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [100000, 25, 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [9, 1, 3, 4, 5, 6, 7, 8, 9, 6, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [0, 10, 11, 13, 14, 16, (-5), 20, 25, 29, 100, 200, 300, 25] []
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [100000, 25, 15, (-1000), 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "Two", "One"]
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [3, 1, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [1, 1, 2, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [0, 14, 10, 7, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 25, 30, 101, 200, 6, 12, (-5), 200] ["Seven", "Six"]
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [100000, (-1000), 4, 2, 9, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 8, 16, 17, 18, 19, 100000, 20] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [0, 10, (-30), 12, 13, 14, 15, 16, (-1), (-5), 20, 100000, 25, 30, 200, 300, (-30)] []
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 6, (-10), (-30), 7, (-30), 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [3, 1, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 9, 1, (-30), 5, 9] ["Nine", "Nine", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [8, 13, 6, 17, (-3), 4, 14, 2, 9, 1, 1, 14, 1, (-3)] ["Nine", "Eight", "Six", "Four", "Two", "One", "One", "One"]
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [3, 5, 1, 2, 18, 14, 3, 4, 4, 5, 6, 6, (-10), 16, (-30), 7, 8, 25, 1, 11, 5] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [200, 8, 7, 6, 5, 4, 3, 2, 0, 6, 6] ["Eight", "Seven", "Six", "Six", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [0, 21, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8, 8, (-4), 2] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two", "Two"]
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [0, 21, 2, 3, 4, (-3), (-4), 7, (-4), 8, 8, 9, 9, 10, 8, 0] ["Nine", "Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [1, 4, 5, 2, 3, (-1000), 5, 6, 7, 8, (-20), 20, 6] ["Eight", "Seven", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [29, 1, 1, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 19, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [8, 7, 6, 4, 7, (-7), 9, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Four", "One", "One"]
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 1, 7, 8, 9, (-30), 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [0, 10, 11, 13, 14, 15, 16, 1, (-1), (-5), 20, 25, 30, 101, 200, 300, 101] ["One"]
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [9, 8, 7, 6, 5, 4, 4, 4, 2, 9, 1, 5, 5, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Two", "One", "One"]
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [8, 7, 6, 5, 7, (-7), 4, 14, 4, 9, 1, 1, 7, 5] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "One", "One"]
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [10, 8, 7, 6, 5, 3, 3, 1, 10] ["Eight", "Seven", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [3, 1, 2, 18, 14, 3, 4, 4, 5, 6, (-1000), 6, (-10), 16, (-30), 8, 9, 1, (-30), 11, 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [0, 1, 2, 3, 3, 7, 7, 8, 9, 10, 7, 6, 2] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 101, 17, 18, 19, 20, 13, 11] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [9, 8, 7, 6, 5, 4, 4, 4, 1, 9, 9, 1] ["Nine", "Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Four", "One", "One"]
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [9, 8, 7, 5, 7, 4, (-2), 14, 2, (-1001), 1, 1, 14, 8, 2] ["Nine", "Eight", "Eight", "Seven", "Seven", "Five", "Four", "Two", "Two", "One", "One"]
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [1, 1, 2, 2, 3, 3, 100, 4, 5, 5, 6, (-10), (-20), (-30), 7, 9, 1, 4] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [9, 8, 7, 6, 4, 3, 2, 9, 1] ["Nine", "Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [100000, 25, (-1000), 4, 2, 300, 1, 9, 3, 7, 5, 6, 0, 11, 12, (-6), 13, 14, 16, 17, 18, 19, 20] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [0, 1, 2, (-9), 4, 5, 6, 3, 7, 9, 10] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [3, 1, 2, 3, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 9, 1, (-30), 5, 9, 3] ["Nine", "Nine", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [0, 2, 3, 3, (-3), 6, 7, 8, 9, 10, 13, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Three", "Three", "Two"]
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [3, 3, 3, 3, 200] ["Three", "Three", "Three", "Three"]
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [0, (-9), 2, 3, 4, 5, 6, 3, 7, 8, 9, 10] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two"]
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [0, 21, 2, 3, 4, (-3), (-4), 7, (-4), 8, 8, 9, 10, 8, 0] ["Nine", "Eight", "Eight", "Eight", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [100000, 24, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 199, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [(-1), (-2), (-3), 25, (-4), (-6), (-7), (-8), (-9), (-6)] []
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [3, 3, 3, 3, 200, (-1000), 200] ["Three", "Three", "Three", "Three"]
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [9, 1, 3, 4, 5, 7, 8, 9, 6, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30), 3, (-10)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 12, 5, 6, 2, (-10), 16, (-30), 7, 7, 9, 1, (-30), 3, (-10)] ["Nine", "Seven", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [1, 2, 3, 4, 5, 6, 7, 8, 9, 6, 5, (-1), 2, 6, 1] ["Nine", "Eight", "Seven", "Six", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [9, 8, 7, 1, 6, 5, 4, 3, (-9), 1, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "One", "One"]
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [10, 9, 7, 6, 5, 3, 3, 1, 11, 24, 10] ["Nine", "Seven", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, (-3), 9, 1, (-9), 15, 5, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [3, 1, 1, 2, 18, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 3, 8, 9, 1, (-30), 12, 7, 15] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [0, 1, (-9), 2, 3, 4, 5, 6, 3, 7, 8, 9, 17, 10, (-9)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [9, 7, 6, 5, 7, (-2), 14, 9, 1, 1, 5, 14] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Five", "One", "One"]
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, 9, 1, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [1, 2, 3, 4, 18, 6, 7, 8, 9, 18] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [9, (-7), 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 13, 1, 7, (-2)] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [100000, 25, 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 200] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [0, 21, 2, 3, (-3), (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Three", "Two"]
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [9, 7, 6, 5, 7, 4, (-2), 14, 2, 9, 20, 1, 2] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [0, 10, 11, 0, 13, 14, 15, 16, (-1), (-5), 20, 25, 100, 200, 300, 14] []
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [3, 1, 1, 2, 18, 24, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [0, 1, 2, 3, 4, (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Four", "Three", "Two", "One"]
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [1, (-30), 2, 3, 3, (-10), 6, 7, 8, 2, 9, 10, 7, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [9, 6, 7, 6, (-19), 8, 4, (-2), 14, 2, 9, 1, 1, (-2), 7] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Six", "Four", "Two", "One", "One"]
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [7, 0, 21, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 21] ["Nine", "Eight", "Seven", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [(-1), 9, 8, 13, 7, 5, 7, 4, (-2), 2, 9, (-1000), 1, 1, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [(-10), 8, 7, 5, 4, 4, 4, 2, (-4), 1] ["Eight", "Seven", "Five", "Four", "Four", "Four", "Two", "One"]
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [0, 21, 2, 3, 7, 4, (-3), (-4), 7, (-4), 8, 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [0, 2, 3, 3, (-3), 6, 7, 8, 9, 10, 13, 7, 3] ["Nine", "Eight", "Seven", "Seven", "Six", "Three", "Three", "Three", "Two"]
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [9, 7, 6, 5, 7, 4, (-2), (-10), 14, 2, 9, 20, 1, 2] ["Nine", "Nine", "Seven", "Seven", "Six", "Five", "Four", "Two", "Two", "One"]
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [0, 2, 100, 4, 5, 6, 1, 101, 7, 8, 9, 25] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 13, 1, 7] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [0, 21, 7, 2, (-4), 3, 4, (-3), (-4), 7, (-4), 8, 9, 10, 8, 8, (-4)] ["Nine", "Eight", "Eight", "Eight", "Seven", "Seven", "Four", "Three", "Two"]
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [(-1), (-2), (-3), 18, (-4), (-5), (-6), (-6), (-7), (-6), (-8), (-9)] []
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [0, 10, 11, 12, 14, 15, 16, (-1), (-5), 21, 20, 25, 11, 30, 8, 100, 200, 300, 300] ["Eight"]
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [1, 2, 100, 3, 5, 6, 7, 101, 7, 7, 8, 9, 7, 100] ["Nine", "Eight", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [1, 4, 6, 2, 3, (-1000), 5, 6, 6, 8, 6, (-19), 6] ["Eight", "Six", "Six", "Six", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [3, 1, 1, 2, 18, 14, 3, 0, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-30), 5, 2, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [10, 9, 15, 6, 5, 3, 3, 1, 11, 24, 10] ["Nine", "Six", "Five", "Three", "Three", "One"]
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [0, 10, 11, 13, (-1), 15, 16, (-1), (-5), 20, 25, 29, 100, 200, 300, 25, 0] []
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [2, 100, 4, 5, 6, 1, 101, 7, 8, (-1), 9, 7] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [1, 2, 3, 4, 5, 6, 7, 8, 6, 4] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [1, 2, 100, 3, 5, 6, 7, 101, 7, 7, 8, 9, 7, 100, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Seven", "Seven", "Six", "Five", "Three", "Two", "One"]
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [1, 1, 2, 2, 3, 100, 4, 6, 4, 5, 5, 6, (-10), 5, 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [1, 1, 2, 2, 3, 100, 4, 6, 4, 5, 5, 6, (-10), 5, 0, 16, (-30), (-5), 8, 9, 1, (-30), 5] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 2, (-10), 16, 0, (-30), 8, 9, (-30)] ["Nine", "Eight", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [3, 1, 2, 18, 14, 3, 4, 4, 5, (-30), 6, (-1000), 6, (-10), 16, (-30), 10, 8, 9, 1, (-30), 11, 5, 5, (-30)] ["Nine", "Eight", "Six", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "One", "One"]
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [3, 3, 3, (-1000), 3, 3, 4, 3, 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three"]
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [9, 8, 8, 6, 5, 4, 3, 2, 9, 1, 8] ["Nine", "Nine", "Eight", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [100000, 25, 15, (-1000), 2, 2, 8, 1, 6, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 3, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [0, 10, 11, 13, 14, 15, 16, 1, (-1), (-5), 20, 25, 30, 101, 200, 300, 101, 11, (-5)] ["One"]
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [9, 8, 7, 6, 5, 4, 3, 2, 9, 1, 3] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [9, 8, 7, 6, 5, 4, 4, 4, 1, 9, 9, 1, 5] ["Nine", "Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "One", "One"]
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [1, 2, 4, 18, 0, 7, 9] ["Nine", "Seven", "Four", "Two", "One"]
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [9, 8, 7, 6, 5, 7, 14, 4, 14, 2, (-2), 1, 9, 14, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [8, 13, 7, 7, (-3), 4, 14, 2, 9, 1, 1, 14, 1, (-3)] ["Nine", "Eight", "Seven", "Seven", "Four", "Two", "One", "One", "One"]
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [1, 1, 2, 2, 3, 3, (-7), 4, 4, 5, 6, 2, (-10), 16, (-30), 7, 8, 9, 1, (-30), 3, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 8, 5, 6, 0, 11, 26, 12, 13, 14, 16, 17, 18, 19, 20, 100000, 9] ["Nine", "Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [1, 1, 2, 14, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 9, 1, (-29), 5, 4] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [100000, 25, 15, (-1000), 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 13, 14, 15, 16, 17, 18, 19, 200, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Three", "Two", "Two", "One"]
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [0, 2, 10, 11, 13, 14, 15, (-5), 16, (-1), (-6), (-5), 20, 25, 30, 101, 200, 300] ["Two"]
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [200, 301, 7, 6, 5, 7, 2, 2, 0] ["Seven", "Seven", "Six", "Five", "Two", "Two"]
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [1, 1, 2, 2, 21, 3, 5, 4, 4, 5, 5, (-20), (-30), 7, 9, 1, 1, 5] ["Nine", "Seven", "Five", "Five", "Five", "Five", "Four", "Four", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [9, 7, 6, 5, 6, 4, 2, 1, 4] ["Nine", "Seven", "Six", "Six", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [1, 2, 3, 4, 5, 6, 7, 4, 8, 4, 6] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [9, 8, 7, 5, 26, (-3), 4, 3, 14, 2, 3, 1, 1, 14, 1] ["Nine", "Eight", "Seven", "Five", "Four", "Three", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [1, 1, 2, 2, 3, 3, 4, 4, 5, 0, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1, 4] ["Nine", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 14, 1, 8] ["Nine", "Nine", "Eight", "Eight", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 9, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [1, (-30), 2, 3, 3, (-10), 6, 7, 8, 7, 2, 7, 9, 10, 7, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Seven", "Seven", "Six", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [9, 8, 7, 6, 5, 4, (-2), 4, 2, 18, 9, 1, 5] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Two", "One"]
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [0, 1, 7, 3, 4, (-3), 17, (-4), 7, (-4), 8, 9, 10, 8] ["Nine", "Eight", "Eight", "Seven", "Seven", "Four", "Three", "One"]
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [100000, 24, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 199, 13, 14, 15, 16, 17, 18, 19, 200, 20, 5] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [100000, 25, (-1000), (-10), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [1, 2, 3, 4, 5, 6, 7, 8, 10, 4] ["Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [8, 7, 5, 7, (-3), 4, 14, 2, 3, 1, 1, 14, 1] ["Eight", "Seven", "Seven", "Five", "Four", "Three", "Two", "One", "One", "One"]
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 6, 2, (-10), 16, 0, (-30), 7, 8, 9, (-30)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [(-1), 9, 8, 7, (-6), 17, 4, (-2), 2, 9, (-1000), 1, 14, 9] ["Nine", "Nine", "Nine", "Eight", "Seven", "Four", "Two", "One"]
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), 7, (-20), 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [1, (-9), 2, 3, 4, 5, 6, 3, 7, 8, 9, 17, 10, (-9)] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [100000, 25, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 29, 200, (-1), 20] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "One"]
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [100000, (-1000), 4, 2, 8, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 101, 17, 18, 19, 20, 13, 11, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [1, 2, 3, 4, 6, 5, 6, 7, 8, 10] ["Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [100000, 25, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 17, 18, 29, 200, (-1), 20, 2] ["Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "Two", "Two", "One"]
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [8, 7, 6, 5, 7, 4, 3, 2, 0] ["Eight", "Seven", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [1, 2, 3, 4, 5, 6, 15, 8, 9, 6, 5, 2, 6, 1] ["Nine", "Eight", "Six", "Six", "Six", "Five", "Five", "Four", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [3, 1, 1, 2, 18, 14, 2, 3, 4, 4, 5, 6, (-10), (-30), 7, (-30), 8, 9, 1, (-30), 5, 3] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 2, (-10), 16, 7, 9, 1, (-30)] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [10, 7, 6, 5, 4, 3, 2, 1, 1] ["Seven", "Six", "Five", "Four", "Three", "Two", "One", "One"]
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [9, 8, 7, 6, 5, 7, 4, 7, 14, 9, 1, 1, 9] ["Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "One", "One"]
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [9, 8, 7, 7, 6, 5, 7, 14, 4, 14, 2, (-2), 1, 9, 14, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 8, 5, 6, 0, 11, 26, 12, 13, 14, 16, 17, 19, 20, 100000, 9] ["Nine", "Nine", "Eight", "Eight", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [9, 8, 7, 6, 5, 4, 4, 4, 1, 9, 9, 1, 5, 4] ["Nine", "Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Four", "Four", "One", "One"]
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [200, 9, 7, 6, 5, 4, 3, 2, 0] ["Nine", "Seven", "Six", "Five", "Four", "Three", "Two"]
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [100000, (-1000), 4, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 13, 14, 15, 16, 101, 17, 18, 19, 20, 13, 11, 8] ["Nine", "Eight", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [3, 1, 1, 2, 18, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-30), 7, 8, 9, 1, (-30), 5, 1] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Three", "Two", "Two", "One", "One", "One", "One"]
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [1, 3, 4, 12, 5, 6, 7, 8, 9, 6] ["Nine", "Eight", "Seven", "Six", "Six", "Five", "Four", "Three", "One"]
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [9, 8, 7, 5, 7, 4, (-2), 14, 2, 9, 10, (-1000), 100, 1, 13, 1, 7, (-2)] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Five", "Four", "Two", "One", "One"]
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [100000, 24, (-1000), 4, 2, 2, 8, 1, 9, 3, 7, 5, 6, 0, 11, 12, 199, 13, 14, 15, 16, 17, 18, 19, 200, 20, 5, 3, 18] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Three", "Three", "Two", "Two", "One"]
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [1, 1, 2, 2, 3, 3, 4, (-30), 4, 5, 6, 2, (-10), 16, 0, (-30), 7, 8, 9, (-30), 9] ["Nine", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "Two", "One", "One"]
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [9, 8, 7, 7, 6, 5, 7, 14, 4, 14, 2, (-2), 1, 9, 14, 14, 14] ["Nine", "Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [3, 3, 3, (-1000), 3, 3, 4, 2, 3, (-1000), 3] ["Four", "Three", "Three", "Three", "Three", "Three", "Three", "Three", "Two"]
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 5, 6, (-10), 16, (-30), 7, 8, 0, 9, 1, (-30), 5, 9, 9] ["Nine", "Nine", "Nine", "Eight", "Seven", "Six", "Five", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [8, 7, 6, 5, 7, (-7), 4, 14, 9, 0, 1, (-7)] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [(-1), (-2), (-4), (-5), (-6), (-5), (-8), (-9)] []
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [0, 14, 10, 7, 11, 12, 13, 14, 15, 16, (-1), (-5), 20, 6, 30, 101, 200, 6, 12, (-5), 200, 14, 200] ["Seven", "Six", "Six"]
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [8, 7, 6, 4, 7, (-7), 9, 1, 9, 1, 1] ["Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Four", "One", "One", "One"]
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [1, 2, 100, 4, 5, 6, 7, 101, 7, 8, 6, 9, 7] ["Nine", "Eight", "Seven", "Seven", "Seven", "Six", "Six", "Five", "Four", "Two", "One"]
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [0, 10, 11, 13, 14, 16, (-5), 20, 25, 0, 100, 200, 300, 25] []
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [100000, 25, (-1000), 4, 2, 8, 1, 9, 3, 7, 6, 12, 13, 14, 15, 16, 17, 18, 19, 20] ["Nine", "Eight", "Seven", "Six", "Four", "Three", "Two", "One"]
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [8, 7, 6, 4, 7, (-7), 4, 9, 9, 1, 1, 9, 9] ["Nine", "Nine", "Nine", "Nine", "Eight", "Seven", "Seven", "Six", "Four", "Four", "One", "One"]
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [8, 7, 6, 5, 7, (-7), 29, 4, 14, 9, 0, 1, (-7)] ["Nine", "Eight", "Seven", "Seven", "Six", "Five", "Four", "One"]
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [1, 4, 6, 2, 3, (-1000), 5, 6, 6, 8, 6, (-19), 6, 3] ["Eight", "Six", "Six", "Six", "Six", "Six", "Five", "Four", "Three", "Three", "Two", "One"]
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [100000, 25, (-1000), 25, 4, 2, 8, 1, 9, 3, 5, 6, 0, 11, 12, 13, 14, 16, 17, 18, 19, 20, 100000, 8, 4] ["Nine", "Eight", "Eight", "Six", "Five", "Four", "Four", "Three", "Two", "One"]
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-20), (-30), (-29), 7, 9, 1] ["Nine", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [0, 10, (-30), 12, 13, 14, 15, 16, (-1), 20, 100000, 25, 30, 200, 300] []
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [9, 6, 7, 6, (-19), 7, 4, (-3), 14, 2, 9, 1, 1, (-2), 7, 4] ["Nine", "Nine", "Seven", "Seven", "Seven", "Six", "Six", "Four", "Four", "Two", "One", "One"]
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [12, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, (-10), (-20), (-30), 7, 7, 9, 1, 7] ["Nine", "Seven", "Seven", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One"]
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [1, 1, 2, 14, 2, 3, 3, 4, 4, 5, 16, 6, (-10), 16, (-30), 7, 8, 1, (-30), 5, 9] ["Nine", "Eight", "Seven", "Six", "Five", "Five", "Four", "Four", "Three", "Three", "Two", "Two", "One", "One", "One"]
  putStrLn "ok 1002 HEP_OK_TOKEN"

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
