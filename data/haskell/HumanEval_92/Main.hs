module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Number -> Number -> Number -> Bool -> IO ()
check c x y z expected = do
  let result = anyInt x y z
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (IntNum (2)) (IntNum (3)) (IntNum (1)) True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (FloatNum (2.5)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (FloatNum (1.5)) (IntNum (5)) (FloatNum (3.5)) False
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (IntNum (2)) (IntNum (6)) (IntNum (2)) False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (IntNum (4)) (IntNum (2)) (IntNum (2)) True
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (FloatNum (2.2)) (FloatNum (2.2)) (FloatNum (2.2)) False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (IntNum ((-4))) (IntNum (6)) (IntNum (2)) True
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (IntNum (2)) (IntNum (1)) (IntNum (1)) True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (IntNum (3)) (IntNum (4)) (IntNum (7)) True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (FloatNum (3.0)) (IntNum (4)) (IntNum (7)) False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (IntNum ((-1))) (IntNum (8)) (IntNum (7)) True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (IntNum ((-2))) (IntNum ((-2))) (IntNum ((-4))) True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (IntNum (0)) (IntNum (0)) (IntNum (0)) True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (IntNum (1)) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (IntNum ((-3))) (IntNum ((-4))) (IntNum ((-7))) True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (IntNum (50)) (IntNum ((-20))) (IntNum ((-30))) False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (IntNum ((-5))) (IntNum (10)) (IntNum ((-5))) False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (IntNum (7)) (IntNum (1)) (IntNum (8)) True
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (IntNum ((-2))) (IntNum (5)) (IntNum (7)) True
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (IntNum (4)) (IntNum (5)) (IntNum (9)) True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (IntNum ((-2))) (IntNum ((-1))) (IntNum ((-4))) False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (IntNum ((-5))) (IntNum (8)) (IntNum (10)) False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (IntNum ((-2))) (IntNum (1)) (IntNum (7)) False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (IntNum ((-5))) (IntNum (8)) (IntNum (8)) False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (IntNum (7)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (IntNum (50)) (IntNum ((-19))) (IntNum ((-30))) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (IntNum ((-3))) (IntNum (8)) (IntNum ((-3))) False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (IntNum ((-5))) (IntNum (50)) (IntNum ((-4))) False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (IntNum (8)) (IntNum (7)) (IntNum (8)) False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (IntNum (6)) (IntNum ((-30))) (IntNum (10)) False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (IntNum (6)) (IntNum (10)) (IntNum (6)) False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (IntNum (6)) (IntNum (6)) (IntNum (6)) False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (IntNum ((-3))) (IntNum ((-4))) (IntNum ((-6))) False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (IntNum (6)) (IntNum (7)) (IntNum (7)) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (IntNum ((-3))) (IntNum ((-4))) (IntNum (9)) False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (IntNum ((-5))) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (IntNum (5)) (IntNum ((-4))) (IntNum ((-7))) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (IntNum (8)) (IntNum (10)) (IntNum (6)) False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (IntNum (10)) (IntNum (6)) (IntNum (6)) False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (IntNum ((-20))) (IntNum ((-5))) (IntNum (10)) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (IntNum ((-1))) (IntNum ((-4))) (IntNum ((-7))) False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (IntNum (0)) (IntNum (10)) (IntNum (0)) False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (IntNum (10)) (IntNum (8)) (IntNum ((-19))) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (IntNum ((-1))) (IntNum ((-4))) (IntNum ((-1))) False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (IntNum ((-5))) (IntNum (50)) (IntNum (50)) False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (IntNum ((-20))) (IntNum ((-4))) (IntNum (10)) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (IntNum (0)) (IntNum (10)) (IntNum ((-5))) False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (IntNum (6)) (IntNum ((-6))) (IntNum (6)) False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (IntNum (7)) (IntNum (5)) (IntNum (11)) False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (IntNum ((-4))) (IntNum (49)) (IntNum (50)) False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (IntNum ((-1))) (IntNum ((-30))) (IntNum (7)) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (IntNum (8)) (IntNum ((-30))) (IntNum (8)) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (IntNum (5)) (IntNum ((-5))) (IntNum ((-7))) False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (IntNum ((-2))) (IntNum ((-1))) (IntNum ((-31))) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (IntNum ((-4))) (IntNum (50)) (IntNum (10)) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (IntNum ((-5))) (IntNum ((-3))) (IntNum ((-3))) False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (IntNum ((-1))) (IntNum (9)) (IntNum ((-5))) False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (IntNum ((-4))) (IntNum ((-2))) (IntNum ((-4))) False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (IntNum (50)) (IntNum (50)) (IntNum (10)) False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (IntNum (5)) (IntNum ((-19))) (IntNum (10)) False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (IntNum ((-2))) (IntNum ((-30))) (IntNum ((-30))) False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (IntNum ((-5))) (IntNum ((-20))) (IntNum ((-5))) False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (IntNum ((-4))) (IntNum ((-7))) (IntNum (50)) False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (IntNum ((-5))) (IntNum (4)) (IntNum (4)) False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (IntNum ((-20))) (IntNum ((-4))) (IntNum (9)) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (IntNum (11)) (IntNum (11)) (IntNum (10)) False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (IntNum ((-22))) (IntNum ((-4))) (IntNum (10)) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (IntNum (50)) (IntNum (50)) (IntNum (11)) False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (IntNum ((-2))) (IntNum ((-4))) (IntNum ((-2))) True
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (IntNum (4)) (IntNum (6)) (IntNum ((-4))) False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (IntNum (50)) (IntNum ((-30))) (IntNum (49)) False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (IntNum (6)) (IntNum (5)) (IntNum ((-6))) False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (IntNum ((-4))) (IntNum (4)) (IntNum (51)) False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (IntNum ((-4))) (IntNum ((-4))) (IntNum ((-6))) False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (IntNum (8)) (IntNum ((-30))) (IntNum ((-19))) False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (IntNum (5)) (IntNum (51)) (IntNum ((-3))) False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (IntNum (7)) (IntNum (10)) (IntNum ((-5))) False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (IntNum ((-5))) (IntNum (6)) (IntNum ((-4))) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (IntNum ((-30))) (IntNum ((-30))) (IntNum (49)) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (IntNum (50)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (IntNum (5)) (IntNum ((-19))) (IntNum (9)) False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (IntNum (5)) (IntNum (3)) (IntNum (4)) False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (IntNum (9)) (IntNum ((-5))) (IntNum (10)) False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (IntNum ((-4))) (IntNum (9)) (IntNum (1)) False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (IntNum (7)) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (IntNum (50)) (IntNum (49)) (IntNum (49)) False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (IntNum ((-7))) (IntNum ((-3))) (IntNum ((-4))) True
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (IntNum ((-31))) (IntNum (1)) (IntNum (7)) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (IntNum ((-4))) (IntNum (49)) (IntNum ((-6))) False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (IntNum (10)) (IntNum (10)) (IntNum (6)) False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (IntNum ((-4))) (IntNum (11)) (IntNum ((-22))) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (IntNum (5)) (IntNum ((-4))) (IntNum (10)) False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (IntNum ((-31))) (IntNum (10)) (IntNum (6)) False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (IntNum ((-5))) (IntNum (4)) (IntNum ((-5))) False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (IntNum (6)) (IntNum (4)) (IntNum (6)) False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (IntNum ((-30))) (IntNum (49)) (IntNum (49)) False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (IntNum ((-1))) (IntNum ((-31))) (IntNum ((-1))) False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (IntNum (12)) (IntNum ((-29))) (IntNum (6)) False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (IntNum ((-7))) (IntNum (50)) (IntNum (11)) False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (IntNum (6)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (IntNum (1)) (IntNum (0)) (IntNum (1)) True
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (IntNum (5)) (IntNum ((-3))) (IntNum ((-20))) False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 (IntNum (10)) (IntNum ((-20))) (IntNum ((-5))) False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (IntNum (5)) (IntNum ((-4))) (IntNum ((-8))) False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (IntNum ((-4))) (IntNum ((-8))) (IntNum ((-7))) False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (IntNum ((-4))) (IntNum ((-20))) (IntNum (50)) False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (IntNum ((-3))) (IntNum (9)) (IntNum ((-3))) False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (IntNum ((-5))) (IntNum ((-3))) (IntNum (10)) False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 (IntNum (3)) (IntNum (6)) (IntNum (3)) True
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (IntNum (7)) (IntNum (12)) (IntNum (12)) False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (IntNum ((-5))) (IntNum ((-3))) (IntNum ((-2))) True
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 (IntNum (100)) (IntNum (200)) (IntNum (300)) True
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (IntNum (10)) (IntNum (10)) (IntNum (20)) True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (IntNum (2)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (IntNum (1)) (IntNum (2)) (IntNum (3)) True
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (IntNum ((-10))) (IntNum ((-15))) (IntNum ((-25))) True
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (IntNum (100000)) (IntNum ((-50000))) (IntNum (50000)) True
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (FloatNum (143.7)) (IntNum ((-20))) (FloatNum ((-123.7))) False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (IntNum ((-999999999))) (IntNum (1000000000)) (IntNum (1)) True
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (IntNum (0)) (IntNum ((-1))) (IntNum (0)) False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (IntNum (1)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (IntNum ((-1))) (IntNum (10)) (IntNum (0)) False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (IntNum ((-1))) (IntNum (9)) (IntNum (0)) False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (IntNum (100)) (IntNum (9)) (IntNum (298)) False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (IntNum (1000000000)) (IntNum ((-5))) (IntNum (1000000000)) False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (IntNum ((-1))) (IntNum (1)) (IntNum ((-1))) False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (IntNum (10)) (IntNum ((-10))) (IntNum (20)) True
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 (IntNum ((-1))) (IntNum (9)) (IntNum ((-1))) False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (IntNum ((-4))) (IntNum (1000000000)) (IntNum ((-5))) False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (IntNum (200)) (IntNum (200)) (IntNum (300)) False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (FloatNum ((-123.7))) (FloatNum ((-123.7))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (IntNum (1)) (IntNum (1)) (IntNum (3)) False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (IntNum ((-20))) (FloatNum ((-123.04588347134523))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (IntNum (100)) (IntNum (298)) (IntNum (298)) False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (IntNum (1)) (IntNum (300)) (IntNum (2)) False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (IntNum (3)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (IntNum ((-1))) (IntNum ((-1))) (IntNum (9)) False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (IntNum ((-1))) (IntNum (1)) (IntNum (0)) True
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (IntNum (200)) (IntNum (300)) (IntNum (200)) False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (IntNum (298)) (IntNum (100)) (IntNum (300)) False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (IntNum ((-5))) (IntNum ((-3))) (IntNum ((-5))) False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (FloatNum ((-122.24385010385771))) (FloatNum ((-123.7))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (IntNum (9)) (IntNum (1)) (IntNum (3)) False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 (IntNum ((-2))) (IntNum ((-3))) (IntNum ((-5))) True
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (IntNum (100)) (IntNum (200)) (IntNum ((-15))) False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (IntNum (10)) (IntNum ((-2))) (IntNum (2)) False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (IntNum (0)) (IntNum (20)) (IntNum ((-10))) False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 (IntNum (2)) (IntNum (0)) (IntNum (2)) True
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (IntNum (3)) (IntNum (3)) (IntNum (2)) False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (IntNum (1)) (IntNum (10)) (IntNum ((-4))) False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (IntNum (100)) (IntNum (50000)) (IntNum (50000)) False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (IntNum (2)) (IntNum (2)) (IntNum (1)) False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 (IntNum (1000000000)) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (IntNum ((-1))) (IntNum (11)) (IntNum (0)) False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (IntNum (9)) (IntNum (10)) (IntNum (9)) False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (FloatNum ((-123.7))) (FloatNum ((-123.7))) (FloatNum ((-123.7))) False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (IntNum (20)) (IntNum (200)) (IntNum (300)) False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (IntNum (10)) (IntNum (20)) (IntNum (20)) False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 (IntNum (1)) (IntNum (10)) (IntNum (3)) False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (IntNum (10)) (IntNum (9)) (IntNum (298)) False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (IntNum (3)) (IntNum (3)) (IntNum (3)) False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (IntNum ((-10))) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (IntNum ((-1))) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (IntNum (1)) (IntNum (4)) (IntNum (3)) True
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (IntNum (1)) (IntNum (100000)) (IntNum (3)) False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (IntNum ((-1))) (IntNum (9)) (IntNum (298)) False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (IntNum ((-15))) (IntNum ((-2))) (IntNum ((-2))) False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (FloatNum ((-123.04588347134523))) (FloatNum ((-123.04588347134523))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (IntNum ((-10))) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (IntNum ((-5))) (IntNum ((-1))) (IntNum ((-6))) True
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (IntNum (1)) (IntNum ((-4))) (IntNum (100000)) False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (IntNum (4)) (IntNum ((-5))) (IntNum (3)) False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (IntNum (10)) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (IntNum ((-2))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (IntNum (100)) (IntNum ((-16))) (IntNum (200)) False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 (IntNum (99)) (IntNum (50000)) (IntNum ((-3))) False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (IntNum (1)) (IntNum (100)) (IntNum (2)) False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (IntNum ((-10))) (IntNum (0)) (IntNum (2)) False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (IntNum (99)) (IntNum (200)) (IntNum (99)) False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (IntNum (0)) (IntNum (1)) (IntNum (10)) False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (IntNum (20)) (IntNum ((-10))) (IntNum ((-10))) False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (IntNum ((-1))) (IntNum ((-6))) (IntNum ((-1))) False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (IntNum ((-15))) (IntNum (20)) (IntNum (10)) False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (IntNum ((-10))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (IntNum (1)) (IntNum (200)) (IntNum ((-999999999))) False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (IntNum (1)) (IntNum (2)) (IntNum (1)) True
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (IntNum (99999)) (IntNum ((-50000))) (IntNum (50000)) False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (IntNum ((-5))) (IntNum ((-2))) (IntNum ((-5))) False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (IntNum (99)) (IntNum ((-3))) (IntNum ((-3))) False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 (IntNum (2)) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (IntNum ((-16))) (IntNum ((-17))) (IntNum ((-15))) False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 (FloatNum ((-123.7))) (FloatNum ((-123.04588347134523))) (FloatNum ((-123.7))) False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (IntNum ((-26))) (IntNum ((-25))) (IntNum ((-26))) False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (IntNum (10)) (IntNum ((-2))) (IntNum (20)) False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (IntNum (0)) (IntNum ((-2))) (IntNum (0)) False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (FloatNum ((-122.485440891432))) (FloatNum ((-122.24385010385771))) (FloatNum ((-122.485440891432))) False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (IntNum (1000000000)) (IntNum (11)) (IntNum (50000)) False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (IntNum (1)) (IntNum ((-20))) (IntNum (2)) False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (IntNum (9)) (IntNum ((-1))) (IntNum (10)) True
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (IntNum (100)) (IntNum (99)) (IntNum (99)) False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (IntNum ((-1))) (IntNum ((-3))) (IntNum ((-3))) False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (IntNum ((-3))) (IntNum ((-3))) (IntNum (298)) False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (IntNum ((-20))) (FloatNum ((-123.04588347134523))) (FloatNum ((-122.24385010385771))) False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (IntNum (2)) (IntNum (0)) (IntNum (50000)) False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 (IntNum (10)) (IntNum (1)) (IntNum ((-2))) False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (IntNum (1)) (IntNum ((-19))) (IntNum ((-19))) False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (IntNum (10)) (IntNum (3)) (IntNum (3)) False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (IntNum ((-10))) (IntNum ((-25))) (IntNum (10)) False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (IntNum (50000)) (IntNum ((-17))) (IntNum (0)) False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (IntNum ((-20))) (FloatNum ((-123.04588347134523))) (IntNum ((-20))) False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (IntNum ((-26))) (IntNum (9)) (IntNum (0)) False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (IntNum (99)) (IntNum (11)) (IntNum ((-3))) False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (IntNum (9)) (IntNum (100000)) (IntNum (1000000000)) False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (IntNum (3)) (IntNum (4)) (IntNum (4)) False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (IntNum ((-3))) (IntNum (3)) (IntNum ((-3))) False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (IntNum ((-3))) (IntNum (4)) (IntNum ((-3))) False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (IntNum (1)) (IntNum (300)) (IntNum (3)) False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (IntNum (98)) (IntNum (98)) (IntNum (99)) False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (IntNum (20)) (IntNum ((-11))) (IntNum ((-9))) False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (IntNum ((-1))) (IntNum (11)) (IntNum (99)) False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (IntNum (100)) (IntNum (1000000000)) (IntNum ((-5))) False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 (IntNum (3)) (IntNum (200)) (IntNum (300)) False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (IntNum (9)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (IntNum (1000000000)) (IntNum ((-50000))) (IntNum ((-5))) False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (IntNum ((-17))) (IntNum ((-17))) (IntNum ((-17))) False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (IntNum (50000)) (IntNum (101)) (IntNum (101)) False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 (IntNum (300)) (IntNum (4)) (IntNum (4)) False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (FloatNum ((-122.41081028675096))) (FloatNum ((-123.04588347134523))) (FloatNum ((-63.928039388560606))) False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (IntNum ((-11))) (IntNum ((-9))) (IntNum ((-11))) False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (IntNum (21)) (IntNum (200)) (IntNum (300)) False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 (IntNum ((-2))) (IntNum (9)) (IntNum ((-25))) False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (IntNum ((-9))) (IntNum (10)) (IntNum (20)) False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (IntNum ((-17))) (FloatNum ((-123.04588347134523))) (FloatNum ((-122.24385010385771))) False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (IntNum (1000000000)) (IntNum (20)) (IntNum (99)) False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 (IntNum ((-3))) (IntNum ((-3))) (IntNum ((-3))) False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 (IntNum ((-8))) (IntNum (98)) (IntNum (100000)) False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 (IntNum (9)) (IntNum (1)) (IntNum (9)) False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (IntNum (99)) (IntNum (200)) (IntNum (98)) False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (IntNum ((-16))) (IntNum ((-25))) (IntNum ((-16))) False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (IntNum (0)) (IntNum ((-11))) (IntNum (0)) False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (IntNum (1000000000)) (IntNum ((-50000))) (IntNum ((-4))) False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (IntNum (21)) (IntNum (99)) (IntNum (99)) False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 (IntNum ((-2))) (IntNum (1000000000)) (IntNum ((-5))) False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (IntNum ((-1))) (IntNum (9)) (IntNum (300)) False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (IntNum (9)) (IntNum (10)) (IntNum ((-1))) True
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (IntNum ((-1))) (IntNum ((-15))) (IntNum (298)) False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (IntNum (200)) (IntNum (300)) (IntNum (300)) False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (IntNum ((-3))) (IntNum ((-5))) (IntNum ((-6))) False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (IntNum ((-4))) (IntNum (0)) (IntNum ((-1))) False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (IntNum ((-26))) (IntNum ((-50000))) (IntNum ((-5))) False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (IntNum (9)) (IntNum (10)) (IntNum ((-5))) False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (IntNum (50000)) (IntNum (9)) (IntNum (50000)) False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 (IntNum ((-6))) (IntNum ((-6))) (IntNum ((-6))) False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 (IntNum (99)) (IntNum (199)) (IntNum (98)) False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (IntNum ((-2))) (IntNum (8)) (IntNum (9)) False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (IntNum (1)) (IntNum (20)) (IntNum (11)) False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (FloatNum (143.7)) (FloatNum (143.7)) (FloatNum (143.7)) False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (IntNum ((-1))) (IntNum (3)) (IntNum (298)) False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (IntNum ((-16))) (IntNum ((-2))) (IntNum ((-5))) False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (IntNum ((-1))) (IntNum (0)) (IntNum (9)) False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 (IntNum (3)) (IntNum (2)) (IntNum (4)) False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (IntNum (21)) (IntNum (9)) (IntNum (9)) False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (IntNum ((-18))) (IntNum ((-17))) (IntNum (11)) False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (IntNum (20)) (IntNum ((-18))) (IntNum ((-18))) False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (IntNum (10)) (IntNum ((-17))) (IntNum (298)) False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (IntNum (10)) (IntNum ((-4))) (IntNum ((-2))) False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (IntNum (3)) (IntNum (1)) (IntNum (3)) False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 (IntNum (3)) (IntNum (4)) (IntNum (3)) False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (IntNum (199)) (IntNum ((-50000))) (IntNum (50000)) False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (IntNum (1)) (IntNum (3)) (IntNum (1)) False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 (IntNum (9)) (IntNum (100000)) (IntNum (0)) False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (IntNum ((-16))) (IntNum ((-17))) (IntNum ((-17))) False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (IntNum (100)) (IntNum (200)) (IntNum (21)) False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (IntNum (19)) (IntNum (20)) (IntNum (20)) False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (IntNum (2)) (IntNum (1)) (IntNum ((-19))) False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (IntNum (100)) (IntNum ((-15))) (IntNum ((-25))) False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (IntNum ((-26))) (IntNum (9)) (IntNum ((-26))) False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (FloatNum ((-123.04588347134523))) (FloatNum ((-63.928039388560606))) (FloatNum ((-122.485440891432))) False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (IntNum (100000)) (IntNum ((-50000))) (IntNum (99)) False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 (FloatNum ((-123.7))) (FloatNum ((-123.04588347134523))) (FloatNum ((-122.485440891432))) False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (IntNum ((-5))) (FloatNum ((-123.04588347134523))) (FloatNum ((-122.24385010385771))) False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (IntNum (10)) (IntNum ((-10))) (IntNum (1000000000)) False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 (IntNum (1000000000)) (IntNum ((-4))) (IntNum ((-50000))) False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (IntNum ((-4))) (IntNum (101)) (IntNum (101)) False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (IntNum ((-18))) (IntNum (11)) (IntNum ((-18))) False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (IntNum (200)) (IntNum (9)) (IntNum ((-1))) False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 (IntNum ((-10))) (IntNum (2)) (IntNum (1)) False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (FloatNum ((-123.7))) (FloatNum ((-123.79139763762555))) (FloatNum ((-123.7))) False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (IntNum ((-15))) (IntNum ((-3))) (IntNum (1)) False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (IntNum ((-2))) (IntNum (1000000000)) (IntNum ((-50000))) False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (IntNum ((-4))) (IntNum ((-5))) (IntNum ((-1))) True
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (IntNum (9)) (IntNum (98)) (IntNum (10)) False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (IntNum ((-16))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 (IntNum ((-15))) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (IntNum (20)) (IntNum (2)) (IntNum (1)) False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (IntNum (11)) (IntNum (298)) (IntNum (298)) False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 (IntNum (1)) (IntNum ((-4))) (IntNum (3)) False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (IntNum (100)) (IntNum ((-26))) (IntNum (300)) False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 (IntNum ((-1))) (IntNum (100)) (IntNum (1)) False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (FloatNum ((-122.24385010385771))) (FloatNum ((-123.7))) (FloatNum ((-85.81130743495204))) False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (IntNum (1)) (IntNum ((-9))) (IntNum ((-9))) False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (IntNum ((-3))) (IntNum ((-50000))) (IntNum ((-3))) False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (IntNum ((-1))) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (IntNum ((-50000))) (IntNum ((-50000))) (IntNum ((-50000))) False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (IntNum (12)) (IntNum ((-8))) (IntNum ((-18))) False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (IntNum ((-4))) (IntNum (99999)) (IntNum ((-3))) False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (IntNum ((-26))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (IntNum (98)) (IntNum (4)) (IntNum ((-3))) False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (IntNum (101)) (IntNum (200)) (IntNum (21)) False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (IntNum ((-5))) (FloatNum ((-123.80980628085806))) (FloatNum ((-122.24385010385771))) False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (IntNum (100)) (IntNum ((-16))) (IntNum (100)) False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 (IntNum ((-10))) (IntNum ((-1))) (IntNum (2)) False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (IntNum ((-4))) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 (IntNum (101)) (IntNum (9)) (IntNum ((-2))) False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (IntNum ((-25))) (IntNum (100)) (IntNum (2)) False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (IntNum (1000000000)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (IntNum ((-8))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (IntNum ((-26))) (IntNum ((-25))) (IntNum (8)) False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (IntNum ((-10))) (IntNum (50000)) (IntNum (10)) False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 (IntNum ((-26))) (IntNum ((-25))) (IntNum ((-27))) False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (FloatNum (143.7)) (IntNum ((-20))) (FloatNum ((-123.80980628085806))) False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (IntNum (21)) (IntNum (0)) (IntNum (2)) False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (IntNum ((-1))) (IntNum (298)) (IntNum ((-1))) False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (IntNum (101)) (IntNum (3)) (IntNum (2)) False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (IntNum (100)) (IntNum ((-5))) (IntNum (100)) False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (IntNum ((-5))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (IntNum (99)) (IntNum ((-25))) (IntNum (99)) False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (IntNum ((-10))) (IntNum (3)) (IntNum ((-1))) False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (IntNum (19)) (IntNum (297)) (IntNum (298)) False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (IntNum (9)) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (IntNum ((-2))) (IntNum ((-3))) (IntNum ((-50000))) False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (IntNum ((-18))) (IntNum ((-16))) (IntNum (11)) False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (IntNum (0)) (IntNum ((-2))) (IntNum ((-1))) False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (IntNum (2)) (IntNum (1)) (IntNum (3)) True
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (FloatNum (143.7)) (IntNum ((-20))) (FloatNum ((-123.79139763762555))) False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (IntNum (0)) (IntNum (1)) (IntNum (1)) True
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (IntNum (99999)) (IntNum (9)) (IntNum (99)) False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (IntNum (3)) (IntNum (4)) (IntNum (5)) False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (IntNum (0)) (IntNum (1)) (IntNum ((-15))) False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (IntNum ((-50000))) (IntNum (50000)) (IntNum (199)) False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (IntNum ((-50000))) (IntNum ((-3))) (IntNum ((-50000))) False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (IntNum ((-15))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (FloatNum ((-85.81130743495204))) (FloatNum ((-123.80980628085806))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (IntNum (99999)) (IntNum (98)) (IntNum ((-17))) False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (IntNum ((-1))) (IntNum (10)) (IntNum ((-1))) False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (IntNum (1000000000)) (IntNum ((-999999999))) (IntNum ((-3))) False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (IntNum (8)) (IntNum (99)) (IntNum (8)) False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (IntNum (1)) (IntNum ((-10))) (IntNum ((-20))) False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (IntNum (21)) (IntNum (2)) (IntNum ((-17))) False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (IntNum (297)) (IntNum (99)) (IntNum (1)) False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (IntNum (100)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (IntNum (50000)) (IntNum (10)) (IntNum (50000)) False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (IntNum (0)) (IntNum (0)) (IntNum ((-27))) False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (IntNum (1)) (IntNum (3)) (IntNum (0)) False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (IntNum ((-26))) (IntNum ((-10))) (IntNum ((-26))) False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (IntNum ((-17))) (IntNum ((-18))) (IntNum ((-17))) False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (IntNum ((-9))) (IntNum (3)) (IntNum (99999)) False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (IntNum (8)) (IntNum (8)) (IntNum (2)) False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (IntNum (2)) (IntNum (0)) (IntNum ((-3))) False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (IntNum (10)) (IntNum (20)) (IntNum (10)) True
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (IntNum ((-26))) (IntNum ((-26))) (IntNum ((-26))) False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 (IntNum ((-11))) (IntNum ((-16))) (IntNum ((-14))) False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (IntNum (49999)) (IntNum ((-3))) (IntNum ((-3))) False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (IntNum (101)) (IntNum (10)) (IntNum ((-2))) False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (IntNum (1)) (IntNum (19)) (IntNum (2)) False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (IntNum (9)) (IntNum ((-2))) (IntNum (20)) False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (IntNum ((-20))) (FloatNum ((-123.7))) (IntNum ((-20))) False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (IntNum ((-20))) (IntNum ((-20))) (IntNum ((-20))) False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (IntNum (1)) (IntNum ((-16))) (IntNum (1)) False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 (FloatNum ((-26.09071999120809))) (FloatNum (65.58608597419911)) (FloatNum ((-43.14648859197439))) False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 (IntNum (2)) (IntNum ((-17))) (IntNum (2)) False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (IntNum (98)) (IntNum (98)) (IntNum (98)) False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 (IntNum ((-18))) (IntNum ((-50000))) (IntNum ((-5))) False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (IntNum (5)) (IntNum ((-17))) (IntNum ((-3))) False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (IntNum (199)) (IntNum (2)) (IntNum (10)) False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 (IntNum ((-2))) (IntNum (1000000000)) (IntNum ((-1))) False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (IntNum (100)) (IntNum ((-21))) (IntNum ((-20))) False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (IntNum ((-9))) (IntNum (3)) (IntNum (1)) False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (IntNum (20)) (IntNum ((-11))) (IntNum ((-11))) False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (FloatNum ((-85.81130743495204))) (FloatNum ((-123.80980628085806))) (FloatNum ((-63.928039388560606))) False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (IntNum ((-1))) (IntNum (10)) (IntNum ((-21))) False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (IntNum ((-5))) (IntNum ((-19))) (IntNum ((-5))) False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (IntNum (4)) (IntNum ((-6))) (IntNum (4)) False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (FloatNum ((-85.81130743495204))) (FloatNum ((-123.04588347134523))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (IntNum (50000)) (IntNum ((-17))) (IntNum ((-17))) False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (IntNum ((-1))) (IntNum (0)) (IntNum (98)) False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 (IntNum ((-1))) (IntNum ((-20))) (IntNum ((-1))) False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (IntNum ((-11))) (IntNum ((-9))) (IntNum ((-12))) False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (IntNum (299)) (IntNum (9)) (IntNum (298)) False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (IntNum ((-19))) (IntNum ((-14))) (IntNum ((-16))) False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (IntNum ((-11))) (IntNum (11)) (IntNum (99)) False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (IntNum ((-4))) (IntNum ((-9))) (IntNum ((-4))) False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (IntNum ((-15))) (IntNum (20)) (IntNum (11)) False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (IntNum (9)) (IntNum ((-2))) (IntNum (99999)) False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (IntNum ((-19))) (FloatNum ((-123.04588347134523))) (IntNum ((-20))) False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (IntNum (300)) (IntNum (11)) (IntNum (4)) False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (IntNum (5)) (IntNum ((-26))) (IntNum ((-1))) False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (FloatNum ((-26.09071999120809))) (FloatNum ((-123.7))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (IntNum ((-17))) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (IntNum (10)) (IntNum (11)) (IntNum (10)) False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 (IntNum (99)) (IntNum ((-4))) (IntNum (298)) False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 (IntNum ((-4))) (IntNum ((-5))) (IntNum (1000000000)) False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (IntNum ((-50000))) (IntNum (100000)) (IntNum ((-50000))) False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (IntNum ((-1))) (IntNum ((-20))) (IntNum ((-2))) False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (IntNum ((-2))) (IntNum ((-1))) (IntNum ((-2))) False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (FloatNum (143.7)) (FloatNum (65.58608597419911)) (IntNum ((-20))) False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (IntNum ((-26))) (IntNum ((-10))) (IntNum ((-10))) False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (IntNum ((-16))) (IntNum (1)) (IntNum ((-16))) False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (IntNum ((-3))) (IntNum ((-21))) (IntNum (100)) False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (IntNum ((-2))) (IntNum (8)) (IntNum ((-2))) False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (IntNum (1)) (IntNum (19)) (IntNum (0)) False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (IntNum (19)) (IntNum (298)) (IntNum ((-8))) False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 (IntNum (9)) (IntNum ((-8))) (IntNum (10)) False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (IntNum ((-16))) (IntNum (1)) (IntNum ((-18))) False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (IntNum (1)) (IntNum ((-17))) (IntNum (1)) False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 (IntNum ((-10))) (IntNum (2)) (IntNum (100000)) False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (IntNum (8)) (IntNum (8)) (IntNum (8)) False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 (IntNum (199)) (IntNum (200)) (IntNum (301)) False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (IntNum ((-2))) (IntNum (9)) (IntNum (20)) False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (IntNum (1)) (IntNum (2)) (IntNum (0)) False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (IntNum ((-17))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (IntNum (9)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 (IntNum (99)) (IntNum ((-3))) (IntNum (9)) False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (IntNum (19)) (IntNum (2)) (IntNum (9)) False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 (IntNum ((-10))) (IntNum ((-9))) (IntNum ((-10))) False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (IntNum (19)) (IntNum (1000000000)) (IntNum ((-17))) False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (IntNum ((-2))) (IntNum ((-1))) (IntNum (297)) False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (IntNum (1000000000)) (IntNum ((-6))) (IntNum ((-18))) False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (IntNum (19)) (IntNum (101)) (IntNum (2)) False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (IntNum ((-18))) (IntNum ((-14))) (IntNum ((-16))) False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (IntNum (99999)) (IntNum (200)) (IntNum (21)) False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (IntNum ((-2))) (IntNum ((-4))) (IntNum (2)) True
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 (IntNum (19)) (IntNum (18)) (IntNum (0)) False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (IntNum ((-8))) (IntNum ((-5))) (IntNum ((-1))) False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (IntNum (2)) (IntNum (20)) (IntNum (19)) False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (IntNum ((-8))) (IntNum ((-6))) (IntNum (0)) False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (IntNum (200)) (IntNum ((-27))) (IntNum (200)) False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 (IntNum ((-50000))) (IntNum ((-19))) (IntNum ((-19))) False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (FloatNum ((-121.05003417314278))) (FloatNum ((-123.7))) (FloatNum ((-122.24385010385771))) False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 (IntNum (20)) (IntNum ((-11))) (IntNum ((-2))) False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 (IntNum ((-3))) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (IntNum ((-9))) (IntNum (50000)) (IntNum (1)) False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (IntNum ((-4))) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (IntNum (6)) (IntNum (3)) (IntNum (5)) False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (IntNum (9)) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (IntNum (18)) (IntNum (10)) (IntNum (1)) False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (IntNum ((-50000))) (IntNum ((-7))) (IntNum ((-8))) False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (IntNum (1)) (IntNum ((-15))) (IntNum ((-5))) False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (IntNum (8)) (IntNum (20)) (IntNum (10)) False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (IntNum ((-3))) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 (IntNum ((-18))) (IntNum ((-17))) (IntNum (12)) False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (IntNum (1)) (IntNum (0)) (IntNum ((-3))) False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (IntNum (98)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (IntNum (1)) (IntNum (1)) (IntNum ((-11))) False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (IntNum ((-21))) (IntNum (10)) (IntNum ((-24))) False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (FloatNum ((-63.92630339077474))) (FloatNum ((-123.7))) (FloatNum ((-123.7))) False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (IntNum ((-11))) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (IntNum ((-17))) (IntNum ((-17))) (IntNum (50000)) False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (IntNum (100)) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (IntNum (1)) (IntNum ((-15))) (IntNum (2)) False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (IntNum ((-23))) (IntNum (3)) (IntNum ((-24))) False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (IntNum (0)) (IntNum (50000)) (IntNum (0)) False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (IntNum (300)) (IntNum (2)) (IntNum (300)) False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (IntNum (100)) (IntNum ((-26))) (IntNum (301)) False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (IntNum (98)) (IntNum (97)) (IntNum (99)) False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (IntNum (1)) (IntNum ((-15))) (IntNum ((-4))) False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 (IntNum ((-4))) (IntNum ((-4))) (IntNum ((-4))) False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (IntNum ((-23))) (IntNum (3)) (IntNum (4)) False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (IntNum ((-26))) (IntNum ((-6))) (IntNum ((-6))) False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (IntNum (0)) (IntNum ((-12))) (IntNum (0)) False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 (IntNum (97)) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 (IntNum ((-3))) (IntNum (99)) (IntNum ((-5))) False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (IntNum (10)) (IntNum ((-10))) (IntNum ((-10))) False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (IntNum (10)) (IntNum (10)) (IntNum ((-5))) False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 (FloatNum ((-122.52113657785281))) (FloatNum ((-123.7))) (FloatNum ((-123.7))) False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (IntNum (100000)) (IntNum (9)) (IntNum ((-50000))) False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 (IntNum ((-2))) (IntNum ((-3))) (IntNum ((-2))) False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (IntNum ((-26))) (IntNum ((-3))) (IntNum ((-26))) False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (IntNum ((-999999999))) (IntNum ((-1))) (IntNum (0)) False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (IntNum ((-26))) (IntNum ((-18))) (IntNum ((-26))) False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (IntNum (21)) (IntNum (50000)) (IntNum ((-9))) False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (IntNum (2)) (IntNum (9)) (IntNum (9)) False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (IntNum (9)) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (IntNum ((-12))) (IntNum ((-3))) (IntNum (2)) False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (IntNum ((-7))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (IntNum (9)) (IntNum (3)) (IntNum (9)) False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (IntNum (299)) (IntNum (9)) (IntNum (2)) False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (IntNum ((-26))) (IntNum ((-7))) (IntNum ((-6))) False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (IntNum ((-21))) (IntNum (0)) (IntNum (1)) False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (IntNum (297)) (IntNum (9)) (IntNum (297)) False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (IntNum (1)) (IntNum ((-19))) (IntNum (1)) False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 (IntNum (0)) (IntNum ((-7))) (IntNum (1)) False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (IntNum ((-1))) (IntNum (10)) (IntNum (298)) False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (IntNum ((-3))) (IntNum ((-1))) (IntNum ((-6))) False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (IntNum (10)) (IntNum (0)) (IntNum (10)) True
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 (IntNum (50000)) (IntNum (9)) (IntNum (50001)) False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (IntNum (19)) (IntNum ((-17))) (IntNum (1000000000)) False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (IntNum (20)) (IntNum ((-11))) (IntNum (20)) False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (IntNum (9)) (IntNum ((-21))) (IntNum (20)) False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (IntNum ((-11))) (IntNum (9)) (IntNum (3)) False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (IntNum (99)) (IntNum (50000)) (IntNum (50001)) False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (IntNum ((-2))) (IntNum (1)) (IntNum ((-16))) False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (IntNum (9)) (IntNum ((-11))) (IntNum ((-21))) False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (IntNum (4)) (IntNum (100)) (IntNum ((-26))) False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (IntNum ((-3))) (IntNum (0)) (IntNum ((-9))) False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 (IntNum ((-26))) (IntNum ((-2))) (IntNum (0)) False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (IntNum ((-23))) (IntNum (199)) (IntNum (301)) False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (FloatNum ((-123.80980628085806))) (FloatNum ((-63.928039388560606))) (FloatNum ((-63.928039388560606))) False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (IntNum ((-7))) (IntNum ((-11))) (IntNum ((-11))) False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (IntNum (98)) (IntNum (199)) (IntNum (98)) False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (FloatNum ((-133.05801264464378))) (FloatNum ((-158.77390086318815))) (FloatNum ((-123.7))) False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (IntNum (11)) (IntNum ((-4))) (IntNum ((-2))) False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (IntNum ((-1))) (IntNum (10)) (IntNum ((-20))) False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (IntNum ((-17))) (IntNum (8)) (IntNum ((-2))) False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 (IntNum (1)) (IntNum ((-999999999))) (IntNum ((-19))) False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (IntNum ((-11))) (IntNum ((-10))) (IntNum ((-11))) False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 (IntNum (9)) (IntNum (8)) (IntNum (300)) False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 (IntNum (9)) (IntNum (2)) (IntNum (99)) False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (IntNum ((-26))) (IntNum ((-19))) (IntNum ((-20))) False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (FloatNum ((-123.15481051647677))) (FloatNum ((-125.39787417952873))) (FloatNum ((-122.485440891432))) False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (IntNum ((-3))) (IntNum (50000)) (IntNum (50000)) False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 (IntNum (100)) (IntNum ((-5))) (IntNum (99)) False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 (IntNum (1000000000)) (IntNum ((-10))) (IntNum ((-9))) False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (IntNum (9)) (IntNum (299)) (IntNum (298)) False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 (IntNum (13)) (IntNum ((-4))) (IntNum ((-8))) False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (IntNum (1)) (IntNum (301)) (IntNum (300)) True
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (IntNum (9)) (IntNum (0)) (IntNum (10)) False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 (IntNum (100)) (IntNum ((-8))) (IntNum (100)) False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 (IntNum (4)) (IntNum ((-4))) (IntNum ((-2))) False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 (IntNum (100)) (IntNum ((-25))) (IntNum (100)) False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (IntNum ((-19))) (IntNum ((-19))) (IntNum ((-19))) False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (IntNum (2)) (IntNum (4)) (IntNum (3)) False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (IntNum ((-17))) (IntNum ((-25))) (IntNum ((-20))) False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (IntNum (99)) (IntNum ((-10))) (IntNum (1000000000)) False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 (IntNum ((-1))) (IntNum (97)) (IntNum ((-1))) False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 (IntNum ((-9))) (IntNum (50001)) (IntNum (20)) False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 (IntNum ((-5))) (FloatNum ((-123.04588347134523))) (FloatNum (143.7)) False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 (IntNum ((-12))) (IntNum (20)) (IntNum (20)) False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (IntNum ((-3))) (IntNum (9)) (IntNum (9)) False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (IntNum ((-25))) (IntNum (100000)) (IntNum ((-25))) False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 (IntNum ((-4))) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 (IntNum (199)) (IntNum (3)) (IntNum (9)) False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 (IntNum (2)) (IntNum (199)) (IntNum (2)) False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (IntNum (97)) (IntNum ((-2))) (IntNum ((-1))) False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (IntNum (3)) (IntNum (4)) (IntNum (18)) False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (IntNum ((-25))) (IntNum (300)) (IntNum ((-25))) False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 (IntNum (1000000000)) (IntNum ((-50000))) (IntNum (1000000000)) False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (IntNum (9)) (IntNum (9)) (IntNum (20)) False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (IntNum (99999)) (IntNum (0)) (IntNum (12)) False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 (IntNum ((-19))) (FloatNum ((-123.04588347134523))) (IntNum ((-19))) False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 (IntNum ((-1))) (IntNum ((-999999999))) (IntNum ((-3))) False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 (IntNum (1)) (IntNum (3)) (IntNum ((-12))) False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 (IntNum (4)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (IntNum (4)) (IntNum (4)) (IntNum (2)) False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (IntNum ((-2))) (IntNum ((-999999999))) (IntNum ((-2))) False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 (IntNum ((-16))) (IntNum ((-18))) (IntNum (8)) False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (IntNum (297)) (IntNum (3)) (IntNum (3)) False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 (IntNum (20)) (IntNum ((-12))) (IntNum ((-2))) False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 (IntNum (3)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 (IntNum (200)) (IntNum (8)) (IntNum (10)) False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (IntNum ((-24))) (IntNum (97)) (IntNum (99)) False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 (IntNum ((-5))) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 (IntNum ((-15))) (IntNum ((-2))) (IntNum (1)) False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 (IntNum ((-5))) (IntNum (1000000000)) (IntNum (1000000000)) False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 (IntNum (10)) (IntNum ((-2))) (IntNum (298)) False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (IntNum (3)) (IntNum (0)) (IntNum ((-17))) False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 (IntNum (201)) (IntNum (8)) (IntNum (10)) False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (IntNum (19)) (IntNum (1000000000)) (IntNum (19)) False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 (IntNum ((-1))) (IntNum ((-1))) (IntNum (6)) False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 (IntNum (9)) (IntNum (100000)) (IntNum (1)) False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (IntNum (13)) (IntNum ((-2))) (IntNum ((-4))) False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (IntNum (11)) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 (IntNum (50000)) (IntNum (100000)) (IntNum (50000)) True
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 (IntNum (100)) (IntNum (9)) (IntNum (296)) False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (IntNum (1000000000)) (IntNum (301)) (IntNum (99)) False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 (IntNum (4)) (IntNum (4)) (IntNum (5)) False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 (IntNum ((-10))) (IntNum (98)) (IntNum (10)) False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (IntNum (0)) (IntNum (2)) (IntNum (0)) False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (IntNum ((-23))) (IntNum (301)) (IntNum (301)) False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (IntNum (0)) (IntNum (297)) (IntNum ((-1))) False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 (IntNum (4)) (IntNum (3)) (IntNum (4)) False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 (IntNum ((-20))) (FloatNum ((-85.81130743495204))) (IntNum ((-20))) False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 (IntNum ((-10))) (IntNum ((-2))) (IntNum ((-9))) False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (IntNum ((-5))) (IntNum ((-2))) (IntNum ((-3))) True
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (IntNum ((-7))) (IntNum (101)) (IntNum ((-5))) False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (IntNum (100000)) (IntNum ((-50000))) (IntNum (49999)) False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (IntNum (49999)) (IntNum (49998)) (IntNum (100000)) False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (IntNum (1)) (IntNum (302)) (IntNum (300)) False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (IntNum (1000000000)) (IntNum (99)) (IntNum (1000000000)) False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 (IntNum ((-18))) (IntNum (299)) (IntNum (50000)) False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (IntNum ((-1))) (IntNum ((-1))) (IntNum (0)) True
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 (IntNum ((-25))) (IntNum (98)) (IntNum (98)) False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 (IntNum ((-49999))) (IntNum (100000)) (IntNum ((-49999))) False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 (FloatNum ((-85.81130743495204))) (FloatNum ((-73.00304039697114))) (FloatNum ((-123.7))) False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (IntNum (300)) (IntNum (1000000000)) (IntNum ((-17))) False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (FloatNum ((-123.7))) (FloatNum ((-123.7))) (FloatNum (65.58608597419911)) False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 (IntNum ((-25))) (IntNum ((-26))) (IntNum ((-26))) False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 (IntNum ((-25))) (IntNum ((-27))) (IntNum ((-25))) False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (IntNum (4)) (IntNum ((-1))) (IntNum ((-10))) False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (IntNum ((-1))) (IntNum ((-6))) (IntNum ((-2))) False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 (IntNum (99)) (IntNum ((-24))) (IntNum (99)) False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (IntNum (20)) (IntNum ((-15))) (IntNum ((-24))) False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (IntNum ((-26))) (IntNum (199)) (IntNum ((-27))) False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (IntNum ((-2))) (IntNum ((-5))) (IntNum (50001)) False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (IntNum (3)) (IntNum ((-3))) (IntNum (3)) False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 (FloatNum ((-123.04588347134523))) (FloatNum ((-122.24385010385771))) (FloatNum ((-123.04588347134523))) False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (IntNum ((-21))) (IntNum (9)) (IntNum ((-1))) False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (IntNum (0)) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 (IntNum (1000000000)) (IntNum ((-18))) (IntNum ((-18))) False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (IntNum (301)) (IntNum (300)) (IntNum (301)) False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (IntNum ((-27))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (IntNum ((-2))) (IntNum ((-5))) (IntNum (50002)) False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 (IntNum (99)) (IntNum (9)) (IntNum (9)) False
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (IntNum ((-17))) (IntNum ((-16))) (IntNum (9)) False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 (IntNum (50001)) (IntNum (50000)) (IntNum (50000)) False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 (IntNum (0)) (IntNum (5)) (IntNum (5)) True
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 (IntNum (5)) (IntNum (0)) (IntNum (5)) True
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (IntNum (5)) (IntNum (5)) (IntNum (0)) True
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (IntNum (1)) (IntNum (2)) (IntNum ((-3))) False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (FloatNum (1.5)) (FloatNum (2.5)) (IntNum (3)) False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (FloatNum (1.234567891)) (FloatNum (2.345678912)) (FloatNum (3.456789123)) False
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 (IntNum (9999999999)) (IntNum (9999999999)) (IntNum (19999999998)) True
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 (IntNum (2147483647)) (IntNum ((-2147483648))) (IntNum (0)) False
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 (IntNum ((-9223372036854775808))) (IntNum (0)) (IntNum (9223372036854775807)) False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 (IntNum (2)) (IntNum ((-5))) (IntNum (2)) False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 (IntNum ((-25))) (IntNum (100)) (IntNum (50000)) False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (IntNum (2)) (IntNum (50000)) (IntNum ((-4))) False
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (IntNum ((-10))) (IntNum (1000000000)) (IntNum ((-25))) False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 (IntNum ((-10))) (IntNum (1000000001)) (IntNum (1000000000)) False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (IntNum (1000000001)) (IntNum (1000000001)) (IntNum (1000000001)) False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (IntNum ((-3))) (IntNum ((-5))) (IntNum ((-3))) False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (IntNum (0)) (IntNum (1)) (IntNum (300)) False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 (IntNum ((-25))) (IntNum (1)) (IntNum (50000)) False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 (IntNum (11)) (IntNum (10)) (IntNum (20)) False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (IntNum (11)) (IntNum ((-5))) (IntNum (2)) False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 (IntNum (1000000001)) (IntNum ((-5))) (IntNum (2)) False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (IntNum ((-50000))) (IntNum (99)) (IntNum (2)) False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (IntNum (1000000000)) (IntNum ((-50000))) (IntNum ((-25))) False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 (IntNum (1000000001)) (IntNum (1000000000)) (IntNum ((-25))) False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (IntNum ((-2))) (IntNum ((-5))) (IntNum ((-3))) True
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 (IntNum (100000)) (IntNum (1000000001)) (IntNum (1000000001)) False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 (IntNum (2)) (IntNum (0)) (IntNum (1000000001)) False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 (IntNum (20)) (IntNum (20)) (IntNum (20)) False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 (IntNum (1000000000)) (IntNum (1000000000)) (IntNum ((-25))) False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 (IntNum ((-5))) (IntNum ((-4))) (IntNum ((-5))) False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 (IntNum ((-5))) (IntNum ((-4))) (IntNum ((-2))) False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 (IntNum (1000000000)) (IntNum (1000000000)) (IntNum (1000000000)) False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 (IntNum ((-4))) (IntNum ((-4))) (IntNum ((-5))) False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (IntNum (11)) (IntNum ((-4))) (IntNum (2)) False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 (IntNum (20)) (IntNum (10)) (IntNum (20)) False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 (IntNum ((-999999999))) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 (IntNum (1000000001)) (IntNum (1000000001)) (IntNum (1000000000)) False
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (IntNum (1000000000)) (IntNum (3)) (IntNum (3)) False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 (IntNum ((-4))) (IntNum (0)) (IntNum (1000000001)) False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 (IntNum ((-10))) (IntNum ((-25))) (IntNum (200)) False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 (IntNum (1000000000)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 (IntNum (1000000001)) (IntNum ((-5))) (IntNum (1000000001)) False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 (IntNum ((-5))) (IntNum ((-4))) (IntNum ((-3))) False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (IntNum ((-4))) (IntNum ((-5))) (IntNum ((-3))) False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (IntNum (1000000000)) (IntNum (1000000000)) (IntNum ((-4))) False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (IntNum ((-10))) (IntNum ((-15))) (IntNum (11)) False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 (IntNum ((-4))) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 (IntNum (11)) (IntNum (11)) (IntNum ((-6))) False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 (IntNum (1000000000)) (IntNum (300)) (IntNum ((-25))) False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 (IntNum (50000)) (IntNum (1000000000)) (IntNum (50000)) False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (IntNum (100)) (IntNum (50000)) (IntNum (100)) False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 (IntNum (11)) (IntNum (20)) (IntNum (10)) False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 (IntNum (2)) (IntNum (1000000000)) (IntNum (1000000001)) False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (IntNum (0)) (IntNum (1000000001)) (IntNum (1000000001)) True
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (IntNum (101)) (IntNum (200)) (IntNum ((-6))) False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 (IntNum ((-25))) (IntNum (100)) (IntNum ((-2))) False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (IntNum (19)) (IntNum (10)) (IntNum ((-6))) False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 (IntNum ((-25))) (IntNum (200)) (IntNum (200)) False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 (IntNum (20)) (IntNum (100)) (IntNum (20)) False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 (IntNum (1000000000)) (IntNum ((-2))) (IntNum (200)) False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (IntNum (1)) (IntNum (1000000000)) (IntNum (1000000000)) False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (IntNum (2)) (IntNum (1)) (IntNum (1000000001)) False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 (IntNum ((-6))) (IntNum (50000)) (IntNum (1)) False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 (IntNum (1000000000)) (IntNum (0)) (IntNum (1000000000)) True
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 (IntNum (1)) (IntNum (301)) (IntNum (301)) False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 (IntNum (1000000000)) (IntNum (1000000000)) (IntNum (200)) False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (IntNum (1)) (IntNum (300)) (IntNum (301)) True
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 (IntNum ((-4))) (IntNum ((-2))) (IntNum (200)) False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 (IntNum ((-4))) (IntNum (200)) (IntNum (200)) False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (IntNum (20)) (IntNum (100)) (IntNum ((-15))) False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (IntNum (2)) (IntNum (1000000002)) (IntNum (2)) False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (IntNum (300)) (IntNum (0)) (IntNum (3)) False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 (IntNum (50000)) (IntNum (300)) (IntNum (50000)) False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (IntNum ((-25))) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (IntNum (1000000000)) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 (IntNum ((-4))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (IntNum ((-5))) (IntNum ((-4))) (IntNum ((-4))) False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 (IntNum (10)) (IntNum ((-6))) (IntNum (19)) False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 (FloatNum (143.7)) (IntNum ((-50000))) (FloatNum (143.7)) False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (IntNum (100000)) (IntNum (50001)) (IntNum (10)) False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 (IntNum (300)) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (IntNum (1000000000)) (IntNum (50000)) (IntNum (1)) False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (IntNum (11)) (IntNum (2)) (IntNum (11)) False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 (IntNum ((-20))) (IntNum ((-2))) (IntNum ((-25))) False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 (IntNum (2)) (IntNum (100000)) (IntNum ((-3))) False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 (IntNum (1000000000)) (IntNum ((-25))) (IntNum (1000000000)) False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (FloatNum (136.0442877868332)) (IntNum ((-20))) (FloatNum ((-123.7))) False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (IntNum (11)) (IntNum (10)) (IntNum (300)) False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (IntNum ((-2))) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (IntNum (100000)) (IntNum ((-3))) (IntNum (100000)) False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (IntNum (1000000001)) (IntNum (101)) (IntNum (1000000001)) False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 (IntNum (0)) (IntNum (0)) (IntNum (1000000000)) False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 (IntNum (11)) (IntNum ((-2))) (IntNum ((-21))) False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 (IntNum (0)) (IntNum (0)) (IntNum ((-6))) False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 (IntNum (100)) (IntNum ((-24))) (IntNum (100)) False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 (IntNum (200)) (IntNum (200)) (IntNum (200)) False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (IntNum (0)) (IntNum (1000000001)) (IntNum (0)) False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 (IntNum (19)) (IntNum (10)) (IntNum (20)) False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (IntNum (100000)) (IntNum (20)) (IntNum (100000)) False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 (IntNum (19)) (IntNum (20)) (IntNum (100)) False
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 (IntNum ((-3))) (IntNum ((-1))) (IntNum (101)) False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 (IntNum ((-999999999))) (IntNum (20)) (IntNum (100)) False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (IntNum (1000000001)) (IntNum (1000000000)) (IntNum (1000000000)) False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 (IntNum ((-3))) (IntNum ((-5))) (IntNum ((-4))) False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 (IntNum (2)) (IntNum ((-10))) (IntNum ((-6))) False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 (IntNum (200)) (IntNum (200)) (IntNum ((-4))) False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 (IntNum (50000)) (IntNum (301)) (IntNum (50000)) False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 (IntNum ((-5))) (IntNum (20)) (IntNum ((-2))) False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 (IntNum (1000000000)) (IntNum ((-2))) (IntNum (201)) False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (IntNum (50001)) (IntNum (0)) (IntNum (1000000001)) False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 (IntNum (1000000000)) (IntNum ((-4))) (IntNum (3)) False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (IntNum (300)) (IntNum (0)) (IntNum (300)) True
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (IntNum (200)) (IntNum (200)) (IntNum ((-24))) False
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (IntNum (1000000001)) (IntNum (200)) (IntNum (0)) False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (IntNum (20)) (IntNum (21)) (IntNum (20)) False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (FloatNum ((-123.7))) (IntNum ((-20))) (FloatNum ((-123.7))) False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (IntNum (10)) (IntNum ((-6))) (IntNum (50001)) False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 (IntNum (11)) (IntNum (2)) (IntNum ((-4))) False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (IntNum (11)) (IntNum ((-4))) (IntNum (10)) False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 (IntNum ((-1))) (IntNum (21)) (IntNum (20)) True
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 (IntNum (22)) (IntNum (20)) (IntNum (100)) False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 (IntNum (10)) (IntNum (19)) (IntNum (19)) False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 (IntNum ((-50000))) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (IntNum ((-25))) (IntNum ((-25))) (IntNum ((-25))) False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 (IntNum ((-49999))) (IntNum ((-50000))) (IntNum (2)) False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 (IntNum ((-3))) (IntNum (1)) (IntNum (1)) False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 (IntNum (3)) (IntNum (2)) (IntNum (1)) True
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (IntNum ((-24))) (IntNum (100)) (IntNum (100000)) False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 (IntNum (200)) (IntNum (199)) (IntNum (199)) False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 (IntNum (50001)) (IntNum (1000000001)) (IntNum (1000000001)) False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (IntNum (2)) (IntNum (3)) (IntNum (2)) False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 (IntNum (50001)) (IntNum (1)) (IntNum (2)) False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (IntNum ((-1))) (IntNum (0)) (IntNum ((-1))) True
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 (IntNum ((-24))) (IntNum ((-4))) (IntNum ((-5))) False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 (IntNum (1000000000)) (IntNum ((-25))) (IntNum ((-3))) False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 (IntNum (200)) (IntNum (198)) (IntNum (199)) False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (IntNum (20)) (IntNum (100)) (IntNum ((-1))) False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 (IntNum (10)) (IntNum (1000000002)) (IntNum (10)) False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (IntNum (1000000001)) (IntNum (300)) (IntNum ((-4))) False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 (IntNum ((-25))) (IntNum (100)) (IntNum ((-1))) False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (IntNum (200)) (IntNum (101)) (IntNum ((-3))) False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (IntNum (101)) (IntNum (200)) (IntNum (300)) False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 (IntNum ((-4))) (IntNum (199)) (IntNum ((-6))) False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (IntNum (1000000000)) (IntNum (50000)) (IntNum (1000000000)) False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (IntNum ((-5))) (IntNum ((-15))) (IntNum ((-15))) False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 (IntNum (1000000001)) (IntNum (19)) (IntNum (1000000001)) False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 (IntNum ((-10))) (IntNum ((-2))) (IntNum ((-3))) False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 (IntNum (1000000001)) (IntNum ((-5))) (IntNum (1000000000)) False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (FloatNum (143.7)) (FloatNum (151.59643597863078)) (FloatNum (136.0442877868332)) False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 (IntNum (11)) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 (IntNum (50001)) (IntNum (99)) (IntNum ((-6))) False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (IntNum ((-999999999))) (IntNum (1000000000)) (IntNum ((-999999999))) False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 (IntNum ((-49999))) (IntNum ((-4))) (IntNum ((-5))) False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 (IntNum (10)) (IntNum ((-7))) (IntNum ((-6))) False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 (IntNum (19)) (IntNum ((-6))) (IntNum (19)) False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 (IntNum ((-2))) (IntNum ((-4))) (IntNum ((-3))) False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (IntNum (21)) (IntNum (21)) (IntNum (20)) False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 (IntNum (10)) (IntNum (20)) (IntNum (200)) False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 (IntNum (200)) (IntNum (200)) (IntNum ((-20))) False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 (IntNum (1000000000)) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (IntNum (11)) (IntNum ((-1))) (IntNum ((-21))) False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 (IntNum ((-20))) (FloatNum (136.0442877868332)) (FloatNum (136.0442877868332)) False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (IntNum (201)) (IntNum (50001)) (IntNum (300)) False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (IntNum (0)) (IntNum (0)) (IntNum (300)) False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 (IntNum (1000000001)) (IntNum (0)) (IntNum ((-5))) False
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (IntNum (1000000000)) (IntNum ((-21))) (IntNum ((-2))) False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 (IntNum ((-49999))) (IntNum ((-5))) (IntNum (2)) False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (FloatNum (143.7)) (IntNum (100000)) (FloatNum (151.59643597863078)) False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 (IntNum ((-15))) (IntNum ((-15))) (IntNum ((-15))) False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 (IntNum (201)) (IntNum ((-1))) (IntNum ((-1))) False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 (FloatNum (143.7)) (FloatNum ((-123.7))) (FloatNum ((-123.7))) False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (IntNum (101)) (IntNum (198)) (IntNum ((-49999))) False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 (IntNum (1000000000)) (IntNum ((-20))) (IntNum ((-25))) False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (IntNum (3)) (IntNum (11)) (IntNum ((-6))) False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 (IntNum ((-49999))) (IntNum ((-6))) (IntNum (2)) False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (IntNum (1)) (IntNum (1000000000)) (IntNum (1000000001)) True
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 (IntNum (2)) (IntNum (20)) (IntNum (2)) False
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 (IntNum (1000000000)) (IntNum (999999999)) (IntNum (1000000000)) False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 (IntNum ((-6))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 (IntNum (1000000001)) (IntNum (3)) (IntNum (1000000000)) False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 (IntNum ((-49999))) (IntNum (22)) (IntNum (2)) False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (IntNum ((-4))) (IntNum ((-4))) (IntNum (198)) False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 (IntNum (11)) (IntNum ((-15))) (IntNum (10)) False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 (IntNum ((-2))) (IntNum (200)) (IntNum ((-2))) False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 (IntNum (3)) (IntNum (2)) (IntNum (1000000000)) False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 (IntNum ((-25))) (IntNum ((-7))) (IntNum (200)) False
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 (IntNum (1)) (IntNum (0)) (IntNum (300)) False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (IntNum (11)) (IntNum ((-2))) (IntNum (11)) False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 (IntNum (100000)) (IntNum ((-2))) (IntNum (1000000001)) False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 (IntNum (50001)) (IntNum (10)) (IntNum (11)) False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 (IntNum (1000000000)) (IntNum (50001)) (IntNum (1000000001)) False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 (IntNum (100)) (IntNum (50001)) (IntNum (1000000001)) False
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (IntNum (10)) (IntNum (22)) (IntNum ((-7))) False
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 (IntNum (19)) (IntNum (10)) (IntNum ((-50000))) False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 (IntNum (20)) (IntNum (19)) (IntNum (20)) False
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 (IntNum (10)) (IntNum (20)) (IntNum ((-21))) False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 (IntNum (1000000002)) (IntNum (1000000001)) (IntNum (0)) False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 (IntNum ((-6))) (IntNum (50001)) (IntNum (50001)) False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (IntNum (50000)) (IntNum ((-7))) (IntNum (50000)) False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (IntNum (1000000002)) (IntNum ((-4))) (IntNum (1000000002)) False
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (IntNum (201)) (IntNum (50000)) (IntNum (201)) False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (IntNum (1000000000)) (IntNum (200)) (IntNum (200)) False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (IntNum ((-5))) (IntNum (20)) (IntNum ((-5))) False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (IntNum (11)) (IntNum ((-7))) (IntNum ((-6))) False
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (IntNum (20)) (IntNum (1)) (IntNum (19)) True
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (IntNum (20)) (IntNum ((-24))) (IntNum ((-7))) False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (IntNum ((-14))) (IntNum ((-15))) (IntNum ((-15))) False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 (IntNum (1000000000)) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 (IntNum ((-5))) (IntNum (99999)) (IntNum ((-3))) False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (IntNum (2)) (IntNum ((-6))) (IntNum ((-6))) False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (IntNum (19)) (IntNum ((-50000))) (IntNum (1000000002)) False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (IntNum (10)) (IntNum (100)) (IntNum ((-1))) False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 (IntNum (1000000002)) (IntNum (101)) (IntNum (1000000001)) False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 (IntNum ((-27))) (IntNum (201)) (IntNum ((-4))) False
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (IntNum (300)) (IntNum (100000)) (IntNum (10)) False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (IntNum ((-9))) (IntNum ((-25))) (IntNum ((-9))) False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 (IntNum ((-5))) (IntNum ((-5))) (IntNum ((-3))) False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 (IntNum (1)) (IntNum (1000000001)) (IntNum (1)) False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (IntNum ((-4))) (IntNum ((-5))) (IntNum (2)) False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (IntNum ((-3))) (IntNum (10)) (IntNum ((-4))) False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (IntNum ((-20))) (IntNum ((-3))) (IntNum (0)) False
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 (IntNum (1)) (IntNum ((-10))) (IntNum ((-6))) False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (FloatNum (151.59643597863078)) (FloatNum ((-124.59665163665338))) (IntNum ((-20))) False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 (IntNum (20)) (IntNum ((-2))) (IntNum ((-2))) False
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (IntNum (11)) (IntNum ((-49999))) (IntNum ((-4))) False
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 (IntNum (1000000000)) (IntNum ((-3))) (IntNum ((-2))) False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (IntNum (201)) (IntNum (300)) (IntNum ((-3))) False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (IntNum ((-4))) (IntNum ((-5))) (IntNum (198)) False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (IntNum ((-2))) (IntNum (0)) (IntNum ((-1))) False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 (IntNum (10)) (IntNum (10)) (IntNum (300)) False
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 (IntNum (2)) (IntNum (21)) (IntNum (2)) False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (IntNum (1)) (IntNum (0)) (IntNum ((-25))) False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 (IntNum ((-6))) (IntNum ((-7))) (IntNum ((-6))) False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 (IntNum (10)) (IntNum ((-7))) (IntNum (10)) False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 (IntNum (100000)) (IntNum (50000)) (IntNum ((-14))) False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 (IntNum (1000000001)) (IntNum ((-15))) (IntNum ((-5))) False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 (IntNum ((-10))) (IntNum ((-2))) (IntNum ((-2))) False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 (IntNum ((-3))) (IntNum ((-2))) (IntNum (101)) False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 (IntNum (1000000000)) (IntNum ((-20))) (IntNum (198)) False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (IntNum (50000)) (IntNum (301)) (IntNum ((-21))) False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (IntNum (300)) (IntNum (300)) (IntNum ((-2))) False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (IntNum ((-50000))) (IntNum (19)) (IntNum ((-15))) False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 (IntNum (50000)) (IntNum (99)) (IntNum (2)) False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (IntNum (100)) (IntNum ((-2))) (IntNum (100)) False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 (IntNum ((-49999))) (IntNum (99)) (IntNum ((-50000))) False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (IntNum ((-24))) (IntNum ((-14))) (IntNum (300)) False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (IntNum ((-9))) (IntNum (200)) (IntNum (0)) False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (IntNum ((-6))) (IntNum (50000)) (IntNum (50001)) False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (IntNum (0)) (IntNum (21)) (IntNum (20)) False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (IntNum ((-6))) (IntNum (20)) (IntNum (0)) False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (IntNum (50001)) (IntNum (1000000002)) (IntNum (1000000001)) False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (IntNum (1000000001)) (IntNum (1)) (IntNum (0)) False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (IntNum ((-4))) (IntNum (21)) (IntNum ((-5))) False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (IntNum (10)) (IntNum ((-7))) (IntNum ((-7))) False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 (IntNum ((-3))) (IntNum ((-6))) (IntNum ((-5))) False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (IntNum ((-15))) (IntNum ((-5))) (IntNum (10)) True
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (IntNum ((-4))) (IntNum (20)) (IntNum ((-4))) False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 (IntNum (100000)) (IntNum (100)) (IntNum ((-15))) False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 (IntNum ((-6))) (IntNum (50001)) (IntNum (50002)) False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (IntNum (1000000000)) (IntNum (300)) (IntNum ((-26))) False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (IntNum ((-25))) (IntNum (1000000000)) (IntNum (1000000000)) False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 (IntNum ((-5))) (IntNum (10)) (IntNum ((-15))) True
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 (IntNum ((-20))) (IntNum ((-7))) (IntNum (200)) False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (IntNum (20)) (IntNum ((-6))) (IntNum (20)) False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 (IntNum ((-21))) (IntNum ((-5))) (IntNum ((-2))) False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 (IntNum (20)) (IntNum (100000)) (IntNum (19)) False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (IntNum (2)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (IntNum (1000000001)) (IntNum (10)) (IntNum ((-6))) False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 (IntNum (999999998)) (IntNum (2)) (IntNum (1000000002)) False
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (IntNum (9)) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 (IntNum ((-49999))) (IntNum (21)) (IntNum (2)) False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (IntNum (1000000001)) (IntNum (1000000002)) (IntNum (1000000001)) False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 (IntNum (11)) (IntNum ((-3))) (IntNum (10)) False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (IntNum (20)) (IntNum (19)) (IntNum ((-7))) False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (IntNum (50002)) (IntNum ((-4))) (IntNum ((-3))) False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (IntNum (300)) (IntNum (100000)) (IntNum (300)) False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 (IntNum (99)) (IntNum ((-24))) (IntNum ((-7))) False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 (IntNum (20)) (IntNum ((-6))) (IntNum (21)) False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 (IntNum ((-24))) (IntNum (21)) (IntNum (100)) False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (IntNum (100)) (IntNum (300)) (IntNum ((-3))) False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 (IntNum (201)) (IntNum (201)) (IntNum (300)) False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 (IntNum ((-3))) (IntNum ((-20))) (IntNum ((-20))) False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 (IntNum ((-50000))) (IntNum ((-21))) (IntNum ((-3))) False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 (IntNum (3)) (IntNum (2)) (IntNum (0)) False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (IntNum (1000000000)) (IntNum (50001)) (IntNum (50002)) False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 (IntNum (101)) (IntNum (200)) (IntNum (100)) False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 (IntNum (201)) (IntNum (100)) (IntNum (201)) False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 (IntNum ((-1))) (IntNum (0)) (IntNum ((-7))) False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 (IntNum (10)) (IntNum (300)) (IntNum (10)) False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 (IntNum (9)) (IntNum (999999998)) (IntNum ((-5))) False
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 (IntNum ((-5))) (IntNum ((-6))) (IntNum ((-4))) False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 (IntNum (999999998)) (IntNum ((-2))) (IntNum (200)) False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 (IntNum (1)) (IntNum (1)) (IntNum ((-25))) False
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 (IntNum (1)) (IntNum (1)) (IntNum (2)) True
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 (IntNum ((-4))) (IntNum ((-3))) (IntNum ((-4))) False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 (IntNum ((-27))) (IntNum (1000000001)) (IntNum (0)) False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 (IntNum (1000000002)) (IntNum (19)) (IntNum (1000000002)) False
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 (IntNum (11)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 (IntNum (1000000002)) (IntNum (1000000001)) (IntNum (19)) False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 (IntNum ((-1))) (IntNum (200)) (IntNum ((-7))) False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 (IntNum (100)) (IntNum (11)) (IntNum (3)) False
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 (IntNum ((-14))) (IntNum (999999998)) (IntNum (200)) False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 (IntNum ((-49999))) (IntNum ((-50000))) (IntNum (0)) False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 (IntNum (50002)) (IntNum (21)) (IntNum ((-3))) False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 (IntNum (1000000003)) (IntNum (200)) (IntNum (1000000001)) False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 (IntNum (1000000002)) (IntNum (0)) (IntNum (1000000001)) False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 (IntNum (1)) (IntNum (11)) (IntNum (11)) False
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 (IntNum ((-3))) (IntNum (200)) (IntNum ((-3))) False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 (IntNum (21)) (IntNum (20)) (IntNum ((-2))) False
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 (IntNum (0)) (IntNum (300)) (IntNum (301)) False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 (IntNum ((-24))) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 (FloatNum (143.7)) (IntNum ((-49999))) (FloatNum (143.7)) False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 (IntNum (19)) (IntNum (100)) (IntNum (100)) False
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 (IntNum (1000000001)) (IntNum (201)) (IntNum ((-6))) False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 (IntNum (199)) (IntNum ((-7))) (IntNum ((-6))) False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 (IntNum ((-5))) (IntNum (2)) (IntNum ((-4))) False
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 (IntNum ((-25))) (IntNum ((-6))) (IntNum (1)) False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 (IntNum ((-7))) (IntNum (199)) (IntNum (199)) False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 (IntNum ((-2))) (IntNum (0)) (IntNum (0)) False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 (IntNum ((-15))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 (FloatNum (143.7)) (FloatNum (143.08000353404876)) (FloatNum (143.08000353404876)) False
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 (IntNum (2)) (IntNum ((-6))) (IntNum ((-20))) False
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 (IntNum (1000000003)) (IntNum (1000000001)) (IntNum (19)) False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 (IntNum (1)) (IntNum ((-15))) (IntNum (300)) False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 (IntNum ((-6))) (IntNum (1000000001)) (IntNum ((-6))) False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 (IntNum (50001)) (IntNum (50001)) (IntNum (1000000000)) False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 (IntNum (11)) (IntNum (199)) (IntNum (19)) False
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 (IntNum (9)) (IntNum (1000000001)) (IntNum (0)) False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 (IntNum ((-2))) (IntNum ((-1))) (IntNum (1)) True
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 (IntNum (19)) (IntNum (999999998)) (IntNum (200)) False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 (IntNum (300)) (IntNum (50000)) (IntNum (300)) False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 (IntNum (50000)) (IntNum ((-8))) (IntNum (50000)) False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 (IntNum ((-14))) (IntNum ((-4))) (IntNum ((-5))) False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 (IntNum (20)) (IntNum ((-2))) (IntNum (20)) False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 (IntNum (1000000001)) (IntNum ((-1))) (IntNum (1)) False
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 (IntNum ((-5))) (IntNum (99999)) (IntNum (100000)) False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 (IntNum ((-49999))) (IntNum ((-49999))) (IntNum ((-49999))) False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 (IntNum ((-2))) (IntNum ((-25))) (IntNum (50000)) False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 (IntNum (1)) (IntNum (0)) (IntNum ((-24))) False
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 (IntNum ((-50000))) (IntNum (1000000000)) (IntNum ((-25))) False
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 (IntNum (3)) (IntNum (1000000000)) (IntNum (3)) False
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 (IntNum ((-1))) (IntNum (99)) (IntNum ((-1))) False
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 (IntNum ((-4))) (IntNum (21)) (IntNum ((-4))) False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 (FloatNum (109.64177492880286)) (FloatNum (151.59643597863078)) (FloatNum (136.0442877868332)) False
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 (IntNum ((-49999))) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 (IntNum ((-15))) (IntNum (100)) (IntNum ((-24))) False
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 (IntNum (100)) (IntNum ((-24))) (IntNum (99)) False
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 (IntNum ((-14))) (IntNum (50002)) (IntNum ((-1))) False
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 (IntNum (10)) (IntNum (100)) (IntNum ((-16))) False
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 (IntNum ((-24))) (IntNum (11)) (IntNum (2)) False
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 (IntNum ((-25))) (IntNum (300)) (IntNum (50000)) False
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 (IntNum ((-21))) (IntNum ((-20))) (IntNum ((-9))) False
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 (IntNum (19)) (IntNum (19)) (IntNum (19)) False
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 (IntNum ((-999999999))) (IntNum (21)) (IntNum (50000)) False
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 (IntNum (1000000000)) (IntNum (200)) (IntNum (199)) False
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 (IntNum (1000000000)) (IntNum (999999999)) (IntNum (1000000001)) False
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 (IntNum (50000)) (IntNum (50000)) (IntNum (50000)) False
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 (IntNum ((-8))) (IntNum (200)) (IntNum (0)) False
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 (IntNum (1000000001)) (IntNum (2)) (IntNum (3)) False
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 (IntNum (100000)) (IntNum (0)) (IntNum (50000)) False
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 (IntNum (1)) (IntNum (300)) (IntNum (1)) False
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 (IntNum ((-3))) (IntNum (1)) (IntNum (50001)) False
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 (IntNum (11)) (IntNum (20)) (IntNum (2)) False
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 (IntNum (10)) (IntNum (10)) (IntNum (10)) False
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 (IntNum ((-3))) (IntNum (11)) (IntNum ((-5))) False
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 (IntNum (101)) (IntNum ((-14))) (IntNum (101)) False
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 (IntNum (9)) (IntNum (21)) (IntNum (20)) False
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 (IntNum (1000000001)) (IntNum (50000)) (IntNum (1000000000)) False
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 (IntNum (299)) (IntNum ((-8))) (IntNum (301)) False
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 (IntNum ((-2))) (IntNum ((-25))) (IntNum (50001)) False
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 (IntNum ((-5))) (IntNum ((-6))) (IntNum (2)) False
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 (IntNum (1)) (IntNum (2)) (IntNum ((-4))) False
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 (IntNum ((-25))) (IntNum (3)) (IntNum (2)) False
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 (IntNum (50000)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 (IntNum ((-21))) (IntNum (1000000000)) (IntNum (3)) False
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 (IntNum (19)) (IntNum (3)) (IntNum (21)) False
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 (IntNum (201)) (IntNum (201)) (IntNum (201)) False
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 (IntNum ((-5))) (IntNum ((-20))) (IntNum ((-6))) False
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 (IntNum (20)) (IntNum (0)) (IntNum ((-1))) False
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 (IntNum ((-4))) (IntNum ((-1))) (IntNum (100000)) False
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 (IntNum ((-24))) (IntNum ((-50000))) (IntNum ((-5))) False
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 (IntNum (0)) (IntNum ((-25))) (IntNum (1000000001)) False
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 (IntNum ((-9))) (IntNum ((-24))) (IntNum (100)) False
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 (IntNum (0)) (IntNum (0)) (IntNum (198)) False
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 (IntNum ((-9))) (IntNum (100)) (IntNum ((-9))) False
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 (IntNum (301)) (IntNum (50001)) (IntNum (50002)) False
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 (IntNum (11)) (IntNum ((-20))) (IntNum (2)) False
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 (IntNum (101)) (IntNum (101)) (IntNum (101)) False
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 (IntNum (1000000001)) (IntNum (2)) (IntNum (2)) False
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 (IntNum ((-8))) (IntNum (1000000002)) (IntNum (1000000001)) False
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 (IntNum ((-999999999))) (IntNum ((-25))) (IntNum ((-10))) False
  putStrLn "ok 1005 HEP_OK_TOKEN"
  check 1006 (IntNum (19)) (IntNum (301)) (IntNum ((-14))) False
  putStrLn "ok 1006 HEP_OK_TOKEN"
  check 1007 (IntNum (101)) (IntNum (300)) (IntNum ((-15))) False
  putStrLn "ok 1007 HEP_OK_TOKEN"
  check 1008 (IntNum ((-7))) (IntNum ((-5))) (IntNum ((-5))) False
  putStrLn "ok 1008 HEP_OK_TOKEN"
  check 1009 (IntNum ((-10))) (IntNum (100)) (IntNum ((-2))) False
  putStrLn "ok 1009 HEP_OK_TOKEN"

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
