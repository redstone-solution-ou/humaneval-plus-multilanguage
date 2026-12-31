module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> [Number] -> Int -> IO ()
check c lst expected = do
  let result = doubleTheDifference lst
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 [] (0)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 [IntNum (5), IntNum (4)] (25)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 [DoubleNum (0.1), DoubleNum (0.2), DoubleNum (0.3)] (0)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 [IntNum ((-10)), IntNum ((-20)), IntNum ((-30))] (0)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 [IntNum ((-1)), IntNum ((-2)), IntNum (8)] (0)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 [DoubleNum (0.2), IntNum (3), IntNum (5)] (34)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 [IntNum ((-99)), IntNum ((-97)), IntNum ((-95)), IntNum ((-93)), IntNum ((-91)), IntNum ((-89)), IntNum ((-87)), IntNum ((-85)), IntNum ((-83)), IntNum ((-81)), IntNum ((-79)), IntNum ((-77)), IntNum ((-75)), IntNum ((-73)), IntNum ((-71)), IntNum ((-69)), IntNum ((-67)), IntNum ((-65)), IntNum ((-63)), IntNum ((-61)), IntNum ((-59)), IntNum ((-57)), IntNum ((-55)), IntNum ((-53)), IntNum ((-51)), IntNum ((-49)), IntNum ((-47)), IntNum ((-45)), IntNum ((-43)), IntNum ((-41)), IntNum ((-39)), IntNum ((-37)), IntNum ((-35)), IntNum ((-33)), IntNum ((-31)), IntNum ((-29)), IntNum ((-27)), IntNum ((-25)), IntNum ((-23)), IntNum ((-21)), IntNum ((-19)), IntNum ((-17)), IntNum ((-15)), IntNum ((-13)), IntNum ((-11)), IntNum ((-9)), IntNum ((-7)), IntNum ((-5)), IntNum ((-3)), IntNum ((-1)), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (21), IntNum (23), IntNum (25), IntNum (27), IntNum (29), IntNum (31), IntNum (33), IntNum (35), IntNum (37), IntNum (39), IntNum (41), IntNum (43), IntNum (45), IntNum (47), IntNum (49), IntNum (51), IntNum (53), IntNum (55), IntNum (57), IntNum (59), IntNum (61), IntNum (63), IntNum (65), IntNum (67), IntNum (69), IntNum (71), IntNum (73), IntNum (75), IntNum (77), IntNum (79), IntNum (81), IntNum (83), IntNum (85), IntNum (87), IntNum (89), IntNum (91), IntNum (93), IntNum (95), IntNum (97), IntNum (99)] (166650)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 [IntNum (3), IntNum (5), IntNum (7)] (83)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 [IntNum (2), IntNum (4), IntNum (6)] (0)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 [IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum (6)] (35)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 [IntNum ((-5)), IntNum (7), IntNum (9)] (130)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 [DoubleNum (1.0), DoubleNum (3.5), DoubleNum ((-4.6))] (0)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 [IntNum (1), IntNum (3), IntNum (5)] (35)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum ((-6)), IntNum ((-7))] (35)
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 [IntNum (2), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), IntNum (4), DoubleNum (4.5), IntNum (5)] (34)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 [IntNum (5), IntNum (7), IntNum (9), IntNum ((-10)), IntNum ((-12))] (155)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 [IntNum (2), IntNum (4), IntNum (6), IntNum (8)] (0)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 [DoubleNum (1.0), DoubleNum ((-4.6))] (0)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (5), IntNum (6)] (60)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 [IntNum (2), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum (5)] (34)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 [IntNum (2), IntNum (4), IntNum (5), IntNum (8)] (25)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 [IntNum (1), IntNum (3), IntNum (1), IntNum (5)] (36)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 [IntNum ((-12)), IntNum (7), IntNum (9)] (130)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 [IntNum (2), IntNum (4)] (0)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 [IntNum (2), IntNum (4), IntNum (5), IntNum (7), IntNum (8)] (74)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 [IntNum (3), IntNum (5)] (34)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 [IntNum (0), IntNum (3), IntNum (1), IntNum (5)] (35)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 [IntNum ((-10)), IntNum (2)] (0)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 [IntNum (2), IntNum ((-10)), IntNum (2)] (0)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum ((-6)), IntNum ((-8)), IntNum (4), IntNum (0)] (35)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 [IntNum (2), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum (5), DoubleNum (2.5)] (34)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 [IntNum ((-10)), IntNum (5)] (25)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 [DoubleNum (0.6024368436456773), DoubleNum ((-4.6))] (0)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 [IntNum (1), IntNum (5)] (26)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 [IntNum (2), IntNum (4), IntNum (5), IntNum (1), IntNum (7), IntNum (8)] (75)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 [IntNum (3), IntNum (5), IntNum (3), IntNum (7)] (92)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 [IntNum (3), IntNum (5), IntNum (7), IntNum (3)] (92)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 [IntNum (2), IntNum (6), IntNum (8)] (0)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 [IntNum (2), IntNum ((-5)), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-7))] (9)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 [IntNum (2)] (0)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 [IntNum (2), IntNum ((-5)), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-7))] (9)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (5), IntNum (6), IntNum (5)] (85)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 [IntNum (1), IntNum ((-10)), IntNum (9)] (82)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 [IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum (6)] (34)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 [IntNum (5), IntNum (7), IntNum (7), IntNum (9), IntNum ((-10)), IntNum ((-12)), IntNum ((-12))] (204)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 [IntNum (2), IntNum ((-5)), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-6)), DoubleNum (3.5)] (9)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 [IntNum (2), IntNum (5), IntNum (4), IntNum (6), IntNum (6)] (25)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 [IntNum (3), IntNum (5), IntNum (3), IntNum (7), IntNum (7)] (141)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 [IntNum (2), IntNum (6), IntNum (8), IntNum (8)] (0)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 [IntNum (7), IntNum (6), IntNum (8), IntNum (8), IntNum (8)] (49)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 [IntNum (2), IntNum ((-5)), IntNum (5), IntNum (6), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum (5), IntNum ((-7))] (59)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 [DoubleNum ((-4.6)), DoubleNum ((-4.6))] (0)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 [IntNum (2), IntNum (6), IntNum (8), IntNum (2), IntNum (6)] (0)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 [IntNum (1), IntNum (2), IntNum (3), IntNum (2), IntNum (5), IntNum (5), IntNum (7)] (109)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 [IntNum (0), IntNum (3), IntNum (1), IntNum (5), IntNum (5)] (60)
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 [DoubleNum ((-4.6))] (0)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 [IntNum (2), IntNum (5), IntNum (8), IntNum (7), IntNum (8)] (74)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 [IntNum ((-5)), IntNum (3)] (9)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 [IntNum (0), IntNum (2), IntNum (1), IntNum (5), IntNum (5), IntNum (0)] (51)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 [IntNum (2), IntNum ((-5)), DoubleNum (2.5), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), DoubleNum (3.5)] (9)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 [IntNum (2), IntNum (4), IntNum (5), IntNum (7), IntNum (7), IntNum (8)] (123)
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum ((-6)), IntNum (4), IntNum (0)] (35)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 [IntNum (3), IntNum (5), IntNum (7), IntNum (3), IntNum (3)] (101)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 [IntNum (5), IntNum (4), IntNum (6), IntNum (6)] (25)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 [IntNum (2), DoubleNum (2.5), IntNum (3), DoubleNum (3.239486827292248), DoubleNum (3.5), IntNum (4), DoubleNum (4.5), IntNum (5), DoubleNum (2.5)] (34)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 [IntNum (3), IntNum (5), IntNum (7), IntNum (5)] (108)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 [IntNum (5), IntNum (4), IntNum (6)] (25)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 [DoubleNum ((-0.08450530644125998)), DoubleNum ((-4.6))] (0)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (5), IntNum (6), IntNum (5), IntNum (3)] (94)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 [IntNum (7), IntNum (9)] (130)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 [IntNum (2), IntNum ((-5)), DoubleNum (1.4396458367146585), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-6)), DoubleNum (3.5)] (9)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 [IntNum (2), IntNum (4), IntNum (5), IntNum (5), IntNum (1), IntNum (7), IntNum (2)] (100)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 [IntNum (0), IntNum (3), IntNum (1), IntNum (5), IntNum (1)] (36)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 [IntNum (2), IntNum (4), IntNum (3), IntNum (5), IntNum (7), IntNum (8)] (83)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 [IntNum (4), IntNum (5), IntNum (1), IntNum (7), IntNum (8)] (75)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 [IntNum (2), IntNum ((-5)), IntNum (5), IntNum (6), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-7)), IntNum ((-7)), IntNum ((-5))] (34)
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 [IntNum (0), IntNum (3), IntNum (1), IntNum (5), IntNum (5), IntNum (5)] (85)
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (4), IntNum (6)] (35)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 [IntNum (3), IntNum (3), IntNum (5), IntNum (7)] (92)
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 [IntNum (9), IntNum (2), IntNum (4), IntNum (5), IntNum (1), IntNum (7), IntNum (8)] (156)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 [IntNum (6), IntNum (7), IntNum (7), IntNum (9), IntNum ((-10)), IntNum ((-12)), IntNum ((-12)), IntNum ((-7)), IntNum (9)] (260)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 [IntNum (2), IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (5), IntNum (6)] (60)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 [IntNum (5), IntNum (7), IntNum (7), IntNum (9), IntNum ((-12)), IntNum ((-12))] (204)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 [IntNum (2), DoubleNum (2.5), IntNum (3), IntNum (5), DoubleNum (3.5), IntNum (4), DoubleNum (4.5), IntNum (5), DoubleNum (3.5)] (59)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 [IntNum (2), IntNum (4), IntNum (4), IntNum (7), IntNum (8)] (49)
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum ((-6)), IntNum ((-7)), IntNum (1)] (36)
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 [IntNum (0), IntNum (3), IntNum (1), IntNum (5), IntNum (5), IntNum (5), IntNum (5)] (110)
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 [IntNum (4), IntNum (4), IntNum (7), IntNum (8)] (49)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 [IntNum (5), IntNum (2), IntNum (7), IntNum (9), IntNum ((-12))] (155)
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 [IntNum (2), IntNum (6), IntNum (3), DoubleNum (3.5), DoubleNum (4.5), IntNum ((-7)), IntNum ((-7)), IntNum ((-5)), IntNum (6)] (9)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (4), IntNum (5), IntNum (6)] (60)
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 [DoubleNum (3.239486827292248), IntNum (2), IntNum ((-5)), DoubleNum (2.5), IntNum (5), DoubleNum (3.5), DoubleNum (4.5), DoubleNum (3.5)] (25)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 [IntNum (2), IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (5), IntNum (1)] (61)
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 [IntNum (2), IntNum (1), IntNum (3), IntNum (1), IntNum (5), IntNum (1)] (37)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 [IntNum (1), IntNum (2), IntNum (5), IntNum (4), IntNum (5), IntNum (6)] (51)
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 [IntNum (2), IntNum (8), IntNum (8), IntNum (8)] (0)
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 [IntNum (3), IntNum (7)] (58)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum ((-6)), IntNum ((-8)), IntNum (5), IntNum (4), IntNum (0)] (60)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 [IntNum (2), IntNum ((-11))] (0)
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 [IntNum (0), IntNum (1), IntNum (2), IntNum (3), IntNum (4), IntNum (5), IntNum (4), IntNum (0)] (35)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 [IntNum (0), IntNum (2), IntNum (5), IntNum (5), IntNum (0)] (50)
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 [IntNum (2), IntNum (4), IntNum (5), IntNum (7), IntNum (7), IntNum (8), IntNum (2)] (123)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 [IntNum (2), DoubleNum (2.5), DoubleNum (3.5), DoubleNum (4.5), DoubleNum ((-0.08450530644125998)), IntNum (3), IntNum (5)] (34)
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 [IntNum (1), IntNum (2), IntNum (3), IntNum (5), IntNum (4), IntNum (5), IntNum (6), IntNum (4)] (60)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 [IntNum (3), IntNum (5), IntNum (7), IntNum (3), IntNum (3), IntNum (3)] (110)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 [IntNum (3), IntNum (3), IntNum (1), IntNum (7), IntNum (1)] (69)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 [DoubleNum (1.25), DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5))] (0)
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1330)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1330)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), DoubleNum (7.5), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), DoubleNum (22.5)] (860)
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28))] (1035)
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (11)] (1451)
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (25)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (2), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum ((-23.8))] (674)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 [DoubleNum (10.7), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5)] (290)
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1554)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1330)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), DoubleNum ((-3.7))] (290)
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (0)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), IntNum ((-14)), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (0)] (914)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5)] (1060)
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), DoubleNum ((-15.3)), IntNum (0)] (914)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (2.5)] (290)
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 [DoubleNum (0.6362946504056242), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum (10.5)] (1035)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1563)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0)] (1554)
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (4.98), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 [IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19)] (1330)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (10.836770442711284)] (50)
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-5)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum ((-23.8))] (674)
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 [IntNum (17), DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (0)] (1203)
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (20), IntNum (15)] (1563)
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (25), IntNum (0)] (625)
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1329)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (25)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 [IntNum (1), IntNum (3), IntNum (0), IntNum (17), IntNum (5), IntNum (12), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19)] (1619)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 [IntNum (2), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), DoubleNum (8.3)] (25)
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 [IntNum (1), DoubleNum (2.648235404448685), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (25)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 [IntNum (0), IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19)] (1330)
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9)), IntNum (1)] (92)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (7.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5), IntNum ((-7))] (1301)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (3.578420498601563), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), DoubleNum (0.5)] (50)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 [DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (2), IntNum (0), IntNum (2)] (289)
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2)] (91)
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (8), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (26)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5), IntNum ((-13))] (290)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 [IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19), IntNum (9)] (1411)
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 [IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (169)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (9.9), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.836770442711284), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5)] (1060)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 [IntNum (1), IntNum (3), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2)] (91)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum (0)] (25)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (986)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 [IntNum (1), DoubleNum (2.648235404448685), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum (0.5), DoubleNum (9.9)] (1)
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28))] (1035)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (19)] (1040)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5)] (25)
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 [IntNum (1), IntNum ((-15)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), DoubleNum (0.5), IntNum (7)] (99)
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (20.2)] (1060)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (17.92945384873627), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (410)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (16), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1554)
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-4))] (25)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), IntNum ((-13)), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum ((-3))] (25)
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (8), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (26)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 [DoubleNum (1.0850617393937045), DoubleNum (1.25), DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5))] (0)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), DoubleNum (7.5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1301)
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), IntNum ((-28)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (410)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 [IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (169)
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (25)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 [IntNum ((-12)), IntNum (3), IntNum (5), IntNum (14), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0)] (1329)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 [DoubleNum (2.5), DoubleNum (1.25), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum (24), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (410)
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 [IntNum ((-13)), DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (2), IntNum (0), IntNum (2), IntNum ((-13))] (289)
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (18), IntNum (19), IntNum (0), IntNum (17), IntNum (15)] (1779)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 [IntNum (11), IntNum (12), IntNum ((-12)), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), DoubleNum ((-3.7))] (290)
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20))] (50)
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 [IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-4))] (25)
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 [DoubleNum (2.5), DoubleNum (10.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (19)] (1570)
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-15)), DoubleNum ((-27.5)), IntNum ((-28))] (1035)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7)] (99)
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-4)), IntNum ((-3))] (25)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-10.364742151078504)), IntNum (25)] (625)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 [IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (12), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (17.92945384873627), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), IntNum ((-14)), IntNum ((-28)), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (0), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (3.578420498601563), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (11.361205730129923), DoubleNum ((-23.8))] (1035)
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 [IntNum (0), IntNum (0), IntNum (24), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (25)
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1723)
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-5)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum ((-23.8)), IntNum ((-16))] (674)
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278)] (25)
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1590)
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 [DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5)), DoubleNum (3.75)] (0)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (8), IntNum ((-14)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum ((-14))] (1)
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (7)] (1084)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (17)] (1258)
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-29)), DoubleNum (8.3)] (25)
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 [DoubleNum (2.5), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum ((-15.3))] (1035)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.5728382045605218), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 [IntNum (12), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (0)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (4.98), IntNum ((-4)), IntNum (17), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (314)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (3.578420498601563), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 [IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum (26), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (169)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (12), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1554)
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 [IntNum (12), DoubleNum ((-3.7)), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-5.6))] (0)
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 [IntNum ((-2)), IntNum (11), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1156)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (10.5)] (1060)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 [IntNum (2), IntNum (7), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.4972309340547183), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (12), IntNum (3)] (909)
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum (5)] (1011)
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), IntNum ((-13))] (1590)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (11), IntNum (14), IntNum (15), IntNum (17), IntNum (19), IntNum (20), IntNum (15)] (1394)
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-13)), DoubleNum ((-5.6)), IntNum ((-11)), IntNum (12)] (290)
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1248)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (0), IntNum (2)] (289)
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (12), DoubleNum (6.699182334173166), IntNum (21), DoubleNum (16.5), IntNum (12)] (860)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum ((-5.6)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum (10.5)] (1035)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 [DoubleNum (1.0850617393937045), DoubleNum (1.25), DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5)), DoubleNum ((-5.5))] (0)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (0.5)] (0)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-28.06693171025116)), IntNum (24), IntNum (25), DoubleNum (4.98), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1301)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-1)), DoubleNum (8.3)] (25)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum (3), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9))] (100)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), DoubleNum (2.968032886251095), IntNum (5)] (1060)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum ((-1)), IntNum (17), IntNum (19), IntNum (9)] (1411)
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 [IntNum (12), IntNum (10), IntNum (5), IntNum (7), IntNum (17), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (19), IntNum (9), IntNum (10)] (1401)
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (15)] (1193)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 [DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (3), IntNum (2), IntNum (0), IntNum ((-21)), IntNum (2)] (298)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19)] (1330)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166), IntNum (2)] (91)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 [IntNum (21), IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (2164)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (986)
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 [DoubleNum (2.5), DoubleNum (1.25), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-9.652220770073031)), IntNum (24), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 [DoubleNum (10.7), DoubleNum (10.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (2), DoubleNum ((-14.182301239639925)), IntNum (0)] (289)
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (410)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 [DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (3), IntNum (10), IntNum (2), IntNum (0), IntNum (2)] (298)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (7)] (1084)
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 [DoubleNum (2.5), IntNum (21), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-14.702223789083934)), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (7)] (1525)
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-17)), IntNum ((-20)), DoubleNum (0.5), IntNum ((-14)), DoubleNum (10.836770442711284)] (1)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum (7.8), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum ((-23.8))] (1035)
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13), IntNum (0)] (1723)
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 [IntNum (0), IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18)] (969)
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (2), DoubleNum (20.2), DoubleNum (8.3), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum ((-23.8))] (674)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (8.3), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1301)
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 [IntNum (1), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (26)
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-12)), DoubleNum ((-3.9536607283901284))] (290)
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 [IntNum (2), IntNum (3), DoubleNum (4.5), DoubleNum (18.824471325684005), IntNum ((-16)), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (9), IntNum (11), IntNum (14), IntNum (15), IntNum (17), IntNum (19), IntNum (20), IntNum (15)] (1385)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 [IntNum (17), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (0)] (1203)
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-16))] (1035)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (22.037906984126526), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), IntNum ((-13))] (1590)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 [IntNum (12), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (2), IntNum (9), IntNum (0)] (370)
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (19)] (1041)
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (29.075295240485364), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 [IntNum ((-15)), DoubleNum (2.5221867302663594), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), DoubleNum (0.5), IntNum (7), DoubleNum (0.5)] (98)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 [IntNum (1), IntNum (3), DoubleNum (11.361205730129923), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (10)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (19)] (1915)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), DoubleNum (0.6362946504056242), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (10.976322735355664), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 [IntNum (7), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (17)] (1668)
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (22.037906984126526), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), IntNum (21), IntNum ((-13))] (1590)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24)] (1035)
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 [IntNum (1), IntNum (3), DoubleNum (11.361205730129923), IntNum (2), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (10)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-12)), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (1)] (92)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 [IntNum (12), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), IntNum (19), DoubleNum (0.5), DoubleNum ((-5.6)), DoubleNum (0.5)] (361)
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), DoubleNum (8.944995751091522), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1301)
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum (7.8), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum ((-23.8))] (1035)
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum (3), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (19)
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 [IntNum (11), IntNum (12), DoubleNum (22.037906984126526), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (2.5)] (290)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum (6), IntNum ((-20)), IntNum ((-4)), IntNum (5), IntNum (7), DoubleNum (10.734885794872278)] (74)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 [DoubleNum (2.5), DoubleNum (1.25), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-9.652220770073031)), IntNum (24), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6)] (25)
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278)] (25)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (986)
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 [DoubleNum (2.5), DoubleNum (10.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-11))] (1060)
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-29)), DoubleNum (8.3), IntNum (0)] (25)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 [IntNum (1), IntNum (3), DoubleNum (11.361205730129923), IntNum (2), IntNum ((-3)), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum ((-9))] (10)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-28.06693171025116)), IntNum (24), IntNum (25), DoubleNum (4.98), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-28))] (1060)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5), IntNum ((-13)), DoubleNum ((-3.7))] (290)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 [IntNum (1), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (20.2)] (986)
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 [DoubleNum (0.6362946504056242), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7)] (50)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19)] (1396)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (17), IntNum (5), IntNum ((-3)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6), IntNum ((-3)), IntNum (0)] (314)
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (2.5221867302663594), IntNum ((-16)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (6)] (699)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (17.92945384873627), DoubleNum (2.5), IntNum ((-15)), DoubleNum (11.095438453845121), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (8), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum (10.7), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum (10.5)] (410)
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum (10.7), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum (10.5), DoubleNum ((-27.5))] (410)
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 [IntNum (17), IntNum (13), IntNum ((-11)), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (458)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (5), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1326)
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19)] (1104)
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 [IntNum (7), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum ((-15)), IntNum (17), IntNum (19), IntNum (17)] (1443)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 [IntNum (1), IntNum (3), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2), IntNum ((-9))] (91)
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 [DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5)), DoubleNum (3.75), DoubleNum (2.5)] (0)
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 [DoubleNum (2.5), DoubleNum (1.25), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-10.5)), IntNum (24), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15), IntNum (12)] (1554)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (14), IntNum (19)] (1248)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.5728382045605218), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum (6), IntNum ((-3)), IntNum (24), IntNum ((-4)), IntNum ((-20)), IntNum (6), DoubleNum (10.734885794872278), IntNum ((-20))] (0)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum (25), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.3936190703250906), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1611)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (7), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum (0)] (75)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 [IntNum (12), IntNum (13), DoubleNum ((-14.182301239639925)), IntNum ((-11)), IntNum ((-12)), IntNum (26), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (169)
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum (0.5728382045605218), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-9.652220770073031)), IntNum ((-28)), IntNum ((-10)), IntNum (5), DoubleNum ((-15.3))] (1060)
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9)), IntNum (1), IntNum (0)] (92)
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 [IntNum (1), IntNum (3), DoubleNum (9.1), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum (18), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 [IntNum ((-4)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (10.836770442711284)] (49)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), DoubleNum (9.537146380431835), IntNum ((-28)), IntNum (5), DoubleNum (20.2), DoubleNum (20.2)] (1060)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-10.364742151078504)), IntNum (25), DoubleNum ((-10.364742151078504))] (625)
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6)] (25)
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 [IntNum (12), IntNum (3), IntNum (19), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1924)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-28.06693171025116)), IntNum (24), DoubleNum (4.98), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-28))] (435)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 [IntNum (1), DoubleNum (11.053352437966929), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (1)
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (3.578420498601563), DoubleNum (8.3), IntNum (0), IntNum (0), IntNum ((-29))] (25)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), DoubleNum (7.5), IntNum ((-4)), IntNum ((-3))] (25)
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 [DoubleNum (2.5), IntNum ((-5)), IntNum (20), IntNum ((-30)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum ((-15.3))] (1035)
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-28)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-1)), DoubleNum (8.3)] (25)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (7.8), IntNum (9), IntNum ((-9)), IntNum (1), IntNum (0)] (92)
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 [IntNum (16), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17), IntNum (17), IntNum (1)] (1090)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (5), IntNum ((-28)), IntNum ((-29)), DoubleNum (10.5)] (1060)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 [IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278)] (25)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), DoubleNum (10.5)] (1035)
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), IntNum (11), IntNum ((-13)), DoubleNum (2.5), IntNum ((-1)), IntNum ((-15)), DoubleNum (22.037906984126526), DoubleNum (0.4972309340547183), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), IntNum ((-13))] (1590)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (20.2)] (1035)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 [DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (3), IntNum (10), IntNum (2), IntNum (0), IntNum (2), DoubleNum (10.7)] (298)
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (25), IntNum (0), DoubleNum (9.903258604989631)] (625)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-15)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (2), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), DoubleNum ((-23.8)), IntNum ((-5))] (674)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 [IntNum (2), DoubleNum (10.976322735355664), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5), IntNum (8)] (1301)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (4.98), IntNum ((-4)), IntNum (17), IntNum (5), IntNum (6), IntNum (16), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (314)
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 [IntNum (1), DoubleNum (2.648235404448685), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum (0.5), DoubleNum (9.9), IntNum (2)] (1)
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 [IntNum (12), DoubleNum ((-3.7)), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-5.6))] (0)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum (18), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), DoubleNum (10.5)] (1035)
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 [IntNum (0), IntNum (0), IntNum (26), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum ((-5)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), DoubleNum (7.5)] (25)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 [DoubleNum (2.5), DoubleNum (10.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-18)), DoubleNum (7.8), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum ((-23.8))] (1035)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), IntNum (19)] (1396)
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19)] (1396)
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 [IntNum (0), IntNum (0), IntNum ((-18)), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum (25), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.3936190703250906), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-11))] (1611)
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 [IntNum (1), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum (16), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), DoubleNum (7.5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (0)
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 [IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (12), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1329)
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (2.5221867302663594), IntNum ((-16)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (6), IntNum (24), IntNum ((-5))] (699)
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 [IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (0.5), DoubleNum ((-5.6))] (0)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 [IntNum (21), IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (2), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (2164)
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum (3), IntNum ((-3)), IntNum ((-2)), IntNum (8), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9))] (100)
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 [IntNum (8), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-4))] (25)
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), DoubleNum ((-3.7)), DoubleNum ((-3.7))] (290)
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 [IntNum (0), IntNum (24), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-29)), DoubleNum (8.3), IntNum (0)] (25)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 [DoubleNum (10.7), DoubleNum (15.059792296821433), DoubleNum (0.5728382045605218), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 [DoubleNum (10.7), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum ((-4)), IntNum (0)] (289)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 [IntNum (1), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (26)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 [IntNum (12), IntNum (3), IntNum (6), IntNum (0), IntNum (16), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15), IntNum (5)] (1554)
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (7)] (723)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-28)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-10)), DoubleNum (8.3)] (25)
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 [IntNum (13), IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166)] (260)
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-9.652220770073031)), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), IntNum (2)] (1301)
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (2), DoubleNum (6.699182334173166), IntNum (2)] (91)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19)] (1105)
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 [IntNum (1), IntNum (6), IntNum (3), IntNum (2), IntNum (0), IntNum (3), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (19)
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-14))] (1060)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (19.2)] (1590)
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), IntNum (24), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5)] (1060)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19), IntNum ((-28))] (1396)
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 [IntNum (0), IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18)] (888)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (10), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (19), IntNum (19)] (2155)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 [IntNum (1), DoubleNum (2.648235404448685), DoubleNum (2.14036723477313), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum (0.5), IntNum (7)] (50)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-14))] (1060)
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 [DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-15.882233515109174))] (0)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (8), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (2.648235404448685), DoubleNum (8.3)] (26)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (18), IntNum ((-28)), IntNum (24), IntNum (19)] (1396)
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19), IntNum (24)] (1396)
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum ((-1))] (0)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.5728382045605218), IntNum (12), IntNum ((-13)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-5.6)), IntNum ((-29)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum ((-23.8))] (1035)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 [IntNum (21), IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (2), IntNum (13), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1939)
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 [IntNum (5), DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), DoubleNum ((-23.973108943994585)), IntNum (19), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19), IntNum ((-28)), IntNum ((-28)), DoubleNum ((-15.3))] (1421)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 [IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0)] (1329)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (0)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (17.92945384873627), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum (10.5)] (361)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (18), IntNum (19), IntNum (0), IntNum (17), IntNum (15), IntNum (3)] (1788)
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 [IntNum (2), IntNum (3), DoubleNum (4.5), DoubleNum (18.824471325684005), IntNum ((-16)), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum ((-9.652220770073031)), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5), DoubleNum (22.5)] (1301)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 [IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (1.0850617393937045), DoubleNum ((-6.669508313211382)), DoubleNum ((-5.6)), IntNum ((-12))] (0)
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 [IntNum (2), IntNum (3), DoubleNum (0.3936190703250906), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (0.6362946504056242)] (986)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (25)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 [IntNum (12), IntNum (14), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), IntNum (19), DoubleNum (0.5), DoubleNum ((-5.6)), DoubleNum (0.5)] (361)
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-10.364742151078504)), DoubleNum ((-10.469233820442215)), IntNum (25), DoubleNum ((-10.364742151078504))] (625)
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 [DoubleNum (2.648235404448685), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum (0.5), DoubleNum (9.9)] (0)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 [IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum (26), IntNum ((-13)), DoubleNum (2.5), IntNum (14), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (169)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 [IntNum (5), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (50)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum (1.0850617393937045), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), DoubleNum (2.968032886251095), IntNum (5)] (1060)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 [IntNum (0), IntNum (0), IntNum (1), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (0.5)] (1)
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (2.5221867302663594), IntNum ((-16)), DoubleNum (20.2), DoubleNum ((-12.03483119536696)), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (6), IntNum (24), IntNum (1)] (700)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5)] (410)
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1804)
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 [IntNum ((-3)), IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (20.2)] (986)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 [DoubleNum (2.648235404448685), IntNum ((-2)), DoubleNum (2.5), IntNum ((-20)), IntNum (2), DoubleNum ((-9.956554799457813)), DoubleNum (9.9)] (0)
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 [DoubleNum (0.6362946504056242), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (18), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 [DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), DoubleNum ((-15.3)), IntNum (0)] (914)
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-28))] (1035)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 [IntNum (1), DoubleNum ((-14.5)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (11), IntNum (13), IntNum (14), IntNum (15), IntNum (17), IntNum (19), IntNum (20), IntNum (15), IntNum (19), IntNum (19)] (2285)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (15), IntNum (6), DoubleNum (10.734885794872278)] (225)
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 [IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum (8), IntNum ((-4)), IntNum (5), IntNum (19), IntNum (6), DoubleNum (7.5), DoubleNum (2.648235404448685), DoubleNum (8.3)] (387)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 [IntNum (2), IntNum (7), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.4972309340547183), IntNum (12), IntNum (7), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (12), IntNum (3)] (958)
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 [IntNum (12), IntNum (13), DoubleNum ((-14.182301239639925)), IntNum ((-11)), IntNum ((-12)), IntNum (26), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5)] (169)
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 [IntNum (21), IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum ((-10)), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1995)
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 [IntNum (12), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (3)] (1113)
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-5.5)), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5)] (1301)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 [DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5)), DoubleNum (3.75), DoubleNum (2.5), DoubleNum (2.5)] (0)
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (7)] (1084)
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-5.6))] (290)
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 [DoubleNum (2.5), DoubleNum (3.7), DoubleNum (2.14036723477313), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-16))] (1035)
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (16.5), IntNum ((-16)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (6), DoubleNum ((-12.8))] (699)
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 [IntNum (5), DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), DoubleNum ((-23.973108943994585)), IntNum (19), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19), IntNum ((-28)), IntNum ((-28)), DoubleNum ((-15.3)), IntNum ((-14))] (1421)
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 [IntNum (1), IntNum (3), DoubleNum (10.5), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-2)), IntNum ((-4)), IntNum (9), IntNum ((-9)), IntNum (4), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 [DoubleNum (2.5), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum ((-15.3))] (1035)
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 [IntNum (12), DoubleNum ((-3.7)), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (2.648235404448685), DoubleNum ((-5.6))] (0)
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), IntNum (13)] (459)
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-28)), IntNum (7)] (1084)
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 [DoubleNum (2.5), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), IntNum (24), DoubleNum (2.676701348213358), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), DoubleNum ((-15.3))] (1035)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 [IntNum (1), DoubleNum ((-14.5)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum ((-14.5))] (50)
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 [DoubleNum (2.5), DoubleNum (3.7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24)] (986)
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (11)] (1226)
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6), IntNum ((-3))] (25)
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5), IntNum (8)] (1301)
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (8), IntNum (7), IntNum ((-3))] (50)
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 [IntNum (12), IntNum (10), IntNum (3), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (3)] (1088)
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum ((-23.8))] (410)
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum ((-12.8))] (1035)
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 [IntNum (8), IntNum (0), IntNum (1), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), DoubleNum (7.5), IntNum ((-4)), IntNum (0)] (26)
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (19), IntNum (0)] (1794)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 [DoubleNum (2.5), DoubleNum (1.25), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-9.652220770073031)), IntNum (24), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (22.222183404384843), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (21.19279248083658), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 [IntNum (3), IntNum (5), IntNum (0), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (14), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (9)] (1361)
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 [DoubleNum (0.6362946504056242), IntNum (17), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7)] (339)
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 [IntNum (3), DoubleNum (10.7), DoubleNum (10.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (2), DoubleNum ((-14.182301239639925)), IntNum (0)] (298)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 [IntNum (0), IntNum (0), IntNum ((-3)), IntNum (0), IntNum ((-1)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6)] (25)
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 [IntNum (21), IntNum (15), IntNum (4), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (2), IntNum (12), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1770)
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 [IntNum ((-4)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum ((-29)), DoubleNum (10.836770442711284)] (0)
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-28))] (1035)
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 [DoubleNum (2.5), DoubleNum (3.7), DoubleNum (2.14036723477313), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-15))] (1035)
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-29)), DoubleNum (8.3)] (25)
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (2.5221867302663594), IntNum ((-16)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (24), IntNum ((-5))] (699)
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 [IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (0.5), DoubleNum ((-5.6))] (0)
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-9.652220770073031)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-2)), IntNum ((-29))] (986)
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), IntNum (26)] (1035)
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 [IntNum (17), IntNum (13), IntNum ((-11)), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-5.6)), IntNum (13)] (627)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), IntNum (21)] (1301)
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 [IntNum (12), IntNum (3), IntNum (5), IntNum (0), IntNum (7), IntNum (3), IntNum (9), IntNum (15), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1788)
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 [IntNum (1), IntNum ((-1)), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19)] (1321)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3)] (0)
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-4)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum ((-1))] (0)
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum (9), IntNum ((-28)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-10)), DoubleNum (8.3)] (106)
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 [IntNum (0), IntNum (6), IntNum (0), IntNum (0), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6)] (25)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-1)), IntNum ((-9)), IntNum (1), IntNum (0)] (92)
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), IntNum (19), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (12), DoubleNum (6.699182334173166), IntNum (21), DoubleNum (16.5), IntNum (12)] (1221)
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum (3), IntNum ((-18)), IntNum ((-2)), IntNum (8), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum ((-9))] (100)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 [IntNum (7), IntNum (1), IntNum (3), IntNum (5), IntNum (17), IntNum (9), IntNum (11), IntNum (13), IntNum ((-15)), IntNum (17), IntNum (19), IntNum (17)] (1683)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17)] (969)
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum (10.7), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum (10.5)] (410)
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 [DoubleNum (10.7), DoubleNum (9.70702024063259), DoubleNum (10.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2), IntNum (2), DoubleNum ((-14.182301239639925)), IntNum (0)] (289)
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 [IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19), IntNum (1)] (1331)
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.5728382045605218), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (8)] (860)
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (2.5221867302663594), IntNum ((-16)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5), IntNum (25), IntNum ((-5))] (1324)
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 [IntNum (0), IntNum (24), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (25)
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (4), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19)] (1080)
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 [IntNum (17), IntNum (1), IntNum (3), IntNum (0), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18)] (1233)
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (1.25), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), DoubleNum ((-3.7))] (290)
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11)), IntNum ((-13))] (290)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 [DoubleNum ((-11.122111967328042)), DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 [DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), IntNum (24), IntNum (25), DoubleNum (4.98), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), IntNum ((-28)), DoubleNum (21.9), IntNum ((-14)), DoubleNum (21.9)] (1060)
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (4.98), IntNum ((-4)), IntNum (17), IntNum (5), IntNum (6), IntNum (16), DoubleNum (16.5), DoubleNum (8.3), IntNum (0)] (314)
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), DoubleNum (0.6362946504056242)] (986)
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0)] (0)
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 [IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (8), IntNum (11), IntNum (13), IntNum (17), IntNum (19)] (1023)
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 [IntNum (17), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), IntNum (11), IntNum ((-3)), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (22.037906984126526), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), IntNum (21), IntNum ((-13))] (1590)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (10), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (19), IntNum (19), IntNum (10)] (2155)
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 [IntNum (12), IntNum (10), IntNum (1), IntNum (13), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (13)] (1434)
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 [IntNum (2), IntNum ((-21)), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum (21), DoubleNum (22.5), IntNum (21), DoubleNum (16.5), IntNum (8), IntNum (2)] (1301)
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 [IntNum (0), IntNum ((-3)), IntNum (0), IntNum ((-1)), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6)] (25)
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28))] (1035)
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 [IntNum (21), IntNum (15), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum ((-28)), IntNum (11), IntNum ((-10)), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1986)
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 [DoubleNum (2.5), DoubleNum (3.7), DoubleNum (2.14036723477313), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum (2.8693365079994013), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-16))] (1035)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 [IntNum (1), IntNum ((-15)), IntNum (16), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), DoubleNum (0.5), IntNum (7)] (99)
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 [IntNum (1), IntNum (3), IntNum (6), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (7), IntNum (11)] (1114)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 [IntNum (2), IntNum ((-15)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7)] (98)
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), IntNum (19), IntNum ((-14))] (1396)
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum ((-15)), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.90190053829884), IntNum (21)] (1301)
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 [IntNum (7), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum ((-15)), IntNum (17), IntNum (19), IntNum (17)] (1442)
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 [DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-5.5)), DoubleNum (4.941277999379585), DoubleNum (2.5), DoubleNum (2.5)] (0)
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 [IntNum (0), IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-1)), IntNum ((-9)), IntNum (1), IntNum (0)] (92)
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-4)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28))] (1035)
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 [IntNum (13), IntNum (10), IntNum (3), IntNum (5), IntNum (7), IntNum (11), IntNum (13), IntNum (14), IntNum (17), IntNum (14), IntNum (19)] (1192)
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (7)] (1084)
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5), IntNum ((-5))] (1060)
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 [IntNum (0), IntNum (1), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), IntNum ((-13)), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum ((-3))] (26)
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 [IntNum (21), IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (2), IntNum (13), IntNum (17), IntNum (13)] (1578)
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 [IntNum (12), IntNum (1), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (21), IntNum (19), IntNum (11)] (1379)
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 [IntNum (1), IntNum (3), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), DoubleNum (15.059792296821433), IntNum (9), IntNum ((-9)), IntNum (1)] (92)
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (9.9), IntNum (7), IntNum ((-7))] (50)
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum (4), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), IntNum (0)] (25)
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (0), DoubleNum (7.5)] (25)
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-31.65305994277872)), IntNum (24), IntNum (25), IntNum (6), IntNum ((-28)), IntNum (5)] (1060)
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 [IntNum (1), IntNum (3), IntNum (6), IntNum ((-29)), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (7), IntNum (11)] (1114)
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum ((-21)), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21)] (1301)
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-28)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-10)), DoubleNum (8.3)] (25)
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (10), IntNum ((-9)), IntNum (0), IntNum (2), DoubleNum (6.081421766136399)] (10)
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 [DoubleNum (1.25), DoubleNum (2.5), DoubleNum (3.5639643956938984), DoubleNum ((-5.5))] (0)
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 [IntNum ((-18)), IntNum ((-3)), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5), IntNum (7), DoubleNum (10.836770442711284)] (49)
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum ((-16)), IntNum (6), DoubleNum (7.5), DoubleNum (0.5), IntNum ((-3))] (0)
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6), IntNum (0)] (25)
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-10.364742151078504)), IntNum (25), DoubleNum ((-10.364742151078504)), DoubleNum (10.7)] (625)
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 [DoubleNum (10.81233619902244), IntNum (1), IntNum (3), DoubleNum (9.1), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum (18), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum (2), DoubleNum (6.699182334173166), IntNum (9)] (172)
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (8), DoubleNum (3.7), DoubleNum (10.5)] (1035)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 [IntNum (2), IntNum (3), DoubleNum (2.968032886251095), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum (2.5), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (8.3), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (21), IntNum ((-20))] (1301)
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 [IntNum (21), IntNum (15), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum ((-28)), IntNum (11), IntNum ((-10)), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13), IntNum (7), IntNum (17)] (2324)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 [IntNum (17), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (12), IntNum (0)] (1203)
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (24), IntNum (7), IntNum ((-4)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (23), IntNum (25), IntNum (26), IntNum ((-28)), IntNum ((-29)), IntNum (19)] (1925)
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 [DoubleNum (10.7), DoubleNum ((-15.882233515109174)), IntNum (17), IntNum (2), IntNum (2), IntNum (0), IntNum ((-21)), IntNum (2)] (289)
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (13), IntNum ((-4)), IntNum (17), IntNum (19), IntNum (19)] (1345)
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 [IntNum (11), IntNum (12), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (121)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 [IntNum (0), IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6)] (26)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 [IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (15), IntNum (17), IntNum (19), IntNum (0), IntNum (13)] (1329)
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (12), DoubleNum (6.699182334173166), IntNum (21), DoubleNum (16.5), IntNum (12), DoubleNum (6.699182334173166)] (860)
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 [IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum ((-17)), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19), IntNum (3)] (1339)
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-4)), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-12)), IntNum ((-4)), IntNum (5), IntNum ((-4)), DoubleNum (7.5), IntNum ((-4)), IntNum ((-3)), DoubleNum (7.5)] (25)
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 [IntNum (1), IntNum ((-1)), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (18), IntNum (19), IntNum (5)] (1346)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 [IntNum (1), IntNum (3), DoubleNum (11.361205730129923), IntNum (2), IntNum ((-3)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-9))] (10)
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum ((-4)), IntNum (9), IntNum ((-9)), DoubleNum (6.699182334173166), IntNum (2)] (91)
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum ((-3)), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 [IntNum (2), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.4972309340547183), IntNum (12), IntNum (7), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (12), IntNum (3)] (909)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (7.791719660194293), IntNum (0), IntNum (0)] (25)
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 [DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (0)] (914)
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 [IntNum ((-4)), DoubleNum (2.5), DoubleNum (7.791719660194293), IntNum ((-20)), DoubleNum (0.5), IntNum ((-29)), DoubleNum (10.836770442711284)] (0)
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 [IntNum (15), IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (1), IntNum (19)] (1916)
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 [DoubleNum ((-11.122111967328042)), DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (6), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5)] (1060)
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 [IntNum (1), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum (16), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum ((-0.28556197592491217)), DoubleNum (9.9), IntNum ((-20)), DoubleNum (0.5728382045605218)] (50)
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 [IntNum ((-4)), DoubleNum (2.5), DoubleNum (7.791719660194293), IntNum ((-20)), DoubleNum ((-3.7)), IntNum ((-29)), DoubleNum (10.836770442711284), DoubleNum (0.5)] (0)
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-4)), IntNum ((-28)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-1)), DoubleNum (8.3)] (25)
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), DoubleNum (10.5), IntNum ((-11)), IntNum ((-28)), DoubleNum ((-15.3)), IntNum ((-17)), IntNum (19), DoubleNum (17.92945384873627), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), DoubleNum (10.5)] (361)
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (4.98), IntNum ((-4)), IntNum (17), IntNum (6), IntNum (6), IntNum (16), DoubleNum (16.5), DoubleNum (8.3), IntNum (0)] (289)
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 [IntNum (1), IntNum ((-3)), DoubleNum (1.9744036171913348), DoubleNum (2.5), IntNum ((-20)), DoubleNum (0.5728382045605218), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-20)), DoubleNum (9.9), DoubleNum (2.5)] (50)
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 [DoubleNum (3.7), IntNum ((-5)), IntNum ((-29)), IntNum (7), DoubleNum ((-23.973108943994585)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), DoubleNum (3.7), DoubleNum (10.5), IntNum ((-5)), IntNum (19)] (771)
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 [IntNum (0), IntNum (6), IntNum (0), IntNum (0), IntNum (6), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (10.734885794872278), IntNum (6), DoubleNum (10.734885794872278)] (25)
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 [IntNum (17), DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (25), IntNum (0), DoubleNum ((-15.2))] (1203)
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 [IntNum (7), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum ((-20)), IntNum (13), IntNum ((-15)), IntNum (17), IntNum (19), IntNum (17)] (1321)
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 [IntNum (0), IntNum (0), IntNum (1), IntNum (0), IntNum ((-2)), IntNum ((-3)), DoubleNum (9.42570364349231), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), IntNum (6), DoubleNum (8.342295356475393), DoubleNum (7.5)] (26)
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1281)
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 [IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum (6), IntNum (0)] (25)
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 [IntNum (1), IntNum (3), IntNum (18), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), IntNum (9), IntNum ((-9)), IntNum ((-9))] (91)
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 [IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-4)), IntNum ((-28)), IntNum (5), IntNum (6), DoubleNum (7.5), IntNum ((-1)), DoubleNum (8.3), IntNum (0)] (25)
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (8.944995751091522), IntNum ((-4)), IntNum (9), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum (20.2)] (1035)
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 [IntNum (0), IntNum (1), IntNum (3), IntNum (0), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (1), IntNum (17), IntNum (18), IntNum ((-3))] (745)
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum (8), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), DoubleNum (0.5728382045605218), IntNum (12), IntNum ((-13)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-14)), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 [IntNum (1), IntNum (3), IntNum (2), DoubleNum (6.699182334173166), IntNum (0), IntNum (4), IntNum ((-2)), DoubleNum (4.5), DoubleNum (8.944995751091522), IntNum (9), IntNum (0), IntNum (2), DoubleNum (6.699182334173166)] (91)
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (4.941277999379585), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (22.220999649203225), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum (5), DoubleNum (2.5)] (1060)
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 [IntNum (1), IntNum ((-3)), IntNum ((-20)), DoubleNum (0.5), DoubleNum (9.9)] (1)
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 [IntNum ((-1)), IntNum (0), IntNum (0), IntNum (0), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), IntNum ((-29)), DoubleNum (8.3), IntNum (0)] (25)
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 [IntNum (3), IntNum (0), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (3.578420498601563), DoubleNum (8.3), IntNum (0), IntNum (0), IntNum ((-29))] (34)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 [IntNum ((-29)), DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), IntNum (24), IntNum ((-20)), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum ((-10)), IntNum (24), IntNum (25), IntNum ((-9)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum (24), IntNum (19), IntNum ((-11))] (1396)
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 [IntNum (12), IntNum (10), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (10)] (1105)
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (0.6362946504056242), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-40.96916340011073)), IntNum ((-28)), IntNum ((-29))] (986)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 [IntNum (12), IntNum (10), IntNum (1), IntNum (13), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (24), IntNum (17), IntNum (19), IntNum (13)] (1265)
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 [DoubleNum (2.5), DoubleNum (3.7), IntNum (7), DoubleNum (10.5), DoubleNum (23.54893364652937), IntNum ((-11)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), DoubleNum (20.2)] (1035)
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 [IntNum (12), DoubleNum ((-3.7)), IntNum (14), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-5.6)), IntNum (12)] (0)
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 [IntNum (3), IntNum (5), IntNum (7), IntNum (0), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum ((-1)), IntNum (17), IntNum (2), IntNum (19), IntNum (9)] (1410)
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 [IntNum (2), IntNum (4), IntNum (6), IntNum (8), IntNum (10), IntNum (12)] (0)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 [IntNum (0)] (0)
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 [IntNum ((-1)), IntNum ((-3)), IntNum ((-5)), IntNum ((-7))] (0)
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 [DoubleNum (0.5), DoubleNum (1.5), DoubleNum (2.5), DoubleNum (3.5)] (0)
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 [IntNum (4), IntNum (8), IntNum (12), IntNum (16)] (0)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 [IntNum ((-1)), IntNum (0), IntNum (1), IntNum (2)] (1)
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 [IntNum (1), IntNum (3), IntNum (5), IntNum (7)] (84)
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 [IntNum (99999)] (9999800001)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 [IntNum (88888)] (0)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 [IntNum (1), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9)] (51)
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-14)), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum (2), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-14)), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 [IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (90)
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (731)
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (860)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7))] (860)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (10.5), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17)] (800)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (10.5), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (2.206800561418771), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-18))] (986)
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1555)
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7)] (99)
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (121)
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (851)
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (5)] (1355)
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1906)
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 [IntNum (1), IntNum (3), IntNum (2), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum (19)] (452)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (15), IntNum (14), IntNum (17), IntNum (19), IntNum (15)] (1434)
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (15), IntNum (11), IntNum (13), IntNum (15), IntNum (17)] (1194)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (860)
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (2)] (289)
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), IntNum ((-13)), DoubleNum ((-5.6))] (290)
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), IntNum ((-12)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (2.5)] (290)
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-5))] (1035)
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (860)
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 [IntNum (1), IntNum (3), IntNum (16), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (5)] (1355)
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17), IntNum (15)] (1025)
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (10), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1825)
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (7.8)] (91)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (2), IntNum (0), DoubleNum ((-15.2))] (289)
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (15), IntNum (7), DoubleNum (9.9), IntNum (7), DoubleNum (0.5)] (324)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (6)] (860)
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (6), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-5))] (986)
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (20.2), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (562)
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 [IntNum (1), IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (0.5), IntNum (7), IntNum (7), DoubleNum (8.3), DoubleNum (9.9)] (100)
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (12), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (674)
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 [IntNum (11), IntNum (12), IntNum (6), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 [IntNum ((-13)), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6))] (169)
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (2.5)] (290)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 [IntNum (11), IntNum (12), IntNum (6), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (7), DoubleNum (9.9), IntNum ((-5))] (50)
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-20)), IntNum ((-12)), IntNum ((-13)), DoubleNum (6.151118598868697), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (11)] (242)
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 [IntNum ((-2)), DoubleNum ((-25.57437550460835)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum ((-3.7)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-15)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 [DoubleNum (10.7), DoubleNum ((-13.76813776755044)), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17)] (289)
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (7), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (2.5)] (50)
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 [IntNum (11), IntNum (21), IntNum (13), IntNum (8), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (10.7), DoubleNum ((-5.6)), IntNum ((-11))] (731)
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 [IntNum (1), IntNum (3), IntNum (2), IntNum (2), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum (19), IntNum ((-2))] (452)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (0), DoubleNum ((-15.2))] (289)
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7)] (99)
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 [IntNum (1), IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (1.810842044222636), IntNum ((-29)), IntNum ((-5)), DoubleNum (0.5), IntNum (7), IntNum (7), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-29))] (100)
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7), IntNum (1)] (100)
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (2.5), DoubleNum (2.5)] (2)
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum ((-5.7603349349600625)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum ((-7))] (860)
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum (19)] (1330)
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 [IntNum (11), IntNum (12), IntNum (0), IntNum ((-12)), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 [IntNum (11), IntNum (12), IntNum (13), DoubleNum (6.155344945827703), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-12))] (290)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 [IntNum (1), IntNum (2), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17)] (791)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (16), IntNum (0), DoubleNum ((-15.2))] (289)
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (21.9), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), DoubleNum (22.5)] (860)
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19)] (1105)
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (7.8), IntNum ((-9))] (91)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum ((-3.7))] (121)
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (15), IntNum (14), IntNum (17), IntNum (19), IntNum (15), IntNum (19)] (1795)
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum (7), IntNum (1), IntNum (1)] (101)
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), DoubleNum (4.5), IntNum (6), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-5)), IntNum ((-15))] (986)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 [IntNum (1), IntNum ((-3)), IntNum ((-7)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), DoubleNum (0.5)] (50)
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17), IntNum (5)] (825)
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 [IntNum (11), IntNum (12), DoubleNum (12.789370684596095), IntNum (12), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum (8), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), DoubleNum ((-23.50074373671861)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (674)
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 [IntNum (1), IntNum (3), IntNum (5), IntNum (8), IntNum (7), IntNum (9), IntNum (13), IntNum (15), IntNum (14), IntNum (17), IntNum (19), IntNum (15)] (1434)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (16.8730635439027), DoubleNum ((-5.6))] (290)
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-1)), IntNum ((-11)), IntNum (7), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (339)
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (290)
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 [IntNum (1), DoubleNum (2.5), IntNum ((-5)), DoubleNum (20.2), IntNum (7), DoubleNum (9.9)] (50)
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 [IntNum (1), DoubleNum (2.5), IntNum ((-5)), DoubleNum (20.2), DoubleNum (9.9)] (1)
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (20.2), DoubleNum (2.5), DoubleNum (2.5)] (2)
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 [IntNum (11), IntNum (18), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 [IntNum (1), IntNum ((-3)), DoubleNum ((-12.8)), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (2.5), DoubleNum (2.5), IntNum (1)] (3)
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-3))] (50)
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (739)
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (121)
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (7), DoubleNum (12.212849163536172), IntNum ((-5))] (50)
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (290)
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), DoubleNum (10.769195595573965), IntNum (17), IntNum (2)] (289)
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 [DoubleNum (4.98), DoubleNum (1.25), DoubleNum (2.5), DoubleNum (3.75), DoubleNum ((-3.7))] (0)
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.221265044605552)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (9), IntNum (25), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19)] (1987)
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 [IntNum (1), IntNum (12), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17)] (791)
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum ((-5.7603349349600625)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (6), IntNum ((-7))] (860)
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), IntNum ((-20)), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (428)
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 [DoubleNum (2.5), IntNum (9), DoubleNum (3.7), DoubleNum ((-23.50074373671861)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), IntNum ((-17)), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-28))] (755)
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (15), IntNum (11), IntNum (14), IntNum (15), IntNum (17)] (1025)
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (19)] (1617)
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum ((-2))] (1035)
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 [IntNum (2), IntNum ((-12)), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (18)] (851)
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum (4.3534083434836495), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum ((-2))] (1035)
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 [DoubleNum (4.5), IntNum (8), IntNum (26), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), DoubleNum (16.5)] (562)
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13))] (290)
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 [DoubleNum (3.7), IntNum ((-5)), DoubleNum ((-23.50074373671861)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (674)
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum (19), IntNum (9)] (1411)
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (4.9981823539009556), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), IntNum ((-13)), IntNum ((-12))] (290)
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 [IntNum (11), DoubleNum (4.5), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-15.3)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13))] (290)
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 [IntNum (2), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (18.350475735262307), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (851)
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (2.5319226863928144), DoubleNum (0.5), IntNum (7), IntNum (7), DoubleNum (8.3), DoubleNum (9.9)] (99)
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 [IntNum (1), IntNum (3), IntNum (8), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (15), IntNum (14), IntNum (17), IntNum (19), IntNum (15), IntNum (19)] (1795)
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 [IntNum (0), DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), DoubleNum (10.5), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (10.5), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (2.206800561418771), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-18))] (986)
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 [IntNum (1), IntNum ((-12)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (15), IntNum (7), DoubleNum (12.789370684596095), IntNum (8), DoubleNum (0.5)] (275)
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (4.98), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (860)
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum ((-3.7))] (121)
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (19), IntNum (15)] (1842)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 [DoubleNum (10.7), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum ((-3)), IntNum ((-5))] (1)
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 [IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (739)
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (3.389086184540945), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (12)] (121)
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 [IntNum (11), IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum ((-7)), DoubleNum (19.2), IntNum ((-20)), IntNum ((-12)), DoubleNum (22.5)] (410)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-10.5)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13))] (290)
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-1)), IntNum ((-11)), IntNum (7), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (7), IntNum (7)] (437)
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (3), IntNum (15), IntNum (14), IntNum (15), IntNum (19), IntNum (13)] (1323)
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 [DoubleNum ((-13.76813776755044)), DoubleNum (10.769195595573965), DoubleNum ((-15.2)), IntNum (17)] (289)
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (7), IntNum (3), IntNum (15), IntNum (14), IntNum (15), IntNum (19), IntNum (13)] (1372)
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (13), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum (19), IntNum (9)] (1499)
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (16.5), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (2.5319226863928144), DoubleNum (0.5), IntNum (7), IntNum (24), IntNum (7), DoubleNum (8.3)] (99)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (4.9981823539009556), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), IntNum ((-13)), IntNum (12)] (290)
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98), IntNum ((-12))] (121)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (15), IntNum (7), DoubleNum (9.9), IntNum (14), IntNum (7), DoubleNum (0.5), IntNum (1)] (325)
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (15), IntNum (17)] (679)
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 [IntNum (1), IntNum (0), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum ((-18)), IntNum (0), DoubleNum (22.5), IntNum (9), IntNum ((-9)), DoubleNum (7.8), IntNum ((-9))] (82)
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.6189650044754096), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (121)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (121)
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 [IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (0)
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 [IntNum (11), IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-13)), DoubleNum (10.5), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum ((-5.7603349349600625)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), IntNum (9), DoubleNum (22.5), IntNum ((-7)), IntNum ((-7))] (941)
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (8.3), DoubleNum ((-5.6))] (121)
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), DoubleNum (16.8730635439027), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (16.8730635439027)] (290)
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 [IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (17)] (1028)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 [IntNum (11), IntNum (12), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), IntNum (7), DoubleNum (9.9), IntNum (7)] (99)
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 [IntNum ((-2)), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-40.42942153118499)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum ((-16))] (1035)
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-1)), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (7), IntNum (7)] (388)
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum (8), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-12)), DoubleNum ((-5.6))] (290)
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-16)), DoubleNum (21.9), IntNum ((-29))] (674)
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 [IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum ((-3.7))] (0)
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), IntNum (20), DoubleNum (20.2), DoubleNum (21.9), IntNum (25), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-18)), IntNum ((-29)), IntNum ((-5))] (1660)
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 [IntNum (2), IntNum ((-12)), IntNum (24), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (18)] (851)
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29)), IntNum (24)] (1035)
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 [IntNum (2), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (18.350475735262307), IntNum (21), DoubleNum (22.5), IntNum ((-7))] (851)
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum ((-21)), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (851)
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-1)), IntNum ((-9))] (91)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (7), IntNum (3), IntNum (15), IntNum (9), IntNum (14), IntNum (15), IntNum (19), IntNum (13)] (1453)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 [IntNum ((-2)), IntNum ((-5)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (16.5), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (2.5319226863928144), DoubleNum (0.5), IntNum (7), IntNum (24), IntNum (7), DoubleNum (8.3), IntNum ((-5))] (99)
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (5.170954487059516), IntNum ((-9))] (91)
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-10.5)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), IntNum ((-12))] (290)
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 [IntNum (1), IntNum ((-3)), DoubleNum ((-12.8)), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (2.5), DoubleNum (2.5), IntNum (1), DoubleNum (4.3534083434836495), IntNum (1)] (4)
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (12)] (121)
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 [IntNum (1), IntNum (3), IntNum (2), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), DoubleNum ((-27.5)), IntNum (19), IntNum (9)] (533)
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), DoubleNum ((-0.34098815114353487)), IntNum (7), DoubleNum (9.9), IntNum (7), IntNum (1)] (100)
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (3.389086184540945), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (21), DoubleNum ((-5.6)), IntNum (12)] (562)
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (5.008665487009396), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (6), IntNum ((-7))] (860)
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (18), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (20), DoubleNum (20.2), DoubleNum (21.9), IntNum (25), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-18)), IntNum ((-29)), IntNum ((-5))] (1299)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 [DoubleNum (10.795901326035837), IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (7), DoubleNum (9.9), IntNum ((-3)), DoubleNum (9.9)] (50)
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-8)), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (5.170954487059516), IntNum ((-9)), IntNum ((-2))] (91)
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 [IntNum (0), IntNum ((-3)), DoubleNum (2.5), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (2.5319226863928144), DoubleNum (0.5), IntNum (7), IntNum (8), DoubleNum (8.3), DoubleNum (9.9)] (49)
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-4.491223031622146)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 [IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-12)), IntNum ((-14)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (0)
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-18)), DoubleNum ((-5.444953180705854)), IntNum (3), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), IntNum ((-13)), DoubleNum ((-5.6))] (299)
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-4)), DoubleNum (10.5), IntNum ((-3)), IntNum ((-5))] (1)
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 [IntNum (11), IntNum (12), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (1), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (732)
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 [IntNum (12), IntNum (13), IntNum ((-8)), IntNum ((-13)), DoubleNum ((-6.041764742998405)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (169)
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), IntNum (12), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (731)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 [IntNum (1), IntNum (3), IntNum (7), IntNum (9), IntNum (11), IntNum (15), IntNum (17), IntNum (15)] (1000)
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 [IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-4.491223031622146)), IntNum ((-10)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 [IntNum (11), IntNum (12), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (3.389086184540945), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (21), DoubleNum ((-5.6)), IntNum (12)] (562)
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum (5), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-1)), IntNum ((-9))] (116)
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 [IntNum (11), DoubleNum (12.789370684596095), IntNum (12), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.444953180705854))] (121)
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum ((-5.7603349349600625)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), IntNum (9), DoubleNum (22.5), IntNum ((-7)), IntNum ((-7)), IntNum ((-13))] (941)
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-10)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-17)), IntNum (26)] (1035)
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (21), IntNum (17), DoubleNum ((-14.5)), IntNum (16), IntNum (0), IntNum (0), DoubleNum ((-5.6)), DoubleNum ((-15.2))] (730)
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-14)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (11)] (852)
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum (11), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-13)), DoubleNum (4.98)] (242)
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (7), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29)), IntNum (24)] (1084)
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum ((-15)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-2)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum (5), DoubleNum (4.5), DoubleNum (7.8), IntNum ((-3)), IntNum ((-1)), IntNum ((-9))] (35)
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 [IntNum ((-14)), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-4.491223031622146)), DoubleNum (4.98), DoubleNum ((-5.6))] (169)
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 [IntNum (1), IntNum (3), IntNum ((-3)), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (7.8), IntNum ((-10))] (91)
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum (26)] (1035)
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 [IntNum (11), IntNum (12), IntNum (6), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), IntNum ((-12)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (290)
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 [IntNum (1), IntNum (5), IntNum (7), IntNum (13), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum (19), IntNum (9), IntNum (13)] (1659)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (12), IntNum (2), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (2), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum ((-10)), IntNum (7), DoubleNum (9.9), IntNum (7), DoubleNum (0.5)] (99)
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-1)), IntNum ((-11)), IntNum (7), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (7), IntNum (7)] (437)
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 [IntNum (11), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (1), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (732)
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), DoubleNum ((-25.57437550460835)), IntNum ((-20)), DoubleNum (12.73484605624031), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (6), IntNum ((-7))] (860)
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-20)), IntNum ((-13)), DoubleNum (6.151118598868697), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-11))] (290)
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 [IntNum (1), IntNum (3), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), IntNum (9), IntNum ((-8))] (91)
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), DoubleNum (10.5), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1035)
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 [DoubleNum (10.7), DoubleNum (18.126384464325714), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (2), IntNum (0), DoubleNum ((-15.2))] (289)
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 [IntNum (11), IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-13)), DoubleNum (10.5), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 [IntNum (3), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (739)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 [IntNum ((-13)), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6))] (169)
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (5.672044621585341), DoubleNum (7.8), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 [IntNum (11), IntNum (12), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (731)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (11), DoubleNum (2.5)] (242)
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 [IntNum (1), IntNum (1), IntNum (0), IntNum (0), IntNum (1), IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum (0)] (3)
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 [IntNum (11), IntNum (12), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.6189650044754096), DoubleNum (4.156084318843158), DoubleNum ((-3.7)), DoubleNum (3.7246169042982054), DoubleNum ((-5.6)), DoubleNum (4.98)] (121)
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 [IntNum (11), DoubleNum (4.5), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-11)), IntNum ((-13)), DoubleNum ((-15.3)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), DoubleNum (4.5), IntNum ((-13))] (290)
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (7), IntNum (3), IntNum (15), IntNum (9), IntNum (14), IntNum (15), IntNum (20), IntNum (13)] (1092)
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-10.5)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), DoubleNum ((-5.6))] (290)
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 [DoubleNum (10.7), IntNum (20), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (0), DoubleNum ((-15.2))] (289)
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (4.98), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum ((-19.929636667110636)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (860)
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 [IntNum (1), IntNum ((-3)), DoubleNum ((-12.8)), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), DoubleNum (2.5), DoubleNum (2.5), IntNum (1), DoubleNum (4.3534083434836495), IntNum (1)] (4)
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 [IntNum (1), DoubleNum (2.5), IntNum ((-5)), DoubleNum (20.2), DoubleNum (20.75271395309502), DoubleNum (9.9)] (1)
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17), IntNum (19), IntNum (1)] (1106)
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (11), IntNum (17), IntNum (19), IntNum (11)] (1347)
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (11), IntNum (11)] (532)
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 [IntNum (19), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6)] (1100)
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (19), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum (19.2), IntNum ((-14)), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (1221)
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 [IntNum (6), DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 [IntNum ((-2)), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-40.42942153118499)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum ((-16))] (674)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum (4.3534083434836495), IntNum ((-14)), IntNum (12), IntNum ((-18)), IntNum (19), DoubleNum ((-12.8)), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum ((-2))] (1035)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-5)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (11), DoubleNum (2.5)] (242)
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 [IntNum ((-2)), IntNum (21), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum ((-10)), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-17)), IntNum (26)] (1476)
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 [IntNum (11), IntNum (12), IntNum (16), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (290)
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 [IntNum (11), IntNum (12), IntNum (14), IntNum (13), IntNum (16), IntNum ((-13)), DoubleNum (10.5), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-3.583135907529582)), DoubleNum ((-5.6)), IntNum (14)] (290)
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), DoubleNum (0.8323171393377669), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (2.5319226863928144), DoubleNum (0.5), IntNum (7), IntNum (7), DoubleNum (8.3), DoubleNum (9.9)] (99)
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-10.5)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), IntNum ((-12)), IntNum ((-12))] (290)
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 [IntNum (1), IntNum (1), IntNum ((-3)), DoubleNum ((-15.3)), DoubleNum (1.810842044222636), IntNum ((-5)), DoubleNum (0.5), IntNum (7), IntNum (7), DoubleNum (8.3), DoubleNum ((-3.583135907529582))] (100)
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum ((-3.7))] (121)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (860)
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 [IntNum (11), DoubleNum ((-40.42942153118499)), IntNum (12), DoubleNum (12.789370684596095), IntNum (12), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 [IntNum (1), IntNum (3), IntNum ((-13)), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1530)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 [IntNum (0), DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), DoubleNum (10.5), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum (10.5), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (2.206800561418771), IntNum ((-28)), DoubleNum (19.2), IntNum ((-28)), IntNum ((-29)), IntNum ((-28)), IntNum ((-18))] (986)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 [IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (17), IntNum ((-7))] (1028)
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 [IntNum (3), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum ((-5)), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (21)] (1180)
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 [IntNum (1), IntNum (3), IntNum (7), IntNum (10), IntNum (13), IntNum (7), IntNum ((-14)), IntNum (3), IntNum (15), IntNum (9), IntNum (14), IntNum (15), IntNum (19), IntNum (13)] (1347)
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 [IntNum (11), IntNum (12), IntNum ((-9)), IntNum (26), IntNum ((-13)), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum ((-3.7))] (121)
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (17)] (744)
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 [IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-12)), IntNum ((-14)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (0)
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 [IntNum (11), IntNum (12), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.6189650044754096), DoubleNum (4.156084318843158), DoubleNum ((-3.7)), DoubleNum (3.7246169042982054), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (3.7246169042982054)] (121)
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (4.9981823539009556), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), DoubleNum ((-3.59589136076449)), IntNum ((-13)), IntNum ((-12))] (290)
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (7), IntNum (3), IntNum (15), IntNum (9), IntNum (14), IntNum (19), IntNum (13)] (1228)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (3.7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum (9), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1116)
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 [IntNum (11), IntNum (12), IntNum (21), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (4.98)] (731)
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 [IntNum (1), IntNum ((-3)), DoubleNum ((-12.8)), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.173192029810098), DoubleNum (9.9), IntNum ((-5)), DoubleNum (2.5), DoubleNum (2.5), IntNum (1)] (3)
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum ((-10)), IntNum ((-7)), IntNum (8), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (860)
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 [DoubleNum ((-13.76813776755044)), DoubleNum (10.769195595573965), DoubleNum ((-15.2)), IntNum (17), IntNum (18)] (289)
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 [IntNum (1), IntNum (3), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.5), IntNum (14), IntNum (9), IntNum ((-9))] (91)
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 [IntNum (1), IntNum (3), IntNum (2), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), DoubleNum ((-27.5)), IntNum (19), DoubleNum ((-25.57437550460835)), IntNum (9)] (533)
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 [IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), IntNum (15), DoubleNum ((-4.6344929368550885)), DoubleNum (4.98), DoubleNum ((-5.6))] (225)
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), DoubleNum ((-14.5)), IntNum ((-7)), IntNum (8), DoubleNum (21.63633519199636), DoubleNum (21.9), DoubleNum ((-10.5)), IntNum (2), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), DoubleNum (22.5)] (739)
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum ((-12)), IntNum ((-5)), IntNum ((-13)), DoubleNum (4.156084318843158), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (11), DoubleNum (2.5)] (242)
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (19)] (1396)
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), DoubleNum (20.2), IntNum ((-29))] (1035)
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 [IntNum (0), IntNum (1), IntNum (0), IntNum (0), IntNum ((-1)), IntNum ((-2)), IntNum ((-3)), IntNum ((-4)), IntNum (5), IntNum (6), DoubleNum (7.5), DoubleNum (8.3), DoubleNum (7.5)] (26)
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (5), IntNum (24), IntNum (1)] (1275)
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 [IntNum ((-2)), IntNum ((-4)), DoubleNum (2.5), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 [IntNum (11), DoubleNum (4.5), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-13)), DoubleNum ((-15.3)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), IntNum ((-13))] (290)
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (13), IntNum (3), IntNum (15), IntNum (14), IntNum (19), IntNum (13)] (1098)
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), DoubleNum (2.5), IntNum (12), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (12)] (121)
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (15), IntNum (7), DoubleNum (9.9), IntNum (14), IntNum (7), DoubleNum (0.5), IntNum (1), IntNum (1)] (326)
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 [IntNum (11), IntNum (12), IntNum (13), DoubleNum (6.155344945827703), DoubleNum (9.9), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum ((-12)), DoubleNum (6.155344945827703)] (290)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 [IntNum (11), IntNum (12), IntNum (6), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (4.98), IntNum ((-12)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (13), DoubleNum (4.98)] (459)
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 [DoubleNum ((-6.2258819587343535)), DoubleNum (1.25), DoubleNum ((-5.5))] (0)
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum (6), IntNum ((-12)), IntNum (10), IntNum ((-5)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (8), DoubleNum (2.5), IntNum ((-13))] (121)
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-15))] (1035)
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 [IntNum (11), IntNum (17), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6))] (410)
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum ((-15)), IntNum (18), DoubleNum ((-15.3)), DoubleNum ((-25.729223007661275)), IntNum ((-20)), DoubleNum (12.73484605624031), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (6), IntNum ((-7))] (571)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 [DoubleNum (4.5), DoubleNum (6.155344945827703), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum ((-7)), DoubleNum (19.2), IntNum ((-20)), IntNum ((-12)), DoubleNum (22.5)] (410)
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 [IntNum (11), IntNum (21), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), IntNum (12), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (562)
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 [DoubleNum ((-4.10277947898782)), IntNum (11), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-4.491223031622146)), DoubleNum (4.98), DoubleNum (5.170954487059516), DoubleNum ((-5.6))] (290)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 [IntNum (18), IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (15), IntNum (11), IntNum (13), IntNum (15)] (905)
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 [IntNum (6), DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum (10.795901326035837), IntNum (2), IntNum (0)] (289)
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 [IntNum (1), IntNum ((-12)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (0.5), IntNum (15), IntNum (7), DoubleNum (18.126384464325714), IntNum (8), DoubleNum (0.5)] (275)
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 [IntNum (11), IntNum (12), IntNum ((-14)), IntNum ((-13)), DoubleNum ((-4.85706789926375)), DoubleNum (3.389086184540945), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum (21), DoubleNum ((-5.6)), IntNum (12)] (562)
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 [IntNum (1), IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (7), IntNum ((-7)), DoubleNum (9.9), IntNum ((-5))] (50)
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 [DoubleNum (10.7), DoubleNum ((-13.76813776755044)), DoubleNum ((-5.5)), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17)] (289)
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 [IntNum (11), IntNum (12), IntNum ((-13)), IntNum ((-13)), DoubleNum (2.5), DoubleNum (3.389086184540945), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (12), IntNum (11)] (242)
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 [IntNum (1), IntNum (3), DoubleNum (12.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (4.98), DoubleNum ((-10.5)), IntNum (11), IntNum (13), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum ((-19.929636667110636)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum ((-14.5))] (1030)
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (2.5), DoubleNum (4.98)] (290)
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum ((-16)), IntNum (19)] (1330)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum ((-25.57437550460835)), DoubleNum ((-5.6)), IntNum ((-11))] (121)
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-4.032169929138715)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-18)), DoubleNum (2.5), DoubleNum (4.98)] (290)
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 [IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-12))] (169)
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 [IntNum (1), DoubleNum (2.5), IntNum ((-5)), DoubleNum ((-5.7603349349600625)), IntNum (7), DoubleNum (9.9), DoubleNum (9.9)] (50)
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 [DoubleNum (4.5), IntNum (12), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), IntNum (11), DoubleNum (16.5), IntNum (17), IntNum ((-21)), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum ((-21))] (972)
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (18), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (20), DoubleNum (20.2), DoubleNum ((-10.221265044605552)), DoubleNum (21.9), IntNum (25), DoubleNum ((-23.8)), IntNum (24), DoubleNum (3.389086184540945), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-18)), IntNum ((-29)), IntNum ((-5))] (1299)
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (3.7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum (9), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), DoubleNum (9.9), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1116)
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 [IntNum (11), IntNum (12), IntNum (12), IntNum ((-11)), IntNum (14), DoubleNum (2.4288142571092246), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum ((-3.7))] (121)
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 [IntNum (2), IntNum ((-12)), IntNum (24), DoubleNum (4.5), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum (18), DoubleNum (9.1)] (851)
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (16), IntNum (0), IntNum (0), DoubleNum ((-5.6)), DoubleNum ((-15.2))] (289)
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum ((-10.5)), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), IntNum (20), DoubleNum (20.2), DoubleNum (21.9), IntNum (25), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-18)), IntNum ((-29)), IntNum ((-5))] (1660)
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 [IntNum (11), IntNum (12), IntNum (14), IntNum ((-11)), IntNum ((-13)), DoubleNum (13.562683430177183), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6))] (121)
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 [IntNum (1), IntNum (3), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (11), IntNum (17), IntNum (19), IntNum (11), IntNum (1), IntNum (1)] (1349)
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 [IntNum (1), IntNum (0), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum ((-18)), IntNum (0), DoubleNum (22.5), IntNum (9), IntNum ((-9)), DoubleNum (7.8), IntNum ((-9)), IntNum (9), IntNum ((-2))] (163)
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (7.8), IntNum ((-9))] (91)
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 [IntNum (1), IntNum (3), IntNum (8), IntNum (5), IntNum (7), IntNum (10), IntNum (9), IntNum (13), IntNum (15), IntNum (14), IntNum (17), IntNum (19), IntNum (15), IntNum (19), IntNum (5), IntNum (15)] (2045)
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 [IntNum (1), IntNum (3), IntNum (2), IntNum ((-2)), DoubleNum (4.3534083434836495), IntNum (1), DoubleNum (4.5), DoubleNum (7.8), DoubleNum ((-27.5)), DoubleNum ((-25.57437550460835)), IntNum (9)] (92)
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 [IntNum (2), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (16), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.8730635439027), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (18.350475735262307), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (21)] (1292)
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 [IntNum (1), DoubleNum (0.22835694276033647), IntNum ((-3)), DoubleNum (2.5), DoubleNum (12.789370684596095), IntNum ((-5)), DoubleNum (0.5), IntNum ((-16)), IntNum (14), DoubleNum (9.9), IntNum (7)] (50)
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-19)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-16)), DoubleNum (21.9), IntNum ((-29))] (674)
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), DoubleNum (10.769195595573965), IntNum (17), IntNum (2), IntNum (2)] (289)
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 [IntNum ((-3)), DoubleNum (2.5), IntNum ((-5)), DoubleNum (10.5), IntNum (1), DoubleNum (8.3), DoubleNum (9.9), IntNum ((-5)), DoubleNum (20.2), DoubleNum (2.492435239536683), DoubleNum (2.5), DoubleNum (2.5)] (1)
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), IntNum ((-20)), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5)), IntNum (3)] (437)
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 [IntNum ((-2)), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-17)), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-40.42942153118499)), IntNum ((-29)), IntNum ((-29)), IntNum (26), IntNum ((-16))] (674)
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 [IntNum (1), IntNum (3), IntNum (17), IntNum (5), IntNum (7), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (7)] (1307)
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum (5), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-1)), IntNum ((-9)), DoubleNum (7.8)] (116)
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 [IntNum (2), IntNum (5), IntNum (7), IntNum (12), IntNum (11), IntNum (13), IntNum (15), IntNum (16), IntNum (17), IntNum (19), IntNum (9), IntNum (13)] (1489)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum (2.5), DoubleNum (19.2), IntNum ((-28)), DoubleNum (20.2), IntNum ((-29)), IntNum (24)] (1035)
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 [DoubleNum (3.7), IntNum ((-5)), DoubleNum ((-23.50074373671861)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), DoubleNum (20.2), IntNum (25), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29))] (1299)
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 [IntNum (11), DoubleNum (12.789370684596095), IntNum (12), IntNum ((-11)), IntNum (2), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.444953180705854))] (121)
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), IntNum ((-21)), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (11)] (972)
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 [IntNum ((-12)), IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98)] (290)
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (9), IntNum (11), IntNum (3), IntNum (13), IntNum (15), IntNum (19), IntNum (15)] (1851)
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 [DoubleNum (10.7), DoubleNum ((-13.76813776755044)), DoubleNum ((-5.5)), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum (17)] (578)
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 [IntNum (1), IntNum (10), IntNum (3), IntNum (5), IntNum (25), IntNum (9), IntNum (11), IntNum (3), IntNum (13), IntNum (15), IntNum (19), IntNum (15), IntNum (19)] (2212)
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), DoubleNum ((-14.5)), IntNum (16), DoubleNum ((-15.2))] (289)
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.221265044605552)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-7)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), DoubleNum (2.5), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 [IntNum (1), IntNum (3), IntNum ((-3)), IntNum (0), IntNum ((-3)), IntNum ((-2)), DoubleNum (4.3534083434836495), DoubleNum (4.5), IntNum (0), DoubleNum (7.8), IntNum (9), IntNum ((-9)), IntNum ((-10))] (91)
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 [IntNum (3), IntNum (3), DoubleNum (4.5), IntNum ((-7)), IntNum (8), DoubleNum (5.672044621585341), DoubleNum ((-10.221265044605552)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum ((-15)), DoubleNum (16.5), IntNum (17), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5), IntNum (6), DoubleNum ((-10.5))] (869)
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (28.33716966602801), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 [IntNum (11), IntNum (12), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98)] (121)
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 [IntNum (1), IntNum (1), IntNum (0), IntNum (1), IntNum (0), IntNum (0), IntNum (0), IntNum (0), IntNum (0)] (3)
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 [IntNum (11), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), IntNum ((-13)), DoubleNum (5.139015145161112), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum ((-4.85706789926375)), DoubleNum (4.98), DoubleNum ((-5.6)), IntNum (11), DoubleNum (5.139015145161112)] (242)
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 [IntNum (1), IntNum (3), IntNum (5), IntNum (9), IntNum (11), IntNum (13), IntNum (15), IntNum (17), IntNum (19), IntNum (15)] (1506)
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 [DoubleNum ((-13.76813776755044)), DoubleNum (10.769195595573965), DoubleNum (18.126384464325714), IntNum (17)] (289)
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 [IntNum (11), DoubleNum (4.5), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), DoubleNum ((-15.3)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13)), DoubleNum (4.5), IntNum ((-13))] (290)
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), IntNum ((-13)), DoubleNum (5.911489581635175), DoubleNum ((-5.6))] (290)
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum (21), DoubleNum (22.5), IntNum ((-7)), IntNum (6), IntNum (7), IntNum (6)] (909)
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 [IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (4.98), IntNum ((-13))] (290)
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 [DoubleNum ((-5.783646293028745)), IntNum (11), IntNum (12), IntNum (12), IntNum (13), IntNum ((-12)), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), IntNum ((-11)), DoubleNum (4.98), DoubleNum ((-5.6)), DoubleNum (6.339373449279431), DoubleNum (4.98), DoubleNum (4.98)] (290)
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 [IntNum (1), IntNum (10), IntNum (5), IntNum (2), IntNum (25), IntNum (9), IntNum (11), IntNum (15), IntNum (19)] (1439)
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 [IntNum (2), IntNum (3), DoubleNum (4.5), IntNum (6), IntNum ((-7)), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (11), IntNum (12), DoubleNum ((-13.667941545718316)), IntNum ((-13)), DoubleNum ((-14.5)), DoubleNum (16.5), IntNum (17), IntNum (18), DoubleNum ((-15.3)), IntNum ((-7)), IntNum ((-20)), DoubleNum (12.789370684596095), IntNum ((-14)), IntNum (21), DoubleNum (22.5)] (860)
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 [IntNum (1), IntNum (3), IntNum (17), IntNum (5), IntNum (7), IntNum (11), IntNum (13), IntNum (17), IntNum (6)] (952)
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 [DoubleNum (10.7), DoubleNum (12.5), DoubleNum ((-15.2)), IntNum (17), IntNum ((-1)), DoubleNum ((-14.5)), IntNum (0), DoubleNum ((-15.2)), DoubleNum ((-14.5))] (289)
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26), IntNum (26), IntNum (19)] (1396)
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum (18), IntNum (7), DoubleNum (10.5), DoubleNum ((-12.8)), IntNum ((-15)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (20), DoubleNum (20.2), DoubleNum (21.9), IntNum (25), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum ((-18)), IntNum ((-29)), IntNum ((-5))] (1299)
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 [IntNum (11), IntNum (13), IntNum (14), DoubleNum ((-15.3)), IntNum ((-11)), IntNum ((-13)), DoubleNum (10.5), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-12.8)), DoubleNum (4.98), DoubleNum ((-5.6))] (290)
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 [IntNum (1), IntNum (3), IntNum (2), IntNum (0), IntNum ((-3)), IntNum ((-1)), DoubleNum (4.3534083434836495), DoubleNum (4.5), DoubleNum (7.8), IntNum (9), IntNum ((-9)), DoubleNum (7.8)] (91)
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 [IntNum (11), IntNum (12), IntNum (13), IntNum ((-11)), IntNum ((-13)), IntNum ((-12)), DoubleNum ((-5.444953180705854)), IntNum ((-12)), IntNum ((-13)), DoubleNum (2.5), DoubleNum ((-3.7)), DoubleNum (4.98), DoubleNum (4.98), IntNum ((-13)), DoubleNum (5.911489581635175), DoubleNum ((-5.6)), IntNum (11)] (411)
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 [DoubleNum (4.5), IntNum (6), IntNum (8), DoubleNum (9.1), DoubleNum ((-10.5)), IntNum (12), IntNum (12), IntNum ((-13)), DoubleNum ((-14.5)), IntNum (11), DoubleNum (16.5), IntNum (17), IntNum ((-21)), IntNum (18), DoubleNum (19.2), IntNum ((-20)), IntNum (21), DoubleNum (22.5)] (851)
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 [DoubleNum (2.5), DoubleNum (3.7), IntNum ((-5)), IntNum ((-13)), IntNum (7), DoubleNum (10.5), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), DoubleNum (10.5), IntNum (24), IntNum (6), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (19)] (1396)
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 [IntNum ((-2)), IntNum ((-4)), DoubleNum (3.7), IntNum ((-5)), IntNum (7), IntNum ((-11)), DoubleNum ((-12.8)), IntNum ((-14)), DoubleNum ((-15.3)), IntNum ((-16)), IntNum ((-18)), IntNum (19), DoubleNum (20.2), DoubleNum (21.9), DoubleNum ((-23.8)), IntNum (24), IntNum (25), IntNum (26), DoubleNum ((-27.5)), IntNum ((-28)), IntNum ((-29)), IntNum (26)] (1035)
  putStrLn "ok 1004 HEP_OK_TOKEN"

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
