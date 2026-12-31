module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> Bool -> IO ()
check c txt expected = do
  let result = checkIfLastCharIsALetter txt
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "apple" False
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "apple pi e" True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "eeeee" False
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "A" True
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "Pumpkin pie " False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "Pumpkin pie 1" False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "" False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "eeeee e " False
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "apple pie" False
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "apple pi e " False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "Pumpkin pi e" True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "Pumpkin pie!" False
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "pUMPKIN PIE" False
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "!" False
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "aaaaa A" True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "aaaaa 1" False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "12" False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "apple pie!" False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "blueberry muffin!" False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "cake?" False
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "pUMPKPIE" False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "aaaaaa 1" False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "cake?blueberry muffin!" False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "pUMPKPIEPumpkin pi e" True
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "?blueberry muffin!" False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "Pumpkin pie!cake?" False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "Pumpkin e!" False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "applel pUMPKPIEPumpkin pi epie!" False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "caake?" False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "c?blueberry muffin!ke?" False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "aaaaa aaaaa 1A" False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "aaaaaa A" True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "aaaaaa aaaaa 1A" False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "cake?blueberrymuffin!" False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "cake?blueberrymuffinc!" False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "ceberrymuffinc!" False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "pUMPK" False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "aaaaa aaaaaa 1A" False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "1Pumpkin pie!cake?2" False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "ceberrymu12ffinc!" False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "?blueberruy muffin!" False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "ceberrymuffinc!Pumpkin pie!cake?" False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "acake?" False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "aaaaa aaa" False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "1Pumpkin pie!cake?applel pUMPKPIEPumpkin pi epie!2" False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "aaaaa 1cake?" False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "cakel?blueberrymuffinc!" False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "aaaaaa aaaa 1A" False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "cblueberry muffin!" False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "cake?blueberrymuffina!" False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "caaaaaaaa aaaaa 1Ake?" False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "cake?blueberrymufufinc!" False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "aaaaaaaaaa Aa aaa" False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "bluebepUMPKIN PIErry muffin!" False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "ceberrymunc!Pumpekin pie!ecake?" False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "ccake?" False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "blueberry muf" False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "cakel?blueberarymuffinc!" False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "bluebepUMEPKIN PIErry muffin!" False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "i?blueberry muffin!" False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "Pblueberry mufumpkin e!" False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "cakel?blupUMPKPIEPumpkin pi eeberrymuffinc!" False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "aaaaaa aaaaa 1?blueberruy muffin!A" False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "Pumpkin piie!cake?" False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "ccakapple pie!e?" False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "aaaaa pUMPKPIEPumpkin pi eaaaaa 1A" False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "blueberry ceberrymuffinc!Pumpkin pie!cake?muf" False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "Peumpkine pie!cake?" False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "pUMPcake?blueberrymufufinc!KPIEPulmpkin pi e" True
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2" False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "applel pUMPKPIEPumpkin pi epiie!" False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "aaaaaa aaaaaa 1A" False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "cbluebeerry muffin!" False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "bluebepn!" False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "pUcake?blueberry muffin!IE" False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "jpBTU" False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "apple p!ie!" False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "OPxQV" False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "ccakceberrymuffinc!Pumpkin pie!cake?apple pcakel?blueberrymuffinc!iie!e?" False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "acceberrymuffinc!Pumpkin pie!cake?ake?" False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "pPUMPK" False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "blueberry mceberrymuffinc!Pumpkin pie!cake?in!" False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "aaaaaaaaaaaaaa 1cake?a pUcake?blueberry muffin!IEAa aaa" False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "21" False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "cakel?bluebec?blueberry muffin!ke?rarymuffinc!" False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "cake?blueberry mu ffin!" False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "aaaaapUMPK aaaaaa 1A" False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "aaaaacake?aa aaaaa 1A" False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "Pumie!cake?" False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "OPxQVV" False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "cmbluebeerry muffin!" False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "pUcake?blueberry muffnin!IE" False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "acake?blueberrymuffin!aaaa 1" False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "blueberry aaaaaa aaaaa 1An pie!cake?muf" False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "apple piaaaaaa aaaa 1Ae!" False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "cebOPxQVerrymuffinc!" False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "bluebepbUMEPKIN PIErccakceberrymuffinc!Pumpkin pie!cake?bapple pcakel?blueberrymuffinc!iie!e?muffin!" False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "bluebepUMEapple piaaaaaa aaaa 1Ae!muffinM!" False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "cebcbluebeerry muffin!errymuffcinc!" False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "aaa1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2aaa A" True
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "21Peumpkine pie!cake?" False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "cebcbluebeerry muffinPblueberry mufumpkin e!!errymuffcinc!" False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "cake?blueberrymufficebOPxQVerirymuffinc!n!" False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "cebcbluebeerry muffin!errymuffcinaaaaapUMPK aaaaaa 1Ac!" False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "pUMblueberry ceberrymuffinc!Pumpkin pie!cake?mufPKPIEPumpkin pi e" True
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "applel pUMPKPIEPumpkin pi eppie!" False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "acake?bluebferrymuffin!aaaa 1" False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "cberry muffin!" False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "21Peumpki?" False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "aa1aaceberrymunc!Pumpekin pie!ecake?aa 1" False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "Apple $%^pie" False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "Hello, wor1d!" False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "The quick brown fox jumps over the lazy dogs." False
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "apple pie... or is it?" False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "My favorite food is fish, even though it swims." False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "apple pi\ne" False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "the quick brown fox jumps over the lazy dogs" False
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "apple pie! " False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "appple pie 1 " False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "A$pple $%^pie" False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "Apple $%^$p$%^pieie" False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "$%^$p$%^pieie" False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "food" False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "My favorite food is fish, even thougeh it swims." False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs." False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "The" False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "Apple" False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "pi" False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "A$ppleapple pie!" False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "$%^$p$ieie" False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "aapple pie!pple pie!" False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "Hello, wor1d!!" False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "Apple $$%^pie" False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "A$ppl" False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "swims." False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "p" True
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "brown" False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "brwor1d!!own" False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "KeBambuP" False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "thApple $%^$p$%^pieieps over the lazy dogs" False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "over" False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "a" True
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "apple piee! " False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "My favorite food is fish, even though it swims" False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "ffish," False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "My favorite food is fish, even thougeh it s$%^piewims." False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "dogs" False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "woquickr1d!" False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "A$ppleapple piapple pie! e!" False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "ap" False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "My favorite food is fish, even tho,ugh it swims" False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "foofd" False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "s$%^piewims.swims." False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "$%^$p$%^pieeie" False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "A$ppleappl!e pie!" False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "thApple" False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "aapplfavoritee pie!pple pie!" False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "ApA$pplple" False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "apple pi\neapple piee! " False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "$%^$p$%^pieeie$%^$p$%^pieeie" False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "apple pie..A$ppleappl!e pie!. or is it?" False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "applpi\ne" False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "$%^$p$%^pieieps" False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "the quick brA$pplapple pie! eappl!es" False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "My favorite food is fish, even tho,ugh itjumps swims" False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "fooffd" False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "appl pie! " False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "fofooffdod" False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "Apple $%^$p$%^p" False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "My favoriitte food is fiwims." False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "ovoer" False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "wor!!" False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "broA$ppleappl!e pie!wn" False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "ofoofd" False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "apppl pie! " False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "apple pie..A$ppleappl!e piei!. or is it?" False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "Apple $$%^ps$%^piewims.swims.ie" False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "Hello, wor1d!My favorite food is fish, even though it swims." False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "apple pie..A$ppleappl!e pieipiapplet?" False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "ff" False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "appple pie 1brwor1d!!own" False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "apThe quick brown fox jumps over the lazy dogs.lpple pie 1 " False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "fox" False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "A$ippleapple pie!" False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "My favorite food is fisheven tho,ugh it swims" False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "or" False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "A$ppleapplee pie!" False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "apple pie..A$ppleappl!e piei!. or is it?fopie!wnofd" False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "pieipiapplet?" False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "1brwor1d!!own" False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "woquickr1d!ap" False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "wor1appl pie! d!Mry" False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "A$ppleappl!e pie!ApA$pplple" False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "pie!ApA$pplple" False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "A$pple" False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "foxx" False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "Hello, woor1d!" False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "ee" False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "fooapppl pie! d" True
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "Hello," False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "quick" False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "foA$ippleappleoapppl pie! d" True
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "foA$ippleoapppl pie! id" False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "lazy" False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "Helleo," False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "ApA$ppl$%^$p$%^pe" False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "foA$ippleoapppl" False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "My favorite fod is fisheven tho,ugoh it swimse" False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "apple " False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "jl" False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "My favorite food is fish, even though it swimis" False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "A$ppleappl!pie...e pie!ApA$pplple" False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "My favorite food is fish,My even tho,ugh it swims" False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "A$pp$le" False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "appiei!. or is itf?fopie!wnofd" False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "favorite" False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "jumps" False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "brA$pplapple" False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "Tehe" False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "!wor!!" False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "owoquickr1d!ap" False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "id" False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "wor1d!Mya" False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "fiwims." False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "sdogs." False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "bnnrown" False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "1brwor1wd!!own" False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "eHello, woor1d!" False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "MMy" False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "$$%^ps$%^piewims.swims.ie" False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "$%^e$p$%^p%ieeie$%^$p$%^pieeie" False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "bbroA$ppleappl!e" False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "$%^$p$%^pieeie$%^$p$%^pie" False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "My favorite food is fish, eveni tho,ugh it swims" False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "A$ppleappl!e fish,pie!ApA$pplple" False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "AA$ippleapple pie!" False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "appl apie! " False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "broA$ppleae pie!wn" False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "My favorite food is fish, even though it swimisHello, wor1d!!" False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "it" False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "My favorite food is fems." False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "pie!." False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "swims.apppl pie! " False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "t?" False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "brwor1d!1!own" False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "ppi" False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "1brwor1!d!!own" False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "Hello, 1woor1d!" False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "appe! " False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "fofx" False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "n" True
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "HelA$ippleapplelo," False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "applpi" False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "appl" False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "fooffoxxd" False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "pp" False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "eveni" False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "bnnrobwn" False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "$%^$p$%^pieiepsfood" False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "piei!." False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "ApplAe $aapple pie!pple pie!$%^ps$%^piewims.swims.i" False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "thHello, 1woor1d!Apple $%^$p$%^pieieps over the lazy dogs" False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "A$ppleapple" False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "appfisl" False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "t??" False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs." False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "pieipipie!wnapplet?woquickr1d!" False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "Appl$e $$%^ps$%^piewims.swims.ie" False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "A$ippleapple pi" False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "!!wor!!" False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "appl pie ! " False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "fooffoA$ip$pleoapppld" False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "A$ppKeBambuP" False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "A$$pple $%^pie" False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "KeBambuPA$ippleapple pi" False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "hWwY" False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "!w!r!!" False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swims.A$pplple" False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "1woor1d!Apple" False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "oovoer" False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "the quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!es" False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "foA$ippl1eopapppl" False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "$%^pie" False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "Heo," False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "A$ppKeBamb" False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "AApsp^My favorite food is fish, even tho,ugh itjumps swimspie" False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "dogsn" False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "Hello, wor1d!!i!." False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "ppfish,pie!Hello," False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "pie!pple" False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "ppfish,p,ie!Hello," False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "d" True
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "Hello, wor1,d!" False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "AA$ippleapple pThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.ie!" False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "ffof" False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "evewor1appli" False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "A$$pple" False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "nTehe" False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "$%^^pie" False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "applpieappl!es" False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "My favorite food is fish, even though imt swims." False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "thApple $%^$p$%^pieieps over the laozy dogs" False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "ffofwor!!" False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "KeBambuPA$ippleapple" False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "pieswimisHello,!pple" False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "Hel wor1d!!" False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "zLkykywysmc" False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "swims" False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "zLkykwysmc" False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "foooffd" False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "appe!" False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "$%^$p$%^pieei$eo," False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "broA$ppleappl!!wn" False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "thee quick brA$pplapplaA$ippleappleppple pie 1brwor1d!!owne pie! eappl!es" False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "apie!" False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "woaapple!!i!." False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "The quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs." False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "My favorite food, even thougeh it swims." False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swfoxims.A$pplple" False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "ppfish,piie!Hello," False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p" False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "A$$pe" False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "OqmEHnVTg" False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "pie!$%^ps$%^piewims.swims.i" False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "the quick brA$pplapplappple pie 1Applerwor1d!!owne pie! eappl!es" False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "A$$applpieappl!es" False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "AA$ippleapie!" False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "fooapppl" False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "Hello,1 wor1d!!i!." False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "d!Mry" False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "brA$pp$lapple" False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "My favoriote food is fish,My even tho,ugh i t swims" False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "KeBambuPA$ippleapplei" False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "MM" False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "thApple $%^$p$%^pieieps over the lazyit?fopie!wnofd dogs" False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "t" True
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs." False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "aapplfavoritee pie!ppapple piee! le pie!" False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplple" False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple" False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "My favorite food is fish, even thougeh it s$%^ewims." False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "A$A$ppleapplepp$le" False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "thApple $%^$p$%^pieieps over the lapie!nofd dogs" False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "appli apie! " False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "brwor1d!woquickr1d!ap1!own" False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "Hel" False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "ffff" False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "pieipiappllet?" False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "HelloMy favorite food is fish, even thougeh it s$%^piewims.," False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p" False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "upquicA$pple" False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "s$%^pieappiei!.wims.swims." False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "szLkykywysmc" False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "thAppl" False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "sdogs.t??" False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "fven" False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "brA$pplapplaA$ippleappleppple" False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "oo" False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "quickbrwor1d!1!owfoA$ippleoapppl pie! idn" False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "$%^^pipe" False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "A$A$laozypp$le" False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "ii" False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "A$ppleapple piapple pie!e!" False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "aepplpieappl!es" False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "$%$^$p$%^pieie" False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "i" True
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "apThe" False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "HelloMy favorite food is fish, even thougeh it s$%^piewims.,over" False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "A$ipHello, wor1d!My favorite food is fish, even though it swims.ple pi" False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "ofwor!!" False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "ppfish,p,ie!Hello,zLmc" False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "Appl$e $$%^ps$%^pi$%^$p$%^pieiepswims.ie" False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "A$ppleappl!e fish,pie!Hello, wori1d!My favorite food is fish, even though it swfoxims.A$pplple" False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "the quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!es" False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplple" False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "My fa vorite food is fish, even tho,ugh itjumps swims" False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "appple" False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^p" False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "iE" False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "The quick brown foxk jumps over the lazy dogs." False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "A$eplple" False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "doogsn" False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "applMy favorite food is fish, even thougeh it s$%^ewim s." False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "$aapple" False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "broA$ppleappl!e" False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "$%%^e$p$%^p%ieeie$%^$p$%^pieeie" False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "My favoriote food is fish,Mtho,ugh i t swims" False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "A$ppApple $%^pie pie!ApA$pplple" False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "apppe!" False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "My favoriote fMood is fish,Mtho,ugh i t swims" False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "orver" False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "is" False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "pie..A$ppleappl!e" False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "My favorite food is fish, eveni tho,ugh it swwor1d!Myhifms" False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "My favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims." False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.oppfish,p,ie!Hello,zLmcgs.^p" False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "HelloMy favorite food is fish, even thougeh it s$%^piewims.,overi" False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.Apple $%^pie^p" False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "brpiei!." False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "foxk" False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "lA$ppleapple piapple pie!e!" False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "apThe quick brown fox jumps over the fooapppllazy dogs.lpple pie 1 " False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "Hllo,1" False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "fems." False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "pie!" False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "zbrown" False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "My favorite ftood is fish, even though imt swims." False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "apppapple pie!e!" False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "appee!  " False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "swfolxims.A$pplpple" False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "fffof" False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "My favoriitteood is fiwims." False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "eappe!" False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "ae" False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "pie!$%^ps$%^piewims.sA$ppleapplee pie!wims.i" False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "fooofd" False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "My favorite food is fish, evenMy favorite food is fewims" False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "pieipipie!wnapplet?woqui1d!" False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "ipiapple" False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "swims.A$pplple" False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "KeleBambuPA$ippleapple pi" False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple" False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "iit" False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "My favorite fod is fie" False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "!r!!" False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "fowor1d!!i!.x" False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "dosgs" False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "bbnnrown" False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "!w!r!!!" False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "aei\ne" False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "swfolxims.A$pplple" False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "Apidple" False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "A$A$Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le" False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "MylA$ppleapple favoriitte food is fiwims." False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "Heollleo," False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "!worMy favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.!!" False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "bnnroA$ppleapplee pie!bwn" False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "lHello, wor1d!!" False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi" False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "Apple $%^$$p$%^p" False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "foofA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplpled" False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "sUwxpM" False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "Hello,o woor1d!" False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "the quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!es" False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "A$A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple$pe" False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "fmJnMBo" False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "fmJfnMBo" False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swims" False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "My ifavorite food, even thougeh it swims." False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "ifavoriteofwor!!" False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "A$ppleapeplee pie!" False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it MylA$ppleapplexims.A$pplple" False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "A$ppleappl!e fish,pie!ApA$pplpleswims." False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "quickbrwor1d!1!owfoA$ippleoapppl" False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!Mryple" False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "ewims." False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "app iei!. or is itf?fopie!wnofd" False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "the quick brA$pplapplappplee pie 1Athe quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!espplerwor1d!!owne pie! eappl!es" False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "ipialpple" False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "$%^$$p$%^p" False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "pi." False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "ppi." False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "foolA$ppleapple piapple pie!e!ofd" False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs." False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "ffooffd" False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "lA$ppleapple piapple pieA$ppApple!e!" False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "Hel1brwor1d!!ownelo," False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "pie!$%^ps$%^p^iewims.sA$pp!wims.i" False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!ofwor!!Mryple" False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "ipialnTeheple" False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "A$ppleapplee" False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "$%^$p$%^pie^eie" False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "pie!$%^piewims.sA$ppleapplee pie!wims.i" False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "woaapple!!i!.MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi" False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "A$ppleappl!e pie!AppipA$ppdogs.^plple" False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "foofA$pplefoxxd" False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "Hello, wor1d!My favorite food mis fish,ugms." False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "s." False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "dy!Mry" False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "Appl$e" False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "My ifavorite." False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "KMy favorite food is fisheven tho,ugh it swimsueBapplpiambuPA$ippleapple" False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "appewim\ne" False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "fooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleapplee pie!wims.ild" False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "even" False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "Apple $$%^ppiee!" False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "rovoer" False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "fie" False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "app iei!. or is itf?fo!wnofd" False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "oovHel wor1d!!oApple $$%^ppiee!er" False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "My favoriitteood sis fiwims.over" False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "A$ppleapplee swimsie!" False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "atho,ugoe" False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "ewims.gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs." False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swiHel1brwor1d!!ownelo,ms" False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "iQVJS" False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "apppl" False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "fewims" False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "Hllo,1oo" False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "ipie!" False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "$$%^^pie" False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "Hello,o" False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "foxkk" False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "Zrm" False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "A$A$Apple" False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "dogs." False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "pi.." False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "brwthApple $%^$p$%^pieieps over the lazy dogsor1d!!own" False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "aa" False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "a$$%^^piee pie! " False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "$%p^$p$%^pieie" False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "a,ugoe" False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "pie!$%^ps$%^piewims.sA$ppleapplee" False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "My faovorite food is fish, even tho,ugh it swims" False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "The quick bro wn fofirsh,xk jumps over the lazy dogs." False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!es" False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "thApple $%^$p$%^pieiepidns over the lazyit?fopie!wnofd dogs" False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "woMy favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swimsquickr1d!" False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "applMy" False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "$%^pie^p" False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "lA$ppleapple piapple pieA$ppApple!e!zLkykwysmc" False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps eover the lazy dogs.^p" False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "e$%^$p$%^pieeie" False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "1woor1d!Aappplpple" False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "brA$pplapplaA$ippleapie!thoughle" False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "Apple $$%^ps$zbrown%^piewims.swims.iie" False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "brwthApple $%^$p$%^pieieps over the laz$y dogsor1d!!own" False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "1brwor1d!!owne" False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "nA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplpleTehe" False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "My fa vorite food ithe quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!ess fish, even tho,ugh itjumps swims" False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "My favorite fod is fisheven th o,ugoh it swimse" False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "$%^$p$%^pfavoriitteoodieeie" False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "wor1d!!" False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "My favorite fod is fisheven th o,ugoh pie!.swimse" False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "ap!" False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "woraapplfavoritee pie!ppapple piee! le pie!1d!Mya" False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 ".dogs." False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "wofoxkr1appl pie! d!Mry" False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "pfoA$ippl1eopapppliei!." False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "fish,pie!ApA$pplpleswims." False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "foofA$ppleappl!e" False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "fooapppllazy" False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "foA$ippleappleoaswimsueBapplpiambuPA$ippleapplepppl pie! d" True
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "iQJswimsie!VJS" False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "thHello, 1wooer1d!Apple $%^$p$%^pieieps over the lazy dogs" False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "upquiHello, woor1d!cA$pple" False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "upquiHello," False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "idn" False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "pfoA$ippl1eoppapppliei!." False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "udoogsn" False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "$^%^$$p$%^p" False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "foooMy favorite food, even thougeh it swims.fd" False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "rbrownA$$pe" False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "$%apie!^$p$%^pieei$eo," False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "woor1d!cpA$pple" False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "evewor1aHllo,1ppli" False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "A$pppleappl!e pie!AA$ppleapplp!e pie!ApA$pplplepA$pplple" False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "KMy favorite food is fisheven tho,ugh it swimsueBapplpiaembuPA$ippleapple" False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "upquicA$ppule" False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "apple pie..A$ppleap. or is it?" False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "eve$%^$p$%^pieiepsfoodn" False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "brwor1d!!n" False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "bThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.nnrown" False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "eveMy favorite food is fish, even tho,ugh it swimsoodn" False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "foooMy favorite food,swfoxims.A$pplpswimsele even thougeh it swims.fd" False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "A$A$Apple $%The equick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le" False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "My favorite food is fish, even tApple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims" False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "wewims.gxTheor1d!!" False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "ethApple" False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, eve n though it swims.A$pplple" False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "My favoriote food is fish,Mtho,ugh i t shwims" False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "$$%^thApple $%^$p$%^pieieps over the laozy dogspie" False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "appiei!." False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 ".Hello, wor1d!My favorite food mis fish,ugms." False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "KMy favorite food is fisheven tho,ugh it swimsueBapplpiampieA$ppApple!e!zLkykwysmcbuPA$imppleapple" False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "ftood" False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "wofoxkr1appl pie! d!" False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "apple pieei! " False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "ththe quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!esApple" False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "pie!$%^ps$%^p^iewims.sA$pp!wiA$ppleappl!ems.i" False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "$$%^i$p$%^pie^eie" False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "lHello, wo!!" False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "swimsueBapplpiambuPA$ippleapple" False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "brA$pplapplappple" False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "My favorite food is p$%^pieieho,ugh it swims" False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "$$%^ps$%^piewims.sweims.ie" False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "thHellA$ppleappleo, 1wooer1d!Apple $%^$p$%^pieieps o1ver the lazy dogs" False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "pie!1d!Mya" False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "thApple $%^$p$%^pieiepidns over ^the lazyit?fopie!wnofd dogs" False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "favoriitte" False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "pie!wims.i" False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "eapple" False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "1brr1d!!owne" False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "ffoofffd" False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "A$ppleapple epiapple pie!e!" False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "d!!ownelo," False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "apThe quick brown fox jumps over thfe fooapppllazy dogs.lpple pie 1 " False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "oovHel wor1A$ippleapple pid!!oApple $$%^ppiee!er" False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "wor1dapplpi\ne!!" False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "s$%^ewim" False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "!worMy favorite fththeood is fish, even aapplfavoritee pie!pple pie!though imt swims.!!" False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "swimisHello," False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "dfood," False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "wn" False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "My faveorite food is fish, even tAppple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims" False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "AfooffofooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleappleexxd" False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "appppe!" False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "foofA$pptleappl!e fish,pie!Hello, wor1d!My the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!esfavorite fven though it swfolxims.A$pplpled" False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "woquickr!1d!ap" False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "ppA$ppleapple pie!i" False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "apple pie!foooMy favorite food, even thougeh it swims.fd" False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "Hello, wor1d!My favorite food is fish, e ven though it swims." False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "appple pieei! " False
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "A$ppleappl!e" False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "A$pppleapple" False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "brworwor1dfood,d!!!1!own" False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "k " False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "e1 " False
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "." False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 " " False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "1" False
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "                 " False
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "Z" True
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "aeiou" False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "AEIOU" False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "quickover" False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "apple pitie!" False
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "the quick brown foox jumps over the lazy dogs" False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "My" False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "Hello, d!" False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "pie" False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "The quick brown fox jumps over zy dogs." False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "foox" False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "appple pitie!" False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "appple pie! " False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "apple piie!" False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "app1le pitie!" False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "qkuicky" False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "fish," False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "The quick brown fox jumps over zy app1le pitie!dogs." False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "HHello, d!" False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "Apple $%appple pitie!^pie" False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "The quick brown fox jump app1le pitie!dogs." False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "applefavorite pifoox\ne" False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "nGwMUkIwSw" False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "pifoox" False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "jThe quick brown fox jumps over zy app1le pitie!dogs.umps" False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "The quick brown Hello,fox jumps over the lazy dogs." False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "fooxit?" False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "quiover" False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "The quickapple pitie! brown fox jumps oapple piie!gs." False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "The quick brown fox jumps over apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "app1lee piti" False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "pitie!^piepie" False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "piie!" False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "applApple $%appple pitie!^pieefavoritequickapple pifoox\ne" False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "foxMy" False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "Myy" False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!" False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "qkuickky" False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "wor1d!" False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "The quick brown Hello,fox jumsps over the lazy dogs." False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "e" True
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "apple pie... or  is it?" False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "$%^piwor1d!e" False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "applefavep pifoox\ne" False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "eeThe quickapple pitie! brown fox jumps oapple piie!gs." False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "Apple $%appple ppitie!^pie" False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "The quickapple pitie! brown fox jumps oapiple piie!gs." False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "appapplApple" False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "applejump pie... or is it?" False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "aThe quick brown fox jump app1le 1le pitie!" False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "applApple $%appppitie!dogs.umps^pieefavoritequickapple pifoox\ne" False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "app1l" False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "Apple $%appple ppiptie!^pie" False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "appplappple pie! e 1 " False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "HHello,d d!" False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "pitie!dogs.umps" False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "dgs" False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "pie!zy" False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "My favorite food is fish,jThe even though it swims." False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "My favori$%apppletse food is fish,jThe even though it swims." False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "appapplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!" False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "app1" False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "applApple $%appple ppitie!^pieefavoritequickapple pifoox\ne" False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "The quick brown fox jumps over zy app1le pitie!dogTs." False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "$%appple" False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "browwn" False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "pitie!dogs!." False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "The quickapple pitie! bTrown fox jumps oapple piie!gs." False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "$%apppleThe quick brown fox jumps over apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "The qupick brown fox jump app1le pitie!dogs.pitie!dogs!." False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "quickk" False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "$%apppleThe quick brown fox jumps over apple pie!zy app1lgs." False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "ppitie!^pie" False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "The quick brown fy dogs." False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "appitie!dogs.umpsap1l" False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "wd!" False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "Apple $%appple ppiltie!^pie" False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "Apple $%e^pie" False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "The quick brown foxver zy dogs." False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "Hllo, wor1d!" False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "though" False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "applx\ne" False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "eeThe" False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "piie!gs." False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "Apple $%appple ppiptthe quick brown fox jumps over the lazy dogsie!^pie" False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "piti" False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "HHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!" False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "br" False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "applejump pie.. or is it?" False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "appleApple $%appple ppiltie!^piejump pie.. or is it?" False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "foxMyplx\ne" False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "broapple" False
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "YRtcLsP" False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "iapplejump pie... or is it?" False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "swims.!" False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "pitie!^fish,jThepiepi" False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "quswims.!ickk" False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "favori$%apppletse" False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "The qupick brown fox  app1le pitie!dogs.pitie!ddogs!." False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "qick" False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "$%e^pie" False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "Apple $%a ppple ppiltie!^pie" False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "applefavorite HHello, d!pifoox\ne" False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "appplappple piep! e 1 " False
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "quickoHello, wor1d!ver" False
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "Apple iee" False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "jThe quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "applx" False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "appe pitie!" False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "The quck brown fox jump app1le piptie!dogs." False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "pitie!ogs.umps" False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "appfavoritequickapple pifox\ne" False
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "The qupappe pitie!ick brown fox jump app1le pitie!dogs.pitie!dogs!." False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "$%^piw1or1d!e" False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "$%^piwor" False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "HHello," False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "pitie!" False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "jumsps" False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "jumpus" False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "appplappple piep! dgse 1 " False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "favotrite" False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "Apple $%^pipe" False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "piifoox$%^piwor1d!e" False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "applAp^pipeefavoritequickapple pifoox\ne" False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "bron" False
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "The quick brown fox jump app1le pitie!dogso." False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "The quick brown fox jumps over zy app1le pis." False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "foodwd!" False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "pitie!dogs." False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "appplapitie!^fish,jThepiepippple piep! dgse 1 " False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "quck" False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "piptie!dogs." False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "appapplApple $%appple pitie!^pieefavoriteqckapple pifoox\nele pitie!" False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "pitie!pdogs." False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "My favorite ms." False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "jThe quick broiswn fox jumps over zy app1le pitie!dogs.umps" False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "!wd!" False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "pis." False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "Hello, wor1djump !" False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "pitie!^quickoHello, wor1d!verfish,jThepiepi" False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "$%apppleThe quickthough brown fox jumps over apple pie!zy app1lgs." False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "aThe" False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "apple pie...p s it?" False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumpsp oapple piie!gs.ps" False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "favoripitie!dogs!.te" False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "aT" False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "jumspappfavoritejquickappleHHello,s" False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "bappthe quick brown foox jumpls over the lazy dogs " False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "applefavoritte" False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "pifoeleox" False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "apeepleApple $%appple ppquickthoughiltie!^piejump pie.. or is it?" False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "vXshDwOJiX" False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "jThe quick brown fox jumps over zy app1le pitie!dogs.umThmpsp oape!gs.ps" False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "favoritee" False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "ox$%^piwor1d!e" False
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "$%^pi$e" False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "pitie!dogTs." False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "HHelljumplso, d!" False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "pie...p" False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "pitie!^pieefavoritequickapple" False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "The quick brown fox juppiltie!^piejumpmp app1le pitie!dogso." False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "pitie!^fish,Hello, d!jThepiepi" False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "aThe quick brown fox juppiltie!^piejumpmp app1ele pitie!dogso.pplx\ne" False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "The qupdogs!." False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "pitie!^pieefavoritapple" False
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "foxver" False
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "Apple $l%^pipe" False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "appplapitie!^fish,jThepiepippple" False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "ppiltie!^piejump" False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "pitie!dogHHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!s." False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "appe" False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "pitipitie!dogs.umThmpsp" False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "appee pitie!" False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "The quickapple pitie! birown fox jumps oapple piie!gs.brown" False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "pitie!dogso." False
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims." False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "The quickapple pitie! birown fThe quickapple pitie! bTrown fox jumps oapple piie!gs.ox jumps oapple piie!gs.brown" False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "HHello,applAp^pipeefavoritequickapple pifoox\ne d!" False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "TThe" False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "feover" False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "ps" False
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "ipitie!" False
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "ppitie!^pieefavoritequickapple" False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "favoripitie!dogsbrown!.te" False
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "The quick brown fox evenApplejumps over zy app1le pitie!dogTs." False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "ppiptie!^pie" False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "pietie!dogso." False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "qkuickkypifoox" False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "favoripritie!dogsbrown!.te" False
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe thoufavoripitie!dogsbrown!.tegh it swims." False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "appfavoritequickapple" False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "iee" False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "My favori$%apppletse food is fish,jThe evepapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims." False
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "The quick brown fox jHHello,d d!apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "Meleyy" False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "qkuickoHello, wor1d!ver" False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "hh" False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "MeapeepleAppleleyy" False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "d!pifoox" False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "qupick" False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "The quck brown fox jump app1lfye piptie!dogs." False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "pitie!!dogs!." False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "thhough" False
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "eee" False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "piiee!" False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "d!!" False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "$%apppleThe quick brown fox jumps over apple pqupickapp1lgs." False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "pitie!s" False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "nGwwMappple pie! UkIwSw" False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "The qthe quick brown fox jumps over the lazy dogsuick brown fox jumps over apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "appplapp ple piep! e 1 " False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "piep!" False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "faveoritee" False
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "pitie!dogso.pplx" False
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peick" False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "pitdogsuickie!dogTs." False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "quickthough" False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "pitile!^quickoHello, wor1d!verfish,jThepiepi" False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "d!jThepiepi" False
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "eitie!^peick" False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "pitie!^pieefav$%^piwor1d!eoritapple" False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "foood" False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "pitie!dogHHello,d" False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "appapplApple $%appple pitie!^pieefavoritequicMyykapple pifoox\nele pitie!" False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "My favorite food is fish,jThe evHHello,applAp^pipeefavoritequickappleen though it swims." False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "pietie!dogjumpso." False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "pitiepitie!^fish,Hello,!dogs.umpsor" False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "The app1leqjuck brown fox jump app1lfye piptie!dogs." False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitie!dogs!." False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "The quickapple pitie!qupick brown fox jumps oapple piie!gs." False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "Apple $%e^piswims.!s.e" False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "qkuickoHello," False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "piapp1leqjucktise!ogs.umps" False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "applAp^pipeefavoritequickaplple pifoox\ne" False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "quickapple" False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "appappapplApplepplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!" False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "piapp1leqjucktise!dogsuickofavoritegs.umps" False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "ovepitie!^fish,jThepiepiapplxr" False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "11" False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "bTrown" False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!" False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "foxMypiptie!dogs." False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "ppitifavoriteee!^pie" False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "pitie!ogs.dogs.ps" False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "qkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!foox" False
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!" False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "qpitdogsuickie!dogTs.uck" False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "appplapp" False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "applAp^pipeefavoritequickaplaple pifoox\ne" False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "$%apppleThe quick brown fox jumps over af$%apppleTheoxpple pie!zy app1lgs." False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "The qupickapple pitie!qupick brown fox jumps oapple piie!gs" False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "fd" False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "evHHello,applAp^pipeefavoritequickappleen" False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "pitie!doigTs." False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "pitie!^pieefavoriteqckapple" False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "appappapplApplepplAppl$%^piwor1d!eepie" False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "My fadogs.vorite food is fish, even though it swims." False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus" False
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "pifoThe quick brown fox evenApplejumps over zy app1le pitie!dogTs.ox" False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "appplejump pie... or is it?" False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "Hellod, d!" False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "appappapplApplepplAppl$%^piwor1d!ee" False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "jumppitie!^pies" False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "Apple pie" False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "pitie!dog.pplx" False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "ppitie!^pieeHello, wor1djump !favoritequickapple" False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "apd!applepe pitie!" False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "The quick brown fox jump app1 le pitie!dogso." False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "even!wd!" False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "YIjGPAGiyb" False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "appllAp^pipeefavoritequickapple pifoox\ne" False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "Hello, wor1djuomp !" False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "aaT" False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "rbro" False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "My favori$%apppletse food isle ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims." False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus" False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "awor1djuomp! " False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "the quick brownpie.. foox jumps over the lazy dogspitie!dogs." False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "applApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\ne" False
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "$%apppleThe quick brown fox jumps over appple pie!zy app1lgs." False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "pitiee!^pieefavoritapple" False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "piie!gs" False
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "Apppiltie!^piejumpe pitie!^pie" False
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "aaTeThe qupappe pitie!ick bropwn fox jump! app1le ppitie!sitie!dogs.pitie!dogs!." False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "swims.!s." False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "appplappple pie! e HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 " False
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "apple pie... or .is it?" False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "appplepitie!qupick pie! " False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "The quick brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "jumspappfavoritejquickapplpitie!dogs.pitie!dogs!.eHHello,s" False
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "1le" False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "pie.pitie!s.." False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "applAp^pipeefavoox\ne" False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "pitie!dogs.pitie!dogs!." False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "d!d1" False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "eApple $%^pie" False
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "ppapplApple" False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "eitie!^p^eick" False
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "ewd!favoriteqfavoripritie!dogsbrown!.teuickapple!" False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "aqkuickyThe" False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "TMy fadogs.vorite food is fish, even though it swims." False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "MyjThe" False
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "jThe quick brown fox jump,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "ppquickthoughiltie!^piejump" False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "doguick" False
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "pitie!dogs.umThmpsp" False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "pitie!dogs.ppitie!^pieefavoritequickapple" False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "lapplx\ne" False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "favoriprqkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!fooxitie!dogsbrown!.te" False
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "Applie pie" False
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "The quickpiifoox$%^piwor1d!e brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "$%apppleThTThee quick brown fox jumps over af$%apppleTheoxpple pie!zy iapp1lgs." False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "RcRJCoSsej" False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "appplappple pie! e HHello,applAp^pbTrownipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 " False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "pietijjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpuse!dogso." False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "qupickapple" False
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "Applet  $%appdgsppitie!dogs.pitie!ddogs!.le ppitie!^pie" False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "favoripitie!dpie...pogs!.te" False
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "pitie!dogs.ppkitie!^pieefavoritequic$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.ple" False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "ox$%^piwor1d!eapplx\ne" False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s" False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "ppip^tie!^pie" False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "the quick brownpie.. foox jumps over the lazy dogspitie!dogs.piie!gs.brown" False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "$%apppleTheck brown fox jumps over apple pie!zy app1le pitie!dogs." False
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "rbo" False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "pitile!^quTMyickoHello, wor1d!verfish,jThepiepi" False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "$%apppleThecak" False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "pit$^%^piwor1d!eie!^piieefavoritapple" False
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "the quick brownpie.. qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peickfoox jumps over the lazy dogspitie!dogs." False
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "Apple $%appple ppii$%ae!^pie" False
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "pitie!dogs.fppitie!^pieefavoritequickapple" False
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "Apple pieappplepitie!qupiick pie! " False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "pitie!^piepefavoritapple" False
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "MeapeepleAppleleyey" False
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "brownpie.." False
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "apeepleApple $%appple ppquiappple pie!  it?" False
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "hquickthough" False
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "dapplApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\neick" False
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "appplejump" False
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "REVTbqcIZ" False
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "ipit!ie!" False
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "jTh e quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps" False
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "the" False
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "aThe quick brown fox juppiltie!^piejumpmp app1equswims.!ickkle pitie!dogso.pplx\ne" False
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "pitie!dogHHello,d dMy favori$%apppletse f$%apppleThTTheeood is fish,jThe even though it swims.!s." False
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "apple pie... pitie!dogTs.oxr .is it?" False
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "qupicekapple" False
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "pitie!^pieefav$%^poiwor1d!ieoritapple" False
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitieppiltie!^pie!dogs!." False
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "piitie!dogs.ple" False
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "ox$MeapeepleAppleleyy%dgse^piwor1d!e" False
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "piieewor1d!!" False
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "appljThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s pitie!" False
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "ApEuple $%a ppple ppiltie!^pie" False
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "swims.!." False
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "pitie!dogHHello,d dMy favori$%apppletse food i$%apppleThecaks fish,jThe even though it swims.!s." False
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "Hello,  d!" False
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "pitie!dogs.ppitie!^pieeifavoritequickapple" False
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "The quick brown fox jumps over apppp1le pitie!dogs." False
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "qucqqk" False
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "pitie!^pieefavoritequicMyykapple" False
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "Apple $%e^pieThe quick brown fox jumps over zy app1le pis." False
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "applApple $le pitiepppie...ple pifoox\ne" False
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "appppple1le pitie!" False
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 "pitie!dogs.pepitie!^pieefavoritequickapple" False
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "hhox$%^piwor1d!eapplx" False
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "le" False
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "Hello, wor1!djuomp !" False
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "pitiegs.umThe" False
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 "appleApplepie... $%appple ppiltie!^piejump pie.. or is it?" False
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 "Apple $%appple ppipitie!^pie" False
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 "jusmps" False
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 "ppitie!sitie!dogs.pitie!dogs!." False
  putStrLn "ok 998 HEP_OK_TOKEN"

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
  putStrLn "OK"
