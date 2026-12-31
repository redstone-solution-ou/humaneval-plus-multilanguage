module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

sameResult :: Maybe Value -> Maybe Value -> Bool
sameResult (Just (FloatValue r)) (Just (FloatValue e)) =
  r == e || abs (r - e) <= 1e-06 + 1e-7 * abs e
sameResult r e = r == e

check :: Int -> Value -> Value -> Maybe Value -> IO ()
check c a b expected = do
  let result = compareOne a b
  unless (sameResult result expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (IntValue (1)) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (IntValue (1)) (FloatValue (2.5)) ((Just (FloatValue (2.5))))
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (IntValue (2)) (IntValue (3)) ((Just (IntValue (3))))
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (IntValue (5)) (IntValue (6)) ((Just (IntValue (6))))
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (IntValue (1)) (StrValue ("2,3")) ((Just (StrValue ("2,3"))))
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (StrValue ("5,1")) (StrValue ("6")) ((Just (StrValue ("6"))))
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (StrValue ("1")) (StrValue ("2")) ((Just (StrValue ("2"))))
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (StrValue ("1")) (IntValue (1)) (Nothing)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (IntValue (3)) (IntValue (3)) (Nothing)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (IntValue ((-1))) (IntValue ((-1))) (Nothing)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (IntValue (0)) (IntValue (0)) (Nothing)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (FloatValue ((-2.5))) (FloatValue (2.5)) ((Just (FloatValue (2.5))))
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (IntValue (10)) (StrValue ("10.0")) (Nothing)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (StrValue ("5,000")) (IntValue (5000)) ((Just (IntValue (5000))))
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (StrValue ("7.3")) (FloatValue (7.3)) (Nothing)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (IntValue ((-3))) (StrValue ("-3.0")) (Nothing)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (StrValue ("-4,1")) (StrValue ("-4.0")) ((Just (StrValue ("-4.0"))))
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (FloatValue ((-2.0))) (IntValue (3)) ((Just (IntValue (3))))
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (IntValue (1)) (IntValue (0)) ((Just (IntValue (1))))
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (StrValue ("77.3")) (StrValue ("7.3")) ((Just (StrValue ("77.3"))))
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (IntValue (10)) (IntValue (0)) ((Just (IntValue (10))))
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (FloatValue ((-1.0425166390148266))) (FloatValue ((-1.123543564552395))) ((Just (FloatValue ((-1.0425166390148266)))))
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (StrValue ("5,000")) (IntValue (4999)) ((Just (IntValue (4999))))
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (StrValue ("773.3")) (StrValue ("7.3")) ((Just (StrValue ("773.3"))))
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (IntValue (1)) (IntValue ((-1))) ((Just (IntValue (1))))
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (StrValue ("7.3")) (FloatValue ((-2.5))) ((Just (StrValue ("7.3"))))
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (IntValue (5000)) (IntValue (0)) ((Just (IntValue (5000))))
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (IntValue (4999)) (IntValue (5000)) ((Just (IntValue (5000))))
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (IntValue (4999)) (IntValue ((-1))) ((Just (IntValue (4999))))
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (StrValue ("7.3")) (FloatValue ((-2.0))) ((Just (StrValue ("7.3"))))
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (IntValue ((-1))) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (StrValue ("7.30")) (StrValue ("-3.0")) ((Just (StrValue ("7.30"))))
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (IntValue (10)) (StrValue ("77.3")) ((Just (StrValue ("77.3"))))
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (IntValue (5001)) (IntValue (0)) ((Just (IntValue (5001))))
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (IntValue (5000)) (IntValue (5001)) ((Just (IntValue (5001))))
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (IntValue (5000)) (IntValue (5000)) (Nothing)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (IntValue (0)) (IntValue (5001)) ((Just (IntValue (5001))))
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (FloatValue ((-2.0))) (FloatValue (2.5)) ((Just (FloatValue (2.5))))
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (IntValue (10)) (IntValue ((-1))) ((Just (IntValue (10))))
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (StrValue ("5,0050")) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (IntValue (11)) (IntValue (10)) ((Just (IntValue (11))))
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (StrValue ("7.3")) (StrValue ("7.3")) (Nothing)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (IntValue ((-1))) (IntValue ((-3))) ((Just (IntValue ((-1)))))
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (IntValue (10)) (IntValue (10)) (Nothing)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (IntValue (10)) (StrValue ("1.0")) ((Just (IntValue (10))))
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (IntValue (0)) (IntValue (4999)) ((Just (IntValue (4999))))
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (StrValue ("5,000")) (StrValue ("5,000")) (Nothing)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (IntValue (4999)) (IntValue (5001)) ((Just (IntValue (5001))))
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (StrValue ("773.3")) (IntValue (5000)) ((Just (IntValue (5000))))
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (IntValue (5000)) (IntValue (3)) ((Just (IntValue (5000))))
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (IntValue (2)) (IntValue (1)) ((Just (IntValue (2))))
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (StrValue ("5,000")) (StrValue ("05,000")) (Nothing)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (IntValue (0)) (IntValue ((-1))) ((Just (IntValue (0))))
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (IntValue (3)) (IntValue (0)) ((Just (IntValue (3))))
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (IntValue (3)) (IntValue ((-1))) ((Just (IntValue (3))))
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (IntValue ((-1))) (StrValue ("77.3")) ((Just (StrValue ("77.3"))))
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (IntValue (1)) (IntValue (5001)) ((Just (IntValue (5001))))
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (IntValue (5001)) (IntValue ((-3))) ((Just (IntValue (5001))))
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (FloatValue (1.496091849454374)) (FloatValue (2.5)) ((Just (FloatValue (2.5))))
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (FloatValue ((-2.0))) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (IntValue ((-1))) (IntValue ((-2))) ((Just (IntValue ((-1)))))
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (IntValue ((-3))) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (FloatValue ((-1.0425166390148266))) (FloatValue ((-1.0425166390148266))) (Nothing)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (IntValue (9)) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (IntValue (5002)) (IntValue ((-3))) ((Just (IntValue (5002))))
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (IntValue (1)) (IntValue (1)) (Nothing)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (FloatValue (1.496091849454374)) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (IntValue (4999)) (IntValue (1)) ((Just (IntValue (4999))))
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (IntValue (1)) (IntValue (9)) ((Just (IntValue (9))))
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (IntValue ((-3))) (IntValue ((-3))) (Nothing)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (IntValue (0)) (IntValue (1)) ((Just (IntValue (1))))
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (IntValue ((-3))) (IntValue ((-2))) ((Just (IntValue ((-2)))))
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (StrValue ("11.0")) (StrValue ("1.0")) ((Just (StrValue ("11.0"))))
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (StrValue ("7.3")) (StrValue ("-4,1")) ((Just (StrValue ("7.3"))))
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (IntValue (10)) (IntValue (5000)) ((Just (IntValue (5000))))
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (IntValue (5002)) (IntValue (5000)) ((Just (IntValue (5002))))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (IntValue ((-3))) (IntValue (5000)) ((Just (IntValue (5000))))
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (FloatValue (7.3)) (FloatValue (7.3)) (Nothing)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (StrValue ("7.3")) (FloatValue (1.496091849454374)) ((Just (StrValue ("7.3"))))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (FloatValue ((-2.0))) (IntValue (5002)) ((Just (IntValue (5002))))
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (IntValue (41)) (IntValue (40)) ((Just (IntValue (41))))
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (StrValue ("-4.0")) (StrValue ("-4.0")) (Nothing)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (FloatValue (2.5)) (IntValue (5002)) ((Just (IntValue (5002))))
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (IntValue (4999)) (IntValue (4999)) (Nothing)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (IntValue (1)) (IntValue ((-2))) ((Just (IntValue (1))))
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (FloatValue ((-1.123543564552395))) (FloatValue (2.5)) ((Just (FloatValue (2.5))))
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (IntValue (9)) (StrValue ("77.3")) ((Just (StrValue ("77.3"))))
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (IntValue (41)) (IntValue ((-2))) ((Just (IntValue (41))))
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (IntValue (5000)) (IntValue (2)) ((Just (IntValue (5000))))
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (IntValue (9)) (StrValue ("10.0")) ((Just (StrValue ("10.0"))))
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (FloatValue ((-1.123543564552395))) (IntValue (3)) ((Just (IntValue (3))))
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (FloatValue ((-2.0))) (FloatValue ((-2.0))) (Nothing)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (IntValue (5002)) (StrValue ("77.3")) ((Just (IntValue (5002))))
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (IntValue (10)) (IntValue (5002)) ((Just (IntValue (5002))))
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (IntValue (1)) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (IntValue (11)) (IntValue (0)) ((Just (IntValue (11))))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (IntValue (5000)) (IntValue (4998)) ((Just (IntValue (5000))))
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (FloatValue (1.496091849454374)) (FloatValue ((-1.0425166390148266))) ((Just (FloatValue (1.496091849454374))))
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (IntValue ((-2))) (IntValue (4999)) ((Just (IntValue (4999))))
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (StrValue ("7.33")) (StrValue ("7.3")) ((Just (StrValue ("7.33"))))
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (IntValue ((-2))) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (StrValue ("-4,1")) (StrValue ("7.3")) ((Just (StrValue ("7.3"))))
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 (IntValue (10)) (StrValue ("-4,1")) ((Just (IntValue (10))))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (IntValue (40)) (IntValue ((-2))) ((Just (IntValue (40))))
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (IntValue (11)) (IntValue (11)) (Nothing)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (StrValue ("05,000")) (StrValue ("1.0")) ((Just (StrValue ("05,000"))))
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (StrValue ("11.0")) (StrValue ("77.3")) ((Just (StrValue ("77.3"))))
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (IntValue ((-3))) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 (FloatValue ((-9.876))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (StrValue ("-8,9")) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (StrValue ("1.23")) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 (StrValue ("-6.7")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (StrValue ("3")) (StrValue ("3.0")) (Nothing)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (StrValue ("-2")) (StrValue ("-2.0")) (Nothing)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (StrValue ("0")) (IntValue (0)) (Nothing)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (IntValue (1)) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (StrValue ("1.25")) (StrValue ("1,250")) (Nothing)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (StrValue ("1,45")) (StrValue ("1.25")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (StrValue ("15,415")) (StrValue ("1,45")) ((Just (StrValue ("15,415"))))
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (StrValue ("3")) (StrValue ("1.25")) ((Just (StrValue ("3"))))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (StrValue ("6.7")) (StrValue ("1.25")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (StrValue ("1,45")) (StrValue ("1.225")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (StrValue ("1.25")) (StrValue ("1.25")) (Nothing)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (StrValue ("1,45")) (IntValue (0)) ((Just (StrValue ("1,45"))))
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (StrValue ("0")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (StrValue ("1.25")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (StrValue ("00")) (IntValue (0)) (Nothing)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 (StrValue ("15.25")) (StrValue ("1.25")) ((Just (StrValue ("15.25"))))
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (FloatValue ((-7.915238266264661))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (StrValue ("7")) (StrValue ("1.25")) ((Just (StrValue ("7"))))
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (IntValue (1)) (IntValue ((-3))) ((Just (IntValue (1))))
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (StrValue ("1")) (StrValue ("1.125")) ((Just (StrValue ("1.125"))))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (IntValue (1)) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (StrValue ("3,415")) (StrValue ("41,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (FloatValue ((-8.74973784205587))) (FloatValue ((-9.876))) ((Just (FloatValue ((-8.74973784205587)))))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (StrValue ("-9.123")) (StrValue ("-9.123")) (Nothing)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (StrValue ("-9.12")) (StrValue ("-9.123")) ((Just (StrValue ("-9.12"))))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (StrValue ("1.205")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (StrValue ("3")) (StrValue ("15.25")) ((Just (StrValue ("15.25"))))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (IntValue ((-3))) (FloatValue ((-7.915238266264661))) ((Just (IntValue ((-3)))))
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (StrValue ("-2.0")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (StrValue ("00")) (StrValue ("00")) (Nothing)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (StrValue ("3")) (StrValue ("1.205")) ((Just (StrValue ("3"))))
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 (StrValue ("1.225")) (StrValue ("1.225")) (Nothing)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (StrValue ("-8,9")) (StrValue ("00")) ((Just (StrValue ("00"))))
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (StrValue ("1.23")) (StrValue ("1.225")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (StrValue ("15.25")) (StrValue ("15.25")) (Nothing)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 (StrValue ("3")) (StrValue ("1.215")) ((Just (StrValue ("3"))))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (StrValue ("6.7")) (StrValue ("-15,4159")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (StrValue ("1,250")) (StrValue ("1.2")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (StrValue ("3.0")) (StrValue ("-2.0")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (StrValue ("16.7")) (StrValue ("16.7")) (Nothing)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 (StrValue ("15,415")) (StrValue ("1")) ((Just (StrValue ("15,415"))))
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (StrValue ("41,45")) (StrValue ("41,45")) (Nothing)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (IntValue ((-2))) (IntValue ((-3))) ((Just (IntValue ((-2)))))
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (FloatValue (2.767386384178415)) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (StrValue ("41,45")) (StrValue ("4,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (StrValue ("145")) (StrValue ("145")) (Nothing)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 (StrValue ("-6.7")) (StrValue ("-2.0")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (FloatValue ((-7.654))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (StrValue ("00")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (FloatValue ((-8.74973784205587))) (FloatValue ((-8.74973784205587))) (Nothing)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (StrValue ("1.23")) (StrValue ("16.7")) ((Just (StrValue ("16.7"))))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (StrValue ("1,45")) (StrValue ("1,45")) (Nothing)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (StrValue ("0")) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (StrValue ("1,45")) (StrValue ("1,4")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (StrValue ("1,45")) (StrValue ("1,")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (StrValue ("33")) (StrValue ("1.25")) ((Just (StrValue ("33"))))
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (StrValue ("00")) (IntValue ((-1))) ((Just (StrValue ("00"))))
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (FloatValue ((-12.967215344684003))) (FloatValue ((-4.51094653769451))) ((Just (FloatValue ((-4.51094653769451)))))
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (StrValue ("1.20")) (StrValue ("33.0")) ((Just (StrValue ("33.0"))))
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (StrValue ("1.23")) (StrValue ("-6.7")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (StrValue ("1.23")) (StrValue ("1.125")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (StrValue ("1.215")) (StrValue ("1.215")) (Nothing)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (StrValue ("1")) (StrValue ("15,415")) ((Just (StrValue ("15,415"))))
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 (StrValue ("1.25")) (StrValue ("6337")) ((Just (StrValue ("6337"))))
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (StrValue ("-.123")) (StrValue ("-.123")) (Nothing)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (StrValue ("0")) (IntValue ((-1))) ((Just (StrValue ("0"))))
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (StrValue ("1.25")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (StrValue ("1.23")) (StrValue ("1.1")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (StrValue ("0")) (StrValue ("0")) (Nothing)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (StrValue ("33.0")) (StrValue ("1.215")) ((Just (StrValue ("33.0"))))
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (StrValue ("1")) (StrValue ("1.225")) ((Just (StrValue ("1.225"))))
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (StrValue ("1.0205")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (StrValue ("0")) (IntValue ((-2))) ((Just (StrValue ("0"))))
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (StrValue ("415")) (StrValue ("41,45")) ((Just (StrValue ("415"))))
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (FloatValue ((-12.774935986016603))) (FloatValue ((-12.967215344684003))) ((Just (FloatValue ((-12.774935986016603)))))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (StrValue (".0")) (StrValue ("-2.0")) ((Just (StrValue (".0"))))
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (StrValue ("1.1")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 (StrValue ("1.23")) (StrValue ("1.23")) (Nothing)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (StrValue ("000")) (StrValue ("1,")) ((Just (StrValue ("1,"))))
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 (StrValue ("415")) (StrValue ("415")) (Nothing)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (StrValue ("2151,250")) (StrValue ("1.2155")) ((Just (StrValue ("2151,250"))))
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (IntValue ((-2))) (IntValue ((-1))) ((Just (IntValue ((-1)))))
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (FloatValue ((-7.915238266264661))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (StrValue ("3")) (StrValue ("3")) (Nothing)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (StrValue ("-9.12")) (StrValue ("415")) ((Just (StrValue ("415"))))
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (StrValue ("1.20")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (FloatValue ((-12.774935986016603))) (FloatValue ((-12.774935986016603))) (Nothing)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (IntValue (34)) (IntValue ((-2))) ((Just (IntValue (34))))
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (StrValue ("-2.000")) (StrValue ("-2.0")) (Nothing)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (StrValue ("41,45")) (StrValue ("6.7")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (StrValue ("11.23")) (StrValue ("1.225")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (StrValue ("-9.12")) (StrValue ("1.1")) ((Just (StrValue ("1.1"))))
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 (StrValue ("1,250")) (StrValue ("1,250")) (Nothing)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (StrValue ("1.2")) (StrValue ("-9.1")) ((Just (StrValue ("1.2"))))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (StrValue ("1.1")) (StrValue ("33")) ((Just (StrValue ("33"))))
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (StrValue ("-6.7")) (StrValue ("1.23")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (StrValue ("63371.25")) (StrValue ("-2")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (StrValue ("115.25")) (StrValue ("15.25")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (StrValue ("1,45")) (StrValue ("0")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (StrValue ("1,4")) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (IntValue ((-3))) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (IntValue ((-2))) (IntValue ((-2))) (Nothing)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (StrValue ("333")) (StrValue ("1.1")) ((Just (StrValue ("333"))))
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (IntValue ((-2))) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (StrValue ("-2.000")) (StrValue ("-9.1")) ((Just (StrValue ("-2.000"))))
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (StrValue ("1.0205")) (StrValue ("1.1")) ((Just (StrValue ("1.1"))))
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (StrValue ("-8,9")) (StrValue ("-8,9")) (Nothing)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (StrValue ("-2.0")) (StrValue ("16.7")) ((Just (StrValue ("16.7"))))
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (StrValue ("1.03")) (StrValue ("-6.7")) ((Just (StrValue ("1.03"))))
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 (StrValue ("3.0")) (StrValue ("-2.")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (StrValue ("1.23")) (StrValue ("415")) ((Just (StrValue ("415"))))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (StrValue ("33")) (StrValue ("1.205")) ((Just (StrValue ("33"))))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (StrValue ("330003")) (StrValue ("1.25")) ((Just (StrValue ("330003"))))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (FloatValue ((-6.4514534689514935))) (FloatValue ((-9.876))) ((Just (FloatValue ((-6.4514534689514935)))))
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 (StrValue ("63371.25")) (StrValue ("1.0205")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (StrValue ("1.1")) (StrValue ("1.2")) ((Just (StrValue ("1.2"))))
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (StrValue ("11")) (StrValue ("1.225")) ((Just (StrValue ("11"))))
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (StrValue ("00")) (IntValue ((-3))) ((Just (StrValue ("00"))))
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 (StrValue ("000")) (IntValue ((-2))) ((Just (StrValue ("000"))))
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (IntValue (1)) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (StrValue ("333")) (StrValue ("333")) (Nothing)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (StrValue ("1.23")) (StrValue ("41,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 (StrValue ("-2.000")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 (StrValue ("115.25")) (StrValue ("11.23")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 (StrValue ("-.123")) (StrValue ("4,45")) ((Just (StrValue ("4,45"))))
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (StrValue ("-6.7")) (StrValue ("16.7")) ((Just (StrValue ("16.7"))))
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (FloatValue ((-8.298650833465093))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (StrValue ("1.205")) (IntValue ((-1))) ((Just (StrValue ("1.205"))))
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (StrValue ("-2.0")) (StrValue ("1.20000")) ((Just (StrValue ("1.20000"))))
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (StrValue ("00")) (StrValue ("0")) (Nothing)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 (StrValue ("41,45")) (StrValue ("000")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (IntValue ((-2))) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (StrValue ("33")) (StrValue ("4,45")) ((Just (StrValue ("33"))))
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (StrValue ("15")) (StrValue ("1.25")) ((Just (StrValue ("15"))))
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (StrValue ("1.323")) (StrValue ("1.23")) ((Just (StrValue ("1.323"))))
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (FloatValue ((-7.014581866391794))) (FloatValue ((-7.915238266264661))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (StrValue ("15,4115")) (StrValue ("6337")) ((Just (StrValue ("6337"))))
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (IntValue (1)) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (StrValue (".7")) (StrValue ("16.7")) ((Just (StrValue ("16.7"))))
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (StrValue ("7")) (StrValue ("7")) (Nothing)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 (FloatValue ((-8.298650833465093))) (FloatValue ((-12.967215344684003))) ((Just (FloatValue ((-8.298650833465093)))))
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 (StrValue ("333")) (StrValue ("33")) ((Just (StrValue ("333"))))
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (StrValue ("000")) (StrValue ("00")) (Nothing)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (FloatValue ((-7.654))) (FloatValue ((-7.654))) (Nothing)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (IntValue (35)) (IntValue ((-2))) ((Just (IntValue (35))))
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (StrValue ("15.25")) (StrValue ("21.25")) ((Just (StrValue ("21.25"))))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (StrValue ("5")) (StrValue ("-2.0")) ((Just (StrValue ("5"))))
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (IntValue ((-1))) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 (StrValue ("1.1")) (StrValue ("1.1")) (Nothing)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (StrValue ("1.205")) (StrValue ("1.205")) (Nothing)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (StrValue ("415")) (StrValue ("-9.12")) ((Just (StrValue ("415"))))
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (StrValue ("-8,9")) (StrValue ("3113")) ((Just (StrValue ("3113"))))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (StrValue ("-9.12")) (StrValue ("3")) ((Just (StrValue ("3"))))
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (StrValue ("6.7")) (StrValue ("3,415")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (StrValue ("1.23")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 (StrValue ("21.20")) (StrValue ("00")) ((Just (StrValue ("21.20"))))
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (StrValue ("3113")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (FloatValue ((-15.232196952601557))) (FloatValue ((-5.75363867961704))) ((Just (FloatValue ((-5.75363867961704)))))
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 (StrValue ("11")) (StrValue ("1.125")) ((Just (StrValue ("11"))))
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (StrValue ("13.323")) (StrValue ("1.323")) ((Just (StrValue ("13.323"))))
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (StrValue ("11")) (StrValue ("1.20")) ((Just (StrValue ("11"))))
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (IntValue (12)) (IntValue (11)) ((Just (IntValue (12))))
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (StrValue ("-84,45")) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (IntValue (84)) (IntValue ((-2))) ((Just (IntValue (84))))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (IntValue ((-3))) (IntValue ((-1))) ((Just (IntValue ((-1)))))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (StrValue ("13.323")) (StrValue ("1.225")) ((Just (StrValue ("13.323"))))
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (StrValue ("1.23")) (StrValue ("15.25")) ((Just (StrValue ("15.25"))))
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 (StrValue ("145")) (StrValue ("1.0205")) ((Just (StrValue ("145"))))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (IntValue (1)) (IntValue (35)) ((Just (IntValue (35))))
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (StrValue ("-2.000")) (StrValue ("-9.123")) ((Just (StrValue ("-2.000"))))
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 (StrValue ("3300")) (StrValue ("4,45")) ((Just (StrValue ("3300"))))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (StrValue ("3,415")) (StrValue ("0")) ((Just (StrValue ("3,415"))))
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (StrValue ("3415")) (StrValue ("3,415")) ((Just (StrValue ("3415"))))
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (StrValue ("1.00000001")) (StrValue ("21.25")) ((Just (StrValue ("21.25"))))
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 (StrValue ("33.0")) (StrValue ("33.0")) (Nothing)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (FloatValue (2.767386384178415)) (FloatValue ((-7.654))) ((Just (FloatValue (2.767386384178415))))
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (StrValue ("000")) (StrValue ("-2.000")) ((Just (StrValue ("000"))))
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (FloatValue ((-15.232196952601557))) (FloatValue ((-15.232196952601557))) (Nothing)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (StrValue ("5")) (StrValue ("-15,4159")) ((Just (StrValue ("5"))))
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (FloatValue (2.767386384178415)) (FloatValue ((-8.226976895748662))) ((Just (FloatValue (2.767386384178415))))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (StrValue ("1.00000001")) (StrValue ("41,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 (StrValue ("-6.75")) (StrValue ("-6.00075")) ((Just (StrValue ("-6.00075"))))
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (FloatValue ((-8.900537956858544))) (FloatValue ((-12.774935986016603))) ((Just (FloatValue ((-8.900537956858544)))))
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (StrValue ("-9.12")) (StrValue ("1.11")) ((Just (StrValue ("1.11"))))
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 (StrValue ("-6.00075")) (StrValue ("7")) ((Just (StrValue ("7"))))
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (StrValue ("0")) (IntValue (84)) ((Just (IntValue (84))))
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 (StrValue ("-6.7")) (StrValue ("15,4115")) ((Just (StrValue ("15,4115"))))
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (StrValue ("1.133000323")) (StrValue ("1.33000323")) ((Just (StrValue ("1.33000323"))))
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (StrValue ("-6.75")) (StrValue ("21.25")) ((Just (StrValue ("21.25"))))
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (IntValue (12)) (IntValue (12)) (Nothing)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (StrValue ("1.1")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (FloatValue ((-5.75363867961704))) (FloatValue ((-12.774935986016603))) ((Just (FloatValue ((-5.75363867961704)))))
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (StrValue ("6337")) (StrValue ("-84,45")) ((Just (StrValue ("6337"))))
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (StrValue ("11.1")) (StrValue ("1.1")) ((Just (StrValue ("11.1"))))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (FloatValue (3.712550934925414)) (FloatValue (2.767386384178415)) ((Just (FloatValue (3.712550934925414))))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (StrValue ("-8,9")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (StrValue ("-9.12")) (StrValue ("-9.12")) (Nothing)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (StrValue ("6.7")) (StrValue ("-15,41159")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (FloatValue ((-7.654))) (FloatValue ((-4.5668177959472835))) ((Just (FloatValue ((-4.5668177959472835)))))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 (StrValue ("-6.7")) (StrValue ("-6.7")) (Nothing)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (IntValue (1)) (IntValue (70)) ((Just (IntValue (70))))
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 (StrValue ("125")) (StrValue ("21.25")) ((Just (StrValue ("125"))))
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (StrValue ("15,41")) (StrValue ("1")) ((Just (StrValue ("15,41"))))
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (StrValue ("1.000000001")) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (StrValue ("-2.0")) (StrValue ("115.25")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (StrValue ("-15,41159")) (StrValue ("11.23")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (FloatValue ((-9.13887722899935))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 (StrValue ("-2.000")) (StrValue ("1.125")) ((Just (StrValue ("1.125"))))
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (StrValue ("00")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (StrValue ("11.23")) (StrValue ("11.23")) (Nothing)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (IntValue ((-3))) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (StrValue ("41,4")) (StrValue ("4,45")) ((Just (StrValue ("41,4"))))
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (IntValue ((-2))) (IntValue (70)) ((Just (IntValue (70))))
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (IntValue (34)) (IntValue (34)) (Nothing)
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (IntValue ((-4))) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (StrValue ("1.20")) (StrValue ("1.20")) (Nothing)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (StrValue ("-9.12")) (StrValue ("44")) ((Just (StrValue ("44"))))
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (StrValue ("-6.7")) (StrValue ("41,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (StrValue ("151,411115")) (StrValue ("15,4115")) ((Just (StrValue ("151,411115"))))
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (StrValue ("-6.7")) (StrValue ("3415")) ((Just (StrValue ("3415"))))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (StrValue ("-.123")) (StrValue ("1.23")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (StrValue ("1.20000")) (StrValue ("1.215")) ((Just (StrValue ("1.215"))))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (FloatValue ((-12.967215344684003))) (FloatValue ((-12.967215344684003))) (Nothing)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (StrValue ("-9.1")) (StrValue ("1.23")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (StrValue ("1.23")) (StrValue ("1225")) ((Just (StrValue ("1225"))))
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (StrValue ("4,45")) (StrValue ("4,45")) (Nothing)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (StrValue ("-.123")) (StrValue ("1415.23")) ((Just (StrValue ("1415.23"))))
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (StrValue ("15,41")) (StrValue ("11")) ((Just (StrValue ("15,41"))))
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (StrValue ("1.23")) (StrValue ("13.02125")) ((Just (StrValue ("13.02125"))))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (StrValue ("1.02205")) (StrValue ("1.02205")) (Nothing)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (StrValue ("77")) (StrValue ("7")) ((Just (StrValue ("77"))))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (IntValue ((-4))) (IntValue ((-3))) ((Just (IntValue ((-3)))))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (StrValue ("6.7")) (StrValue ("11")) ((Just (StrValue ("11"))))
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (StrValue ("115.25")) (StrValue ("-2")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (FloatValue ((-8.648925493228285))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (FloatValue ((-12.774935986016603))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (StrValue ("-2.0044")) (StrValue ("000")) ((Just (StrValue ("000"))))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (StrValue ("415")) (StrValue ("1415.23")) ((Just (StrValue ("1415.23"))))
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (StrValue (".0")) (StrValue ("115.25")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (IntValue ((-2))) (IntValue (1)) ((Just (IntValue (1))))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (StrValue (".7")) (StrValue ("3.0")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (StrValue ("41,45")) (StrValue ("1.1")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (StrValue ("1,545")) (StrValue ("3415")) ((Just (StrValue ("3415"))))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (StrValue ("00")) (StrValue ("1.03")) ((Just (StrValue ("1.03"))))
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (StrValue ("-8,9")) (FloatValue ((-9.761009327429885))) ((Just (StrValue ("-8,9"))))
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (FloatValue (2.8215418518706716)) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (StrValue ("-2.0")) (StrValue ("1.11")) ((Just (StrValue ("1.11"))))
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (FloatValue ((-7.014581866391794))) (FloatValue ((-7.014581866391794))) (Nothing)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (FloatValue ((-7.947227268681752))) (FloatValue ((-7.947227268681752))) (Nothing)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 (StrValue ("1.225")) (StrValue ("15,4115")) ((Just (StrValue ("15,4115"))))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (FloatValue (2.8215418518706716)) (FloatValue ((-7.014581866391794))) ((Just (FloatValue (2.8215418518706716))))
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (StrValue ("-8,9")) (StrValue ("13.02125")) ((Just (StrValue ("13.02125"))))
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (StrValue ("41,4")) (StrValue ("33")) ((Just (StrValue ("41,4"))))
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (FloatValue ((-10.397627547678898))) (FloatValue ((-11.107660229810385))) ((Just (FloatValue ((-10.397627547678898)))))
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (StrValue ("-9.12")) (StrValue ("11.23")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (StrValue ("-125.00075")) (StrValue ("7")) ((Just (StrValue ("7"))))
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (StrValue ("1.20000")) (StrValue ("1.00000001")) ((Just (StrValue ("1.20000"))))
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 (IntValue ((-1))) (IntValue (33)) ((Just (IntValue (33))))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 (StrValue ("0011")) (StrValue ("0011")) (Nothing)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (IntValue (2)) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 (StrValue ("1225")) (StrValue ("13.02125")) ((Just (StrValue ("1225"))))
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (StrValue ("1.25")) (StrValue ("-2")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (FloatValue (2.767386384178415)) (FloatValue (4.569736337135209)) ((Just (FloatValue (4.569736337135209))))
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 (StrValue ("-2")) (StrValue ("-2")) (Nothing)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (StrValue ("1,45")) (StrValue ("145")) ((Just (StrValue ("145"))))
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (StrValue ("000")) (IntValue ((-3))) ((Just (StrValue ("000"))))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (IntValue ((-1))) (IntValue (35)) ((Just (IntValue (35))))
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (StrValue ("33")) (StrValue ("33")) (Nothing)
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (StrValue ("155")) (StrValue ("15")) ((Just (StrValue ("155"))))
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (IntValue ((-1))) (IntValue (36)) ((Just (IntValue (36))))
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (StrValue ("-8,9")) (StrValue ("000")) ((Just (StrValue ("000"))))
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (StrValue ("1,250")) (StrValue ("151,411115")) ((Just (StrValue ("151,411115"))))
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (StrValue ("63371.25")) (StrValue ("6337")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (FloatValue ((-12.774935986016603))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 (StrValue ("1,545")) (StrValue ("3333300")) ((Just (StrValue ("3333300"))))
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (FloatValue ((-8.648925493228285))) (FloatValue ((-98.33564388101799))) ((Just (FloatValue ((-8.648925493228285)))))
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (StrValue ("00")) (StrValue ("-9.123")) ((Just (StrValue ("00"))))
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (StrValue ("0")) (StrValue ("-9.123")) ((Just (StrValue ("0"))))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (StrValue ("415")) (StrValue ("-9.1")) ((Just (StrValue ("415"))))
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (StrValue ("155")) (StrValue ("155")) (Nothing)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (StrValue ("1")) (StrValue ("-9.12")) ((Just (StrValue ("1"))))
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (FloatValue ((-5.75363867961704))) (FloatValue ((-7.654))) ((Just (FloatValue ((-5.75363867961704)))))
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (StrValue ("1.000000001")) (StrValue ("1.000000001")) (Nothing)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (StrValue ("00")) (StrValue ("3,415")) ((Just (StrValue ("3,415"))))
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (FloatValue ((-9.761009327429885))) (FloatValue ((-8.226976895748662))) ((Just (FloatValue ((-8.226976895748662)))))
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (StrValue ("1.205")) (StrValue ("1.00000001")) ((Just (StrValue ("1.205"))))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (StrValue ("115.25")) (StrValue ("15,415")) ((Just (StrValue ("115.25"))))
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (FloatValue ((-6.4514534689514935))) (FloatValue ((-7.654))) ((Just (FloatValue ((-6.4514534689514935)))))
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 (FloatValue ((-6.122895581745484))) (FloatValue ((-6.122895581745484))) (Nothing)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 (IntValue ((-1))) (IntValue (38)) ((Just (IntValue (38))))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (StrValue ("15500")) (StrValue ("67.7")) ((Just (StrValue ("15500"))))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (FloatValue (4.569736337135209)) (FloatValue (2.767386384178415)) ((Just (FloatValue (4.569736337135209))))
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (StrValue ("11.23")) (StrValue (".7")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (StrValue ("16.7")) (StrValue ("16.77")) ((Just (StrValue ("16.77"))))
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (StrValue ("33")) (StrValue ("77")) ((Just (StrValue ("77"))))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (StrValue ("12257")) (StrValue ("13.02125")) ((Just (StrValue ("12257"))))
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (StrValue ("-6.00075")) (StrValue ("-6.00075")) (Nothing)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (StrValue ("-15,4159")) (StrValue ("63371.25")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (StrValue ("1.125")) (StrValue ("11.125")) ((Just (StrValue ("11.125"))))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (StrValue ("55")) (StrValue ("5")) ((Just (StrValue ("55"))))
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 (StrValue ("03415")) (StrValue ("1,45")) ((Just (StrValue ("03415"))))
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (StrValue ("1,5")) (StrValue ("1.25")) ((Just (StrValue ("1,5"))))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (StrValue ("1,45")) (StrValue ("00")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 (FloatValue ((-69.38740384414959))) (FloatValue ((-69.38740384414959))) (Nothing)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (IntValue (1)) (StrValue ("11")) ((Just (StrValue ("11"))))
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 (StrValue ("-8,9")) (StrValue (".0")) ((Just (StrValue (".0"))))
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (FloatValue ((-8.648925493228285))) (FloatValue ((-8.74973784205587))) ((Just (FloatValue ((-8.648925493228285)))))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (StrValue ("2151,250")) (StrValue ("-2")) ((Just (StrValue ("2151,250"))))
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (StrValue ("1")) (StrValue ("12251")) ((Just (StrValue ("12251"))))
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (StrValue ("-91.12")) (StrValue ("-9.12")) ((Just (StrValue ("-9.12"))))
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 (StrValue ("41.22515")) (StrValue ("-9.1")) ((Just (StrValue ("41.22515"))))
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (StrValue (".7")) (StrValue ("1.2155")) ((Just (StrValue ("1.2155"))))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 (StrValue ("33.0")) (StrValue ("-2.0")) ((Just (StrValue ("33.0"))))
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (StrValue ("1.233")) (StrValue ("1.23")) ((Just (StrValue ("1.233"))))
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (StrValue ("-9.1")) (StrValue ("1.0000")) ((Just (StrValue ("1.0000"))))
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (StrValue ("41,455")) (StrValue ("-9.1")) ((Just (StrValue ("41,455"))))
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (StrValue ("415")) (StrValue ("414,45")) ((Just (StrValue ("415"))))
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (StrValue ("1.125")) (StrValue ("-8,9")) ((Just (StrValue ("1.125"))))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (StrValue ("4,45")) (StrValue ("1.1")) ((Just (StrValue ("4,45"))))
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (StrValue ("000")) (IntValue (0)) (Nothing)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 (StrValue ("63371.25")) (StrValue ("3415")) ((Just (StrValue ("63371.25"))))
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (FloatValue ((-9.13887722899935))) (FloatValue ((-4.5668177959472835))) ((Just (FloatValue ((-4.5668177959472835)))))
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (StrValue ("333")) (StrValue ("3333")) ((Just (StrValue ("3333"))))
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (StrValue ("-15,41593")) (StrValue ("3333")) ((Just (StrValue ("3333"))))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (IntValue ((-3))) (IntValue (84)) ((Just (IntValue (84))))
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 (StrValue ("1,45")) (StrValue ("41,45")) ((Just (StrValue ("41,45"))))
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (IntValue (36)) (IntValue (84)) ((Just (IntValue (84))))
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 (StrValue ("41,4")) (StrValue ("1,")) ((Just (StrValue ("41,4"))))
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 (StrValue ("-9.12")) (StrValue ("-15,4159")) ((Just (StrValue ("-9.12"))))
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (StrValue ("151.25")) (StrValue ("-2.0")) ((Just (StrValue ("151.25"))))
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (StrValue ("12257")) (StrValue ("-9.1")) ((Just (StrValue ("12257"))))
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (StrValue ("1.3300023")) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (StrValue ("1.2155")) (StrValue ("155")) ((Just (StrValue ("155"))))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (IntValue ((-4))) (IntValue ((-2))) ((Just (IntValue ((-2)))))
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (FloatValue ((-7.915238266264661))) (FloatValue ((-4.51094653769451))) ((Just (FloatValue ((-4.51094653769451)))))
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (StrValue ("6337")) (StrValue ("1.215")) ((Just (StrValue ("6337"))))
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (StrValue ("12215")) (StrValue ("1225")) ((Just (StrValue ("12215"))))
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (StrValue ("5")) (StrValue ("16.77")) ((Just (StrValue ("16.77"))))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 (StrValue ("-2.0")) (StrValue ("1.02205")) ((Just (StrValue ("1.02205"))))
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (IntValue (75)) (IntValue ((-68))) ((Just (IntValue (75))))
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (IntValue ((-68))) (IntValue ((-68))) (Nothing)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (StrValue ("151.235")) (StrValue ("155")) ((Just (StrValue ("155"))))
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (FloatValue ((-7.945789698508423))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (StrValue ("0")) (StrValue ("1,5")) ((Just (StrValue ("1,5"))))
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (StrValue ("00")) (IntValue (84)) ((Just (IntValue (84))))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (StrValue ("3333300")) (StrValue ("13415,545")) ((Just (StrValue ("3333300"))))
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (StrValue ("-9.12")) (StrValue ("444")) ((Just (StrValue ("444"))))
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (StrValue ("1.2205")) (StrValue ("1.00000001")) ((Just (StrValue ("1.2205"))))
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (FloatValue ((-12.774935986016603))) (FloatValue ((-7.915238266264661))) ((Just (FloatValue ((-7.915238266264661)))))
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (StrValue ("15500")) (StrValue ("41,45")) ((Just (StrValue ("15500"))))
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (StrValue ("777")) (StrValue ("000")) ((Just (StrValue ("777"))))
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (StrValue ("00")) (StrValue ("3300")) ((Just (StrValue ("3300"))))
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (StrValue ("1")) (StrValue ("1")) (Nothing)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (StrValue ("03415")) (StrValue ("1.23")) ((Just (StrValue ("03415"))))
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 (FloatValue ((-7.654))) (FloatValue ((-12.774935986016603))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (StrValue ("1.20")) (StrValue ("0011")) ((Just (StrValue ("0011"))))
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (StrValue ("-9.123")) (StrValue ("1.5")) ((Just (StrValue ("1.5"))))
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (IntValue (11)) (IntValue (34)) ((Just (IntValue (34))))
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 (StrValue ("111")) (StrValue ("1")) ((Just (StrValue ("111"))))
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 (FloatValue ((-15.232196952601557))) (FloatValue ((-7.014581866391794))) ((Just (FloatValue ((-7.014581866391794)))))
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (FloatValue ((-69.90474800626136))) (FloatValue ((-69.38740384414959))) ((Just (FloatValue ((-69.38740384414959)))))
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (StrValue ("00")) (StrValue ("151.25")) ((Just (StrValue ("151.25"))))
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 (StrValue ("-9444.12")) (StrValue ("-9.12")) ((Just (StrValue ("-9.12"))))
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (StrValue ("15")) (StrValue ("15")) (Nothing)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 (StrValue ("11.23")) (StrValue ("11.123")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (FloatValue ((-15.232196952601557))) (FloatValue ((-5.649489992448723))) ((Just (FloatValue ((-5.649489992448723)))))
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (IntValue (0)) (IntValue ((-4))) ((Just (IntValue (0))))
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (StrValue ("1.0000000001")) (StrValue ("1.000000001")) ((Just (StrValue ("1.000000001"))))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (FloatValue ((-9.876))) (FloatValue ((-9.876))) (Nothing)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (StrValue ("-91.1215")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (StrValue ("0")) (StrValue ("-91.1215")) ((Just (StrValue ("0"))))
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (StrValue ("55")) (StrValue ("-2.0")) ((Just (StrValue ("55"))))
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (StrValue ("3113")) (StrValue ("151.235")) ((Just (StrValue ("3113"))))
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (StrValue ("-91.12")) (StrValue ("1.2333330025")) ((Just (StrValue ("1.2333330025"))))
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (StrValue ("0")) (StrValue ("-2")) ((Just (StrValue ("0"))))
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (StrValue ("-125.00075")) (StrValue ("77")) ((Just (StrValue ("77"))))
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (StrValue ("13415,5451")) (StrValue ("1")) ((Just (StrValue ("13415,5451"))))
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (StrValue ("00")) (StrValue ("01.03")) ((Just (StrValue ("01.03"))))
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (IntValue (34)) (IntValue (35)) ((Just (IntValue (35))))
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 (StrValue ("3,4415")) (StrValue ("3,4415")) (Nothing)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (FloatValue ((-8.298650833465093))) (FloatValue ((-12.0138597047669))) ((Just (FloatValue ((-8.298650833465093)))))
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (IntValue (34)) (IntValue (0)) ((Just (IntValue (34))))
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (StrValue ("115.25")) (StrValue ("115.25")) (Nothing)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 (StrValue ("-84,45")) (StrValue ("-2.0")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (FloatValue ((-14.727099773983543))) (FloatValue ((-9.876))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (StrValue ("1,45")) (StrValue ("-9.1")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (StrValue ("63371.25")) (StrValue ("63371.25")) (Nothing)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (StrValue ("-15,41159")) (StrValue ("-2.0")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (StrValue ("1,545")) (StrValue ("-84,45")) ((Just (StrValue ("1,545"))))
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (FloatValue ((-8.298650833465093))) (FloatValue ((-8.298650833465093))) (Nothing)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (StrValue ("414,45")) (StrValue ("414,45")) (Nothing)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (StrValue ("11")) (StrValue ("21.125")) ((Just (StrValue ("21.125"))))
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (StrValue ("1.5")) (StrValue ("1.233")) ((Just (StrValue ("1.5"))))
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 (IntValue ((-1))) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (StrValue ("1,250")) (StrValue ("1.2155")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (StrValue ("111.23")) (StrValue ("11.23")) ((Just (StrValue ("111.23"))))
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (StrValue ("1")) (StrValue ("15,41")) ((Just (StrValue ("15,41"))))
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (StrValue ("1.25")) (StrValue ("1.33003")) ((Just (StrValue ("1.33003"))))
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (StrValue ("1.2205")) (StrValue ("1.000000001")) ((Just (StrValue ("1.2205"))))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (StrValue ("-91.1215")) (StrValue ("-2.0")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (StrValue ("11.223")) (StrValue ("11.23")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (StrValue ("3415")) (StrValue ("3415")) (Nothing)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 (StrValue ("-15,4159")) (StrValue ("13415,5451")) ((Just (StrValue ("13415,5451"))))
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (IntValue (11)) (IntValue (2)) ((Just (IntValue (11))))
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 (StrValue ("-6.050075")) (StrValue ("-6.00075")) ((Just (StrValue ("-6.00075"))))
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 (StrValue ("33")) (StrValue ("-9.123")) ((Just (StrValue ("33"))))
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (IntValue (1)) (IntValue ((-4))) ((Just (IntValue (1))))
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (FloatValue ((-5.75363867961704))) (FloatValue ((-4.9122923154404425))) ((Just (FloatValue ((-4.9122923154404425)))))
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (StrValue ("-6.050075")) (StrValue ("-6.050075")) (Nothing)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 (IntValue (38)) (IntValue ((-50))) ((Just (IntValue (38))))
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 (StrValue ("9.1")) (StrValue ("-9.1")) ((Just (StrValue ("9.1"))))
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (StrValue ("6337")) (StrValue ("-.123")) ((Just (StrValue ("6337"))))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 (FloatValue ((-7.915238266264661))) (FloatValue ((-8.22566929632332))) ((Just (FloatValue ((-7.915238266264661)))))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (StrValue ("0")) (StrValue ("77")) ((Just (StrValue ("77"))))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (StrValue ("3333")) (StrValue ("33")) ((Just (StrValue ("3333"))))
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 (FloatValue ((-9.084182019357039))) (FloatValue ((-9.084182019357039))) (Nothing)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 (StrValue ("-2.0044")) (StrValue ("-2")) ((Just (StrValue ("-2"))))
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 (StrValue ("13.02125")) (StrValue ("13.02125")) (Nothing)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (StrValue ("1.23")) (StrValue ("63371.275")) ((Just (StrValue ("63371.275"))))
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (StrValue ("15500")) (StrValue ("1.5")) ((Just (StrValue ("15500"))))
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (StrValue ("3415")) (StrValue ("1.2")) ((Just (StrValue ("3415"))))
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (FloatValue ((-5.649489992448723))) (FloatValue ((-7.959931287366305))) ((Just (FloatValue ((-5.649489992448723)))))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 (StrValue ("1.2034155")) (StrValue ("1.205")) ((Just (StrValue ("1.205"))))
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 (IntValue ((-68))) (IntValue (12)) ((Just (IntValue (12))))
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 (StrValue ("1.22205")) (StrValue ("1.2205")) ((Just (StrValue ("1.22205"))))
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 (StrValue ("115")) (StrValue ("1.225")) ((Just (StrValue ("115"))))
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (StrValue ("55")) (StrValue ("-2.0044")) ((Just (StrValue ("55"))))
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (StrValue ("1,54533")) (StrValue ("33")) ((Just (StrValue ("33"))))
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 (StrValue ("444")) (StrValue ("12251")) ((Just (StrValue ("12251"))))
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 (StrValue ("0")) (StrValue ("1.5")) ((Just (StrValue ("1.5"))))
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 (StrValue ("1.02125")) (StrValue ("13.02125")) ((Just (StrValue ("13.02125"))))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (StrValue ("-6.7333")) (StrValue ("3333")) ((Just (StrValue ("3333"))))
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (StrValue ("1.2155")) (StrValue ("-6.050075")) ((Just (StrValue ("1.2155"))))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (StrValue ("-6.75")) (StrValue ("33")) ((Just (StrValue ("33"))))
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 (StrValue ("-11159")) (StrValue ("-15,41159")) ((Just (StrValue ("-15,41159"))))
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (StrValue ("1.2")) (StrValue ("1,45")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (StrValue ("-2.0")) (StrValue ("-2.0")) (Nothing)
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 (StrValue ("215150")) (StrValue ("2151,2550")) ((Just (StrValue ("215150"))))
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 (StrValue ("1.0205")) (StrValue ("1,4")) ((Just (StrValue ("1,4"))))
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 (StrValue ("1.125")) (StrValue ("11.23")) ((Just (StrValue ("11.23"))))
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 (StrValue ("41,4")) (StrValue ("3,415")) ((Just (StrValue ("41,4"))))
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (StrValue ("115.255")) (StrValue ("115.25")) ((Just (StrValue ("115.255"))))
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (FloatValue ((-4.51094653769451))) (FloatValue ((-5.4389252401123995))) ((Just (FloatValue ((-4.51094653769451)))))
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 (StrValue ("41533")) (StrValue ("1415.23")) ((Just (StrValue ("41533"))))
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (StrValue ("1.020000")) (StrValue ("1.00000001")) ((Just (StrValue ("1.020000"))))
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 (StrValue ("414")) (StrValue ("41,4")) ((Just (StrValue ("414"))))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 (FloatValue ((-7.654))) (FloatValue ((-9.761009327429885))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 (StrValue ("15500")) (StrValue ("1515")) ((Just (StrValue ("15500"))))
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (StrValue ("000")) (StrValue ("000")) (Nothing)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 (FloatValue (3.14)) (FloatValue ((-6.122895581745484))) ((Just (FloatValue (3.14))))
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 (StrValue ("3300")) (StrValue ("3300")) (Nothing)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 (StrValue ("1.0205")) (StrValue ("11.1")) ((Just (StrValue ("11.1"))))
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 (StrValue ("1.02125")) (StrValue ("3,415")) ((Just (StrValue ("3,415"))))
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (StrValue ("01.03")) (StrValue ("0")) ((Just (StrValue ("01.03"))))
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 (StrValue ("1.5")) (StrValue ("3,44115")) ((Just (StrValue ("3,44115"))))
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (StrValue ("1.2034155")) (StrValue ("1.2034155")) (Nothing)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 (StrValue ("1225")) (StrValue ("1225")) (Nothing)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 (StrValue ("11")) (StrValue ("115")) ((Just (StrValue ("115"))))
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (StrValue ("1.2333330025")) (StrValue ("-91.12")) ((Just (StrValue ("1.2333330025"))))
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (StrValue ("3113")) (StrValue ("-2")) ((Just (StrValue ("3113"))))
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 (StrValue ("-6.00075")) (StrValue ("77")) ((Just (StrValue ("77"))))
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 (StrValue ("1.1333000323")) (StrValue ("1.1333000323")) (Nothing)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (FloatValue ((-9.876))) (FloatValue ((-13.001526912961886))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 (StrValue ("15500")) (StrValue ("67.")) ((Just (StrValue ("15500"))))
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 (StrValue ("12215")) (StrValue ("11225")) ((Just (StrValue ("12215"))))
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (StrValue ("-2.")) (StrValue ("-2.000")) (Nothing)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (StrValue ("3,4341515")) (StrValue ("3,4341515")) (Nothing)
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (StrValue ("13.323")) (StrValue ("1.23")) ((Just (StrValue ("13.323"))))
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 (StrValue ("5")) (StrValue ("16.7")) ((Just (StrValue ("16.7"))))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 (FloatValue ((-8.74973784205587))) (FloatValue ((-5.75363867961704))) ((Just (FloatValue ((-5.75363867961704)))))
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 (StrValue ("-9444.12")) (StrValue ("1.2205")) ((Just (StrValue ("1.2205"))))
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (StrValue ("15,41000")) (StrValue ("15,41000")) (Nothing)
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (StrValue ("1,45")) (IntValue ((-50))) ((Just (StrValue ("1,45"))))
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (StrValue ("1.2125")) (StrValue ("1.2")) ((Just (StrValue ("1.2125"))))
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (FloatValue (3.712550934925414)) (FloatValue ((-6.06088794991491))) ((Just (FloatValue (3.712550934925414))))
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (FloatValue ((-7.947227268681752))) (FloatValue (2.767386384178415)) ((Just (FloatValue (2.767386384178415))))
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (FloatValue ((-98.33564388101799))) (FloatValue ((-9.084182019357039))) ((Just (FloatValue ((-9.084182019357039)))))
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 (StrValue ("701.037")) (StrValue ("77")) ((Just (StrValue ("701.037"))))
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (StrValue ("1.23335")) (StrValue ("9.1")) ((Just (StrValue ("9.1"))))
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 (IntValue (75)) (IntValue (1)) ((Just (IntValue (75))))
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 (StrValue ("1.20")) (StrValue ("13.323")) ((Just (StrValue ("13.323"))))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 (StrValue ("0")) (StrValue ("1.03")) ((Just (StrValue ("1.03"))))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (StrValue ("1.123")) (StrValue ("-6.7")) ((Just (StrValue ("1.123"))))
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (StrValue ("1.22205")) (StrValue ("15,4115")) ((Just (StrValue ("15,4115"))))
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 (StrValue ("-15,41159")) (IntValue (0)) ((Just (IntValue (0))))
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 (StrValue ("-15,41593113")) (StrValue ("155")) ((Just (StrValue ("155"))))
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (StrValue ("13.323")) (StrValue ("-9.123")) ((Just (StrValue ("13.323"))))
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (FloatValue ((-69.90474800626136))) (FloatValue ((-5.75363867961704))) ((Just (FloatValue ((-5.75363867961704)))))
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 (StrValue ("1.20")) (StrValue ("11")) ((Just (StrValue ("11"))))
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (StrValue ("-6.7")) (StrValue ("155")) ((Just (StrValue ("155"))))
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (StrValue ("12.2155")) (StrValue ("1.2155")) ((Just (StrValue ("12.2155"))))
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (StrValue ("1.02205")) (StrValue ("1225")) ((Just (StrValue ("1225"))))
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (StrValue ("3,4415")) (StrValue ("71.33003")) ((Just (StrValue ("71.33003"))))
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 (StrValue ("44115")) (StrValue ("4415")) ((Just (StrValue ("44115"))))
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (StrValue ("441,45")) (StrValue ("441,45")) (Nothing)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (StrValue ("13415,5451")) (StrValue ("13415,5451")) (Nothing)
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 (StrValue ("1,")) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (IntValue (1)) (StrValue ("1.")) (Nothing)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (IntValue (100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000)) (IntValue (2)) ((Just (IntValue (100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000))))
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (FloatValue ((-1.0))) (StrValue ("-2,3")) ((Just (FloatValue ((-1.0)))))
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 (StrValue ("5,1")) (IntValue ((-6))) ((Just (StrValue ("5,1"))))
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (StrValue ("1.1")) (StrValue ("1.0")) ((Just (StrValue ("1.1"))))
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 (StrValue ("1.")) (IntValue (1)) (Nothing)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 (StrValue ("0.0")) (IntValue (0)) (Nothing)
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 (FloatValue ((-11.11171337843259))) (FloatValue ((-9.876))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (StrValue ("-23")) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (StrValue ("-2.0")) (StrValue ("-2")) (Nothing)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (FloatValue ((-7.654))) (StrValue ("-9.123")) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (IntValue (0)) (IntValue ((-3))) ((Just (IntValue (0))))
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 (FloatValue ((-11.11171337843259))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 (FloatValue (3.14)) (FloatValue (3.14)) (Nothing)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 (StrValue ("-3.023")) (StrValue ("-9.123")) ((Just (StrValue ("-3.023"))))
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 (StrValue ("-26.73")) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 (FloatValue (3.14)) (FloatValue (3.5098365670180556)) ((Just (FloatValue (3.5098365670180556))))
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (IntValue ((-3))) (IntValue (0)) ((Just (IntValue (0))))
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (StrValue ("0")) (IntValue ((-3))) ((Just (StrValue ("0"))))
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 (StrValue ("1.2")) (StrValue ("1.25")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (FloatValue (3.5098365670180556)) (FloatValue (3.14)) ((Just (FloatValue (3.5098365670180556))))
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (StrValue ("1,250")) (StrValue ("-3.023")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (IntValue (1)) (StrValue ("1.2")) ((Just (StrValue ("1.2"))))
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 (StrValue ("1,45")) (StrValue ("1.23")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 (StrValue ("-26.73")) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (StrValue ("-6.7")) (StrValue ("-2")) ((Just (StrValue ("-2"))))
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 (StrValue ("-2")) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (StrValue (".2")) (StrValue ("1.2")) ((Just (StrValue ("1.2"))))
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (FloatValue ((-11.11171337843259))) (FloatValue ((-11.11171337843259))) (Nothing)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 (FloatValue (4.452161057484629)) (FloatValue ((-9.876))) ((Just (FloatValue (4.452161057484629))))
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (FloatValue (4.452161057484629)) (FloatValue (4.452161057484629)) (Nothing)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 (StrValue ("3.0")) (StrValue ("3.0")) (Nothing)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 (FloatValue ((-11.931240615627274))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 (StrValue ("-9.123")) (StrValue ("-2.03")) ((Just (StrValue ("-2.03"))))
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 (StrValue ("1,250")) (StrValue ("1.00000001")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 (StrValue ("1,250")) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 (FloatValue ((-9.876))) (FloatValue ((-9.707613442054273))) ((Just (FloatValue ((-9.707613442054273)))))
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 (StrValue ("-23")) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 (StrValue ("1,250")) (StrValue ("11.00000001")) ((Just (StrValue ("11.00000001"))))
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (FloatValue ((-5.403249230556667))) (StrValue (".2")) ((Just (StrValue (".2"))))
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 (StrValue ("-2.0")) (StrValue ("-9.123")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 (StrValue ("-3.023")) (FloatValue ((-7.654))) ((Just (StrValue ("-3.023"))))
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 (StrValue ("-2")) (StrValue ("-9.123")) ((Just (StrValue ("-2"))))
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (StrValue ("6.7")) (StrValue ("6.7")) (Nothing)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 (FloatValue ((-9.514520957128042))) (FloatValue ((-9.876))) ((Just (FloatValue ((-9.514520957128042)))))
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 (FloatValue ((-9.514520957128042))) (FloatValue ((-9.514520957128042))) (Nothing)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 (StrValue ("23")) (IntValue (0)) ((Just (StrValue ("23"))))
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 (FloatValue (1.9155795783061915)) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 (IntValue (11)) (IntValue ((-2))) ((Just (IntValue (11))))
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (FloatValue ((-9.876))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (FloatValue ((-9.876))) (FloatValue ((-9.514520957128042))) ((Just (FloatValue ((-9.514520957128042)))))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (FloatValue ((-5.403249230556667))) (FloatValue ((-7.654))) ((Just (FloatValue ((-5.403249230556667)))))
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 (StrValue ("-9.123")) (StrValue ("-2.0")) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 (StrValue ("0")) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 (FloatValue ((-9.514520957128042))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 (StrValue ("1.00000001")) (StrValue ("-6.7")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (StrValue ("-21.00000001")) (StrValue ("-2")) ((Just (StrValue ("-2"))))
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 (FloatValue ((-6.410274451315487))) (StrValue ("0")) ((Just (StrValue ("0"))))
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 (FloatValue ((-9.876))) (FloatValue ((-12.944537034527363))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (FloatValue (2.1344375030805596)) (FloatValue (2.1344375030805596)) (Nothing)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (StrValue ("1,250")) (StrValue ("-2.03")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 (FloatValue (2.506774567617957)) (FloatValue (1.6388390454446027)) ((Just (FloatValue (2.506774567617957))))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (StrValue ("-3.023")) (StrValue ("-3.023")) (Nothing)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 (StrValue ("23")) (StrValue ("1.000000001")) ((Just (StrValue ("23"))))
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 (FloatValue (2.506774567617957)) (FloatValue (1.0206072532818764)) ((Just (FloatValue (2.506774567617957))))
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 (StrValue ("1.000000000")) (StrValue ("1.000000001")) ((Just (StrValue ("1.000000001"))))
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (FloatValue ((-4.636255829707621))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-4.636255829707621)))))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (FloatValue ((-6.410274451315487))) (StrValue ("3")) ((Just (StrValue ("3"))))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 (StrValue ("1.23")) (StrValue ("-9.2")) ((Just (StrValue ("1.23"))))
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 (FloatValue ((-7.654))) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 (StrValue ("-2.73")) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 (FloatValue ((-11.651945761505571))) (FloatValue ((-9.876))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (FloatValue ((-4.636255829707621))) (FloatValue ((-4.636255829707621))) (Nothing)
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 (IntValue ((-4))) (StrValue ("0")) ((Just (StrValue ("0"))))
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 (StrValue ("116.700000001")) (StrValue ("1.000000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (StrValue ("1.000000001")) (StrValue ("-9.2")) ((Just (StrValue ("1.000000001"))))
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (StrValue ("116.700000001")) (StrValue ("116.700000001")) (Nothing)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (StrValue ("1.000000000")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 (StrValue ("-8,9")) (StrValue ("6.77")) ((Just (StrValue ("6.77"))))
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (IntValue ((-2))) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (FloatValue ((-6.104752540884294))) (FloatValue ((-9.876))) ((Just (FloatValue ((-6.104752540884294)))))
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 (StrValue ("-8,9")) (FloatValue ((-7.934743523840704))) ((Just (FloatValue ((-7.934743523840704)))))
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (FloatValue ((-9.514520957128042))) (FloatValue ((-6.104752540884294))) ((Just (FloatValue ((-6.104752540884294)))))
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 (FloatValue ((-9.05245650953129))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 (FloatValue ((-11.11171337843259))) (FloatValue ((-11.931240615627274))) ((Just (FloatValue ((-11.11171337843259)))))
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (FloatValue (2.091017020991142)) (FloatValue (2.091017020991142)) (Nothing)
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 (FloatValue ((-5.403249230556667))) (FloatValue ((-5.403249230556667))) (Nothing)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (StrValue ("116.700000001")) (StrValue ("-9.2")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (FloatValue ((-9.686625445264218))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 (FloatValue (3.1711504871820364)) (FloatValue (3.14)) ((Just (FloatValue (3.1711504871820364))))
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 (StrValue ("116.7000000001")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 (IntValue (0)) (StrValue ("-22")) ((Just (IntValue (0))))
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (FloatValue ((-11.651945761505571))) (FloatValue ((-11.651945761505571))) (Nothing)
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (StrValue ("1,250")) (StrValue ("11.0000000100")) ((Just (StrValue ("11.0000000100"))))
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (FloatValue ((-4.636255829707621))) (FloatValue (3.1711504871820364)) ((Just (FloatValue (3.1711504871820364))))
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (StrValue ("-22")) (StrValue ("-22")) (Nothing)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (StrValue ("11.0000000100")) (StrValue ("11.0000000100")) (Nothing)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 (StrValue ("-9")) (StrValue ("-9.123")) ((Just (StrValue ("-9"))))
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 (FloatValue (3.14)) (FloatValue (2.091017020991142)) ((Just (FloatValue (3.14))))
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 (StrValue ("-2.73")) (StrValue ("-2.03")) ((Just (StrValue ("-2.03"))))
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 (StrValue ("-2.03")) (StrValue ("-2.03")) (Nothing)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 (FloatValue ((-5.980190696257784))) (StrValue ("3")) ((Just (StrValue ("3"))))
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (StrValue ("-33.023")) (StrValue ("-3.023")) ((Just (StrValue ("-3.023"))))
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 (StrValue ("6.7")) (StrValue ("-2.0")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (FloatValue (3.865653910216933)) (FloatValue (4.073918637875315)) ((Just (FloatValue (4.073918637875315))))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 (StrValue ("31.2")) (StrValue ("33")) ((Just (StrValue ("33"))))
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 (StrValue ("-2.023")) (StrValue ("-2.03")) ((Just (StrValue ("-2.023"))))
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 (FloatValue ((-5.980190696257784))) (FloatValue ((-9.514520957128042))) ((Just (FloatValue ((-5.980190696257784)))))
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (FloatValue ((-8.374241519953129))) (FloatValue ((-8.374241519953129))) (Nothing)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 (StrValue ("23")) (StrValue ("-9.123")) ((Just (StrValue ("23"))))
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 (IntValue ((-3))) (FloatValue (1.8062716857029506)) ((Just (FloatValue (1.8062716857029506))))
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 (FloatValue (3.1711504871820364)) (FloatValue (3.1711504871820364)) (Nothing)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 (StrValue ("-2")) (StrValue ("-22")) ((Just (StrValue ("-2"))))
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 (FloatValue ((-6.104752540884294))) (FloatValue (1.6388390454446027)) ((Just (FloatValue (1.6388390454446027))))
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 (FloatValue ((-5.980190696257784))) (FloatValue (2.079441987825791)) ((Just (FloatValue (2.079441987825791))))
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (FloatValue (3.5119518593157366)) (FloatValue (2.506774567617957)) ((Just (FloatValue (3.5119518593157366))))
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 (FloatValue ((-6.410274451315487))) (StrValue ("-2.00")) ((Just (StrValue ("-2.00"))))
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (StrValue ("116.7000000001")) (StrValue ("-6.7")) ((Just (StrValue ("116.7000000001"))))
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (FloatValue ((-6.410274451315487))) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (StrValue ("-8,9")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (IntValue (1)) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (FloatValue (1.8180729788847423)) (FloatValue (1.7876030675945356)) ((Just (FloatValue (1.8180729788847423))))
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (FloatValue ((-8.906662049468062))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 (FloatValue ((-5.980190696257784))) (FloatValue ((-9.804910491929277))) ((Just (FloatValue ((-5.980190696257784)))))
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (FloatValue ((-11.651945761505571))) (FloatValue ((-12.944537034527363))) ((Just (FloatValue ((-11.651945761505571)))))
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 (StrValue ("-89")) (StrValue ("-8,9")) ((Just (StrValue ("-8,9"))))
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 (FloatValue (1.1541131551442234)) (FloatValue (2.1344375030805596)) ((Just (FloatValue (2.1344375030805596))))
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 (FloatValue ((-9.707613442054273))) (FloatValue ((-9.707613442054273))) (Nothing)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 (FloatValue ((-8.906662049468062))) (FloatValue ((-11.11171337843259))) ((Just (FloatValue ((-8.906662049468062)))))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (StrValue ("23")) (StrValue ("33")) ((Just (StrValue ("33"))))
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 (FloatValue (4.063414424831626)) (FloatValue (4.073918637875315)) ((Just (FloatValue (4.073918637875315))))
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 (StrValue ("31.23")) (StrValue ("1.23")) ((Just (StrValue ("31.23"))))
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 (FloatValue ((-11.617559750797245))) (FloatValue ((-9.707613442054273))) ((Just (FloatValue ((-9.707613442054273)))))
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (FloatValue ((-11.651945761505571))) (FloatValue ((-9.05245650953129))) ((Just (FloatValue ((-9.05245650953129)))))
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 (FloatValue (1.8062716857029506)) (FloatValue ((-9.514520957128042))) ((Just (FloatValue (1.8062716857029506))))
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 (StrValue ("-9.123")) (StrValue ("-26.73")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (StrValue ("-2.73")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 (FloatValue (4.063414424831626)) (FloatValue ((-9.755810211622222))) ((Just (FloatValue (4.063414424831626))))
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (FloatValue ((-9.208288330318375))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 (IntValue (0)) (IntValue (49)) ((Just (IntValue (49))))
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 (StrValue ("1,5250")) (StrValue ("11.00000001")) ((Just (StrValue ("11.00000001"))))
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 (FloatValue ((-11.651945761505571))) (FloatValue (1.1541131551442234)) ((Just (FloatValue (1.1541131551442234))))
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (FloatValue ((-7.7849907211524485))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-7.7849907211524485)))))
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 (StrValue ("1.00000001")) (StrValue ("11.00000001")) ((Just (StrValue ("11.00000001"))))
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (FloatValue ((-9.804910491929277))) (FloatValue (2.8877032195044543)) ((Just (FloatValue (2.8877032195044543))))
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 (StrValue ("-29.123")) (StrValue ("-21.00000001")) ((Just (StrValue ("-21.00000001"))))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (FloatValue (1.8180729788847423)) (FloatValue ((-9.514520957128042))) ((Just (FloatValue (1.8180729788847423))))
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (StrValue ("1.000000001")) (StrValue ("-29.123")) ((Just (StrValue ("1.000000001"))))
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 (FloatValue (3.898938614903911)) (FloatValue (3.1711504871820364)) ((Just (FloatValue (3.898938614903911))))
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (FloatValue ((-8.543777712835121))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (StrValue ("-2.00")) (StrValue ("3.0")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 (StrValue ("-26.73")) (StrValue ("11.0000000100")) ((Just (StrValue ("11.0000000100"))))
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 (StrValue ("1.2")) (StrValue ("-2.00")) ((Just (StrValue ("1.2"))))
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 (FloatValue ((-4.636255829707621))) (FloatValue ((-11.651945761505571))) ((Just (FloatValue ((-4.636255829707621)))))
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (StrValue ("1,45")) (StrValue ("-21.00000001")) ((Just (StrValue ("1,45"))))
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 (FloatValue ((-11.651945761505571))) (FloatValue ((-18.187100371299287))) ((Just (FloatValue ((-11.651945761505571)))))
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 (StrValue ("3.0")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (StrValue ("116.7000000001")) (StrValue ("-9.123")) ((Just (StrValue ("116.7000000001"))))
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 (StrValue ("1.000000001")) (StrValue ("11.0000000100")) ((Just (StrValue ("11.0000000100"))))
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 (StrValue ("-2.03")) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 (IntValue (2)) (IntValue (2)) (Nothing)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 (FloatValue (1.9155795783061915)) (FloatValue ((-11.651945761505571))) ((Just (FloatValue (1.9155795783061915))))
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (FloatValue (4.452161057484629)) (FloatValue (2.506774567617957)) ((Just (FloatValue (4.452161057484629))))
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 (FloatValue (1.8180729788847423)) (FloatValue (1.8180729788847423)) (Nothing)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 (StrValue ("3.")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 (StrValue ("-9.2")) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (FloatValue (3.5119518593157366)) (FloatValue (4.452161057484629)) ((Just (FloatValue (4.452161057484629))))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 (StrValue ("-9.2")) (StrValue ("-9.2")) (Nothing)
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (StrValue ("116.700000001")) (StrValue ("1.0001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (StrValue (".2")) (StrValue (".2")) (Nothing)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 (FloatValue (2.6874712351441374)) (FloatValue ((-9.514520957128042))) ((Just (FloatValue (2.6874712351441374))))
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (StrValue (".2")) (StrValue ("-9.123")) ((Just (StrValue (".2"))))
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 (IntValue (0)) (IntValue (2)) ((Just (IntValue (2))))
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (FloatValue ((-4.636255829707621))) (FloatValue (3.865653910216933)) ((Just (FloatValue (3.865653910216933))))
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 (StrValue (".2")) (StrValue ("-2.023")) ((Just (StrValue (".2"))))
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 (StrValue ("-9.1213")) (StrValue ("-9.1213")) (Nothing)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 (StrValue ("31.2")) (StrValue ("-9.2")) ((Just (StrValue ("31.2"))))
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (FloatValue ((-11.651945761505571))) (FloatValue (4.073918637875315)) ((Just (FloatValue (4.073918637875315))))
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 (StrValue ("3.")) (StrValue ("33.")) ((Just (StrValue ("33."))))
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (StrValue ("23")) (FloatValue ((-11.11171337843259))) ((Just (StrValue ("23"))))
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 (FloatValue ((-11.651945761505571))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (StrValue ("-2.023")) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 (FloatValue ((-9.686625445264218))) (FloatValue ((-9.686625445264218))) (Nothing)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 (FloatValue (1.7459388376772054)) (FloatValue (1.322437089578019)) ((Just (FloatValue (1.7459388376772054))))
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 (FloatValue ((-7.934743523840704))) (FloatValue (2.226295551080672)) ((Just (FloatValue (2.226295551080672))))
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 (StrValue ("-6.72")) (StrValue ("1.00000001")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 (FloatValue (2.2929741837650237)) (FloatValue (1.322437089578019)) ((Just (FloatValue (2.2929741837650237))))
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (FloatValue (4.063414424831626)) (FloatValue (3.14)) ((Just (FloatValue (4.063414424831626))))
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 (FloatValue (4.031158731806144)) (FloatValue ((-9.514520957128042))) ((Just (FloatValue (4.031158731806144))))
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 (IntValue ((-3))) (IntValue (12)) ((Just (IntValue (12))))
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 (IntValue (0)) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 (StrValue ("3.0")) (StrValue ("1.2")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 (StrValue ("1123700000001")) (StrValue ("116.700000001")) ((Just (StrValue ("1123700000001"))))
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (IntValue ((-2))) (FloatValue (1.8062716857029506)) ((Just (FloatValue (1.8062716857029506))))
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 (FloatValue ((-9.707613442054273))) (FloatValue ((-9.686625445264218))) ((Just (FloatValue ((-9.686625445264218)))))
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 (FloatValue ((-4.636255829707621))) (FloatValue ((-15.114554817875211))) ((Just (FloatValue ((-4.636255829707621)))))
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 (StrValue ("-21.00000001")) (StrValue ("-21.00000001")) (Nothing)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 (FloatValue (1.6388390454446027)) (FloatValue (1.6388390454446027)) (Nothing)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (StrValue ("-99.2")) (StrValue ("-99.2")) (Nothing)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 (FloatValue (1.8180729788847423)) (FloatValue ((-6.410274451315487))) ((Just (FloatValue (1.8180729788847423))))
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 (FloatValue ((-11.651945761505571))) (FloatValue (0.2002599393512665)) ((Just (FloatValue (0.2002599393512665))))
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 (StrValue ("8,9")) (StrValue ("-8,9")) ((Just (StrValue ("8,9"))))
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 (FloatValue ((-9.804910491929277))) (FloatValue ((-9.686625445264218))) ((Just (FloatValue ((-9.686625445264218)))))
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 (FloatValue ((-7.187050569843611))) (FloatValue (2.1344375030805596)) ((Just (FloatValue (2.1344375030805596))))
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (StrValue ("31.23")) (StrValue ("1.000000001")) ((Just (StrValue ("31.23"))))
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (IntValue ((-3))) (IntValue ((-4))) ((Just (IntValue ((-3)))))
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (FloatValue (4.031158731806144)) (FloatValue ((-9.804910491929277))) ((Just (FloatValue (4.031158731806144))))
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (FloatValue (3.898938614903911)) (FloatValue ((-5.403249230556667))) ((Just (FloatValue (3.898938614903911))))
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (FloatValue (2.6874712351441374)) (FloatValue (2.6874712351441374)) (Nothing)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (IntValue (12)) (IntValue (2)) ((Just (IntValue (12))))
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (StrValue ("-9.2")) (StrValue ("11.0000000100")) ((Just (StrValue ("11.0000000100"))))
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (StrValue ("1.000000001")) (StrValue ("1.0000001")) ((Just (StrValue ("1.0000001"))))
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (StrValue ("-9.2")) (StrValue ("00100")) ((Just (StrValue ("00100"))))
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 (FloatValue (1.6412621306995587)) (FloatValue (1.6388390454446027)) ((Just (FloatValue (1.6412621306995587))))
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 (FloatValue ((-18.187100371299287))) (FloatValue ((-6.410274451315487))) ((Just (FloatValue ((-6.410274451315487)))))
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (StrValue ("-3.023")) (StrValue ("-2")) ((Just (StrValue ("-2"))))
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (FloatValue (1.6388390454446027)) (FloatValue ((-11.931240615627274))) ((Just (FloatValue (1.6388390454446027))))
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (StrValue ("1123700000001")) (StrValue ("3.0")) ((Just (StrValue ("1123700000001"))))
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 (StrValue ("1.0010000001")) (StrValue ("1.000000001")) ((Just (StrValue ("1.0010000001"))))
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 (StrValue ("111.0000")) (StrValue ("11.0000000100")) ((Just (StrValue ("111.0000"))))
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (StrValue ("-22")) (StrValue ("-26.73")) ((Just (StrValue ("-22"))))
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (FloatValue (3.8141252898018707)) (FloatValue (3.7057202433370326)) ((Just (FloatValue (3.8141252898018707))))
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 (StrValue ("-9.123")) (StrValue ("-9.1323")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 (FloatValue (3.865653910216933)) (FloatValue (2.6874712351441374)) ((Just (FloatValue (3.865653910216933))))
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (FloatValue ((-5.980190696257784))) (FloatValue ((-6.631137567433889))) ((Just (FloatValue ((-5.980190696257784)))))
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (StrValue ("-2.0")) (FloatValue ((-7.654))) ((Just (StrValue ("-2.0"))))
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (FloatValue (3.5119518593157366)) (FloatValue ((-9.707613442054273))) ((Just (FloatValue (3.5119518593157366))))
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 (StrValue ("-20.03")) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (FloatValue ((-4.076712034563361))) (FloatValue ((-9.05245650953129))) ((Just (FloatValue ((-4.076712034563361)))))
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 (FloatValue (1.6388390454446027)) (FloatValue (2.8877032195044543)) ((Just (FloatValue (2.8877032195044543))))
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (FloatValue ((-6.410274451315487))) (StrValue ("00")) ((Just (StrValue ("00"))))
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 (IntValue (11)) (IntValue (1)) ((Just (IntValue (11))))
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (StrValue ("31.2")) (StrValue ("-9.123")) ((Just (StrValue ("31.2"))))
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (FloatValue (3.5605751592559205)) (FloatValue ((-9.876))) ((Just (FloatValue (3.5605751592559205))))
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (StrValue ("00100")) (StrValue ("1.23")) ((Just (StrValue ("00100"))))
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 (FloatValue (4.063414424831626)) (FloatValue ((-9.208288330318375))) ((Just (FloatValue (4.063414424831626))))
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 (FloatValue ((-5.403249230556667))) (FloatValue ((-6.410274451315487))) ((Just (FloatValue ((-5.403249230556667)))))
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (StrValue ("1.25")) (StrValue ("-9.123")) ((Just (StrValue ("1.25"))))
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 (FloatValue ((-7.934743523840704))) (FloatValue ((-7.934743523840704))) (Nothing)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 (FloatValue ((-9.344465870872105))) (FloatValue ((-8.468456444880985))) ((Just (FloatValue ((-8.468456444880985)))))
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 (StrValue ("1.0010000001")) (StrValue ("11.000000010")) ((Just (StrValue ("11.000000010"))))
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 (IntValue ((-3))) (StrValue ("0")) ((Just (StrValue ("0"))))
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 (StrValue ("-9.123")) (StrValue ("1.000000000")) ((Just (StrValue ("1.000000000"))))
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 (StrValue ("116.700000001")) (StrValue ("-9.92")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 (StrValue ("1.001")) (StrValue ("-6.7")) ((Just (StrValue ("1.001"))))
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (StrValue ("33.")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (StrValue ("-9.")) (StrValue ("-9.2")) ((Just (StrValue ("-9."))))
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (IntValue ((-4))) (IntValue ((-4))) (Nothing)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 (StrValue ("-9.11223")) (StrValue ("-9.11223")) (Nothing)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (FloatValue (1.5604055856320835)) (FloatValue (1.1541131551442234)) ((Just (FloatValue (1.5604055856320835))))
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 (FloatValue (4.073918637875315)) (FloatValue (4.452161057484629)) ((Just (FloatValue (4.452161057484629))))
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (FloatValue (3.7057202433370326)) (FloatValue (3.7057202433370326)) (Nothing)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (StrValue ("-6.72")) (StrValue ("-9.123")) ((Just (StrValue ("-6.72"))))
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (FloatValue ((-3.105257478570193))) (FloatValue ((-4.636255829707621))) ((Just (FloatValue ((-3.105257478570193)))))
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (StrValue ("-9")) (StrValue ("-93.123")) ((Just (StrValue ("-9"))))
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (FloatValue ((-8.468456444880985))) (FloatValue (5.408759332706278)) ((Just (FloatValue (5.408759332706278))))
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (StrValue ("11.0000000010")) (StrValue ("11.0000000010")) (Nothing)
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (StrValue ("-20.03")) (StrValue ("116.7000000001")) ((Just (StrValue ("116.7000000001"))))
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (FloatValue ((-13.993306012707142))) (FloatValue (3.5119518593157366)) ((Just (FloatValue (3.5119518593157366))))
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (FloatValue ((-11.651945761505571))) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 (FloatValue ((-5.403249230556667))) (FloatValue ((-9.755810211622222))) ((Just (FloatValue ((-5.403249230556667)))))
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (FloatValue ((-20.35575943991219))) (FloatValue ((-8.468456444880985))) ((Just (FloatValue ((-8.468456444880985)))))
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (FloatValue (2.1344375030805596)) (FloatValue (4.452161057484629)) ((Just (FloatValue (4.452161057484629))))
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 (FloatValue ((-5.129467798985429))) (FloatValue ((-7.654))) ((Just (FloatValue ((-5.129467798985429)))))
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 (StrValue ("1.00000001")) (StrValue ("-9.123")) ((Just (StrValue ("1.00000001"))))
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (FloatValue ((-11.328754454519512))) (StrValue (".2")) ((Just (StrValue (".2"))))
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (FloatValue ((-8.906662049468062))) (FloatValue ((-11.210098728611017))) ((Just (FloatValue ((-8.906662049468062)))))
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 (IntValue (12)) (IntValue (1)) ((Just (IntValue (12))))
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 (StrValue ("-2201")) (StrValue ("-212.00000001")) ((Just (StrValue ("-212.00000001"))))
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (FloatValue (3.898938614903911)) (FloatValue (3.898938614903911)) (Nothing)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 (FloatValue ((-9.876))) (FloatValue ((-6.104752540884294))) ((Just (FloatValue ((-6.104752540884294)))))
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 (FloatValue ((-9.755810211622222))) (FloatValue (3.865653910216933)) ((Just (FloatValue (3.865653910216933))))
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (FloatValue ((-6.104752540884294))) (FloatValue (1.4502280067005207)) ((Just (FloatValue (1.4502280067005207))))
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (StrValue (".2")) (StrValue ("1232")) ((Just (StrValue ("1232"))))
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 (FloatValue (3.14)) (FloatValue (1.9155795783061915)) ((Just (FloatValue (3.14))))
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (FloatValue (3.5605751592559205)) (FloatValue ((-13.304004571051902))) ((Just (FloatValue (3.5605751592559205))))
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 (FloatValue ((-18.187100371299287))) (FloatValue ((-8.468456444880985))) ((Just (FloatValue ((-8.468456444880985)))))
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (StrValue ("1.000000000")) (StrValue ("-9.1233")) ((Just (StrValue ("1.000000000"))))
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 (StrValue ("1,5250")) (StrValue ("1,5250")) (Nothing)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (IntValue ((-5))) (IntValue ((-4))) ((Just (IntValue ((-4)))))
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (FloatValue ((-8.056337912443711))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.056337912443711)))))
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (StrValue ("11.000000010")) (StrValue ("11.000000010")) (Nothing)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 (FloatValue (1.9155795783061915)) (FloatValue (1.9155795783061915)) (Nothing)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 (StrValue ("33")) (StrValue ("116.7000000001")) ((Just (StrValue ("116.7000000001"))))
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 (FloatValue ((-11.651945761505571))) (FloatValue (0.6862384998319798)) ((Just (FloatValue (0.6862384998319798))))
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (FloatValue (3.14)) (FloatValue (1.3891044281947666)) ((Just (FloatValue (3.14))))
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 (StrValue ("-26.73")) (StrValue (".2")) ((Just (StrValue (".2"))))
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 (IntValue (10)) (IntValue (11)) ((Just (IntValue (11))))
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 (FloatValue ((-12.623799923993685))) (FloatValue ((-11.651945761505571))) ((Just (FloatValue ((-11.651945761505571)))))
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 (IntValue (0)) (IntValue (48)) ((Just (IntValue (48))))
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (FloatValue ((-11.651945761505571))) (FloatValue ((-11.328754454519512))) ((Just (FloatValue ((-11.328754454519512)))))
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 (FloatValue (1.5604055856320835)) (FloatValue (1.5604055856320835)) (Nothing)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 (FloatValue ((-9.686625445264218))) (FloatValue ((-9.707613442054273))) ((Just (FloatValue ((-9.686625445264218)))))
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 (FloatValue ((-11.05875160279082))) (FloatValue ((-11.651945761505571))) ((Just (FloatValue ((-11.05875160279082)))))
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 (FloatValue (2.1873356443842775)) (FloatValue (1.9155795783061915)) ((Just (FloatValue (2.1873356443842775))))
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 (FloatValue ((-6.484980695659161))) (FloatValue ((-6.642959048484541))) ((Just (FloatValue ((-6.484980695659161)))))
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 (StrValue ("1,20")) (StrValue ("-3.023")) ((Just (StrValue ("1,20"))))
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 (FloatValue (3.5119518593157366)) (FloatValue (1.4502280067005207)) ((Just (FloatValue (3.5119518593157366))))
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 (FloatValue ((-9.064301674215525))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 (FloatValue ((-13.962701352806974))) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 (FloatValue ((-9.804910491929277))) (FloatValue (4.073918637875315)) ((Just (FloatValue (4.073918637875315))))
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 (FloatValue (2.581352134350697)) (FloatValue (3.14)) ((Just (FloatValue (3.14))))
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 (FloatValue (0.8812652369326962)) (FloatValue (1.1019679079350322)) ((Just (FloatValue (1.1019679079350322))))
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 (FloatValue ((-5.436029261483907))) (FloatValue ((-9.876))) ((Just (FloatValue ((-5.436029261483907)))))
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 (StrValue ("-30.023")) (StrValue ("-9.123")) ((Just (StrValue ("-9.123"))))
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 (IntValue (11)) (IntValue ((-3))) ((Just (IntValue (11))))
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 (FloatValue ((-7.934743523840704))) (FloatValue (1.1541131551442234)) ((Just (FloatValue (1.1541131551442234))))
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 (FloatValue ((-22.122410199397468))) (FloatValue ((-8.468456444880985))) ((Just (FloatValue ((-8.468456444880985)))))
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 (StrValue ("-9")) (StrValue ("3.0")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 (FloatValue (1.910960686555556)) (FloatValue (3.865653910216933)) ((Just (FloatValue (3.865653910216933))))
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 (FloatValue (1.5604055856320835)) (FloatValue ((-4.636255829707621))) ((Just (FloatValue (1.5604055856320835))))
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 (FloatValue ((-5.436029261483907))) (FloatValue ((-5.436029261483907))) (Nothing)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 (FloatValue ((-13.056145599512103))) (FloatValue (3.5119518593157366)) ((Just (FloatValue (3.5119518593157366))))
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 (FloatValue (2.1344375030805596)) (FloatValue ((-13.962701352806974))) ((Just (FloatValue (2.1344375030805596))))
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 (FloatValue ((-6.887985839769855))) (FloatValue ((-8.906662049468062))) ((Just (FloatValue ((-6.887985839769855)))))
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 (StrValue ("11.000000001")) (StrValue ("1,5250")) ((Just (StrValue ("11.000000001"))))
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 (IntValue ((-3))) (IntValue (49)) ((Just (IntValue (49))))
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 (StrValue ("1,20")) (StrValue ("1,20")) (Nothing)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 (FloatValue (1.6388390454446027)) (FloatValue (2.0493903471747634)) ((Just (FloatValue (2.0493903471747634))))
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 (StrValue (".2")) (StrValue ("-9.92")) ((Just (StrValue (".2"))))
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 (FloatValue (1.7459388376772054)) (FloatValue (1.7459388376772054)) (Nothing)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 (StrValue ("1,250")) (StrValue ("-9.1213")) ((Just (StrValue ("1,250"))))
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 (FloatValue ((-11.617559750797245))) (FloatValue ((-9.514520957128042))) ((Just (FloatValue ((-9.514520957128042)))))
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 (FloatValue (1.5604055856320835)) (FloatValue (3.865653910216933)) ((Just (FloatValue (3.865653910216933))))
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 (FloatValue (2.226295551080672)) (FloatValue (1.4502280067005207)) ((Just (FloatValue (2.226295551080672))))
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 (StrValue ("-9.1213")) (StrValue ("-91.1213")) ((Just (StrValue ("-9.1213"))))
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 (FloatValue (2.091017020991142)) (FloatValue (2.971135439138305)) ((Just (FloatValue (2.971135439138305))))
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 (FloatValue ((-15.114554817875211))) (FloatValue ((-13.962701352806974))) ((Just (FloatValue ((-13.962701352806974)))))
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 (StrValue ("116.700000001")) (StrValue ("1.0010000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 (StrValue ("-8,99")) (StrValue ("-8,9")) ((Just (StrValue ("-8,9"))))
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 (StrValue ("00100")) (StrValue ("00100")) (Nothing)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 (StrValue ("-2.0300")) (StrValue ("1232")) ((Just (StrValue ("1232"))))
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 (StrValue ("1.3323")) (StrValue ("31.23")) ((Just (StrValue ("31.23"))))
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 (StrValue ("-29.123")) (StrValue ("116.700000001")) ((Just (StrValue ("116.700000001"))))
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 (StrValue ("-2.0300")) (StrValue ("-8,9")) ((Just (StrValue ("-2.0300"))))
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 (FloatValue (2.226295551080672)) (FloatValue (1.9861619902493355)) ((Just (FloatValue (2.226295551080672))))
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 (FloatValue (3.898938614903911)) (FloatValue (4.044626695207136)) ((Just (FloatValue (4.044626695207136))))
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 (FloatValue ((-8.056337912443711))) (FloatValue ((-4.636255829707621))) ((Just (FloatValue ((-4.636255829707621)))))
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 (StrValue ("11237000000011,5250")) (FloatValue (1.322437089578019)) ((Just (StrValue ("11237000000011,5250"))))
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 (FloatValue ((-6.887985839769855))) (FloatValue ((-8.976482342288637))) ((Just (FloatValue ((-6.887985839769855)))))
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 (FloatValue (2.581352134350697)) (FloatValue ((-12.38768626074286))) ((Just (FloatValue (2.581352134350697))))
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 (FloatValue ((-13.962701352806974))) (FloatValue ((-5.980190696257784))) ((Just (FloatValue ((-5.980190696257784)))))
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 (FloatValue (3.14)) (FloatValue (2.7956678864919873)) ((Just (FloatValue (3.14))))
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 (IntValue (3)) (IntValue ((-4))) ((Just (IntValue (3))))
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 (FloatValue (3.14)) (FloatValue (4.488747947339361)) ((Just (FloatValue (4.488747947339361))))
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 (FloatValue (1.3891044281947666)) (FloatValue ((-6.104752540884294))) ((Just (FloatValue (1.3891044281947666))))
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 (IntValue ((-63))) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 (FloatValue (4.063414424831626)) (FloatValue ((-11.617559750797245))) ((Just (FloatValue (4.063414424831626))))
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 (StrValue ("116.7000000001")) (StrValue ("1,250")) ((Just (StrValue ("116.7000000001"))))
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 (FloatValue (2.1964045622059976)) (FloatValue (1.8830987968399917)) ((Just (FloatValue (2.1964045622059976))))
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 (IntValue ((-3))) (FloatValue (2.971135439138305)) ((Just (FloatValue (2.971135439138305))))
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 (StrValue ("31.23")) (StrValue ("-2.023")) ((Just (StrValue ("31.23"))))
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 (FloatValue (1.8062716857029506)) (FloatValue ((-8.374241519953129))) ((Just (FloatValue (1.8062716857029506))))
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 (FloatValue (1.1541131551442234)) (FloatValue (1.1541131551442234)) (Nothing)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 (FloatValue (1.4502280067005207)) (FloatValue ((-15.114554817875211))) ((Just (FloatValue (1.4502280067005207))))
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 (FloatValue ((-5.403249230556667))) (FloatValue ((-13.962701352806974))) ((Just (FloatValue ((-5.403249230556667)))))
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 (StrValue ("150")) (StrValue ("51,250")) ((Just (StrValue ("150"))))
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 (StrValue ("1.0010000001")) (StrValue ("6.7")) ((Just (StrValue ("6.7"))))
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 (FloatValue (2.226295551080672)) (FloatValue (2.226295551080672)) (Nothing)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 (FloatValue (4.419932179709408)) (FloatValue (1.322437089578019)) ((Just (FloatValue (4.419932179709408))))
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 (IntValue (0)) (IntValue (10)) ((Just (IntValue (10))))
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 (FloatValue ((-9.876))) (FloatValue (5.408759332706278)) ((Just (FloatValue (5.408759332706278))))
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 (FloatValue (1.784943491672312)) (FloatValue (2.0493903471747634)) ((Just (FloatValue (2.0493903471747634))))
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 (FloatValue ((-11.94746282248088))) (FloatValue ((-11.651945761505571))) ((Just (FloatValue ((-11.651945761505571)))))
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 (FloatValue (1.322437089578019)) (FloatValue (1.322437089578019)) (Nothing)
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 (FloatValue (2.226295551080672)) (FloatValue ((-7.934743523840704))) ((Just (FloatValue (2.226295551080672))))
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 (FloatValue ((-9.804910491929277))) (FloatValue (2.757142833975825)) ((Just (FloatValue (2.757142833975825))))
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 (FloatValue (1.6412621306995587)) (FloatValue (1.6412621306995587)) (Nothing)
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 (FloatValue (2.2669562582463536)) (FloatValue (1.8062716857029506)) ((Just (FloatValue (2.2669562582463536))))
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 (FloatValue (1.2806826733888153)) (FloatValue (2.6845541156529644)) ((Just (FloatValue (2.6845541156529644))))
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 (FloatValue ((-5.980190696257784))) (FloatValue (2.6874712351441374)) ((Just (FloatValue (2.6874712351441374))))
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 (StrValue ("-9.2")) (StrValue ("51,250")) ((Just (StrValue ("51,250"))))
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 (FloatValue ((-9.707613442054273))) (FloatValue (3.5605751592559205)) ((Just (FloatValue (3.5605751592559205))))
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 (FloatValue ((-9.514520957128042))) (FloatValue (2.1964045622059976)) ((Just (FloatValue (2.1964045622059976))))
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 (FloatValue ((-14.862049118108715))) (FloatValue ((-12.000815116055994))) ((Just (FloatValue ((-12.000815116055994)))))
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 (StrValue ("1123700000001")) (StrValue ("1123700000001")) (Nothing)
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 (StrValue ("3")) (StrValue ("33.0")) ((Just (StrValue ("33.0"))))
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 (FloatValue (1.5700165584201082)) (FloatValue (1.1541131551442234)) ((Just (FloatValue (1.5700165584201082))))
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 (FloatValue (1.1019679079350322)) (FloatValue (1.1019679079350322)) (Nothing)
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 (FloatValue ((-12.944537034527363))) (FloatValue ((-12.944537034527363))) (Nothing)
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 (StrValue ("-2.0")) (StrValue ("3.0")) ((Just (StrValue ("3.0"))))
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 (FloatValue ((-9.514520957128042))) (FloatValue ((-9.208288330318375))) ((Just (FloatValue ((-9.208288330318375)))))
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 (StrValue ("1,250")) (StrValue ("1,2550")) ((Just (StrValue ("1,2550"))))
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 (FloatValue ((-22.122410199397468))) (FloatValue ((-9.876))) ((Just (FloatValue ((-9.876)))))
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 (IntValue (2)) (IntValue (49)) ((Just (IntValue (49))))
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 (FloatValue ((-9.208288330318375))) (FloatValue ((-8.997546011069746))) ((Just (FloatValue ((-8.997546011069746)))))
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 (StrValue ("-21.00000001")) (StrValue ("33.")) ((Just (StrValue ("33."))))
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 (FloatValue ((-9.514520957128042))) (FloatValue ((-7.654))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 (FloatValue ((-11.617559750797245))) (FloatValue ((-11.617559750797245))) (Nothing)
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 (FloatValue ((-5.980190696257784))) (FloatValue ((-15.114554817875211))) ((Just (FloatValue ((-5.980190696257784)))))
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 (FloatValue (1.6412621306995587)) (FloatValue ((-7.654))) ((Just (FloatValue (1.6412621306995587))))
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 (FloatValue ((-6.104752540884294))) (FloatValue (1.9455316441084491)) ((Just (FloatValue (1.9455316441084491))))
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 (FloatValue (1.9155795783061915)) (FloatValue (3.1711504871820364)) ((Just (FloatValue (3.1711504871820364))))
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 (FloatValue (2.1140423577676475)) (FloatValue (1.6388390454446027)) ((Just (FloatValue (2.1140423577676475))))
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 (StrValue ("11.00000001")) (StrValue ("11.00000001")) (Nothing)
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 (FloatValue (1.8062716857029506)) (FloatValue ((-8.997546011069746))) ((Just (FloatValue (1.8062716857029506))))
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 (FloatValue ((-7.654))) (FloatValue ((-9.804910491929277))) ((Just (FloatValue ((-7.654)))))
  putStrLn "ok 1005 HEP_OK_TOKEN"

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
