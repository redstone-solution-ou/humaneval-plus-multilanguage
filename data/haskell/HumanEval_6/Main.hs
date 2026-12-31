module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> [Int] -> IO ()
check c parens expected = do
  let result = parseNestedParens parens
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "(()()) ((())) () ((())()())" [2, 3, 1, 3]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "() (()) ((())) (((())))" [1, 2, 3, 4]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "(()(())((())))" [4]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "" []
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "((()))" [3]
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "(())(()())" [2]
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "(())(()(()))((()()))" [3]
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "(()()(((())))(()(())))()" [5]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "()((()))" [3]
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "(())" [2]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "()()()" [1]
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "()(())" [2]
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "(((())(()(()))((()()))))(()(()))((()()))" [5]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()" [8]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "((()(())(()(()))((()()))))" [5]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()" [7]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "((()()(((())))(()(())))())((()()))" [6]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()" [9]
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))" [7]
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "((()(())((()(()))((()())))))" [6]
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))" [11]
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()" [10]
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "()()()()()()" [1]
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "((((((()))(()()((()))))(()))))" [8]
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "(((())))" [4]
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "((()())()())" [3]
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "()()()()()" [1]
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "((((())()))()(()))(())" [5]
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "((())()()()((((())(())))))" [6]
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "(((((((()()()((()))(())()((()))((()())(())))))))()())()())" [10]
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "((((())())))(())(())" [5]
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "()(((())))" [4]
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "(((((((())))))))" [8]
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "(((((()(((()))))(()))()()())(())))()(())(())" [9]
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "((())())()()" [3]
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "((())()()((((())(())))))" [6]
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "(()(())()())" [3]
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "((((())(())))()()())((()))(())" [5]
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "((()))()()()" [3]
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "((((())())))(())" [5]
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "(((((((((((((((())))))))))))))))" [16]
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "((((((((((((())()()()))()))))(()))(())))))" [13]
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "(((((((())((((())(())))))))())))()" [11]
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "((((())((())))()(())))" [6]
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "((((((((((()))))))((()))()))))" [11]
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "(()(())())" [3]
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "()" [1]
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))" [22]
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "((((((((()(()))))))(((()))()))))" [10]
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "((((((((((((((()))))))((()))()))))))))" [15]
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))" [17]
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())" [19]
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "((((())((()))())(())))" [6]
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "((())()())" [3]
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "()()()()()((((((((((()))))))((()))()))))()" [11]
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "((((((((((())))))((()))))(()))))" [11]
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))" [22]
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))" [12]
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))" [12]
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "((((((()))(()()((())))))))" [8]
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "(((((((()))))(()))))" [8]
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "()()()()" [1]
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))" [14]
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))" [14]
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))" [16]
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "((((((((()(())))()))(((())))()))))" [10]
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "((((((((((()))))))((()))())))((())()()))" [11]
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))" [18]
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))" [20]
  putStrLn "ok 68 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  putStrLn "OK"
