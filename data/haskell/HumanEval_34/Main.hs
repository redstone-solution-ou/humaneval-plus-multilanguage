module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

-- | Compare two doubles with a small tolerance.
close :: Double -> Double -> Bool
close r e = r == e || abs (r - e) <= 1e-06 + 1e-7 * abs e

-- | Check one case, with the given comparison of a result item and an expected item.
check :: (Ord a, Show a) => Int -> (a -> a -> Bool) -> [a] -> [a] -> IO ()
check c same xs expected = do
  let result = unique xs
      ok = length result == length expected && and (zipWith same result expected)
  unless ok $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (==) ([5, 3, 5, 2, 3, 3, 9, 0, 123] :: [Integer]) ([0, 2, 3, 5, 9, 123] :: [Integer])
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (==) ([1, 1, 1, 1] :: [Integer]) ([1] :: [Integer])
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (==) ([2, 1, 2, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (==) ([0, 0, 0, 0] :: [Integer]) ([0] :: [Integer])
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (==) ([(-1), 5, (-1), 3, 5, 2, 5] :: [Integer]) ([(-1), 2, 3, 5] :: [Integer])
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (==) (["a", "b", "b", "c", "d", "d"] :: [String]) (["a", "b", "c", "d"] :: [String])
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 close ([1.1, 2.2, 3.3, 4.4, 4.4] :: [Double]) ([1.1, 2.2, 3.3, 4.4] :: [Double])
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (==) ([True, False, False, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (==) ([] :: [Integer]) ([] :: [Integer])
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (==) ([2, 2, 2, 2, 2, 2] :: [Integer]) ([2] :: [Integer])
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (==) (["apple", "banana", "orange"] :: [String]) (["apple", "banana", "orange"] :: [String])
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (==) ([True] :: [Bool]) ([True] :: [Bool])
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (==) ([2, 1, 2, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (==) (["apple", "banana", "d", "orange"] :: [String]) (["apple", "banana", "d", "orange"] :: [String])
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (==) (["apple", "banana", "lQd", "orange"] :: [String]) (["apple", "banana", "lQd", "orange"] :: [String])
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (==) (["apple", "banana", "olQdrange"] :: [String]) (["apple", "banana", "olQdrange"] :: [String])
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (==) ([False, True, False, False, True, False] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (==) (["apple", "d", "orange"] :: [String]) (["apple", "d", "orange"] :: [String])
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (==) ([2, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (==) ([False, False, False, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (==) ([2, 2, 5, 2, 2, 2] :: [Integer]) ([2, 5] :: [Integer])
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (==) ([1, 1, 1] :: [Integer]) ([1] :: [Integer])
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (==) ([2, 1, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 close ([3.0219968583931567, 1.1, 2.2, 4.4, 4.4] :: [Double]) ([1.1, 2.2, 3.0219968583931567, 4.4] :: [Double])
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (==) ([2, 2, 5, 2, 2, 2, 2, 2] :: [Integer]) ([2, 5] :: [Integer])
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (==) ([2, 1, 2, 1, 1, 3, 1] :: [Integer]) ([1, 2, 3] :: [Integer])
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (==) ([(-1), 1] :: [Integer]) ([(-1), 1] :: [Integer])
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 close ([1.1, 2.2, 3.3, 4.4, 4.4, 2.2] :: [Double]) ([1.1, 2.2, 3.3, 4.4] :: [Double])
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 close ([1.1, 3.187467502157803, 3.3, 4.4, 4.4] :: [Double]) ([1.1, 3.187467502157803, 3.3, 4.4] :: [Double])
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (==) ([1, 2, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 close ([1.1, 2.2, 3.3, 4.4, 4.4, 2.2, 1.1] :: [Double]) ([1.1, 2.2, 3.3, 4.4] :: [Double])
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (==) ([2, 1, 2, 1, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 close ([1.1, 2.2, 3.3, 4.4, 4.4, 4.4] :: [Double]) ([1.1, 2.2, 3.3, 4.4] :: [Double])
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (==) (["apple", "d", "orange", "d"] :: [String]) (["apple", "d", "orange"] :: [String])
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (==) ([2, 1, 2, 1, 1, 1, 2, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (==) (["apple", "banana", "lQd", "oralQdnge"] :: [String]) (["apple", "banana", "lQd", "oralQdnge"] :: [String])
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (==) (["apple", "banana", "lQd", "llQd", "orange"] :: [String]) (["apple", "banana", "lQd", "llQd", "orange"] :: [String])
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (==) ([2, 1, 1, 1, 2, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (==) ([True, False, False, True, False] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 close ([3.0219968583931567, 1.1, 2.2, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2] :: [Double]) ([1.1, 2.2, 3.0219968583931567, 4.4] :: [Double])
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (==) (["alQd", "dapple", "banana", "oralQdnge"] :: [String]) (["alQd", "banana", "dapple", "oralQdnge"] :: [String])
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (==) ([True, True, False, False, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (==) ([2, 1, 1, 2, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (==) ([3, 1, 1, 1] :: [Integer]) ([1, 3] :: [Integer])
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (==) (["apple", "banana", "orange", "banana"] :: [String]) (["apple", "banana", "orange"] :: [String])
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (==) ([1, 1, 1, 2, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (==) ([True, False, True, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 close ([3.0219968583931567, 1.1, 2.2, 4.4] :: [Double]) ([1.1, 2.2, 3.0219968583931567, 4.4] :: [Double])
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (==) ([2, 1, 1, 1, 1, 2, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 close ([3.4145447979043606, 1.5142493540603779, 1.1, 2.2, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2] :: [Double]) ([1.1, 1.5142493540603779, 2.2, 3.0219968583931567, 3.4145447979043606, 4.4] :: [Double])
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (==) ([2, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (==) ([2, 1, 1, 1, 0, 2, 1, 1] :: [Integer]) ([0, 1, 2] :: [Integer])
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (==) (["alQd", "dapple", "banana", "aQd", "oralQdnge"] :: [String]) (["aQd", "alQd", "banana", "dapple", "oralQdnge"] :: [String])
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (==) ([2, 1, 1, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (==) (["a", "b", "b", "c", "dd", "d"] :: [String]) (["a", "b", "c", "d", "dd"] :: [String])
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 close ([3.0219968583931567, 1.1, 4.4, 4.4, 1.1] :: [Double]) ([1.1, 3.0219968583931567, 4.4] :: [Double])
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (==) (["apple", "nbanana", "lQd", "oralQdnge"] :: [String]) (["apple", "lQd", "nbanana", "oralQdnge"] :: [String])
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (==) (["a", "banana", "b", "b", "c", "dd", "d"] :: [String]) (["a", "b", "banana", "c", "d", "dd"] :: [String])
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (==) (["apple", "banana", "lQd", "oralQdnge", "oralQdnge"] :: [String]) (["apple", "banana", "lQd", "oralQdnge"] :: [String])
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (==) ([False, True, False, False, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (==) (["apple", "banana", "orangce", "banana"] :: [String]) (["apple", "banana", "orangce"] :: [String])
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (==) ([2, 1, 1, 2, 1, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (==) (["orappleange", "apple", "banana", "lQd", "llQd", "orange", "banana", "banana"] :: [String]) (["apple", "banana", "lQd", "llQd", "orange", "orappleange"] :: [String])
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 close ([1.1, 2.2, 1.5142493540603779, 4.4, 2.2, 1.1] :: [Double]) ([1.1, 1.5142493540603779, 2.2, 4.4] :: [Double])
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 close ([1.1, 2.2, 3.3, 4.4, 4.4, 1.1] :: [Double]) ([1.1, 2.2, 3.3, 4.4] :: [Double])
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (==) (["adapplelQd", "dapple", "dapple", "banana", "aQd", "oralQdnge"] :: [String]) (["aQd", "adapplelQd", "banana", "dapple", "oralQdnge"] :: [String])
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (==) ([(-1), 1, 2, 1, 1] :: [Integer]) ([(-1), 1, 2] :: [Integer])
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (==) ([1, 0, 1, 1] :: [Integer]) ([0, 1] :: [Integer])
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (==) ([False, False, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (==) ([3, 1, 2, 1, 1, 3, 2] :: [Integer]) ([1, 2, 3] :: [Integer])
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (==) ([False, False, True, False, False, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (==) (["banana", "olQdrange"] :: [String]) (["banana", "olQdrange"] :: [String])
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (==) (["apple", "banana", "banaorangcena", "d", "orange"] :: [String]) (["apple", "banana", "banaorangcena", "d", "orange"] :: [String])
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 close ([1.1, 2.2, 4.4, 4.4, 4.4] :: [Double]) ([1.1, 2.2, 4.4] :: [Double])
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (==) ([2, (-1), 5, 2, 2, 2, 2] :: [Integer]) ([(-1), 2, 5] :: [Integer])
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (==) ([3, 1, 1] :: [Integer]) ([1, 3] :: [Integer])
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (==) (["orappleange", "apple", "banana", "lQd", "llQd", "orange", "banaorangcena", "banana", "banana"] :: [String]) (["apple", "banana", "banaorangcena", "lQd", "llQd", "orange", "orappleange"] :: [String])
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (==) (["apple", "orange"] :: [String]) (["apple", "orange"] :: [String])
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 close ([3.0219968583931567, 1.1, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2] :: [Double]) ([1.1, 2.2, 3.0219968583931567, 4.4] :: [Double])
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (==) (["apple", "d", "orange", "appple", "d"] :: [String]) (["apple", "appple", "d", "orange"] :: [String])
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (==) ([2, 1, 2, 1, 1] :: [Integer]) ([1, 2] :: [Integer])
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (==) ([True, True, False, True, True, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (==) ([2, 5, 2, 2, 2] :: [Integer]) ([2, 5] :: [Integer])
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (==) ([2, 2, 2, 2, 2] :: [Integer]) ([2] :: [Integer])
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (==) (["orappleange", "apple", "banana", "lQd", "llQd", "orange", "banana"] :: [String]) (["apple", "banana", "lQd", "llQd", "orange", "orappleange"] :: [String])
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (==) ([0, 1, 1] :: [Integer]) ([0, 1] :: [Integer])
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (==) ([False, False, True, False, False, True, True, True, True] :: [Bool]) ([False, True] :: [Bool])
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (==) (["adapplelQd", "dapple", "davcvAoc", "banana", "aQd", "oralQdnge"] :: [String]) (["aQd", "adapplelQd", "banana", "dapple", "davcvAoc", "oralQdnge"] :: [String])
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (==) ([(-2), (-5), 5, 0, (-84), 2, (-19)] :: [Integer]) ([(-84), (-19), (-5), (-2), 0, 2, 5] :: [Integer])
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (==) ([2, 1, 2, 1, 1, (-19), 1, 2, 1] :: [Integer]) ([(-19), 1, 2] :: [Integer])
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (==) (["apple", "banana", "alpple", "lQd", "oralQdngee"] :: [String]) (["alpple", "apple", "banana", "lQd", "oralQdngee"] :: [String])
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (==) (["banana", "orangce", "banana", "banana", "banana"] :: [String]) (["banana", "orangce"] :: [String])
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (==) (["apple", "orange", "orange"] :: [String]) (["apple", "orange"] :: [String])
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (==) (["apple", "banana", "banaorangcena", "d"] :: [String]) (["apple", "banana", "banaorangcena", "d"] :: [String])
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-1.0), 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (==) (["e", "h", "", "e", "b", "pExeV", "j"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (==) ([1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 close ([1.2, 3.0, 2.1, 5.0, 3.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-4), (-6), (-1), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (==) (["e", "h", "", "e", "b", "pExeV", "j", "e"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (==) ([(-1), (-2), (-3), (-4), (-4), (-4), (-5), (-6), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (==) ([999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 close ([1.0, (-2.0), 0.0, 1.0, (-1.0), 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-2.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0] :: [Double])
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, (-5555555555555555555555), 4] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (==) ([6, 999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 6, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (==) ([5555555555555555555555, 1, 0, 0, (-1), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, 5, 7, 2, 8] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (==) ([1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (==) (["e", "jc", "h", "", "e", "b", "pExeV", "j"] :: [String]) (["", "b", "e", "h", "j", "jc", "pExeV"] :: [String])
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, (-6), 9, 9, 9, 10, 7] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 close ([1.0, 1.0, 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 0, (-999999999999999999999999999999999), (-1), (-5555555555555555555555), (-5555555555555555555555), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-1), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-1.0), 0.0, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (==) ([999999999999999999999999999999999, 5555555555555555555555, 1, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 147 (==) ([5555555555555555555555, 0, 5555555555555555555555, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 9, 5555555555555555555555] :: [Integer])
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (==) (["e", "ECshjYINy", "h", "", "e", "b", "pExeV", "e"] :: [String]) (["", "ECshjYINy", "b", "e", "h", "pExeV"] :: [String])
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 close ([3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-1.0), 0.0, 1.0, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 149 HEP_OK_TOKEN"
  check 150 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 150 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 151 close ([1.0, (-2.0), 0.0, 1.0, (-1.0), 6.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-2.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0] :: [Double])
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 153 (==) (["h", "h", "", "e", "b", "pExeV", "j", "e"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 close ([1.0, 1.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 56.54080059170911, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 10000000000.0] :: [Double])
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 4, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 4, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (==) ([1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 8, 8, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 159 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 8, 9, 0, 9, 10] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 1] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (==) ([(-1), (-2), 10, (-3), (-4), (-4), (-4), (-5), (-6), (-4), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 10] :: [Integer])
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "g", "g", "g"] :: [String]) (["", "a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (==) (["e", "ECshjYINy", "h", "", "e", "b", "pExeV"] :: [String]) (["", "ECshjYINy", "b", "e", "h", "pExeV"] :: [String])
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 close ([1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-1), (-3), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (==) ([(-1), (-2), 7, 10, (-3), (-4), (-4), (-4), (-5), (-6), (-4), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 7, 10] :: [Integer])
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (==) (["e", "", "e", "b", "pExeV"] :: [String]) (["", "b", "e", "pExeV"] :: [String])
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (==) ([(-1), (-2), (-3), (-3), (-3), (-4), (-4), (-5)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (==) ([999999999999999999999999999999999, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 8, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 close ([1.0, 1.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (==) ([7, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 7, 5555555555555555555555] :: [Integer])
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (==) ([1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 6, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (==) ([123, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 123, 5555555555555555555555] :: [Integer])
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 180 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 56.54080059170911, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 10000000000.0] :: [Double])
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (==) (["e", "h", "", "b", "pExeV", "j"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 3, 9, 9, 10, 9] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (==) ([1, 2, 3, (-999999999999999999999999999999999), 4, 4, 5, 6, 7, 7, 7, 8, (-4), 6, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-999999999999999999999999999999999), (-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 9, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 56.54080059170911, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1.0, 56.54080059170911, 10000000000.0] :: [Double])
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (==) ([(-1), (-2), 7, 10, (-3), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6)] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-3), (-2), (-1), 7, 10] :: [Integer])
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 close ([79.99554601308219, 1.0, 67.273871303927, (-37.870125015714585), 42.7293925790639] :: [Double]) ([(-37.870125015714585), 1.0, 42.7293925790639, 67.273871303927, 79.99554601308219] :: [Double])
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-3), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-5555555555555555555556), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555556), (-5555555555555555555555), 0, 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (==) ([2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 close ([1.0, 1.0, 0.0, 1.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (==) ([999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), 5555555555555555555555, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-6), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-6), 0, 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (==) ([1, 2, 1, 3, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 199 HEP_OK_TOKEN"
  check 200 (==) ([(-1), (-2), 7, (-3), (-4), (-4), (-4), (-5), (-6), (-4), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 7] :: [Integer])
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (==) ([5555555555555555555555, 1, 0, 0, (-1), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 203 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 204 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 close ([1.0, (-1.0), 1.0, 0.0, (-1.0), 0.0, 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, 5555555555555555555555, (-5555555555555555555555), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (==) (["e", "jc", "h", "", "e", "b", "j"] :: [String]) (["", "b", "e", "h", "j", "jc"] :: [String])
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (==) ([(-1), (-2), 7, 10, (-3), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6), (-6)] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-3), (-2), (-1), 7, 10] :: [Integer])
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (==) ([(-1), (-2), 10, (-3), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6), 8] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-3), (-2), (-1), 8, 10] :: [Integer])
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (==) ([1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (==) ([1, 2, 1, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (==) ([2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 close ([1.0, 1.0, 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1e-05] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9, (-1)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-1), 0, 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (==) ([1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (==) ([1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (==) (["e", "h", "", "e", "pExeV", "j", "e", "pExeV"] :: [String]) (["", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 221 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555, 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 close ([1.0, 2.0, (-5.0), 1.0, 0.0, (-1.0), 0.0, 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-5.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.0, 10000000000.0] :: [Double])
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (==) ([1, 9, 2, 2, 3, 4, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 4] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 123, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 123, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, (-8.994991491430363e-11), 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), (-8.994991491430363e-11), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 9, 0, 9, 10] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (==) ([7, 10, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 7, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (==) ([7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (==) ([(-999999999999999999999999999999999), (-1), (-2), (-3), (-4), (-4), (-4), (-5), (-4), (-6), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 5.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 close ([1.0, (-1.0), 1.0, 0.0, (-1.0), 0.3, (-8.994991491430363e-11), 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), (-1e-10), (-8.994991491430363e-11), 0.0, 1e-10, 1e-05, 0.3, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 close ([1.0, (-1.0), 1.0, 0.0, (-1.0), 0.3, (-8.994991491430363e-11), 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-37.870125015714585), (-0.3091755696233933), 1.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-37.870125015714585), (-1.0), (-0.3091755696233933), (-1e-10), (-8.994991491430363e-11), 0.0, 1e-10, 1e-05, 0.3, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (==) ([7, 1, 2, 2, 3, 4, 5, 6, 7, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (==) ([(-1), (-2), 10, (-3), (-4), (-4), (-4), (-5), (-6), (-4), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 10] :: [Integer])
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (==) ([5555555555555555555555, 1, 0, 0, (-1), 7, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 1, 7, 5555555555555555555555] :: [Integer])
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (==) ([1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 6, 8, 8, 9, 9, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 7, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 4.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0, 3.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 4.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, (-5), 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-5), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-3)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (==) ([999999999999999999999999999999999, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 8] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 8, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (==) ([2, 1, 2, 2, 3, 4, 4, 4, 5, 6, 2, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 7, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 2, (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 2, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 10, 8, (-4), 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 249 HEP_OK_TOKEN"
  check 250 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-5555555555555555555556), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555, 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555556), (-5555555555555555555555), 0, 1, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 close ([3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 3.0] :: [Double]) ([(-1.0), 0.0, 1.0, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 253 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 42.7293925790639, 1.0, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 42.7293925790639, 10000000000.0] :: [Double])
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (==) ([999999999999999999999999999999999, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 8, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (==) ([6, 6, 999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 6, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (==) ([7, 10, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 7, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 256 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 257 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 8, 9, 1, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (==) (["", "e", "b", "pExeV"] :: [String]) (["", "b", "e", "pExeV"] :: [String])
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-3), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-3), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 close ([1.0, 1.0, 0.0, 1.0, 1.0, (-1.0), 0.0, 0.0, 0.3288249897444142, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 0.3288249897444142, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 262 (==) (["e", "h", "", "e", "b", "j", "e"] :: [String]) (["", "b", "e", "h", "j"] :: [String])
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (==) ([999999999999999999999999999999999, 3, 0, (-5555555555555555555556), (-999999999999999999999999999999999), (-5555555555555555555555), 8, 6] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555556), (-5555555555555555555555), 0, 3, 6, 8, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (==) ([(-1), (-2), (-3), (-4), (-5), (-4), (-5), (-3), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (==) (["e", "h", "", "ff", "b", "pExeV", "j"] :: [String]) (["", "b", "e", "ff", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (==) ([(-1), (-2), 5555555555555555555554, (-3), (-4), (-5)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1), 5555555555555555555554] :: [Integer])
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 close ([1.0, 2.0, (-5.0), 1.0, 0.0, (-1.0), 0.0, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0), 10000000000.0] :: [Double]) ([(-10000000000.0), (-5.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1.0, 2.0, 10000000000.0] :: [Double])
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (==) (["", "jc", "h", "", "b", "pExeV", "j"] :: [String]) (["", "b", "h", "j", "jc", "pExeV"] :: [String])
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 close ([79.99554601308219, 1.0, 67.273871303927, 42.7293925790639] :: [Double]) ([1.0, 42.7293925790639, 67.273871303927, 79.99554601308219] :: [Double])
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (==) ([7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 274 (==) (["", "h", "", "b", "pExeV", "j"] :: [String]) (["", "b", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 123, (-999999999999999999999999999999999), 7, (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 7, 123, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5, 3, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (==) ([999999999999999999999999999999999, 1, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 1, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (==) ([1, 2, 1, 2, 1, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 4.0, (-6.0), 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0, 3.0] :: [Double]) ([(-6.0), (-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 4.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (==) ([123, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 123, 5555555555555555555555] :: [Integer])
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 282 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 6.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 6.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (==) ([1, 2, 1, 2, 1, 2, 9, 2, 5555555555555555555554, 4, 3, 3, 3, 4, 3, 4, 3, 2] :: [Integer]) ([1, 2, 3, 4, 9, 5555555555555555555554] :: [Integer])
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (==) ([1, 2, 3, 4, 4, 6, 7, 7, 7, 8, (-4), 6, 8, 8, 9, 9, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 close ([1.0, 1.0, 0.0, 0.3, 1.0, 1.0, (-1.0), 0.0, 0.17546866697957042, 0.3288249897444142, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 0.17546866697957042, 0.3, 0.3288249897444142, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-10, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0, 10000000000.0, 1e-10] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (==) ([1, 2, 1, 2, 1, 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (==) ([5555555555555555555555, 0, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 9, 5555555555555555555555] :: [Integer])
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, (-5555555555555555555555), 7] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-10, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0, 10000000000.0, 1e-10, 1e-10] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 close ([1.2, 3.0, 2.1, (-5.0), 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-5.0), (-1.0), 0.0, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (==) ([5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5, 3, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 5, 5555555555555555555555] :: [Integer])
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 296 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0, 3.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 56.54080059170911, 1.2, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1.0, 1.2, 56.54080059170911, 10000000000.0] :: [Double])
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-3)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 299 HEP_OK_TOKEN"
  check 300 close ([1.0, 2.0, (-5.0), 1.0, 0.0, 0.0, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0), 10000000000.0] :: [Double]) ([(-10000000000.0), (-5.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1.0, 2.0, 10000000000.0] :: [Double])
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (==) ([5555555555555555555555, 1, 0, 0, (-5555555555555555555555), (-5555555555555555555556), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555556), (-5555555555555555555555), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 close ([(-66.10046531531907), 0.1, 3.0, 0.1, (-71.3414441891051), (-90.7188481644048)] :: [Double]) ([(-90.7188481644048), (-71.3414441891051), (-66.10046531531907), 0.1, 3.0] :: [Double])
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-999999999999999999999999999999999), (-1000000000000000000000000000000000), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (==) ([1, 2, 0, 1, 2, 0, 1, 2, 1, 2, 3, 4, 4, 3, 4, 3, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (==) ([7, 10, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 7, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "", "e", "e", "f", "f", "f", "g", "g", "g", "e"] :: [String]) (["", "a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (==) ([1, 2, 1, 2, 1, 5, 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 close ([1.0, 1.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 56.54080059170911, 9278210287.241545, (-10000000000.0), 1e-10, (-1e-10), (-1.0), 0.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 9278210287.241545] :: [Double])
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (==) ([1, 2, 2, 3, 4, 4, 5, 6, (-1), 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 311 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 311 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 312 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-12314420669.112356), 1e-10, (-1e-10)] :: [Double]) ([(-12314420669.112356), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (==) (["e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"] :: [String]) (["", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV"] :: [String])
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (==) ([1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, (-1), 9, 10, 7] :: [Integer]) ([(-1), 1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3, 1, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 close ([1.0, 1.0, 0.0, 1.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10), 10000000000.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (==) ([6, 6, 999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 6] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 6, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 close ([1.0, 1.0, 0.0, 1.0, 1.0, (-1.0), 0.0, 0.0, 0.3288249897444142, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10), 1.0, 1.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 0.3288249897444142, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (==) (["a", "b", "b", "h", "c", "ab", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g"] :: [String]) (["a", "ab", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 4] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (==) ([(-1), (-2), 10, (-3), (-4), (-4), (-1), (-5), (-6), (-4), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 10] :: [Integer])
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (==) ([7, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 7, 5555555555555555555555] :: [Integer])
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-999999999999999999999999999999999), (-1000000000000000000000000000000000), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1000000000000000000000000000000000, 5555555555555555555555] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (==) ([(-2), (-2), (-3), (-3), (-4), (-4), (-5), (-3)] :: [Integer]) ([(-5), (-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, (-3.0), 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-3.0), (-1.0), 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (==) ([1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 3, 4, 3, 4, 2, 4, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (==) ([1, 2, 1, 1, 1, 2, 2, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (==) (["t", "e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"] :: [String]) (["", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV", "t"] :: [String])
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (==) ([1, 2, 1, 2, 1, 3, 1, 2, 1, 2, 2, 4, 3, 4, 5, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-12314420669.112356), 10000000000.0, (-1e-10)] :: [Double]) ([(-12314420669.112356), (-1.0), (-1e-10), 0.0, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-6), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (==) ([(-2), (-2), (-3), (-3), (-4), (-4), (-5), (-3), (-3)] :: [Integer]) ([(-5), (-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 7, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 2, (-2), 2] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 2, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 close ([1.0, 1.0, 0.0, 0.3, 1.0, 1.0, (-1.0), 0.0, 0.17546866697957042, 0.3288249897444142, (-1.2893213949526219), 1e-05, (-10000000000.0), (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 0.17546866697957042, 0.3, 0.3288249897444142, 1.0] :: [Double])
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, (-5), 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-6), (-1), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), (-66.10046531531907), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-66.10046531531907), (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-66.10046531531907), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (==) ([999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-1000000000000000000000000000000000), (-2)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), (-2), 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (==) ([(-1), (-2), (-3), (-4), (-5), (-4), (-5), (-7), (-3), (-6)] :: [Integer]) ([(-7), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 close ([1.2, 3.0, 2.9580363044770213, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 2.9580363044770213, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 3, 4, 3, 4, 2, 4, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (==) ([7, 10, (-4), 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1, (-4)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-4), 0, 1, 7, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (==) ([(-1), (-2), 7, (-3), (-4), 1000000000000000000000000000000000, (-4), (-4), (-5), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 7, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 349 HEP_OK_TOKEN"
  check 350 (==) ([(-2), (-3), (-3), (-4), (-4), (-5)] :: [Integer]) ([(-5), (-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 close ([(-66.10046531531907), 0.1, 42.7293925790639, 3.0, 0.1, (-72.21907533088742), (-90.7188481644048)] :: [Double]) ([(-90.7188481644048), (-72.21907533088742), (-66.10046531531907), 0.1, 3.0, 42.7293925790639] :: [Double])
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (==) (["e", "h", "", "pExeV", "j", "e"] :: [String]) (["", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (==) ([999999999999999999999999999999999, 3, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 8, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-10, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0, 10000000000.0, 1e-10, 1e-10, 1.0] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (==) ([1, 2, 2, 3, 4, 5, 7] :: [Integer]) ([1, 2, 3, 4, 5, 7] :: [Integer])
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (==) ([999999999999999999999999999999999, 5555555555555555555555, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), (-1000000000000000000000000000000000), (-2)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), (-2), 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "bdddddd", "e", "", "e", "", "f", "f", "f", "g", "g", "g"] :: [String]) (["", "a", "b", "bdddddd", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (==) ([999999999999999999999999999999999, 5555555555555555555554, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (==) ([(-1), (-2), 2, 10, (-3), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6), 8] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-3), (-2), (-1), 2, 8, 10] :: [Integer])
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 361 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 362 (==) ([1, 2, 3, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (==) ([1, 2, 3, 4, 4, 4, 5, 6, 7, 1] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (==) ([5555555555555555555555, 1, 0, 0, (-1), (-1), (-5555555555555555555555), 1, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 5555555555555555555555, 0, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (==) ([999999999999999999999999999999999, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (==) ([1, 2, 3, (-999999999999999999999999999999999), 4, 4, 5, 6, 7, 7, 7, 8, (-4), 6, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-999999999999999999999999999999999), (-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 370 (==) (["h", "h", "", "e", "b", "b", "pExeV", "j", "e"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), (-1.0)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (==) ([(-1), (-2), 7, (-3), (-4), (-4), (-4), (-5), (-6), (-4), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 7] :: [Integer])
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 close ([1.0, 1.0, 0.0, 1.0, (-1.0), 0.0, (-1.2893213949526219), 1e-05, (-10000000000.0), (-1e-10), 1.0, 1.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.0] :: [Double])
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 close ([(-58.88949054355421), 79.99554601308219, 1.0, 67.273871303927, 42.7293925790639] :: [Double]) ([(-58.88949054355421), 1.0, 42.7293925790639, 67.273871303927, 79.99554601308219] :: [Double])
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (==) ([(-1), (-2), 10, (-4), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6), 8] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-2), (-1), 8, 10] :: [Integer])
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (==) ([(-999999999999999999999999999999999), 999999999999999999999999999999999, 5555555555555555555556, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (==) ([1, 2, 2, 3, 4, 0, 4, 5, 6, 7, 6] :: [Integer]) ([0, 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (==) (["e", "ECshjYINy", "egddddd", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"] :: [String]) (["", "ECshjYINy", "b", "dddddd", "e", "egddddd", "h", "pExeV"] :: [String])
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (==) ([999999999999999999999999999999999, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555555, 5] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, 4, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, 8, (-5555555555555555555555), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 4, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 close ([1.0, 2.0, (-5.0), 1.0, 0.0, 1.9483835605403843, 0.0, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0), 10000000000.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-5.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1.0, 1.9483835605403843, 2.0, 10000000000.0] :: [Double])
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (==) ([7, 5555555555555555555555, 0, 5555555555555555555555, 2, (-5555555555555555555555), (-5555555555555555555555), 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 7, 5555555555555555555555] :: [Integer])
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), (-1.0)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555556] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (==) ([1, 2, 1, 2, 1, 5, (-61), 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2] :: [Integer]) ([(-61), 1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (==) ([1, 2, 1, 1, 1, 2, 2, 2, 3, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (==) ([1, 2, 1, 1, 1, 2, 2, 2, 3, 4, 3, 4, 3, 4, 1, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8, 4] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 3.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 5.0, 5.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 1] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 7, (-5555555555555555555556), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555556), (-5555555555555555555555), (-2), 0, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), 2, (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 close ([(-66.10046531531907), 42.7293925790639, 3.0, 0.1, (-72.21907533088742), (-46.81086533024782), (-90.7188481644048)] :: [Double]) ([(-90.7188481644048), (-72.21907533088742), (-66.10046531531907), (-46.81086533024782), 0.1, 3.0, 42.7293925790639] :: [Double])
  putStrLn "ok 399 HEP_OK_TOKEN"
  check 401 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555554] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (==) ([1, 2, 1, 2, 1, 1, 2, 1, (-6), 3, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-6), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 404 close ([1.0, 2.0, (-5.0), 1.0, 0.0, 0.0, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0), 10000000000.0, 1.0] :: [Double]) ([(-10000000000.0), (-5.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1.0, 2.0, 10000000000.0] :: [Double])
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (==) ([1, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 10, 9] :: [Integer]) ([1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (==) (["e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e", "e"] :: [String]) (["", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV"] :: [String])
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (==) ([1, 2, 2, 3, 5, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9, 0, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (==) ([(-1), (-2), (-3), (-3), (-4), (-5555555555555555555556), (-4), (-5), (-3)] :: [Integer]) ([(-5555555555555555555556), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (==) ([1, 2, 2, 3, 4, 4, (-6), 6, 7, 7, 999999999999999999999999999999999, 7, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-6), 1, 2, 3, 4, 6, 7, 8, 9, 10, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (==) (["a", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "NECshjYINy", "g", "h"] :: [String]) (["NECshjYINy", "a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 close ([(-37.870125015714585), 1.0, 67.273871303927, 42.7293925790639] :: [Double]) ([(-37.870125015714585), 1.0, 42.7293925790639, 67.273871303927] :: [Double])
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (==) ([5555555555555555555555, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), 2, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 5555555555555555555554, 5555555555555555555555] :: [Integer])
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 415 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, (-4), 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 415 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 416 (==) ([(-6), 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 9, 0, 9, 10] :: [Integer]) ([(-6), (-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-10, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0, (-4.0), 10000000000.0, 1e-10, 0.006947841568300186, 1e-10, 1.0] :: [Double]) ([(-10000000000.0), (-4.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.006947841568300186, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 close ([1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0, 9.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (==) ([999999999999999999999999999999999, 5555555555555555555554, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (==) ([(-2), 10, (-4), (-4), (-4), (-4), (-5), (-6), (-5555555555555555555554), (-6), 8] :: [Integer]) ([(-5555555555555555555554), (-6), (-5), (-4), (-2), 8, 10] :: [Integer])
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (==) ([(-1), (-2), (-3), (-3), (-4), (-7), (-4), (-5), (-6), (-1), (-3), (-2)] :: [Integer]) ([(-7), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 423 (==) ([(-2), (-2), (-3), (-3), (-4), (-4), (-3)] :: [Integer]) ([(-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 close ([1.0] :: [Double]) ([1.0] :: [Double])
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (==) (["h", "h", "gddddd", "e", "b", "pExeV", "j", "e"] :: [String]) (["b", "e", "gddddd", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (==) (["", "jc", "h", "", "b", "hdd", "j"] :: [String]) (["", "b", "h", "hdd", "j", "jc"] :: [String])
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 0, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 0.0, 123.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0] :: [Double]) ([0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (==) ([1, 2, 2, 3, 4, 4, 4, 7, 7, 7, 8, 8, 8, 8, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (==) ([999999999999999999999999999999998, 3, 6, (-5555555555555555555556), 8] :: [Integer]) ([(-5555555555555555555556), 3, 6, 8, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (==) ([(-1), (-2), 5555555555555555555554, (-3), (-4), (-5), (-1)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1), 5555555555555555555554] :: [Integer])
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 close ([(-1.0), 0.0, 0.0, 1.0, (-1.0), 1e-05, 1.0, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 434 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "jc", "g", "g", "g"] :: [String]) (["", "a", "b", "c", "d", "e", "f", "g", "h", "jc"] :: [String])
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (==) ([(-1), (-2), (-3), (-4), (-5), (-4), (-5), (-3), (-6), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (==) ([3, 7, 1, 2, 2, 3, 4, 5, 7, 7] :: [Integer]) ([1, 2, 3, 4, 5, 7] :: [Integer])
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 close ([1.0, 1.0, 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 87.01359618153987, 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 87.01359618153987, 10000000000.0] :: [Double])
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (==) ([(-1), (-1), (-3), (-3), (-5), (-4), (-5), (-3), (-1)] :: [Integer]) ([(-5), (-4), (-3), (-1)] :: [Integer])
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 close ([1.0, 1.0, 0.0, 1.3535014664074156e-05, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 10000000000.0, (-10000000000.0), (-1e-10), 0.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.3535014664074156e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 close ([1.0, (-2.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0] :: [Double]) ([(-10000000000.0), (-2.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (==) (["h", "h", "", "e", "b", "ejc", "b", "pExeV", "j", "e"] :: [String]) (["", "b", "e", "ejc", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (==) (["e", "ECshjYINy", "tt", "", "e", "b", "pExeV", "e"] :: [String]) (["", "ECshjYINy", "b", "e", "pExeV", "tt"] :: [String])
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555554, (-999999999999999999999999999999999), (-1000000000000000000000000000000000), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1000000000000000000000000000000000, 5555555555555555555555, (-5555555555555555555555)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (==) ([(-1), (-2), 7, (-3), (-4), (-4), (-4), (-1), (-4), (-6), (-4)] :: [Integer]) ([(-6), (-4), (-3), (-2), (-1), 7] :: [Integer])
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (==) ([(-1), (-2), (-6), (-3), (-3), (-4), (-4), (-5), (-3), (-6), (-1), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 2, (-999999999999999999999999999999999), (-5555555555555555555555), 9, (-1), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-1), 0, 2, 9, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (==) (["b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "ggNEEeejce", "g", "g", "g"] :: [String]) (["b", "c", "d", "e", "f", "g", "ggNEEeejce", "h"] :: [String])
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (==) ([(-2), (-3), (-4), (-4), (-5)] :: [Integer]) ([(-5), (-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (==) ([(-1), (-2), 10, (-3), (-4), (-4), (-4), (-5), (-6), (-4), 123, (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 10, 123] :: [Integer])
  putStrLn "ok 449 HEP_OK_TOKEN"
  check 450 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-1000000000000000000000000000000000), 7, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 2, (-2)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 2, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (==) (["a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "jc", "g", "g", "VGObmuVg"] :: [String]) (["", "VGObmuVg", "a", "b", "c", "d", "e", "f", "g", "h", "jc"] :: [String])
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), 5555555555555555555555, (-999999999999999999999999999999999), 5, 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (==) ([1, 2, 3, 4, 4, 5, 6, (-1), 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (==) ([(-1), (-2), (-3), (-3), (-4), (-7), (-4), (-5), (-6), (-3), (-1), (-3), (-2), (-4)] :: [Integer]) ([(-7), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (==) (["a", "f", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "fff", "e", "", "e", "", "f", "f", "f", "g", "g", "g"] :: [String]) (["", "a", "b", "c", "d", "e", "f", "fff", "g", "h"] :: [String])
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (==) ([1, 2, 2, 3, 4, 4, 5, 0, 6, (-4), 7, 7, 8, (-4), 8, 8, 9, 9, 9, 10, 9, 9] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 458 (==) (["e", "jc", "h", "", "e", "b", "j", "e"] :: [String]) (["", "b", "e", "h", "j", "jc"] :: [String])
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (==) ([1, 2, 3, 8, 4, 4, 5, 6, 7, 7, 7, 8, (-4), 6, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 close ([1.0, (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1.054925686181878e-10), (-1.0)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1.054925686181878e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, 1, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 1, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (==) ([999999999999999999999999999999999, 3, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 3, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (==) ([2, 1, 2, 2, 4, 4, 4, 5, 6, 2, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 9] :: [Integer]) ([1, 2, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-1), (-3), (-2)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (==) ([999999999999999999999999999999999, 5555555555555555555554, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555, 5555555555555555555556] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 close ([1.0, (-1.0), 0.0, 0.0, 1.0, 0.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, (-8.994991491430363e-11), 10000000000.0, (-10000000000.0), 87.01359618153987, 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), (-8.994991491430363e-11), 0.0, 1e-10, 1e-05, 1.0, 87.01359618153987, 10000000000.0] :: [Double])
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (==) ([999999999999999999999999999999999, 5555555555555555555554, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555, 5555555555555555555556, 5555555555555555555556] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 5555555555555555555555, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 469 (==) ([(-6), 1, 2, 2, (-5555555555555555555555), 3, 4, 4, 5, 6, 7, 7, 8, (-4), 8, 9, (-5555555555555555555556), 9, 10, 3] :: [Integer]) ([(-5555555555555555555556), (-5555555555555555555555), (-6), (-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 469 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 470 (==) ([999999999999999999999999999999999, 5555555555555555555556, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555556, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 close ([1.0, 1.0, 0.0, 1.0, (-3.0), (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, 1e-10, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0, 10000000000.0, 1e-10, 9.63281881608511e-11, 1.0] :: [Double]) ([(-10000000000.0), (-3.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 9.63281881608511e-11, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 999999999999999999999999999999999, 8, (-5555555555555555555555), 8, (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0)] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 (==) ([2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 10] :: [Integer]) ([2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-1), (-2), (-3)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 close ([(-66.10046531531907), 0.1, 42.7293925790639, 3.0, 0.1, (-72.21907533088742), (-90.7188481644048), (-66.10046531531907)] :: [Double]) ([(-90.7188481644048), (-72.21907533088742), (-66.10046531531907), 0.1, 3.0, 42.7293925790639] :: [Double])
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (==) ([1, 2, 1, 1, 1, 2, 2, 2, 1, 3, 4, 3, 4, 3, 4, 1, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, (-1e-10), 10000000000.0, (-10000000000.0), 1e-10, (-0.3091755696233933), 1.0, (-1.0), 1e-10] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 480 (==) ([5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 8, (-5555555555555555555555), 8, (-999999999999999999999999999999999), 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 8, 5555555555555555555555] :: [Integer])
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 123, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 123, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (==) (["nECshxpEddddddxdeVjYINy", "h", "", "e", "b", "pExeV", "j", "e"] :: [String]) (["", "b", "e", "h", "j", "nECshxpEddddddxdeVjYINy", "pExeV"] :: [String])
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (==) ([999999999999999999999999999999999, (-1000000000000000000000000000000000), 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-1000000000000000000000000000000000), 5, 3, (-999999999999999999999999999999999)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 5555555555555555555555, 999999999999999999999999999999999] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555554), (-5555555555555555555555), (-5555555555555555555555), 0, (-999999999999999999999999999999999), 5] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 close ([1.0, (-0.13236501764490655), (-1.0), 0.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, (-12314420669.112356), 1e-10, (-1e-10)] :: [Double]) ([(-12314420669.112356), (-1.0), (-0.13236501764490655), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0] :: [Double])
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 close ([1.0, (-1.0), 0.0, 9.0, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, (-8.994991491430363e-11), 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), (-8.994991491430363e-11), 0.0, 1e-10, 1e-05, 1.0, 9.0, 10000000000.0] :: [Double])
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 3, 7, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-2)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-2), 0, 3, 7, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (==) (["e", "jc", "", "e", "b", "j"] :: [String]) (["", "b", "e", "j", "jc"] :: [String])
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 close ([1.0, (-2.0), (-8932278951.378878), 1.0, (-1.0), 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.956617), (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.956617), (-10000000000.0), (-8932278951.378878), (-2.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0] :: [Double])
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 10000000000.0, (-10000000000.0), 0.0, 1e-10, (-0.3091755696233933), 1.0, 1e-10] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (==) ([1, 2, 1, 2, 9, 1, 2, 1, (-6), 3, 3, 4, 3, 3, 4, 3] :: [Integer]) ([(-6), 1, 2, 3, 4, 9] :: [Integer])
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (==) ([7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 2, 7, 2] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-5555555555555555555554), 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 close ([1.0, (-8932278951.378878), 1.0, (-1.0), 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.956617), (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.956617), (-10000000000.0), (-8932278951.378878), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0] :: [Double])
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (==) ([(-1), (-2), (-6), 10, (-3), (-4), (-4), (-5), (-6), 8] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 8, 10] :: [Integer])
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 close ([1.0, (-8932278951.378878), 1.0, (-1.0), 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.956617), (-10000000000.0), (-46.81086533024782), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.956617), (-10000000000.0), (-8932278951.378878), (-46.81086533024782), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0] :: [Double])
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 close ([1.0, 67.273871303927, 42.7293925790639] :: [Double]) ([1.0, 42.7293925790639, 67.273871303927] :: [Double])
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (==) ([1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, (-1), 10, 9, 10, 7] :: [Integer]) ([(-1), 1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 499 HEP_OK_TOKEN"
  check 500 (==) ([999999999999999999999999999999999, (-1000000000000000000000000000000000), 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-1000000000000000000000000000000000), 5, (-999999999999999999999999999999999)] :: [Integer]) ([(-1000000000000000000000000000000000), (-999999999999999999999999999999999), (-5555555555555555555555), 0, 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 9, 7, 7, 7, 8, (-4), 8, 8, 9, 9, 10] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (==) ([(-1), (-2), (-3), 0, (-3), (-4), (-4), (-4), (-5), (-1), (-3), (-2)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (==) (["e", "h", "", "e", "b", "pExeV", "j", "e", "j"] :: [String]) (["", "b", "e", "h", "j", "pExeV"] :: [String])
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 close ([1.2, 3.0, 2.1, 5.0, 3.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (==) (["a", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "NECshjYINy", "g", "h"] :: [String]) (["NECshjYINy", "a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 5555555555555555555555, 999999999999999999999999999999999, (-5555555555555555555554), (-5555555555555555555554)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (==) ([(-1), (-2), 10, (-3), (-4), (-4), 8, (-1), (-5), (-6), (-4), (-6), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 8, 10] :: [Integer])
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (==) ([1, 2, 2, 3, (-4), 4, 5, 6, 7, 7, (-4), 8, 9, 0, 9, 10] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 close ([1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0, 9.0, 2.1] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, (-5555555555555555555555), 7, 6] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (==) ([1, 2, 2, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, (-5555555555555555555555), 7, 6] :: [Integer]) ([(-5555555555555555555555), 1, 2, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 515 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), 5555555555555555555555, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 (==) (["ECshjYINy", "hh", "", "e", "b", "pExeV", "e", "e"] :: [String]) (["", "ECshjYINy", "b", "e", "hh", "pExeV"] :: [String])
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 close ([1.0, (-1.0), 1.0, 0.0, 1.0, (-1.0), 0.0, 1e-05, 10000000000.0, (-10000000000.0), 0.0, 1e-10, (-0.3091755696233933), 1.0, 1e-10, 0.0] :: [Double]) ([(-10000000000.0), (-1.0), (-0.3091755696233933), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (==) ([(-1), (-2), 7, 10, (-3), (-4), (-4), (-4), (-5), (-6), (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 7, 10] :: [Integer])
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (==) (["a", "b", "b", "h", "c", "a", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "g", "g", "g"] :: [String]) (["", "a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 (==) ([7, 2, 2, 3, 4, 5, 6, 7] :: [Integer]) ([2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 521 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 522 (==) (["e", "kVdECshjyYINygDDtKkp", "ECshjYINy", "h", "", "e", "b", "pExeV"] :: [String]) (["", "ECshjYINy", "b", "e", "h", "kVdECshjyYINygDDtKkp", "pExeV"] :: [String])
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (==) ([1, 2, 1, 1, 1, 2, 2, 2, 3, 3, 4, 3, 4, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 (==) ([(-1), (-2), (-6), (-3), (-3), (-1), (-4), (-4), (-5), (-3), (-6), (-1), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (==) ([999999999999999999999999999999999, 5555555555555555555555, 5555555555555555555555, (-5), (-5555555555555555555554), (-5555555555555555555555), (-5555555555555555555555), (-999999999999999999999999999999999), 5] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555554), (-5), 5, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (==) ([1, 2, 1, 2, 999999999999999999999999999999998, 1, 2, 1, 2, 3, 4, 3, 3, 4, 3, 4, 3] :: [Integer]) ([1, 2, 3, 4, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 (==) ([1, 2, 2, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 close ([1.0, 1.0, 0.0, 1.3535014664074156e-05, 1.0, (-1.0), 0.0, 0.0, (-1.2893213949526219), 1e-05, (-10000000000.0), (-1e-10), 0.0] :: [Double]) ([(-10000000000.0), (-1.2893213949526219), (-1.0), (-1e-10), 0.0, 1e-05, 1.3535014664074156e-05, 1.0] :: [Double])
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 (==) ([2, 1, 1, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (==) ([1, 2, 1, 2, 9, 1, 2, (-1), (-6), 3, 3, 4, 3, 3, 4, 3] :: [Integer]) ([(-6), (-1), 1, 2, 3, 4, 9] :: [Integer])
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (==) ([1, 1, 2, 3, 4, 5] :: [Integer]) ([1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (==) ([1] :: [Integer]) ([1] :: [Integer])
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (==) ([5, 5, 5, 5, 5, 5] :: [Integer]) ([5] :: [Integer])
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 535 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 (==) ([1, 2, 2, 3, 4, 3, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-2), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "gg", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "gg", "h"] :: [String])
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 (==) ([1, 9, 3, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 3, 4, 5, 6, 7, 9] :: [Integer])
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 9, 9, 10, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999998), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 549 HEP_OK_TOKEN"
  check 550 (==) ([64, 8, (-57), 66, 4, 9, 98, 28] :: [Integer]) ([(-57), 4, 8, 9, 28, 64, 66, 98] :: [Integer])
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), 4, (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 4] :: [Integer])
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 close ([9.9, 1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 9.9, 10000000000.0] :: [Double])
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (==) ([1, 2, (-4), 2, 3, 4, 3, 4, 5, 6, 7] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 3, 3] :: [Integer]) ([(-999999999999999999999999999999998), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (==) ([1, 2, 0, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 (==) ([1, 2, 2, 2, 4, 3, 4, 5, 6, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 9, 9, 10, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 (==) ([(-1), (-2), (-3), 65, (-4), (-4), (-4), (-5), 4, (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 4, 65] :: [Integer])
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-2), 0, (-3), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 28, 4, 0, 3, 4, 3, 4, 2, 2] :: [Integer]) ([0, 1, 2, 3, 4, 28] :: [Integer])
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 (==) ([1, 98, 2, 2, 3, 4, 4, 4, (-3), 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (==) ([1, 98, 2, 2, 3, 4, 4, 4, (-3), 5, 6, 7, 7, 7, 5, 8, 8, 9, 9, 9, 9] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7, 8, 9, 98] :: [Integer])
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 (==) ([(-1), 9, (-2), (-3), (-3), (-4), (-4), (-5), (-4), (-5), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 9] :: [Integer])
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (==) ([1, 2, 1, 2, 28, 1, 1, 2, 4, 3, 4, 4, 3, 4, 4] :: [Integer]) ([1, 2, 3, 4, 28] :: [Integer])
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 4, 4] :: [Integer]) ([(-999999999999999999999999999999998), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 572 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 573 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-6), (-2), 0, (-3), (-1)] :: [Integer]) ([(-6), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (==) ([(-1), (-2), (-3), (-3), (-999999999999999999999999999999998), (-4), (-4), (-4), (-5), (-6), (-2), 0, (-3), (-1)] :: [Integer]) ([(-999999999999999999999999999999998), (-6), (-5), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-4), 4, (-6), (-3)] :: [Integer]) ([(-6), (-4), (-3), (-2), (-1), 4] :: [Integer])
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (==) ([1, 9, 123, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4, 1] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4, 1, 3] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 (==) ([(-5555555555555555555555), 5555555555555555555555, 0, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, (-1.0), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (==) ([1, 2, 1, 2, 28, 1, 1, 2, 4, 3, 4, 4, 4, 3, 4, 4] :: [Integer]) ([1, 2, 3, 4, 28] :: [Integer])
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (==) ([5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (==) ([5555555555555555555555, 3, (-999999999999999999999999999999999), (-5555555555555555555555), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 5555555555555555555555] :: [Integer])
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (==) ([1, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (==) ([1, 9, 123, 2, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 (==) ([1, 1, 2, 1, 2, 1, 2, 3, 5555555555555555555555, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4, 5555555555555555555555] :: [Integer])
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (==) ([(-2), (-3), (-3), 65, (-4), (-4), (-5), (-6), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), 65] :: [Integer])
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, (-10000000000.0), 1e-10, 0.6615193392842611, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0] :: [Double])
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 (==) ([1, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), 999999999999999999999999999999998, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 (==) ([1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, (-6), 10] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555554, 0, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 599 HEP_OK_TOKEN"
  check 600 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "aa"] :: [String]) (["a", "aa", "b", "c", "d", "e", "f", "g"] :: [String])
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (==) ([(-4), 65, 0, (-2), (-3), (-3), (-4), (-4), (-4), (-4), 4, (-6), (-3), (-4)] :: [Integer]) ([(-6), (-4), (-3), (-2), 0, 4, 65] :: [Integer])
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555554, 0, 999999999999999999999999999999999, 0] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (==) ([999999999999999999999999999999999, 3, 4, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (==) ([999999999999999999999999999999999, 3, (-2), 4, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-2), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (==) ([1, 0, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 0, 3, 4, 3, 4, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 0.0, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (==) ([(-999999999999999999999999999999998), 1, 9, 3, 4, 4, 4, 5, 6, 7] :: [Integer]) ([(-999999999999999999999999999999998), 1, 3, 4, 5, 6, 7, 9] :: [Integer])
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (==) ([5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 5555555555555555555555, 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (==) ([(-5555555555555555555555), 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, 999999999999999999999999999999999, 0] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 3, 4, 3, 4, 1, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 (==) ([1, 9, 123, 2, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 999999999999999999999999999999999, 0] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 3] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, (-4), 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-4), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (==) ([4, 2, 1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 0, 3, 4, 3, 4, 2, 4, 2] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 622 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 623 (==) ([(-1), (-5555555555555555555555), 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 3, 3, 3] :: [Integer]) ([(-999999999999999999999999999999998), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10), 1.0] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 4, 3, 4, 3, 123, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 123] :: [Integer])
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 4, 8, 8, 9, 9, 9, 10, 8, 6] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), 4, (-6), 0] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0, 4] :: [Integer])
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (==) ([1, (-2), 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2] :: [Integer]) ([(-2), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 1, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 1, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 4, 4, 0, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, (-1.0), (-10000000000.0), 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 (==) ([1, 2, 2, 3, (-6), 9, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 9, 9, 10, 8, 6, (-1)] :: [Integer]) ([(-6), (-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 3, (-4), 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-4), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, 0, 0] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, (-6), 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 (==) ([1, 2, (-4), 2, 3, 6, 4, 3, 1, 4, 5, 6, 7] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 3, 3, 4, 1, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, 3, 9, 9, 4] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 (==) ([1, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 5, 7, 7, 4, 7, 8, 8, 8, 9, 3, 9, 9, 4] :: [Integer]) ([1, 2, 3, 4, 5, 7, 8, 9] :: [Integer])
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 (==) ([3, (-999999999999999999999999999999999), (-5555555555555555555555), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3] :: [Integer])
  putStrLn "ok 649 HEP_OK_TOKEN"
  check 650 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 (==) ([1, 9, 123, 2, 4, 4, 4, 5, 6] :: [Integer]) ([1, 2, 4, 5, 6, 9, 123] :: [Integer])
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (==) ([(-1), 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 (==) ([1, 2, 0, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 2, 4, 3, 4, 2, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-6), (-3), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 (==) ([1, 2, (-4), 2, 3, 6, 4, 3, 1, 4, 5, 6, 7, 7] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 (==) ([1, 2, 2, 3, 4, 4, 3, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, (-6), 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (==) ([999999999999999999999999999999999, 3, 65, (-2), 4, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-2), (-1), 0, 1, 2, 3, 4, 65, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (==) ([(-1), 9, (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-4), (-5), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 9] :: [Integer])
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6, 2] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 (==) ([3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), 65, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 65, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 (==) ([(-1), (-5555555555555555555555), 1, 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 3, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 3, 2] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 (==) ([64, 8, (-57), 66, 4, 9, 28] :: [Integer]) ([(-57), 4, 8, 9, 28, 64, 66] :: [Integer])
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (==) ([64, 8, (-57), 66, 4, (-3), 28, 66] :: [Integer]) ([(-57), (-3), 4, 8, 28, 64, 66] :: [Integer])
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (==) ([(-1), (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 (==) ([10, 1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (==) ([1, 98, 4, 2, 3, 4, 4, 4, 5, 6, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 3, 1] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 672 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 673 (==) ([5555555555555555555555, 0, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4, 3] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, 999999999999999999999999999999999, 0, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4, 1] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555554, (-1), 999999999999999999999999999999999, 0] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 (==) ([(-5555555555555555555555), 5555555555555555555555, 0, 999999999999999999999999999999999, 0] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 3] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, (-4), 4, 0, 3, 4, 3, 4, 2, 4, 1] :: [Integer]) ([(-4), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 4, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-2), 0, (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (==) ([1, 2, 1, (-6), 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 4, 4] :: [Integer]) ([(-999999999999999999999999999999998), (-6), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (==) ([1, 2, 0, 2, 65, (-999999999999999999999999999999999), 1, 3, 2, 4, 3, 4, 3, 123, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 65, 123] :: [Integer])
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (==) ([1, 2, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 (==) ([1, 2, 2, 3, 1, 9, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (==) ([1, 9, 123, 4, 4, 5, 6, 7] :: [Integer]) ([1, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (==) ([1, 2, 0, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 2, 4, 3, 4, 2, 2, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 (==) ([1, 2, 8, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (==) ([1, (-2), 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-2), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 close ([9.9, (-1.0), 0.0, 1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 9.9, 10000000000.0] :: [Double])
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 3, 4, 1] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (==) ([999999999999999999999999999999999, 5555555555555555555555, (-5), 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), 65, 5555555555555555555555, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5), 0, 65, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 2, 3, 4, 4, 3, 4, 3, 4, 3, 1] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (==) ([3, 3, (-999999999999999999999999999999999), (-5555555555555555555555), 5555555555555555555554, 0] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3, 5555555555555555555554] :: [Integer])
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), 999999999999999999999999999999998, (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "gg", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "gg", "h"] :: [String])
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, (-6), 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-6), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 699 HEP_OK_TOKEN"
  check 700 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 6, 3, 4, 5, 2, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4, 5, 6] :: [Integer])
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, (-4), 3, 3] :: [Integer]) ([(-999999999999999999999999999999998), (-4), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-3), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (==) ([1, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, (-4), 4, 3, 4] :: [Integer]) ([(-4), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (==) ([(-5555555555555555555555), 5555555555555555555555, 1000000000000000000000000000000000, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 (==) ([(-1), (-2), (-3), (-3), (-999999999999999999999999999999998), (-4), (-4), (-4), (-5), (-6), (-2), (-3), (-1)] :: [Integer]) ([(-999999999999999999999999999999998), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 (==) ([999999999999999999999999999999999, 5555555555555555555554, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1, 2] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 (==) ([66, 1, 2, 2, 3, 4, 4, 4, 5, 5, 7, 7, 4, 7, 8, 8, 8, 9, 1000000000000000000000000000000000, 3, 9, 9, 4] :: [Integer]) ([1, 2, 3, 4, 5, 7, 8, 9, 66, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 close ([40.93744393654052, 0.1, 9.9, (-60.38789960708315), (-1.0)] :: [Double]) ([(-60.38789960708315), (-1.0), 0.1, 9.9, 40.93744393654052] :: [Double])
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (==) ([1, 9, 123, 2, 4, 7, 4, 4, 4, 5, 6, 7] :: [Integer]) ([1, 2, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 (==) ([1, 2, (-5555555555555555555555), 2, 3, 4, 4, 4, 5, 6, 7] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (==) ([(-1), (-5555555555555555555555), 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555), (-1)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 (==) ([1, 2, (-4), 2, 3, 6, 4, 3, 1, 4, 5, 6, 7, 7, 3] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1, 9] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 (==) ([(-2), (-3), (-3), 65, (-4), (-4), (-6), (-2)] :: [Integer]) ([(-6), (-4), (-3), (-2), 65] :: [Integer])
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (==) ([5555555555555555555555, 0, (-999999999999999999999999999999999), 65] :: [Integer]) ([(-999999999999999999999999999999999), 0, 65, 5555555555555555555555] :: [Integer])
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 (==) ([1, (-3), 2, 3, 4, 3, 4, 5, 6, 7] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-5), (-6), (-3), (-3), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 (==) ([1, 2, 1, 2, 0, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 (==) ([1, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 3, 4, 1] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 722 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 723 (==) ([(-5555555555555555555555), (-999999999999999999999999999999998), 999999999999999999999999999999999, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-999999999999999999999999999999998), (-5555555555555555555555), 0, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (==) ([(-1), (-2), 5555555555555555555555, (-3), (-3), (-4), 10, (-4), (-5), (-6), (-3), (-3), (-2)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 (==) ([(-1), (-2), (-3), (-4), (-3), (-4), (-4), (-4), (-4), (-5), (-6), (-2), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (==) ([4, 2, 1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 3, 4, (-999999999999999999999999999999999)] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (==) ([1, 2, 2, 3, 1, 9, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 8] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (==) ([(-1), (-2), (-3), (-3), (-2), (-4), (-4), (-5), (-6), (-3), (-3), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (==) ([999999999999999999999999999999999, 3, 65, 4, (-2), 4, 2, 1, 2, 1, (-999999999999999999999999999999999), 2, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-2), (-1), 0, 1, 2, 3, 4, 65, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 2, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 (==) ([(-2), (-2), (-3), (-5), (-3), (-4), (-4), (-4), (-5), (-6), (-2), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2)] :: [Integer])
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 10, 2, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 (==) ([1, 2, 2, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, (-10000000000.0), 1e-10, 0.6615193392842611, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0] :: [Double])
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 9, 9, 10, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 (==) ([0, (-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 999999999999999999999999999999999, (-1)] :: [Integer]) ([(-5555555555555555555555), (-1), 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 (==) ([1, 2, 1, 2, 1, 2, 1, 3, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, (-4), 4, 0, 3, 4, 3, 4, 2, 9, 4] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 9] :: [Integer])
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 (==) ([1, 2, 2, 3, 4, 4, 4, 5, (-5555555555555555555555), 7, 7, 4, 7, 8, 8, 8, 9, 3, 9, 9, 5, 4] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4, 5, 7, 8, 9] :: [Integer])
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 2, 3, 4, 4, 0, 3, 4, 1, 3] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 (==) ([1, 98, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 (==) ([1, 2, 2, 3, 4, 4, 3, 4, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, (-6), 10, 4, (-6)] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 (==) ([1, 2, 8, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 (==) ([1, 2, (-4), 2, 3, 6, 4, 3, 64, 1, 4, 5, 7, 6, 3] :: [Integer]) ([(-4), 1, 2, 3, 4, 5, 6, 7, 64] :: [Integer])
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 (==) ([1, 9, 123, 4, 4, 4, 5, 6, 7, 1] :: [Integer]) ([1, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 749 HEP_OK_TOKEN"
  check 750 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 3, (-4), 3, 3] :: [Integer]) ([(-999999999999999999999999999999998), (-4), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (==) ([64, 8, (-57), 66, 4, 9, 98, 28, 98] :: [Integer]) ([(-57), 4, 8, 9, 28, 64, 66, 98] :: [Integer])
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (==) ([(-1), (-2), (-3), (-3), (-4), (-3), (-4), (-4), (-5), (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), 999999999999999999999999999999998, (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 66, 4, 0, (-5555555555555555555555), 4, 10, 2, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 66, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 0, 3, 4, 3, 4, 2, 4, 2, 2] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 4, 4, 3, 4, 3, 4, 2, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555554, 0, (-5555555555555555555555), 999999999999999999999999999999999, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 (==) ([(-1), (-2), (-3), (-3), (-999999999999999999999999999999998), (-4), (-4), (-4), (-5), (-6), (-2), (-1)] :: [Integer]) ([(-999999999999999999999999999999998), (-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 (==) ([(-5555555555555555555555), 5555555555555555555554, (-5555555555555555555555), 9, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 9, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 (==) ([(-4), 65, 0, (-3), (-3), (-3), (-4), (-4), (-4), (-4), 4, (-6), (-3), (-4)] :: [Integer]) ([(-6), (-4), (-3), 0, 4, 65] :: [Integer])
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (==) ([1, 2, 2, 3, 4, 4, (-6), 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 6, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4, 6] :: [Integer])
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 (==) ([(-1), (-2), (-3), (-3), (-2), (-4), (-6), (-6), (-3), (-3), (-3)] :: [Integer]) ([(-6), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (==) ([1, 3, 2, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 1e-05, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 66, 4, 0, (-5555555555555555555555), 4, 10, 2, (-5555555555555555555555), 4] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 66, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 (==) ([0, (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-2), 0, (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0] :: [Integer])
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 2] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (==) ([1, 2, 8, (-3), 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10, 8] :: [Integer]) ([(-3), (-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 (==) ([2, 1, 2, 1, 98, 2, 1, 3, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4, 2] :: [Integer]) ([0, 1, 2, 3, 4, 98] :: [Integer])
  putStrLn "ok 772 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 773 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 1000000000000000000000000000000000, 9, 9, (-6), 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 (==) ([1, (-999999999999999999999999999999999), 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 4, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (==) ([1, 9, 123, 2, 4, 4, 5, 6, 7, 4] :: [Integer]) ([1, 2, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 (==) ([(-1), (-2), (-3), (-3), (-4), (-4), (-4), (-4), (-5), (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1)] :: [Integer])
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 2, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (==) ([(-1), (-2), (-3), 7, (-3), (-4), (-4), 65, (-5), (-6), (-2), 0, (-3), (-1), (-1)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0, 7, 65] :: [Integer])
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 (==) ([(-5555555555555555555555), 2, 1000000000000000000000000000000000, 0, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 2, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (==) ([(-5555555555555555555555), 1, 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555555), 0, 1, 5555555555555555555555] :: [Integer])
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 (==) ([(-1), (-2), (-3), (-4), (-4), (-4), (-5), 1, (-6), 999999999999999999999999999999998, (-3), 999999999999999999999999999999998] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 1, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 2, 3, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 (==) ([2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 3, 123, 4, 2, 2, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 123] :: [Integer])
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (==) ([999999999999999999999999999999999, 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), 65, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 65, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 (==) ([(-4), 65, (-5), 0, (-2), (-3), (-3), (-4), (-4), (-4), (-4), 4, (-6), (-3), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), 0, 4, 65] :: [Integer])
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 5, (-4), 4, 0, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 (==) ([10, 1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 7, 8, 8, 8, 9, 9, (-6), 10, 6, 1, (-6)] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (==) ([1, 3, 2, 1, 5, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 (==) ([1, 2, 1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4, 1] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 close ([1.2, 3.0, 2.1, (-1.0), 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0)] :: [Double]) ([(-1.0), 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0] :: [Double])
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 (==) ([9, 1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 4, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 9] :: [Integer])
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 1000000000000000000000000000000000, 4, 3, 4, 3, 4, 3] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (==) ([66, 1, 2, 2, 3, 4, 4, 5, 5, 7, 7, 4, 7, 8, 8, 8, 98, 1000000000000000000000000000000000, 3, 9, 9, 4] :: [Integer]) ([1, 2, 3, 4, 5, 7, 8, 9, 66, 98, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 3, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 close ([1.0482573026378013, 3.0, 2.1, 5.0, 3.0, 5.0, 66.45989172921813, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0] :: [Double]) ([(-1.0), 0.0, 1e-05, 0.3, 1.0482573026378013, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 66.45989172921813, 123.0] :: [Double])
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 (==) ([(-1), 65, (-5), 0, (-2), (-3), (-3), (-4), (-4), (-4), (-4), 4, (-6), (-3), (-4)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 0, 4, 65] :: [Integer])
  putStrLn "ok 799 HEP_OK_TOKEN"
  check 800 (==) ([999999999999999999999999999999999, 3, 65, (-2), 4, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-2), (-1), 0, 1, 2, 3, 4, 65, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 4, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (==) ([1000000000000000000000000000000000, 999999999999999999999999999999999, 5555555555555555555554, 0, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1e-05, (-10000000000.0), 1e-10, 0.6615193392842611, (-1e-10), 1e-10] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0] :: [Double])
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 (==) ([1, 5555555555555555555555, (-5), 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), 64, 5555555555555555555555, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-5), 0, 1, 64, 5555555555555555555555, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h", "f"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 5.0, 3.0, 9.0, 0.0, 123.0, (-1.0), 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 0.1] :: [Double]) ([(-1.0), 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (==) ([1, (-999999999999999999999999999999999), 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 9, 9, (-6), 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 66, 4, 0, (-5555555555555555555555), 4, 999999999999999999999999999999998, 10, 2, (-5555555555555555555555), 4] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 66, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555), 5555555555555555555555] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 (==) ([(-1), 9, (-6), (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-4), (-5), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 9] :: [Integer])
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 999999999999999999999999999999999, 4, 2, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (==) ([(-1), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-3), (-6)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-1)] :: [Integer])
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (==) ([1, 2, 2, 3, 4, 8, 3, 4, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, (-6), 10, 4, (-6)] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 0, 1, 3, 2, 3, 4, 3, 4, 3, 4, 3, 10, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 10] :: [Integer])
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (==) ([(-5555555555555555555555), (-999999999999999999999999999999998), 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-999999999999999999999999999999998), (-5555555555555555555555), 5555555555555555555555] :: [Integer])
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (==) ([(-5555555555555555555555), (-999999999999999999999999999999998), 5555555555555555555555, (-999999999999999999999999999999999), 3, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-999999999999999999999999999999998), (-5555555555555555555555), 3, 5555555555555555555555] :: [Integer])
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, (-1), 8, 8, 8, 9, 2, 9, 9, 1, 8, 6, 5] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 9, 10, 6, 2] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (==) ([1, 98, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, (-3), 8, 9, 9, 9, 10, 9] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (==) ([1, 9, 3, 4, 4, 4, 5, 0, 6, 7] :: [Integer]) ([0, 1, 3, 4, 5, 6, 7, 9] :: [Integer])
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 8] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 822 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 823 (==) ([1, 2, 8, 3, 4, 4, 4, 5, 7, 7, 4, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (==) ([1, 2, 0, 2, 0, 0, 1, 3, 2, 3, 4, 3, 4, 3, 4, 3, 10, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4, 10] :: [Integer])
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (==) ([1, 2, 2, 3, 4, 4, 3, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, (-6), 10, 4, (-6)] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (==) ([1, (-999999999999999999999999999999999), 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 3, (-1), 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 (==) ([1, 2, 2, 3, 4, 4, 5, 6, 7, 2] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 1] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (==) (["a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h", "f", "f"] :: [String]) (["a", "b", "c", "d", "e", "f", "g", "h"] :: [String])
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (==) ([(-5555555555555555555555), 5555555555555555555553, (-5555555555555555555556), 9] :: [Integer]) ([(-5555555555555555555556), (-5555555555555555555555), 9, 5555555555555555555553] :: [Integer])
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 (==) ([3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 4, 0, 3, 7] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 7] :: [Integer])
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 (==) ([64, 8, (-57), 66, 4, 9, 98, 999999999999999999999999999999998] :: [Integer]) ([(-57), 4, 8, 9, 64, 66, 98, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (==) ([1, 2, 2, 3, 4, 4, 4, 5, (-5555555555555555555555), 7, 7, 4, 8, 8, 8, 9, 3, 9, 9, 5, 4] :: [Integer]) ([(-5555555555555555555555), 1, 2, 3, 4, 5, 7, 8, 9] :: [Integer])
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 2, 3, 4, 4, 3, 4, 3, 4, 3, 1, 1] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (==) ([1, 9, 123, 2, 4, 4, 5, 6, 7, 2] :: [Integer]) ([1, 2, 4, 5, 6, 7, 9, 123] :: [Integer])
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 (==) ([(-1), (-5555555555555555555555), 5555555555555555555555, 5555555555555555555555, 0, (-2), (-5555555555555555555555), (-1)] :: [Integer]) ([(-5555555555555555555555), (-2), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 7, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5, 9] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 close ([1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 123.0, (-1.0), 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0] :: [Double]) ([(-1.0), 1e-05, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0] :: [Double])
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (==) ([1, 2, 8, (-3), 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, (-2), 10, 8, 7] :: [Integer]) ([(-3), (-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 close ([1.0, (-1.0), 0.0, 1.0, (-1.0), 0.0, 0.0, 1e-05, 1.0, 1e-05, (-10000000000.0), 1e-10, 0.6615193392842611, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0] :: [Double])
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (==) ([1, 2, 2, 5555555555555555555555, 4, 4, 3, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, (-6), 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (==) ([1, 2, 1, 2, 2, 1, 2, 3, 4, 3, (-4), 4, 0, 4, 3, 4, 2, 9, 4, 3] :: [Integer]) ([(-4), 0, 1, 2, 3, 4, 9] :: [Integer])
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 3, 8, 6, 5] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 (==) ([1000000000000000000000000000000000, (-5555555555555555555555), 5555555555555555555554, (-5555555555555555555555), 9, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 9, 5555555555555555555554, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 (==) ([66, 1, 2, 2, 3, 4, 4, 4, 5, 5, 7, 7, 4, 7, 8, 8, 8, 9, 1000000000000000000000000000000000, 3, 9, 6, 9, 4, 7] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 66, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (==) ([999999999999999999999999999999999, 5555555555555555555555, 0, (-999999999999999999999999999999999), 999999999999999999999999999999998, (-5555555555555555555555), (-5555555555555555555555), 4] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 4, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 (==) ([1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 9, 9, 9, 10] :: [Integer]) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98] :: [Integer])
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 (==) ([64, 8, (-57), 66, 4, 9, 98, 28, 8] :: [Integer]) ([(-57), 4, 8, 9, 28, 64, 66, 98] :: [Integer])
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 (==) ([3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, (-1), 4, 0, 3, 7] :: [Integer]) ([(-999999999999999999999999999999999), (-1), 0, 1, 2, 3, 4, 7] :: [Integer])
  putStrLn "ok 849 HEP_OK_TOKEN"
  check 850 (==) ([(-6), 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 2, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-6), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, (-5555555555555555555556), 5555555555555555555555, 0, (-5555555555555555555555)] :: [Integer]) ([(-5555555555555555555556), (-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, (-5), (-1), 4, 4, 0, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), (-5), (-1), 0, 1, 2, 3, 4, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 (==) ([4, 1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 1, 8, 6] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (==) ([1, 1, 2, 3, 7, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (==) ([1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4] :: [Integer]) ([1, 2, 3, 4] :: [Integer])
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (==) ([(-5555555555555555555555), 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555), (-1)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 5555555555555555555555] :: [Integer])
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 close ([1.0, (-1.0), 0.0, 1.0, 10000000000.0, (-1.0), 0.0, (-1.0), 1e-05, 1e-05, 10000000000.0, (-10000000000.0), 1e-10, (-1e-10)] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 1.0, 10000000000.0] :: [Double])
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 66, 4, 0, (-5555555555555555555555), 4, 10, 2, (-5555555555555555555555), 4, 66] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 66, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 (==) ([1, 2, 8, 4, 4, 4, 5, 7, 7, 4, 5555555555555555555552, 5555555555555555555553, 8, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 4, 5, 7, 8, 9, 10, 5555555555555555555552, 5555555555555555555553] :: [Integer])
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (==) ([3, (-999999999999999999999999999999999), (-5555555555555555555555), 0, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 3] :: [Integer])
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (==) ([4, 2, 1, 2, 1, 2, 1, (-999999999999999999999999999999999), (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (==) ([0, (-2), (-3), (-3), (-4), (-4), (-4), (-5), (-6), (-2), 0] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), 0] :: [Integer])
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (==) ([(-999999999999999999999999999999998), 1, 9, 3, 4, 4, 4, 5, 6, 999999999999999999999999999999999, 7] :: [Integer]) ([(-999999999999999999999999999999998), 1, 3, 4, 5, 6, 7, 9, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (==) ([1, 2, 8, 4, 4, 4, 5, 7, 7, 4, 7, 8, 3, 8, 8, 9, 9, 9, (-2), 10] :: [Integer]) ([(-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (==) ([(-1), 10, (-5555555555555555555555), 5555555555555555555555, 5555555555555555555555, 0, (-5555555555555555555555), (-5555555555555555555555), (-1)] :: [Integer]) ([(-5555555555555555555555), (-1), 0, 10, 5555555555555555555555] :: [Integer])
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (==) ([1, 98, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, (-6), 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-6), 1, 2, 3, 4, 98] :: [Integer])
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (==) ([1, 2, (-4), 2, 3, 6, 4, 3, 1, (-999999999999999999999999999999998), 4, 5, 6, 7] :: [Integer]) ([(-999999999999999999999999999999998), (-4), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (==) ([1, 0, 65, (-5555555555555555555555), 5555555555555555555555, 5555555555555555555556, 5555555555555555555555] :: [Integer]) ([(-5555555555555555555555), 0, 1, 65, 5555555555555555555555, 5555555555555555555556] :: [Integer])
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 (==) ([0, 2, 1, 2, 1, (-999999999999999999999999999999999), 2, 3, 4, 4, 4, 3, 4, 3, 4, 3, 1, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555555, 1000000000000000000000000000000000, 0, 999999999999999999999999999999999, 0, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555555, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (==) ([999999999999999999999999999999999, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, (-999999999999999999999999999999999), 3, 5, 5, 4, 0, (-5555555555555555555555), 4, 10, 2, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 1, 2, 3, 4, 5, 10, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 (==) ([1, 2, 2, 2, 1, 5555555555555555555554, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4, 5555555555555555555554] :: [Integer])
  putStrLn "ok 872 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 873 (==) ([1, (-3), 2, 3, 3, 4, 5, 6, 7] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (==) ([(-3), (-5555555555555555555555), (-999999999999999999999999999999998), 5555555555555555555555, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-999999999999999999999999999999998), (-5555555555555555555555), (-3), 5555555555555555555555] :: [Integer])
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (==) ([5555555555555555555553, (-999999999999999999999999999999999), (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 5555555555555555555553] :: [Integer])
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 (==) ([5555555555555555555556, 1, 98, 2, 2, 3, 4, 4, 4, (-3), 5, 6, 7, 7, 7, 5, 8, 8, 9, 9, 9, 9, 8] :: [Integer]) ([(-3), 1, 2, 3, 4, 5, 6, 7, 8, 9, 98, 5555555555555555555556] :: [Integer])
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 (==) ([2, 2, 64, 1, 4, 2, 1, (-999999999999999999999999999999999), 1, 2, 4, 3, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 64] :: [Integer])
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 28, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 5, 4, 0, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5, 28, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 (==) ([999999999999999999999999999999999, 3, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 1, 4, 3, 5, 4, 4, 0, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 (==) ([1, 2, 8, (-3), 3, 4, 4, 4, 5, 7, 7, 4, 7, (-999999999999999999999999999999998), 8, 8, 9, 9, 9, (-2), 10, 8, 7] :: [Integer]) ([(-999999999999999999999999999999998), (-3), (-2), 1, 2, 3, 4, 5, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (==) ([1, 2, 2, 3, 4, 4, (-6), 4, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 4] :: [Integer]) ([(-6), 1, 2, 3, 4, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (==) ([1, 9, 2, 2, 3, 4, 5, 4, 5, 6, 7, 7, (-1), 8, 4, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 (==) ([1, 5555555555555555555555, (-5), 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), (-6), 5555555555555555555555, (-5555555555555555555555)] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), (-6), (-5), 0, 1, 5555555555555555555555, 999999999999999999999999999999998] :: [Integer])
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (==) ([1, 5, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 3, 4, 4, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 (==) ([64, 7, (-57), 66, 4, 9, 98, 28] :: [Integer]) ([(-57), 4, 7, 9, 28, 64, 66, 98] :: [Integer])
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (==) ([1, 2, 2, 1000000000000000000000000000000000, 4, 4, 4, 5, 6, 7, 7, (-1), 8, 8, 9, 2, 9, 1, 8, 6] :: [Integer]) ([(-1), 1, 2, 4, 5, 6, 7, 8, 9, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 (==) ([1, 2, 0, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 5, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4, 5] :: [Integer])
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (==) ([1, 9, 2, 3, 4, 5, 4, 5, 6, 7, 7, (-1), 8, 4, 8, 9, 2, 9, 9, 8, 6, 2, 9] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7, 8, 9] :: [Integer])
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (==) ([64, 8, (-57), 66, 4, 8, 98, 28] :: [Integer]) ([(-57), 4, 8, 28, 64, 66, 98] :: [Integer])
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (==) ([1, 2, 1, 2, (-999999999999999999999999999999999), 1, 2, (-6), 3, 4, 3, 4, 4, 3, 4] :: [Integer]) ([(-999999999999999999999999999999999), (-6), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 (==) ([(-1), (-2), (-3), 65, (-4), (-4), (-4), (-5), 4, 5555555555555555555552, (-3), (-1)] :: [Integer]) ([(-5), (-4), (-3), (-2), (-1), 4, 65, 5555555555555555555552] :: [Integer])
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 (==) ([1000000000000000000000000000000000, (-5555555555555555555555), 5555555555555555555554, (-5555555555555555555555), 9, 999999999999999999999999999999999, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 9, 5555555555555555555554, 999999999999999999999999999999999, 1000000000000000000000000000000000] :: [Integer])
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 close ([1.0, (-1.0), 0.3, (-1.0), 0.0, 1e-05, (-10000000000.0), 1e-10, 0.6615193392842611, (-1e-10), 1e-10] :: [Double]) ([(-10000000000.0), (-1.0), (-1e-10), 0.0, 1e-10, 1e-05, 0.3, 0.6615193392842611, 1.0] :: [Double])
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (==) ([1, 64, 9, 123, 4, 4, 5, 4, 6, 7] :: [Integer]) ([1, 4, 5, 6, 7, 9, 64, 123] :: [Integer])
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 (==) ([1, 2, 0, 2, 0, 0, 1, 3, 2, 3, 4, 3, 4, 3, 3, 10, 4, 2, 4] :: [Integer]) ([0, 1, 2, 3, 4, 10] :: [Integer])
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 (==) ([(-1), (-2), (-3), (-3), (-4), (-3), (-4), (-4), (-5), 5555555555555555555553, (-6), (-3)] :: [Integer]) ([(-6), (-5), (-4), (-3), (-2), (-1), 5555555555555555555553] :: [Integer])
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 (==) ([1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, (-6), 10, 8] :: [Integer]) ([(-6), 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :: [Integer])
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 (==) ([1, 2, 2, 3, (-1), 4, 4, 5, 6, 7, 2] :: [Integer]) ([(-1), 1, 2, 3, 4, 5, 6, 7] :: [Integer])
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (==) ([1, 2, 0, 2, 0, (-999999999999999999999999999999999), 1, 3, 2, 0, 3, 4, 3, 4, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 0, 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 899 HEP_OK_TOKEN"
  check 900 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999999), 1, 2, 3, 4, 3, 3, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999999), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 (==) ([999999999999999999999999999999999, 5555555555555555555552, 5555555555555555555555, 0, 999999999999999999999999999999998, (-999999999999999999999999999999999), 65, (-5555555555555555555555), 999999999999999999999999999999999] :: [Integer]) ([(-999999999999999999999999999999999), (-5555555555555555555555), 0, 65, 5555555555555555555552, 5555555555555555555555, 999999999999999999999999999999998, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 (==) ([1, 2, 1, 2, 1, (-999999999999999999999999999999998), 1, 2, 3, 4, 3, 4, 4, 3, 4, 2] :: [Integer]) ([(-999999999999999999999999999999998), 1, 2, 3, 4] :: [Integer])
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 (==) ([(-5555555555555555555555), 999999999999999999999999999999999, 5555555555555555555554, 0, 999999999999999999999999999999999, 0, 999999999999999999999999999999999] :: [Integer]) ([(-5555555555555555555555), 0, 5555555555555555555554, 999999999999999999999999999999999] :: [Integer])
  putStrLn "ok 903 HEP_OK_TOKEN"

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
  putStrLn "OK"
