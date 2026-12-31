module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> [Int] -> IO ()
check c musicString expected = do
  let result = parseMusic musicString
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result
        ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 ("") []
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 ("o o o o") [4, 4, 4, 4]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (".| .| .| .|") [1, 1, 1, 1]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 ("o| o| .| .| o o o o") [2, 2, 1, 1, 4, 4, 4, 4]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 ("o| .| o| .| o o| o o|") [2, 1, 2, 1, 4, 2, 4, 2]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 ("o o| o| o|") [4, 2, 2, 2]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (".| .| o| o| .|") [1, 1, 2, 2, 1]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 ("o| o| o| .| o| .|") [2, 2, 2, 1, 2, 1]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o o") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 4, 4]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (".| .| o| o| .| .| o| o|") [1, 1, 2, 2, 1, 1, 2, 2]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 ("o| .| .| .| o| o|") [2, 1, 1, 1, 2, 2]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 ("o| o| o| o| .| .| .| .|") [2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (".| o| .| o| o| .| o| .|") [1, 2, 1, 2, 2, 1, 2, 1]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ("o o| o| o| o| o| o| o|") [4, 2, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (".| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o|") [1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (".| .| o| o|") [1, 1, 2, 2]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 ("o| o| o| o| o| o| o|") [2, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 ("o| o| o| o| .| .| .|") [2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ("o o| o| o| o| o") [4, 2, 2, 2, 2, 4]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ("o| o|") [2, 2]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (".| .| o|") [1, 1, 2]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ("o| .| .| .| o| o| .| .| o| o|") [2, 1, 1, 1, 2, 2, 1, 1, 2, 2]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 ("o| o| o| o| o| .| .| .| .| o| .| o| .|") [2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 1, 2, 1]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 ("o o| o| o| o|") [4, 2, 2, 2, 2]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 ("o| o| o| o| o| o") [2, 2, 2, 2, 2, 4]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 ("o| o| o| .|") [2, 2, 2, 1]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 ("o| o| o|") [2, 2, 2]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ("o o| o| o| o") [4, 2, 2, 2, 4]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 ("o| o| o| o|") [2, 2, 2, 2]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 ("o| .| .| o| o|") [2, 1, 1, 2, 2]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 ("o| o| o| o| o| o|") [2, 2, 2, 2, 2, 2]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ("o|") [2]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ("o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o") [4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 ("o| o") [2, 4]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 ("o| .| .| o| o| .| .| o| o|") [2, 1, 1, 2, 2, 1, 1, 2, 2]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (".| .| o| o| o| o o o") [1, 1, 2, 2, 2, 4, 4, 4]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ("o| o| o| o") [2, 2, 2, 4]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ("o o| o") [4, 2, 4]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ("o| .| .| .| o|") [2, 1, 1, 1, 2]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 ("o o| o| .| .| o| o| o| o| o| .| o o o o o o o o| o| o| o| o") [4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 ("o") [4]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 ("o o") [4, 4]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 ("o o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o") [4, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (".| .| o| o| o") [1, 1, 2, 2, 4]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ("o o| o| o") [4, 2, 2, 4]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ("o| .| .| o| o| .| .| o|") [2, 1, 1, 2, 2, 1, 1, 2]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 ("o| .|") [2, 1]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ("o| .| .| o| o| .| o|") [2, 1, 1, 2, 2, 1, 2]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o| o") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 2, 1, 1, 1, 2, 2, 4]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (".| .| o| o| o o o") [1, 1, 2, 2, 4, 4, 4]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ("o o| o| .| o| o| o| o| o| o| o| o| o| o") [4, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ("o| o o| o| o| o| o|") [2, 4, 2, 2, 2, 2, 2]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (".| .| o| o| o| o| o| .| o| o| o| o| o| o o o| o|") [1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 2, 2]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ("o o| o| o o| o") [4, 2, 2, 4, 2, 4]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 ("o| .| o| .|") [2, 1, 2, 1]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 ("o| o o| o|") [2, 4, 2, 2]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ("o| .| .| o|") [2, 1, 1, 2]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 ("o| o| o| o| .| o| .|") [2, 2, 2, 2, 1, 2, 1]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (".| .| o") [1, 1, 4]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ("o| o| o| o| o| o| o| .| .| .| .|") [2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 ("o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o|") [2, 4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ("o| o| o") [2, 2, 4]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ("o| .| o| o| o| o|") [2, 1, 2, 2, 2, 2]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 ("o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o|") [2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (".| .| o| o| o| o") [1, 1, 2, 2, 2, 4]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ("o| o| .|") [2, 2, 1]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ("o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o| o| o") [4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 4]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 ("o o| o| o o") [4, 2, 2, 4, 4]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 ("o| o| o| o| o| o| o| .| .| .| .| o| o|") [2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 2]
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 ("o| .| .| .| o| o| o o| o") [2, 1, 1, 1, 2, 2, 4, 2, 4]
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ("o| .| .| .| .| o| o|") [2, 1, 1, 1, 1, 2, 2]
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (".| .| o| o| .| .| o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o| .| o| o|") [1, 1, 2, 2, 1, 1, 2, 4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2, 1, 2, 2]
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ("o o| o| .| .| o| o| o| o| o| o| o| o| o| o") [4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4]
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ("o o| .|") [4, 2, 1]
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 ("o o o") [4, 4, 4]
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ("o o|") [4, 2]
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o|") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 2, 1, 1, 1, 2, 2]
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ("o o| o| .| o o| o| o") [4, 2, 2, 1, 4, 2, 2, 4]
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 ("o| o o|") [2, 4, 2]
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (".| .| o| o") [1, 1, 2, 4]
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 ("o| o| o| o| .| o|") [2, 2, 2, 2, 1, 2]
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 ("o o| o| o o o") [4, 2, 2, 4, 4, 4]
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 ("o| .| .| o| o| .| o") [2, 1, 1, 2, 2, 1, 4]
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (".| .| o| o| o| o| .| .| o| o| o| o o o") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 4, 4, 4]
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ("o| o| o| o| o| o| o| o| o| .| .| .|") [2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1]
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ("o o| o| .| o| o| o| o| o| o| o| o") [4, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 4]
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 ("o| o .| o| .|") [2, 4, 1, 2, 1]
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ("o| o| o| o| .| .| .| .| o| .| o| .|") [2, 2, 2, 2, 1, 1, 1, 1, 2, 1, 2, 1]
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 ("o .|") [4, 1]
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (".| .| o o") [1, 1, 4, 4]
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ("o| o| o| .| o| .| o| .|") [2, 2, 2, 1, 2, 1, 2, 1]
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ("o| o .|") [2, 4, 1]
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o| .| .| .| o| o|") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 2, 1, 1, 1, 2, 2]
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 ("o| .| .| o| o| o|") [2, 1, 1, 2, 2, 2]
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (".| .| o| o| o| o| .| .| o| o| o| o| o o| o o o| .| .| .| o| o|") [1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 4, 2, 4, 4, 2, 1, 1, 1, 2, 2]
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (".| o") [1, 4]
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (".| .| o .|") [1, 1, 4, 1]
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (".| .| o| o| o|") [1, 1, 2, 2, 2]
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 ("o| .| .| .| .| o| .| o| .|") [2, 1, 1, 1, 1, 2, 1, 2, 1]
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ("o| o| .| o|") [2, 2, 1, 2]
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ("o| .| .| o| o| o| o| o| .|") [2, 1, 1, 2, 2, 2, 2, 2, 1]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ("o| o| o| o| o| .| .| .| .| o| o|") [2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 2]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ("o| o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o| o| o| o| o|") [2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 ("o o o o| o o| o| o| .| .|") [4, 4, 4, 2, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ("o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o|") [2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2]
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 ("o o o| o o| o| o|") [4, 4, 2, 4, 2, 2, 2]
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ("o| o| o| o| o| o| o| o|") [2, 2, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (".| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4]
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 ("o o| o| o| o| o|") [4, 2, 2, 2, 2, 2]
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ("o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o|") [2, 2, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2]
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (".|") [1]
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (".| .| .| .| o o o o o o o| o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 ("o| .| o| .| .| o| .| .| o .| o| .| o| .| .| o|") [2, 1, 2, 1, 1, 2, 1, 1, 4, 1, 2, 1, 2, 1, 1, 2]
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 ("o| o| o| o| o| o| o| o") [2, 2, 2, 2, 2, 2, 2, 4]
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ("o| o| o o| o| o") [2, 2, 4, 2, 2, 4]
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 ("o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|") [2, 2, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 2]
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4]
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 ("o o o o o o| o| o| .| .|") [4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 ("o o o| o| .| .|") [4, 4, 2, 2, 1, 1]
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 ("o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (".| .|") [1, 1]
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ("o o| o o| o o| o o| o o| o o| o o| o| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 1]
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 ("o| o o| o o| o| o|") [2, 4, 2, 4, 2, 2, 2]
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ("o o o| o| o|") [4, 4, 2, 2, 2]
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o o| o o| o| o| .| .| o| o") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 4, 2, 4, 2, 2, 2, 1, 1, 2, 4]
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 ("o| o| o o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|") [2, 2, 4, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 ("o o| o o| o o| o| o| .| .|") [4, 2, 4, 2, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4]
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 ("o| o| o o o o o o o o o| o o o o o o o| o| o| .| .|") [2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4]
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ("o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o") [2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 2, 1, 1, 4]
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (".| .| .| .| o o o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|") [4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o o o o| o| o| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 ("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|") [4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1, 4]
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4]
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ("o| o| o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o o o o o o| o| o| .| .| o|") [2, 2, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2]
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 ("o o o| o o| o|") [4, 4, 2, 4, 2, 2]
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 ("o o| o| o o| o| o| .| .|") [4, 2, 2, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 ("o| o o| o o| o|") [2, 4, 2, 4, 2, 2]
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .| o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|") [4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (".| .| .| .| o o o o| o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 4, 4, 4, 2, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 ("o o o| o o| o") [4, 4, 2, 4, 2, 4]
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o| o| o| o| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 2, 1, 1, 4]
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 ("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|") [4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4]
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 ("o o o| o|") [4, 4, 2, 2]
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 ("o o| .| .|") [4, 2, 1, 1]
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 ("o o| o| o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 ("o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .|") [4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1]
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 ("o| o| o o o o o o o o o| o o o o o o| o| o|") [2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2]
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ("o o| o o| o o| o o| o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 ("o| o o| .| .| o|") [2, 4, 2, 1, 1, 2]
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 ("o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| o o| o| o| o| o o| o| o| .| .|") [4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 2, 2, 2, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ("o| o| o o o o o o o o o| o o o| o o| o| o| o| o|") [2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 2, 4, 2, 2, 2, 2, 2]
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ("o| o| o| o| o o| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|") [2, 2, 2, 2, 4, 2, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 2]
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 ("o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o| o o o o o o o| o| o| .| .|") [2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 ("o o o o o|") [4, 4, 4, 4, 2]
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ("o o o o o o o o") [4, 4, 4, 4, 4, 4, 4, 4]
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ("o o o| o| o .| .| .| .| o o| o .| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o|") [4, 4, 2, 2, 4, 1, 1, 1, 1, 4, 2, 4, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 ("o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o") [4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 ("o o o| o o|") [4, 4, 2, 4, 2]
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (".| o o| o o o| .| o o| o o o| o o o| o") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4]
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 ("o o o| o") [4, 4, 2, 4]
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o| o| o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2, 4, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (".| .| .| .| o o o o o o o o| o o o o o o o| o| o .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ("o o o| o o") [4, 4, 2, 4, 4]
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 ("o o| o o| o| o|") [4, 2, 4, 2, 2, 2]
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (".| o| o| o| .| .|") [1, 2, 2, 2, 1, 1]
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 ("o o| o o| o| o") [4, 2, 4, 2, 2, 4]
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ("o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|") [4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4]
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (".| .| .| .| o o o o o o o o| o o o o o| o o| o| o .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 2, 4, 1]
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o| o o| o o o| o o o o o o o o| o o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 2, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ("o o| o o| o o| o o| o o| o o| o o| o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (".| .| .| .| o o o o o o o o| o o o o o| o o| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1]
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 ("o o| o o| o|") [4, 2, 4, 2, 2]
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 ("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ("o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o") [4, 4, 2, 4, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4]
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (".| o o| o o o| .| o o| o o o| .| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ("o o| o o| o") [4, 2, 4, 2, 4]
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (".| .| .| .| o o o o o o o| .| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 1, 1]
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (".| o| o| o .|") [1, 2, 2, 4, 1]
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (".| .| .| .| o o o o o o o o| o o o| o .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 2, 4, 1]
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 ("o o o o| o|") [4, 4, 4, 2, 2]
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 1]
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2]
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (".| .| .| .| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .| .| .|") [1, 1, 1, 1, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1, 1, 1]
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 ("o o| o o| o o| o o| o o| o o| o| o| o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o o| o| .| .| .| .|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 4, 2, 4, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 2, 2, 1, 1, 1, 1]
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 ("o o| o|") [4, 2, 2]
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (".| o o| o o o| .| o o| o o o| .| o o o o o o| o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4, 4, 4, 4, 2, 2, 4, 1]
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ("o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2]
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 ("o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o|") [4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2]
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (".| .| .| .| o o| o o o o o o| o o o o o| o o| .|") [1, 1, 1, 1, 4, 2, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1]
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| o o o| o") [1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 4, 4, 2, 4]
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (".| .| .| .| o o o o o o o o| o o o o o .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 1]
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 ("o o| o o| o o| o o| o o| o o o| o o| o o| o o| o o| o o| o|") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2]
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 ("o| o o") [2, 4, 4]
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (".| .| .| .| o o o o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 ("o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o") [4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4]
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (".| .| .| .| .| .| .| .| o| o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1]
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 ("o o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|") [4, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1]
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (".| o o| o o o| .| o o| o o o o| o .|") [1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 4, 2, 4, 1]
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|") [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  putStrLn "ok 217 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  putStrLn "OK"
