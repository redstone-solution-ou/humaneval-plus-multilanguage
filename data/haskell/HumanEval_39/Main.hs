module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> IO ()
check c n expected = do
  let result = primeFib n
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 1 2
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 2 3
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 3 5
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 4 13
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 5 89
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 6 233
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 7 1597
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 8 28657
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 9 514229
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 10 433494437
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 11 2971215073
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 12 99194853094755497
  putStrLn "ok 11 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  putStrLn "OK"
