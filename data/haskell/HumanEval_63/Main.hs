module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Integer -> IO ()
check c n expected = do
  let result = fibfib n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check (0) (2) (1)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check (1) (1) (0)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check (2) (5) (4)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check (3) (8) (24)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check (4) (10) (81)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check (5) (12) (274)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check (6) (14) (927)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check (7) (20) (35890)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check (8) (0) (0)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check (9) (15) (1705)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check (10) (23) (223317)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check (11) (21) (66012)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check (12) (25) (755476)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check (13) (13) (504)
  putStrLn "ok 13 HEP_OK_TOKEN"
  check (14) (19) (19513)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check (15) (57) (222332455004452)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check (16) (22) (121415)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check (17) (24) (410744)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check (18) (56) (120879712950776)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check (19) (18) (10609)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check (20) (0) (0)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check (21) (1) (0)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check (22) (58) (408933139743937)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check (23) (11) (149)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check (24) (26) (1389537)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check (25) (60) (1383410902447554)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check (26) (4) (2)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check (27) (59) (752145307699165)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check (28) (16) (3136)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check (29) (27) (2555757)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check (30) (28) (4700770)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check (31) (3) (1)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check (32) (17) (5768)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check (33) (61) (2544489349890656)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check (34) (62) (4680045560037375)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check (35) (29) (8646064)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check (36) (30) (15902591)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check (37) (31) (29249425)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check (38) (32) (53798080)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check (39) (48) (922906855808)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check (40) (47) (501774317241)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check (41) (46) (272809183135)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check (42) (55) (65720971788709)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check (43) (49) (1697490356184)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check (44) (50) (3122171529233)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check (45) (51) (5742568741225)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check (46) (52) (10562230626642)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check (47) (53) (19426970897100)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check (48) (54) (35731770264967)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check (49) (33) (98950096)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check (50) (73) (3814116544533214284)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check (51) (34) (181997601)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check (52) (63) (8607945812375585)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check (53) (45) (148323355432)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check (54) (72) (2073693258389777176)
  putStrLn "ok 54 HEP_OK_TOKEN"
  check (55) (98) (15762679542071167858843489)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check (56) (100) (53324762928098149064722658)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check (57) (97) (8569995677610263592944752)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check (58) (71) (1127444240280152749)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check (59) (43) (43844049029)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check (60) (9) (44)
  putStrLn "ok 60 HEP_OK_TOKEN"
  check (61) (35) (334745777)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check (62) (44) (80641778674)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check (63) (99) (28992087708416717612934417)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check (64) (102) (180396380815100901214157639)
  putStrLn "ok 64 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  putStrLn "OK"
