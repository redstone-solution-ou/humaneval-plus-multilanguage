module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> String -> (String, Bool) -> IO ()
check c s chars expected = do
  let result = reverseDelete s chars
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "abcde" "ae" ("bcd", False)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "abcdef" "b" ("acdef", False)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "abcdedcba" "ab" ("cdedc", True)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "dwik" "w" ("dik", False)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "a" "a" ("", True)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "abcdedcba" "" ("abcdedcba", True)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "abcdedcba" "v" ("abcdedcba", True)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "vabba" "v" ("abba", True)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "mamma" "mia" ("", True)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "racecar" "ace" ("rr", True)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "level" "ve" ("ll", True)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "noon" "on" ("", True)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "abcba" "bc" ("aa", True)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "kayak" "ka" ("y", True)
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "deified" "de" ("ifi", True)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "radar" "ad" ("rr", True)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "tenet" "ne" ("tt", True)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "reviver" "er" ("viv", True)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "refer" "fe" ("rr", True)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "non" "on" ("", True)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "abcba" "ne" ("abcba", True)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "radar" "a" ("rdr", True)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "vee" "ve" ("", True)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "ave" "ve" ("a", True)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "level" "ave" ("ll", True)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "ve" "ve" ("", True)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "er" "ervee" ("", True)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "bc" "ervee" ("bc", False)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "noon" "ve" ("noon", True)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "ve" "v" ("e", True)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "" "ve" ("", True)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "deified" "ne" ("difid", True)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "WqHkuRXIf" "WqHkuRXIf" ("", True)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "ervee" "vrefere" ("", True)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "vnonrefere" "ve" ("nonrfr", False)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "nooon" "noon" ("", True)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "vrevivere" "ve" ("rir", True)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "racecar" "racecar" ("", True)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "ratcetenetcar" "racetenetcar" ("", True)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "deified" "deifiedracecar" ("", True)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "vnonrefere" "v" ("nonrefere", False)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "er" "e" ("r", True)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "noonoa" "noona" ("", True)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "ve" "WqHkuRXIf" ("ve", False)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "racetenetcar" "racetenetcar" ("", True)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "" "e" ("", True)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "tenet" "tenet" ("", True)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "vreviveere" "vrevivere" ("", True)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "tenet" "radar" ("tenet", True)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "racecar" "deace" ("rr", True)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "refer" "er" ("f", True)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "racecar" "vrevivere" ("acca", True)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "dei" "deified" ("", True)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "re" "rer" ("", True)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "vnonvreviveererefere" "v" ("nonreieererefere", False)
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "accce" "acce" ("", True)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "vnoone" "v" ("noone", False)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "deifiedve" "deified" ("v", True)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "noner" "ervee" ("non", True)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "refer" "vfe" ("rr", True)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "refer" "vnonvreviveererefere" ("", True)
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "deifeied" "deified" ("", True)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "racet" "racetenetcar" ("", True)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "abcba" "abcba" ("", True)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "radar" "" ("radar", True)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "refer" "refer" ("", True)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "" "" ("", True)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "vnoone" "xUJIA" ("vnoone", False)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "onooon" "nooon" ("", True)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "tdetenet" "tenet" ("d", True)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "ve" "WqHXIf" ("ve", False)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "dveeifieacced" "dveeified" ("acc", False)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "tenetvnonvreviveererefere" "tenet" ("vovrvivrrfr", False)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "dedi" "e" ("ddi", False)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "dedi" "dedi" ("", True)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "r" "reviver" ("", True)
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "referr" "refer" ("", True)
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "kaonyak" "kayak" ("on", False)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "radarr" "radar" ("", True)
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "tdetenet" "ve" ("tdtnt", False)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "reviver" "de" ("rvivr", True)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "radarr" "radarr" ("", True)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "non" "non" ("", True)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "raderveenar" "deifiedracecara" ("vn", False)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "dei" "ne" ("di", False)
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "racetenvfeetcar" "racetenettcar" ("vf", False)
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "ne" "" ("ne", False)
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "avreviveerebcba" "bc" ("avreviveerea", False)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "erve" "ervee" ("", True)
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "noxUJIAn" "non" ("xUJIA", False)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "racecar" "ne" ("raccar", True)
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "vffe" "vfe" ("", True)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "bc" "bc" ("", True)
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "e" "ee" ("", True)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "none" "vfe" ("non", True)
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "vnonreeferrer" "v" ("nonreeferrer", False)
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "onooon" "onooon" ("", True)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "raderveenar" "raderveenar" ("", True)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "ve" "eve" ("", True)
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "nonnon" "nonnon" ("", True)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "raderveenar" "ve" ("radrnar", False)
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "vee" "vee" ("", True)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "lelvel" "ave" ("lll", True)
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "vededie" "vee" ("ddi", False)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "raceetenvfeetcar" "" ("raceetenvfeetcar", False)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "refer" "fee" ("rr", True)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "acreferrcce" "accce" ("rfrr", False)
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "racetenvftcar" "noxUJIAn" ("racetevftcar", False)
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "dde" "deified" ("", True)
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "racecar" "aei" ("rccr", True)
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "kayak" "xyz" ("kaak", True)
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "madam" "ab" ("mdm", True)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "rotator" "z" ("rotator", True)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "tattarrattat" "bcdfghjklmnpqvwxyz" ("tattarrattat", True)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "abcedeba" "aceb" ("d", True)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "level" "ev" ("ll", True)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "racecar" "a" ("rcecr", True)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "rotator" "t" ("roaor", True)
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "asymmetrical" "lme" ("asytrica", False)
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "asymmetr" "asymmetrical" ("", True)
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "mmadam" "ab" ("mmdm", False)
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "lme" "lme" ("", True)
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "aceb" "lme" ("acb", False)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "kayak" "lme" ("kayak", True)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "racecaeir" "racecaeir" ("", True)
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "abcedeba" "abcedeba" ("", True)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "t" "t" ("", True)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "xyz" "xyz" ("", True)
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "racecar" "raccecar" ("", True)
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "racecaeir" "t" ("racecaeir", False)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "kkayk" "xyz" ("kkak", False)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "mmadadm" "mmaadam" ("", True)
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "kayakaceb" "abcedeba" ("kyk", True)
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "mmadadm" "dmmaadam" ("", True)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "racecaeir" "racmadamecaeir" ("", True)
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "lme" "a" ("lme", False)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "mmadadm" "bcdfghjklmnpqvwxyz" ("aa", True)
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "rotator" "asymmetr" ("oo", True)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "kayak" "ev" ("kayak", True)
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "madam" "aab" ("mdm", True)
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "racecaeir" "ev" ("raccair", False)
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "mmadaaeim" "dmmaadam" ("ei", False)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "aab" "asymmetrical" ("b", True)
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "kayak" "racmadamecaeir" ("kyk", True)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "ammadadm" "mmadadm" ("", True)
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "asymmetrical" "lmme" ("asytrica", False)
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "kayakasymmetr" "kayak" ("smmetr", False)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "t" "xxyz" ("t", True)
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "aei" "mmaadam" ("ei", False)
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "bcdfghjklmnpqvqwxyz" "mmadadm" ("bcfghjklnpqvqwxyz", False)
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "bcdfghraccecarjklmnpqvkkaykwxyz" "bcdfghjklmnpqvwxyz" ("raeara", False)
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "adm" "mmaadam" ("", True)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "madbcdfghraccecarjklmnpqvkkaykwxyzam" "madam" ("bcfghrccecrjklnpqvkkykwxyz", False)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "kaadmyak" "xyz" ("kaadmak", False)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "aceb" "aceb" ("", True)
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "rotrator" "rotrator" ("", True)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "bcdfghjklmnpqvwxyz" "ev" ("bcdfghjklmnpqwxyz", False)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "ab" "ab" ("", True)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwxyz" ("", True)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "tattarrattat" "xxyz" ("tattarrattat", True)
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "racecar" "" ("racecar", True)
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "elevelv" "ev" ("ll", True)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "ev" "ev" ("", True)
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "racecaeir" "rotator" ("cecei", False)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "mmaadam" "mdam" ("", True)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "asymmetrical" "bcdfghraccecarjklmnpqvkkaykwxyz" ("sti", False)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "kayakaceb" "" ("kayakaceb", False)
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "rotrator" "ab" ("rotrtor", True)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "elevzelv" "emadbcdfghraccecarjklmnpqvkkaykwxyzamv" ("", True)
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "racecar" "racecear" ("", True)
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "mmaddadm" "mmadadm" ("", True)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "tattarrattat" "mdam" ("tttrrttt", True)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "madbcdfghraccecarjklmnpqvkkaykwxyzam" "maraceceardam" ("bfghjklnpqvkkykwxyz", False)
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "madam" "acebb" ("mdm", True)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "bcdfghjklmnpqvqwxyz" "eacebbv" ("dfghjklmnpqqwxyz", False)
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "lme" "xyz" ("lme", False)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "tattarrattat" "mddmam" ("tttrrttt", True)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "ammadadme" "ev" ("ammadadm", False)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "t" "xadmxzyz" ("t", True)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "rotator" "racecear" ("otto", True)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "kaadmyak" "kaadmyak" ("", True)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "abcedeba" "a" ("bcedeb", False)
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "bcdfqvwxyz" "bcdfghjklmnpqvwxyz" ("", True)
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "madam" "elevzelv" ("madam", True)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "abceadmdeba" "abceadmdeba" ("", True)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "mmadadm" "mmadadm" ("", True)
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "kayak" "lmxxyz" ("kaak", True)
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "abctattarrattatedeba" "abcedeba" ("tttrrttt", True)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "racecaeir" "xadmxzyz" ("rceceir", False)
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "kayaak" "lmemmadam" ("kyk", True)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "ammadadm" "madam" ("", True)
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "kayakaceb" "mmadadm" ("kykceb", False)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "asymmetrical" "l" ("asymmetrica", False)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "mmadadm" "rotrator" ("mmddm", False)
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "bcdfghraccecarjklmmnpqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "maraceceardam" "racecear" ("mdm", True)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "asymmetrical" "asymmetrical" ("", True)
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwxz" ("y", True)
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "tattarrattaasymmetricalt" "xxyz" ("tattarrattaasmmetricalt", False)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "xadmxzyz" "lmemmadam" ("xxzyz", False)
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "dmmaaeacebbvdam" "mmadaaeim" ("cbbv", False)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "raceccear" "racecear" ("", True)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "raccecar" "a" ("rccecr", False)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "asymmetr" "asymmetr" ("", True)
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "aab" "racecarab" ("", True)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "kkayk" "tattarrattat" ("kkyk", False)
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "racecaeir" "racmadameceaeir" ("", True)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "kayak" "lmemmadam" ("kyk", True)
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "bcdfghraccecakrjklmnpqvkkaykwxyz" "adm" ("bcfghrcceckrjklnpqvkkykwxyz", False)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "elevzelv" "xxyz" ("elevelv", False)
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "bcdfghraccecarjklmmnpqvkkaykwxyz" "mdam" ("bcfghrccecrjklnpqvkkykwxyz", False)
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "mddmam" "bcdfghjklmnpqasymmetricalvwxyz" ("", True)
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "bcdfqvwxyz" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "teacebbvattarrraattat" "tattarraattat" ("ecebbv", False)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "maraceceardam" "maraceceaarda" ("", True)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "xylmxxyzz" "lme" ("xyxxyzz", False)
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "asytr" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("s", True)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "madbcdfghraccecarjklmnpqvkkkaykwxyzam" "madam" ("bcfghrccecrjklnpqvkkkykwxyz", False)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "bcdfghraccecarjklmanpqvkkaykwxyzxyz" "bcdfghraccecarjklmnpqvkkaykwxyzxyz" ("", True)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "racecaeir" "" ("racecaeir", False)
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "asymmetrical" "teacebbvattarrraattat" ("symmil", False)
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "xxyz" "abcedeba" ("xxyz", False)
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "ammadadm" "maraceceaarda" ("", True)
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "racaecaeir" "racmadameceaeir" ("", True)
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "asytrmmadam" "ab" ("sytrmmdm", False)
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "rotrator" "kayaak" ("rotrtor", True)
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "rotrr" "rotraatasymmetrr" ("", True)
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "racecear" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "tattarrakayakasymmetrttat" ("bcdfghcccjlnpqvwxz", False)
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "racmadameceaeabcedebair" "racmadameceaeir" ("bb", True)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "tattarrattat" "bcdfghjlmnpqvwxyz" ("tattarrattat", True)
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "abcedebaxxyzxadmxzyz" "abcedebaxadmxzyz" ("", True)
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "abcedebaxxyzxadmxzyz" "racmadameceaeir" ("bbxxyzxxzyz", False)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "eccecar" "madbcdfghraccecarjklmnpqvkkkaykwxyzam" ("", True)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "asymmetr" "mdam" ("syetr", False)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "lmxxyz" "bcdfghjklmnpqvqwxz" ("y", True)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "t" "tt" ("", True)
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "tattarrammaddadmttat" "tattarrattat" ("mmdddm", False)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "asymmetr" "aceb" ("symmtr", False)
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "kayakaceb" "abcedceba" ("kyk", True)
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "kaadmyak" "madbcdfghraccecarjklmnpqvkkkaykwxyzam" ("", True)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "elevze" "xxyrotator" ("elevze", False)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "xxyz" "ab" ("xxyz", False)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "ammadadm" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "ledmmaadamvel" "level" ("dmmaadam", False)
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "xadmxzyz" "bcdfghraccecarjklmnpqvkkaykwxyzxyz" ("", True)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "rotat" "rotator" ("", True)
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "eelevze" "lmemmadam" ("vz", False)
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "xadmxzy" "xadmxzyz" ("", True)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "l" "tattarrattat" ("l", True)
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "ab" "lme" ("ab", False)
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "tattarrattammadadmat" "tattarrattat" ("mmddm", False)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "elevzelv" "elevzelv" ("", True)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "kayakaceb" "mmadmmadadmadm" ("kykceb", False)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "tattarrattat" "abcedeba" ("tttrrttt", True)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "mdam" "t" ("mdam", False)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "eteacebbvattarrraattatv" "eteacebbvattarrradmmaadamattatv" ("", True)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "racmaeteacebbvattarrraattatvdebair" "racmadameceaeabcedebair" ("tvtttttv", False)
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "kmmadaaeimk" "xyz" ("kmmadaaeimk", False)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "mmaddadm" "eteacebbvattarrradmmaadamattatv" ("", True)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "lmme" "mamadadm" ("le", False)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "asymttical" "asymttical" ("", True)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "eelevzelv" "eelevzelv" ("", True)
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "racmadameceaeir" "lmemmadam" ("rccir", False)
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "racecr" "ammadaadm" ("rcecr", True)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racmadameceaeir" ("btttttsytltb", False)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "kaadmyak" "kaadmak" ("y", True)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "mmadam" "batattarrammaddadmttatb" ("", True)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "mdam" "xxyz" ("mdam", False)
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "mmaasymmetrdadkmmadaaeimk" "mmmadadm" ("syetrkeik", False)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "kayamamadadmk" "xyz" ("kaamamadadmk", False)
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "asytrmmadam" "adm" ("sytr", False)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "ammadadm" "tattarrattartbcdfghraccdecarjklmmnpz" ("", True)
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "mmaadamm" "mmaadamm" ("", True)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "xxydmmaaeacebbvdamz" "xxyz" ("dmmaaeacebbvdam", False)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "eteacebbvattarrraattatv" "eteacebbvattarrradmmaadamaelevzettatv" ("", True)
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "racecea" "racecear" ("", True)
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "kkayk" "xyracecarz" ("kkk", True)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "lmem" "lmemmadam" ("", True)
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "asytrmmadam" "tattarrammaddadmttat" ("sy", False)
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "dmmmmaadamam" "dmmaadam" ("", True)
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "racrecaeeir" "racrecaeir" ("", True)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "abcedebaxadmxzyz" "mmaadam" ("bceebxxzyz", False)
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "racecarab" "" ("racecarab", False)
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "mdam" "ledmmaadamvel" ("", True)
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "aceracecarabbb" "acebb" ("rr", True)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "acbcdfghjklmnpqvqwxyzeb" "aceb" ("dfghjklmnpqvqwxyz", False)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "raccecar" "raccecar" ("", True)
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "mdam" "asymttical" ("d", True)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "mmadadm" "lmemmadam" ("", True)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "eteacebbvattarrradmmaadamattatv" "abcedeba" ("tvttrrrmmmtttv", False)
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "ace" "asymmetr" ("c", True)
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "tattrotrrarrakayakasymmetrttat" ("bcdfghcccjlnpqvwxz", False)
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "abceadmdeba" "ev" ("abcadmdba", False)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "" "xxyz" ("", True)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "kaadmak" "raccecar" ("kdmk", False)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "ammadalmxxyz" "abcedceba" ("mmlmxxyz", False)
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "mmadadm" "mmaadadm" ("", True)
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "acracecare" "asymmetr" ("ccc", True)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "asymmrical" "lme" ("asyrica", False)
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "ammadalmxxyz" "kayakaceb" ("mmdlmxxz", False)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "asymmetrical" "lmee" ("asytrica", False)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "abctattrtrattatedeba" "abcedeba" ("tttrtrttt", True)
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "kayamkamadadmk" "xyz" ("kaamkamadadmk", False)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "abcedebaxxyzxadmxzyz" "tattarraattat" ("bcedebxxyzxdmxzyz", False)
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "level" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "lmee" "lmee" ("", True)
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "asytrmmadam" "lmxxyz" ("astrada", False)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "asymmetriabcedebaxxyzxadmxzyzl" "" ("asymmetriabcedebaxxyzxadmxzyzl", False)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "lmee" "xyz" ("lmee", False)
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "asymtr" "mdaxadmxzyzm" ("str", False)
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "eelevlevelzelv" "eelevzzelv" ("", True)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "rrotrator" "ammmadaadmmdam" ("rrotrtor", False)
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "ledmmaadamvel" "ll" ("edmmaadamve", False)
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "acebb" "kayakattceb" ("", True)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "lmee" "eteacebbvattarrradmmaadamattatv" ("l", True)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "abcedaeba" "tattarrattat" ("bcedeb", False)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "lme" "xxyrotator" ("lme", False)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "bcdfghjklmnpqvwxyz" "lmeeev" ("bcdfghjknpqwxyz", False)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "lmme" "asymtticaldadm" ("e", True)
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "asymdaxadmxzyzmtrmmadam" "asytrmmadam" ("xxzz", False)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "lmme" "abcedeba" ("lmm", False)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "mmadam" "madam" ("", True)
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "acracecare" "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv" ("", True)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "racmmaddadmmadameceaeir" "racmadameceaeir" ("", True)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "levevl" "ledmmaadamvel" ("", True)
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "tattrarrattat" "racecea" ("tttttt", True)
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "xxx" "xxyz" ("", True)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "tattarrattat" "abcedaeba" ("tttrrttt", True)
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "teacebbvattarrraattat" "xyracecarz" ("tbbvttttt", False)
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwabxyz" ("", True)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "abceadmacebdeba" "abceadmdeba" ("", True)
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "kkaadmyak" "madbcdfghraccecarjklmnpqvkaykwxyzam" ("", True)
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "xxyzlmemmadam" "abccedeba" ("xxyzlmmmm", False)
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "kayakasymmetr" "a" ("kyksymmetr", False)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "mddmam" "tattarrattat" ("mddmm", False)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv" "acracecare" ("mdbdfghjklmnpqvkkykwlmmxyzmv", False)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "eteacebbvattarrraattabatattarrammaddadmttatbtv" "eteacebbvattarrradmmaadamattatv" ("", True)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "abcezadmdeba" "rotator" ("bcezdmdeb", False)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "lmemmadam" "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" ("", True)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "t" "lmemmadam" ("t", True)
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "lme" "ledmmaadamvel" ("", True)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam" "acracecare" ("mdbdfghjklmnpqvkkykwlmmxyzmsytmmdm", False)
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racecea" ("mdmbtttttsymmtiltdbi", False)
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "ammadaadm" "rotator" ("mmddm", False)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "mddam" "asymtticaxyzl" ("dd", True)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "lmme" "lme" ("", True)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "asymtdticaldadm" "asyimtticaldadm" ("", True)
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "asyimtticaldadm" "asyimtticaldadm" ("", True)
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "lmee" "ledmmaadamvel" ("", True)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "mamadadm" "mmaasymmetrdadkmmadaaeimk" ("", True)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "asymmetriabcedebaxxyzxadmxzyzl" "asymmetriabcedebaxxyzxadmxzyzl" ("", True)
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "racecarab" "racecarab" ("", True)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "ledmmaadamvel" "leve" ("dmmaadam", False)
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "rotator" "rotator" ("", True)
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "rrotrator" "lme" ("rrotrator", False)
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "asyimtticaldadm" "a" ("syimtticlddm", False)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "xxyzlmemmadam" "rotator" ("xxyzlmemmdm", False)
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "ma" "madam" ("", True)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "elevze" "xxyraceceartor" ("lvz", False)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "bcdfghjklmnpqvqwxyz" "emamadadmacebbv" ("fghjklnpqqwxyz", False)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "reteacebbvattarrradmmaadamattatvotrator" "rotrator" ("eecebbvdmmdmv", False)
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "abcedaeba" ("mfghrrjklmnpqvkkykwxyzm", False)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "raceckayakaceb" "abcedceba" ("rkyk", False)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "mmdam" "mdam" ("", True)
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "mamadaeacebbv" "mmaasymmetrdadkmmadaaeimk" ("cbbv", False)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "abcdeba" "abcedeba" ("", True)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "adm" "tattarrammaddadmttat" ("", True)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "lmem" "raceckayakaceb" ("lmm", False)
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "xxyraceceartor" ("bdfghjklmmnpqvkkkwz", False)
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "madbcdfghracabcdebaadmcecnarjklmnpqvkaykwxyzam" "madbcdfghracabcdebaadmbcdfghjklmnpqvwxyzcecarjklmnpqvkaykwxyzam" ("", True)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "abcdeba" "racecaeir" ("bdb", True)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "maeccecardmam" "acebb" ("mrdmm", False)
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "kaadmyak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", True)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "asymmetr" "lmxxyz" ("asetr", False)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "ammadalmxxyz" "abcedcracmadameceaeabtattarrattaasymmetricaltcedebaira" ("xxz", False)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam" "mmaadam" ("bcecrceceebtttrrttsyetricltceebir", False)
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "mddmamyz" "xyz" ("mddmam", False)
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "tattrarrattat" "xymxxyzz" ("tattrarrattat", False)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "ammadalmxxyz" "ammadalmxxyz" ("", True)
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "asytrmmadam" "asytrmmadam" ("", True)
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "madbcdfghraccecarjklmnpqvkkkaykwxyzam" "y" ("madbcdfghraccecarjklmnpqvkkkakwxzam", False)
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "elerotratore" "tattarrattammadadmat" ("eleooe", False)
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racmadameceaeabtattarrattaasymmetricaltcedebair" ("", True)
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "racecar" "asymmrical" ("e", True)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "lme" "xadmxzyz" ("le", False)
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "asymmmetr" "asymmetr" ("", True)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam" "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairasymmetram" ("", True)
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "abctattrtrattatedeba" "tt" ("abcarraaedeba", False)
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "bcdfghjklmnpqvqwxyz" "batattarrammaddadmttatb" ("cfghjklnpqvqwxyz", False)
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "mddam" "bcdfghjlmnpqvwxyz" ("a", True)
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "racecar" "rtattarrattaasymmetricaltacecear" ("", True)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "tattrarrattat" "racecekayakaceb" ("tttttt", True)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "adm" "tattarrammaddadmtatat" ("", True)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "xylmxxyzz" "lmme" ("xyxxyzz", False)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "ledmmaadamvel" "racecekayakaceb" ("ldmmdmvl", False)
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "eelevzzelv" "rtattarrattaasymmetricaltacecear" ("vzzv", True)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "bcdfghraccecarjklmnpqvkkaykwxyzxyz" "dmmaadam" ("bcfghrccecrjklnpqvkkykwxyzxyz", False)
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "ammadadm" "maraceceaardra" ("", True)
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "kaadmak" ("bcfghrccecrjlnpqvywxyzbceeb", False)
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "eelevlevelzelv" "racecr" ("lvlvlzlv", False)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "mmadmmadadmadm" "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" ("", True)
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "ll" "ev" ("ll", True)
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "teacebbvattarrraattat" "elevze" ("tacbbattarrraattat", False)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "rrotrator" "rrotrator" ("", True)
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "ll" "vev" ("ll", True)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "emamadadmacebbv" "elelvze" ("mamadadmacbb", False)
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "kkaadmyak" "xyz" ("kkaadmak", False)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "tattarrattaasymmetricalt" "tattarrattaasymmetricalt" ("", True)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "lmacebraccecarbe" "lme" ("acbracccarb", False)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "mmlme" "mlme" ("", True)
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "rotrr" "aa" ("rotrr", False)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "kaayakasymmetr" "kayakasymmetr" ("", True)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "xylmxxyzzz" "xylmxxyzz" ("", True)
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "kkakyk" "kkayk" ("", True)
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "abcezadmdeba" "adm" ("bcezeb", False)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "ma" "lmxxyz" ("a", True)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "eteacebbvattarrraattatv" "eteacebbvattarrmaadamattatv" ("", True)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "bcdfghjklmnpqvqwxz" "bcdfghjklmnpqvqwxyz" ("", True)
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "ical" "asymmettrical" ("", True)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "kayakattceb" "acebbb" ("kyktt", False)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "asymtdticaldadm" "rotat" ("symdiclddm", False)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "arelerotratoresymmetr" "asymmetr" ("loo", False)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "ev" "evlmacebraccecarbe" ("", True)
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "aa" ("tttrrttrtbcdfghrccecrjklmmnpqvkkykwxyz", False)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "abcedeceba" "abcedceba" ("", True)
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "rotatr" "rotar" ("", True)
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "mmaddadm" "abcezadmdeba" ("", True)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "lmee" "raceecarab" ("lm", False)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "kkaykmddmam" "eabcedcebav" ("kkykmmm", False)
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "bcdfghraccecarjklmnpaqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "t" "" ("t", True)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "asymtdticaldadm" "asymtdtticaldadm" ("", True)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "lmmlmeme" "lme" ("", True)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "rotraatasymmetrr" "abcedcracmadamece" ("ottsyt", False)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "tattkaayakasymmetrarrattat" "abcedeba" ("tttkyksymmtrrrttt", False)
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "kayakasymmetr" "kayaammadadmk" ("setr", False)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "kkaakdmyak" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" "abcedebaxxyzxadmxzyz" ("fghrrjklnpqvkkkw", False)
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "teacebbvattarrraattat" "teacebbvattarrraattat" ("", True)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "eteacebbvattarrraattatv" "eteacebbvkaadmyakattarrradmmaadamv" ("", True)
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "abdcedeba" "abcedeba" ("", True)
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "lmeacebe" "asymmetrical" ("b", True)
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "asymmetr" "asymmetrtattarrattaasymmetricaltacecearriabcedebaxxyzxadmxzyzl" ("", True)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "kaadmadmyak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", True)
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "t" "xxxyz" ("t", True)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "mddmam" "atattarrattat" ("mddmm", False)
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "raacecar" "racecar" ("", True)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "abcedceba" "abcedceba" ("", True)
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "kaadmadmyak" "asymmetr" ("kddk", True)
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "dmmaaelerotratoreadam" "dmmaaelerotratoreadam" ("", True)
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "abcedeba" "rrotratracecarabor" ("d", True)
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "raccecar" "bcdfghraccecarjklmmnpqvkkaykwx" ("", True)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "mrrotratormaadam" "lmxxyz" ("rrotratoraada", False)
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "raceckayakaceb" "asymdaxadmxzyzmtrmmadam" ("ceckkceb", False)
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" ("", True)
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "elerotratore" "abcedebaxadmxzyz" ("lrotrtor", False)
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "mmaddadm" "xyz" ("mmaddadm", False)
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "racecaeir" "ttemadbcdfghraccecarjklmnpqvkkaykwlmmexyzv" ("i", True)
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "tattarraattat" "tattarraattat" ("", True)
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "aa" "lmmlmeme" ("aa", True)
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "racracecrecaeir" "lmeeev" ("racraccrcair", False)
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "kaadkmyak" "rotalmeetxyz" ("kdkk", False)
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "raceckayakaceb" "eteacebbvkaadmyakattarrradmmaadamv" ("", True)
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "kkaykmddmam" ("bcfghrccecrjlnpqvwxzbceeb", False)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "z" "racmadameceaeir" ("z", True)
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "madbcdfghraccecarjm" "kaaadmyak" ("bcfghrccecrj", False)
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "mmlmtattaammadadmrrattate" "mmlmtattarrattate" ("dd", True)
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "madbcdfghraccecarjklmasymmetricalnpqvkkaykwxyzam" "madbcdfghraccecarjklmnpqvkkaykwxyzam" ("sti", False)
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "maraceceardam" "mmlme" ("araccarda", False)
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "ammdadadm" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "mddraceceaam" "asymtticaxyzl" ("ddree", False)
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "dmmaadam" "mmadam" ("", True)
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "asymdaxadmxzyzmtrmmadam" "abcezadmdeba" ("syxxytr", False)
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "kayaameteacebbvattarrmaadamattatvmadadmk" "kayaammadadmk" ("etecebbvttrrtttv", False)
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "racecear" "racece" ("", True)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "racmadamecaeir" "bcdfghraccecarjklmmnpqvkkaykwxyz" ("i", True)
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "xyz" "yxyz" ("", True)
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "tattarratttat" "xymxxyzz" ("tattarratttat", False)
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "maceddam" "raacecar" ("mddm", True)
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "aacbebbb" "acebbb" ("", True)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "mmlmtattaammadadmrrattate" "lmxxyz" ("tattaaadadrrattate", False)
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "t" "racrecaeeir" ("t", True)
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "raacecar" "ammadalmxxyz" ("rcecr", True)
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "tattararattammadadmat" "elerotratore" ("mmddm", False)
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "tattrotrrarrakayakasymmetrttat" "tattarrammaddadmttat" ("okyksye", False)
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "teacebbvattarrraattat" "taraceckayakacebttarraattat" ("v", True)
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "kayak" "elevelv" ("kayak", True)
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "racmadameceaeir" "mmaadamm" ("rceceeir", False)
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "mdm" "mdm" ("", True)
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "racmmaddadmmadameceaeir" "abcedceba" ("rmmmmmir", False)
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "asytrmlevelmadam" "adm" ("sytrlevel", False)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "abcattateba" "abceadmdtattarraattateba" ("", True)
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "eelevlevelzzeelv" "eelevlevelzeelv" ("", True)
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "emadbcdfdghracczecarjklmnpqvkkaykwlmmexyzamv" "acracecare" ("mdbdfdghzjklmnpqvkkykwlmmxyzmv", False)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "asymmetriabcedebaxxyzxadmxzyzl" "ev" ("asymmtriabcdbaxxyzxadmxzyzl", False)
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "bcdfghjlmnpqvwxyz" "abcdeba" ("fghjlmnpqvwxyz", False)
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "asymmetriabcedebaxxyzxadmxzyzl" "acracecareev" ("symmtibdbxxyzxdmxzyzl", False)
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "abceadmdebbcdfghjklmnpqvwxyza" "abceadmdeba" ("fghjklnpqvwxyz", False)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam" "bcdfghjklmnpqvwxyz" ("earaearaeaastraa", False)
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "ammadayz" "ammadalmxxyz" ("", True)
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "bcdfdqvwxyz" "bcdfqvwxeccecaryz" ("", True)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "atattarrattat" "mmaddadm" ("tttrrttt", True)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "racmadamecaeir" "bcdfghraccecarjklmmnpqvkkaytattarrakayakasymmetrttatkwxyz" ("i", True)
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "tt" "racrecaeeir" ("tt", True)
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "kayakaaceb" "kayakaaceb" ("", True)
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "rrotrator" "ma" ("rrotrtor", False)
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "bcdfghfjklmnpqvqwabxyz" "bcdfghjklmnpqvqwxyz" ("a", True)
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "eteacebbvattdmmaadamattatvkaadmyaceak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", True)
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "kayaracecarameteacebbvattarrmaadamattatvmadadmk" "kayaammadadmk" ("rcecretecebbvttrrtttv", False)
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "lmbcdfghraccecakrjklmnpqvkkaykwxyze" "asymmetrical" ("bdfghkjknpqvkkkwxz", False)
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "y" "aab" ("y", True)
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "lmeeev" "lmeeev" ("", True)
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "abceadmdebaaba" "ev" ("abcadmdbaaba", False)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "raabcedebaxxyzxadmxzyzcecaeir" "racecaeir" ("bdbxxyzxdmxzyz", False)
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "racracecrecaeir" "bcdfgasymtticaldadmhjklmnpqvwxyz" ("rrereer", False)
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "asymtticaldadm" "raceccear" ("symttilddm", False)
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "mmaadam" "mmaadaam" ("", True)
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "bcdfghraccecakrjklmnpqvkkaykwxyz" "admxymxxyzz" ("bcfghrcceckrjklnpqvkkkw", False)
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "tattarraattat" "lme" ("tattarraattat", False)
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "abcezadmdeba" "l" ("abcezadmdeba", False)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "mddam" "mddam" ("", True)
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "bcdfghraccecarjklmnpqvkkaykwxrotatoryz" "xxyraceceartor" ("bdfghjklmnpqvkkkwz", False)
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "tattarrammaddadmtatat" "dmmaadam" ("tttrrttt", True)
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "maraceceardam" "maracecekayaracecarameteacebbvattarrmaadamattatvmadadmkaarda" ("", True)
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "pqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "abcedebaxxyzxadmxzyz" "tattarraatatat" ("bcedebxxyzxdmxzyz", False)
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "ba" "mmadadm" ("b", True)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "kaayakasymmetr" "" ("kaayakasymmetr", False)
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "asymmettricammadalmxxyzal" "abcedebaxadmxzyz" ("sttrill", False)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "reaeir" "lmemmadam" ("rir", True)
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "asymdaxadmxzyzmtrmmadam" "aab" ("symdxdmxzyzmtrmmdm", False)
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "racceecar" "bcdfghracceckwx" ("", True)
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "mdam" "tattarrattat" ("mdm", True)
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "eteacebbvattarrradmmaadamattatv" "dabcedeba" ("tvttrrrmmmtttv", False)
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "bcdfghjklmnpqvqwxyz" "tattarrakayakasymmetrttat" ("bcdfghjlnpqvqwxz", False)
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "asymemexxydmmaaeacebbvdamzr" "asymmetr" ("xxdcbbvdz", False)
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar" "rtattarrattaasymmetricaltar" ("dbdfghjknpqvkkkwxzbdbk", False)
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "" "xadmxzyz" ("", True)
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "kaadmak" "kaaadmak" ("", True)
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "xabcattatebayz" "xyz" ("abcattateba", False)
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "aracecaraba" "aa" ("rcecrb", False)
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "maraceceaardra" "maraceceaardra" ("", True)
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "mmadim" "dmmaaeacebbvdam" ("i", True)
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "mmadadm" "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" ("", True)
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "mmaadaam" "bcdfghfjklmnpqvqwabxyz" ("", True)
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "bcdfghraccecarjklmnpqvkkaykwxyzxyz" "dmmmaadam" ("bcfghrccecrjklnpqvkkykwxyzxyz", False)
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "kayamamadadmk" "kayakaceb" ("mmddm", False)
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair" "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair" ("", True)
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "tattrarrattat" "racecmaeccecardmam" ("tttttt", True)
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "ledmmaadamvebcdfqvwxeccecaryzl" "xadmxzyz" ("levebcfqvweccecrl", False)
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "abceadmdebbcdfghjklmnpqhvwxyza" "abceadmdeba" ("fghjklnpqhvwxyz", False)
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "bcdfghfjklmnpqvqwabxyz" "bcdfghjklmnpqvvqwxyz" ("a", True)
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "mmaadaam" "bcdfghklmnpqvqwabxyz" ("", True)
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "reacecaeir" "" ("reacecaeir", False)
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "acbcdfghjklmnpqvqwxyzeb" "dmmaadam" ("cbcfghjklnpqvqwxyzeb", False)
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "racecara" "racecarab" ("", True)
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "lmeeev" "eelevlevelzeelv" ("m", True)
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "lmmemmadam" "lmemmadam" ("", True)
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "mmle" "mmlme" ("", True)
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "asymmrical" "asymmrical" ("", True)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "kayaameteeacebbvattarrmaadamattatvmadadmk" "reaeir" ("kymtcbbvttmdmtttvmddmk", False)
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "emamadadmacebbv" "reaeirmmaddadm" ("cbbv", False)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "asyimtticasymemexxydmmaaeacebbvdamzr" "asyimtticaldadm" ("eexxeebbvzr", False)
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "admm" "tattarrammaddadmttat" ("", True)
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "tattarrattartbcdfghraccekayakattcebcarjklmmnpqvkkaykwxyz" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", True)
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "asymmrical" "rtattarrattaasymmetricaltacemaceddamcear" ("", True)
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "kyak" "llme" ("kyak", False)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "mdam" "ll" ("mdam", False)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "lmemmamadam" "lmemmadam" ("", True)
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "abcedebaxxyzxadmxzyz" "tattarraatata" ("bcedebxxyzxdmxzyz", False)
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "abceadmdtattarraattateba" "asymmrical" ("beddtttttteb", False)
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "mrotararaceceardam" "maraceceardam" ("ot", False)
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "asytrmmadam" "atattarrattat" ("symmdm", False)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "racceecar" "racecear" ("", True)
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "ammadamlmxz" "ammadalmxz" ("", True)
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "tattarraattat" "lm" ("tattarraattat", False)
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "asymtdticaldadm" "kmmadaaeimmk" ("syttcl", False)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "asymdaxadmxzyzmtrmmadaeteacebbvattdmmaadamattatvkaadmyaceak" "asymdaxadmxzyzmtrmmadam" ("eecebbvvkcek", False)
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "elevzvelv" "elevzvelv" ("", True)
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "racmadamecaeir" "racmadamecaeir" ("", True)
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "lmme" "asymttticaldadm" ("e", True)
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "abcedebaxadmlmeacebeyzxadmxzyz" "abcedebaxxyzxadmxzyz" ("l", True)
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "el" "elevzelv" ("", True)
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "xxyrotator" "xxyrotator" ("", True)
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "abcedeba" "akaaadmyakceb" ("", True)
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "racmmaddadmmadameceaeirtattarraattat" "teacebbvattarrraattat" ("mmdddmmdmi", False)
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "asymttticaldadm" "racrecaeir" ("symtttlddm", False)
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "asymtdtticaldadm" "asymtdtticaldadm" ("", True)
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "lme" "abcedcracmadamece" ("l", True)
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" "abcedebaxxyzxbbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" ("", True)
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "mdamyz" "abcedeba" ("mmyz", False)
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "axymxxyzzsymdaxadmxzyzmtrmmadam" "asymdaxadmxzymzmtrmmadam" ("", True)
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "tearcebbvattarrraattat" "teacebbvattarrraattat" ("", True)
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "abcedexbaxxyzxadmxzyz" "tattarasymtticaldadmata" ("beexbxxzxxzz", False)
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "asymmrical" "mmlmtattaammadadmrrattate" ("syic", False)
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "mdamm" "mdam" ("", True)
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "ammdadadm" "tattarrattartbcdqvkkaykwxyz" ("mmm", True)
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "rrokaayakasymmetrtor" "aeai" ("rrokyksymmtrtor", False)
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "abcezadmdeba" "abcezadmdeba" ("", True)
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "asymmettrical" "mmaadam" ("syettricl", False)
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "mledmmaadamvebcdfqvwxeccecaryzleardam" "mledmmaadamvebcdfqvwxeccecaryzleardam" ("", True)
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "kkaykmddmam" "rotrator" ("kkykmddmm", False)
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "bcdfghjklmnpqvqwxasymmricalyz" "eacebbv" ("dfghjklmnpqqwxsymmrilyz", False)
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "racceecar" "bcdfghrakcceckwx" ("", True)
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "mledmmaadamvebcdfqvwxeccecaryzleardam" "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar" ("", True)
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "kayakackaayakasymmetreb" "abcedceba" ("kykkyksymmtr", False)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "reaeirmmaddadm" "reaeirmmaddadm" ("", True)
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "tattarrakayakasymmetrttat" "tattarrakayakasymmetrttat" ("", True)
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "elevlv" "elevlv" ("", True)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "tattarraaattat" "acracecareev" ("tttttt", True)
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "raceecarab" "raceecarab" ("", True)
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "xadmxzyz" "kaaadmyak" ("xxzz", False)
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "abcdebea" "madbcdfghraccecarjklmnpqvkaykwxyzam" ("", True)
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "racceecar" "asymmetr" ("ccc", True)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "asymttticttaldadm" "asymttticttaldadm" ("", True)
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "abc" "" ("abc", False)
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "abc" "abc" ("", True)
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "aaaaaaaaaa" "b" ("aaaaaaaaaa", True)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "abcde" "fghij" ("abcde", False)
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "abcb" "b" ("ac", False)
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "abcdcba" "ac" ("bdb", True)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "aasymmetrical" "asymmetrical" ("", True)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "racecar" "aa" ("rcecr", True)
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "madaam" "ab" ("mdm", True)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "asymmetrical" "asymmetical" ("r", True)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "bcdfghjklmnpqvwxyz" "bcdfghjklmnpqvwxyz" ("", True)
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "asymmetical" "asymmetrical" ("", True)
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "racecar" "eaei" ("rccr", True)
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "asymmeetrical" "asymmetical" ("r", True)
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "aasymmetrical" "lasymmetrical" ("", True)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "asymrical" "asymmetical" ("r", True)
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "abcedeba" "xyz" ("abcedeba", False)
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "ba" "xyz" ("ba", False)
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "aasymmetacebcal" "lasymmetrical" ("b", True)
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "aei" "aei" ("", True)
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "level" "level" ("", True)
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "asymriical" "asymrical" ("", True)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "aasyammetrical" "aasyammetrical" ("", True)
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "tattarrattat" "asymriical" ("tttttt", True)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "eaei" "aasyamcal" ("eei", False)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "aei" "aasymmetacebcal" ("i", True)
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "a" "bcdfghjklmnpqvwxyz" ("a", True)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "madaamasymmetical" "ab" ("mdmsymmeticl", False)
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "basymmetrbicala" "ba" ("symmetricl", False)
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "abcedeba" "aceeb" ("d", True)
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "tricaasymmeticall" "asymmetrical" ("", True)
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "z" "or" ("z", True)
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "tricaatsymmeticall" "asymmetrical" ("", True)
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "xyyz" "xyz" ("", True)
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "abcedeba" "xy" ("abcedeba", False)
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "mamdam" "abracecar" ("mmdm", False)
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "level" "tattarrattatev" ("ll", True)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "aceb" "z" ("aceb", False)
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "mamadam" "abracecar" ("mmdm", False)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "tricaatsymmeteicall" "tricaatsymmeticall" ("", True)
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "aei" "tatxyyzatev" ("i", True)
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "asymmeetricalkayak" "xyz" ("asmmeetricalkaak", False)
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "bcdfghjklwxyz" "ab" ("cdfghjklwxyz", False)
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "mamadaam" "abracecar" ("mmdm", False)
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "mamad" "abracaecar" ("mmd", False)
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "aasymmetrical" "mamadam" ("syetricl", False)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "asymmeetrtattarrattaticalkayak" "asymmeetricalkayak" ("", True)
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "ba" "level" ("ba", False)
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "tatxyyzatev" "xyz" ("tatatev", False)
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "aseaeiymrical" "madaamasymmetical" ("r", True)
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "xlmeyz" "xyz" ("lme", False)
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "abcedebaba" "xy" ("abcedebaba", False)
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "abracaecar" "abracaecmamadaamar" ("", True)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "xyz" "xyxz" ("", True)
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "asyormmeetricalkayak" "level" ("asyormmtricakayak", False)
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "xbcdfghjklmnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("", True)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "ev" "tricaatsymmeteicall" ("v", True)
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "asymriical" "level" ("asymriica", False)
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "ror" "level" ("ror", True)
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "bcdfghjklwxyz" "ba" ("cdfghjklwxyz", False)
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "madaamasymmetical" "xlmeyz" ("adaaastica", False)
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "aasymmetrical" "tricaatsymmeticall" ("", True)
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "asymmriical" "asymriical" ("", True)
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "t" "aa" ("t", True)
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "tattarrattat" "tattarrattat" ("", True)
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "abrmamadamacecar" "abracecar" ("mmdm", False)
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "abmrmamadamacecar" "abracecar" ("mmmdm", False)
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "abcedasymmriicaleba" "asymmeetricalkayak" ("bdb", True)
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "basymmetrbicala" "basymmetrbicala" ("", True)
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "asymriical" "asymriical" ("", True)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "aeai" "aeei" ("", True)
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "aasymmetrical" "aracecar" ("symmtil", False)
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "level" "leevel" ("", True)
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "mamadaaam" "abracecar" ("mmdm", False)
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "xyxz" "asyormmeetricalkayak" ("xxz", False)
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "abracecar" "mamadam" ("brcecr", False)
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "aasymmetrical" "aasymmetrical" ("", True)
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "abasymriical" "mabmrmamadamacecaradam" ("syiil", False)
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "arxyzacecacr" "arxyzacecar" ("", True)
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "aasymmetrical" "madaam" ("syetricl", False)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "asymmeetricalkayark" "asymmeetricalkayak" ("", True)
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "abracaecar" "mamad" ("brcecr", False)
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "abmrmamadamacecar" "ab" ("mrmmdmcecr", False)
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "kayak" "kayak" ("", True)
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "abracecar" "abracecar" ("", True)
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "xyxz" "xyz" ("", True)
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "asymtmetrical" "caceeb" ("symtmtril", False)
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "caceeb" "bcdfghjklmnpqvwxyz" ("aee", False)
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "aei" "aasymmetacebcaal" ("i", True)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "abracecar" "abrmamadamacecar" ("", True)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "asymmetical" "asytrical" ("mme", False)
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "bcdfghjklmnpqvwxyfz" "bcdfghjklmnpqvwxyz" ("", True)
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "aeai" "aasymmetrical" ("", True)
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "mamadaam" "xlmeyz" ("aadaa", True)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "asyormmeetricalkayak" "aasymmetacebcal" ("orrikk", False)
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "asymmeetrical" "mabmrmamadamacecaradam" ("sytil", False)
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "aasymmetacebcaal" "abracecar" ("symmtl", False)
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "arxyzacecacrxy" "arxyzacecacr" ("", True)
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "mabmrmamadamacecaradam" "xyz" ("mabmrmamadamacecaradam", False)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "xy" "xy" ("", True)
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "level" "ltricaasymmeticalleevel" ("", True)
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "tattarrattat" "level" ("tattarrattat", True)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "aei" "aasymmaeaietacebcaal" ("", True)
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "tatxyyzatev" "aasyamcal" ("ttxztev", False)
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "z" "z" ("", True)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "rmamadamacecar" "abracecar" ("mmdm", False)
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "lme" "HM" ("lme", False)
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "caceeb" "t" ("caceeb", False)
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "abcedeba" "xtattarrattat" ("bcedeb", False)
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "abcedeba" "acasymriicaleeb" ("d", True)
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "madaamasymmetical" "xllmeyz" ("adaaastica", False)
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "caceeb" "caceeb" ("", True)
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "arxyzacecacr" "arxyzacecaeaiar" ("", True)
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "eaei" "" ("eaei", False)
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "xtyz" "xyxz" ("t", True)
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "tricaasymmeticalacasymriicaleebl" "xyz" ("tricaasmmeticalacasmriicaleebl", False)
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "asytrical" "ab" ("sytricl", False)
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "aeei" "kayak" ("eei", False)
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "ab" "madaamasymmetical" ("b", True)
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "asymyriyical" "asymriyical" ("", True)
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "xyabcedebabaz" "xyabcedebabaz" ("", True)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "rotbcdfghjklmnpqvwxyzator" "rotator" ("bcdfghjklmnpqvwxyz", False)
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "asymtmetrical" "asymtmetrical" ("", True)
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "rmamadamacecaraeei" "aaei" ("rmmdmccr", False)
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "arxyzacecacrxy" "arxyzaccecaacr" ("", True)
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "mabmrmamadamacecaraadam" "xyz" ("mabmrmamadamacecaraadam", False)
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "madaamasiymmetical" "ab" ("mdmsiymmeticl", False)
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "aasymmaaasyammeatricaleaietacebcaal" "aasymmaaasyammeatricaleaietacebcaal" ("", True)
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "tricaasymmeticall" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", True)
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "aasyamcal" "aasyamcal" ("", True)
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "aasymmetmrical" "aasymmetrical" ("", True)
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "arxyzacecacr" "arxyzacecacr" ("", True)
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "aseaeiymrica" "madaamasyaseaeiymricalmmetical" ("", True)
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "aasymmaeaietacebcaal" "aaesymmaeaeietacebcaal" ("", True)
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "aasymmetrical" "madmaam" ("syetricl", False)
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "bcdfghjklmnpqvwxypz" "bcdfghjklmnpqvwxyz" ("", True)
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "z" "abracecar" ("z", True)
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "aseaeiymrical" "aseaeiymrical" ("", True)
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "aasymmetacebcal" "xyz" ("aasmmetacebcal", False)
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "level" "leel" ("v", True)
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "asymriyical" "eaei" ("symrycl", False)
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "tricaasymmeticalacasymriicaaleebl" "xyz" ("tricaasmmeticalacasmriicaaleebl", False)
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "tattarrattat" "aasymmetrical" ("", True)
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "asymmeetrical" "mabmrmamadamacecaram" ("sytil", False)
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "level" "arxyzaccecaacrleevel" ("", True)
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "aammetrical" "aracecar" ("mmtil", False)
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "madaamasyaseaeiymricalmmetical" "tattarrattat" ("mdmsyseeiymiclmmeicl", False)
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "mamad" "xylmmeyz" ("aad", False)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "aammetrical" "aacecar" ("mmtil", False)
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "aa" "z" ("aa", True)
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "xtyz" "xtyz" ("", True)
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "madaamasymmetical" "asytrical" ("mdmmme", False)
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "madaam" "madaam" ("", True)
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "bcdfghjklmnpqvwxypz" "asytrical" ("bdfghjkmnpqvwxpz", False)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "marxyzaccecaacmrmadamabmrmamadamacecaram" "mabmrmamadamacecaram" ("xyz", False)
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "madaamasyasceaeiymricalmmetical" "madaamasyaseaeiymricalmmetical" ("", True)
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "xyz" "asymmeetrical" ("xz", False)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "zz" "abracecar" ("zz", True)
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "asyaasymmetacebcalmmetrical" "rotato" ("sysymmecebclmmeicl", False)
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "xtyz" "xtymadmaamz" ("", True)
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "aeiaasymmetacebcaal" "aei" ("symmtcbcl", False)
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "rmamadamacecaraeei" "mabmrmamadamacecaraadam" ("i", True)
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "lelvel" "level" ("", True)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "caceeb" "aasyamcal" ("eeb", False)
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "aeiaasymmetacebcaal" "madam" ("eisyetcebcl", False)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "asymmeetricalkayark" "asymmeetricalkayark" ("", True)
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "abceedeba" "abcedeba" ("", True)
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "abceedeba" "abcedaeaia" ("", True)
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "arxyzcacecacrxy" "arxyzacecacrxy" ("", True)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "iaei" "iaei" ("", True)
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "arxyzacecacrxy" "madam" ("rxyzceccrxy", False)
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "asymmriical" "ev" ("asymmriical", False)
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "bcdfghjklwxyz" "bcdfghjklwxyz" ("", True)
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "tricaasymmeticalacasymriicaleebl" "madmaam" ("tricsyeticlcsyriicleebl", False)
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "iaeiasyaasymmetacebcalmmetrical" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", True)
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "xbcdfghjklmnpqvwxyzzaa" "aa" ("xbcdfghjklmnpqvwxyzz", False)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "asymmeetrical" "amadaamasyaseaeiymricalmmeticalbcedeba" ("", True)
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "asymmetrotbcdfghjklmnpqvwxyzatorrical" "madaam" ("syetrotbcfghjklnpqvwxyztorricl", False)
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "aaor" "z" ("aaor", False)
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "XtMIzX" "tMIzX" ("", True)
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "rotator" "ba" ("rottor", True)
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "asymrical" "abcedebaasymmetical" ("r", True)
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "aasymmetaycbasytricalebcaal" "aasymmetaycasytricalebcaal" ("", True)
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "asymmeetrical" "asymmeetrical" ("", True)
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "leel" "leel" ("", True)
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "mabmrmamadamacm" "xyz" ("mabmrmamadamacm", False)
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "tatxyyzatev" "t" ("axyyzaev", False)
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "arxyzacecar" "xyz" ("aracecar", False)
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "madaamasyasceaeiymricalmmetical" "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical" ("", True)
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "madaam" "madaamasyaseaeiymricalmmetical" ("", True)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "bcdfcghjklwxaacecatryz" "baba" ("cdfcghjklwxcectryz", False)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "tatxyyzatev" "xyabrmamadamacecarz" ("tttv", False)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "asytricalasytrical" "asytricalasytrical" ("", True)
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "aaor" "aaor" ("", True)
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "asymmriical" "abracecar" ("symmiil", False)
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "abracaecar" "abracaecmamadaaasymmaeaietaceabcaalamar" ("", True)
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "ambmrmamadamcar" "ab" ("mmrmmdmcr", False)
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "aseaeiymrical" "aseaeriymrical" ("", True)
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "bcdfghjkllwxyz" "ab" ("cdfghjkllwxyz", False)
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "abceedeba" "abceedeba" ("", True)
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "asymmeetricalkayak" "abracecar" ("symmtilkyk", False)
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "aasymmetacebcaal" "aracbecar" ("symmtl", False)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "mamadaam" "mamadaam" ("", True)
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "mamadaaamabceedeba" "abcedaeaia" ("mmm", True)
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "rotbcdfghjklmnplqvwxyzator" "rotbcdfghjklmnpqvwxyzator" ("", True)
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "tricaaasymmeetricalkayarksymmeticall" "tricaatsymmeteicall" ("kk", True)
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "ba" "bcdfghjklwxyz" ("a", True)
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "asymmetrotbcdfghjklmnpqvwxyzatorrical" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", True)
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "ambmrmamadamcarXtMIzX" "XtMIzX" ("ambmrmamadamcar", False)
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "abraccecar" "abracecar" ("", True)
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "bcdpfghjklmnpqvwxypz" "bcdfghjklmnpqvwxypz" ("", True)
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "xylmeyyz" "xylmeyz" ("", True)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "level" "leasymricalel" ("v", True)
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "asymrical" "asymrical" ("", True)
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "abceedeba" "lelvel" ("abcdba", False)
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "madaamasyaseaeiymricalmmetical" "tatatarrattat" ("mdmsyseeiymiclmmeicl", False)
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "ev" "asymmetrical" ("v", True)
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "rmamadamacecaraeei" "aei" ("rmmdmccr", False)
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "xtyaammetricalz" "asymmetical" ("xrz", False)
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "mamada" "abracecar" ("mmd", False)
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "ba" "basymmetrbicala" ("", True)
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "mabmrmamadamacm" "xy" ("mabmrmamadamacm", False)
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "arxyzacecarxy" "madam" ("rxyzcecrxy", False)
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "z" "zz" ("", True)
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "asymmetical" "yasymmetical" ("", True)
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "xyz" "xabracecartatatarrattatyz" ("", True)
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "taaasymmetmricalrrattat" "level" ("taaasymmtmricarrattat", False)
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "xtyaammetrz" "xtyaammetricalz" ("", True)
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "zz" "or" ("zz", True)
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "ev" "evabraccecar" ("", True)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "aasyammetrical" "aseaeiymrical" ("t", True)
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "aaeeisymrical" "Jlxtasymmecal" ("iri", True)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "xbcdfghjklmabmrmamadamacecarnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("araaaaear", False)
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "kaayak" "kaayak" ("", True)
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "tricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaall" "xyz" ("tricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaall", False)
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "aei" "arxyzacecacrxy" ("i", True)
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "aasymmetacebcaal" "bcdfghjebaz" ("symmtl", False)
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "maamad" "xylmmeyz" ("aaad", False)
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "rotattor" "rotator" ("", True)
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "madaamasymmetical" "ror" ("madaamasymmetical", False)
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "aasymmaetrical" "lasymmetrical" ("", True)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "abracaecmamadaamaer" "abracaecmamadaamar" ("", True)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "asymmetical" "madaamasiymmeticalasymmetical" ("", True)
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "aceb" "xy" ("aceb", False)
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "racecar" "aaa" ("rcecr", True)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical" "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical" ("", True)
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "maadaammadamasymmetical" "maadaamasymmetical" ("", True)
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "racecaar" "eaei" ("rccr", True)
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "asyormmeetricalkayak" "asyormmeetricalkayak" ("", True)
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "mabmrmamadamacm" "xtricaasymmeticall" ("bd", False)
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "tricaasymmeeticalacasymriicaleebl" "madmaam" ("tricsyeeticlcsyriicleebl", False)
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "aammetirical" "aracecar" ("mmtiil", False)
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "ba" "bcdfghjklwxy" ("a", True)
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "asymmeetrical" "mabmrmamadamacecaradamasymmeetrtattarrattaticalkayak" ("", True)
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "madaammammadaambcdfghjklmnpqvwxyfzasymmetical" "madaammammadaamasymmetical" ("bfghjknpqvwxfz", False)
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "z" "oor" ("z", True)
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "asyaasymmaeeietacebcalmmetrical" "asyaasymmetacebcmalmmetrical" ("", True)
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba" "tricaatsymmeticall" ("dvbdb", False)
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "bcdfghjklwabracaecmamadaaasymmaeaietaceabcaalamarxyz" "bcdfghjklwxyz" ("araaemamaaaasmmaeaietaeaaaamar", False)
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "aatricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaallsymmetacebcal" "xyz" ("aatricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaallsmmetacebcal", False)
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "asasymmeetricalytrical" "asyormmeetricalkayak" ("", True)
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "eaeei" "aasyamcal" ("eeei", False)
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "bcdpfghjklmnpqvwxypz" "madaamasyaseaeiymricalmmetical" ("bpfghjknpqvwxpz", False)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "aasymmaetrical" "ylasymmetrical" ("", True)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "asymriyical" "abracaecar" ("symiyil", False)
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "bcdpfghjklmnpqvwxypz" "madaamasyaseaeiymricalammetical" ("bpfghjknpqvwxpz", False)
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "aasymmaetrical" "aasymmaetrical" ("", True)
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "mabmrmamadamacm" "mabmrmamadamacm" ("", True)
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "asykormmeetricalkayak" "madmaam" ("sykoreetriclkyk", False)
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "eaei" "mabmrmamadamacecaJlxtadam" ("i", True)
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "xyxz" "xyxz" ("", True)
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "madam" "aabracaecarb" ("mdm", True)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "aseaeiymrical" "madaamasymetical" ("r", True)
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "bba" "ba" ("", True)
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "basymmetrbmaadaamasymmeticalicala" "aba" ("symmetrmdmsymmeticlicl", False)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "tatxyyzatev" "tatxyyzatev" ("", True)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "bcdfghjklmnpkqvwxypvz" "bcdfghjklmnpqvwxyz" ("", True)
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "aaei" "aaei" ("", True)
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "mamad" "mamad" ("", True)
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "madaamasyasceaeiymricalmmetical" "asymmetrical" ("d", True)
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "yasymmetal" "aracecar" ("ysymmtl", False)
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "bba" "aracecar" ("bb", True)
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "abracaecmamadaaasymmaeaietaceabcaalam" "abracaecmamadaaasymmaeaietaceabcaalamar" ("", True)
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "tatxyyzzatev" "tatxyyzatev" ("", True)
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "rotator" "abracecar" ("otto", True)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "aseasymmeticalaeasymmriicalmrical" "aseaemrical" ("yty", True)
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "tricasymmeticall" "tricaatsymmeticall" ("", True)
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "aaeeisymrical" "bcdfghjklmnpqvwxyz" ("aaeeisria", False)
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "bcdfghjklmnpqvwxyz" "or" ("bcdfghjklmnpqvwxyz", False)
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "tattarttat" "aasymmetrical" ("", True)
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "yasymmetical" "tricaaasymmeetricalkayarksymmeticall" ("", True)
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical" "kayak" ("smmsmmetrotbcdfghjlmnpqvwxztorricletricl", False)
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "mamdam" "oylasymmetricalasykormmeetricalkayak" ("d", True)
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "aassymmetrical" "aracecar" ("ssymmtil", False)
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "asymmeetrtattarrattaticalkayak" "aei" ("symmtrtttrrtttclkyk", False)
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "aeiasymriical" "asymriical" ("e", True)
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak" "aasymmetacebcal" ("orririkrkirikk", False)
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "asyormmalkayak" "asyormmeetricalkayak" ("", True)
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "lasymmetrical" "lasymmetrical" ("", True)
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "tricaasymmeticalacasymriicaleebl" "tricaasymmeticalacasymriicaleebl" ("", True)
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "level" "ltricaasymmeticel" ("v", True)
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "xtattarrattleasymricalelt" "xtattarrattleasymricalelt" ("", True)
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "xtattarrattat" "z" ("xtattarrattat", False)
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "abracecar" "abrmabcdfghjebazcecar" ("", True)
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "asymmetricalz" "oor" ("asymmeticalz", False)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "acaeb" "xyy" ("acaeb", False)
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "abcedasym" "abcedasymmra" ("", True)
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "xxymlmmeyyzy" "xxylmeyzy" ("", True)
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "lasymmetrical" "aasymmetacebcal" ("ri", False)
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "zz" "asymical" ("zz", True)
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "tatxyyzatev" "aeai" ("ttxyyztv", False)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "iaeiasyaasymmetacebcalmmetrical" "iaeiasyaasymmetacebcalmmetrical" ("", True)
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "abmrmamadamacecar" "bcdfghjklwxyz" ("amrmamaamaear", False)
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "alsymriyical" "asymriyical" ("", True)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "xtyz" "xty" ("z", True)
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "or" "or" ("", True)
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "z" "abracecear" ("z", True)
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "asymrical" "tricaasymmeticalacasymriicaleebl" ("", True)
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "aasymmetrical" "aasymmetmrical" ("", True)
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "easymmeetricalkayark" "asymmeetricalkayarkev" ("", True)
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletrical" "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical" ("", True)
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "z" "amadaamasyaseaeiymricalmmeticalbcedeba" ("z", True)
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "z" "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical" ("z", True)
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "rotator" "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak" ("", True)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "xyxz" "xlmeyz" ("", True)
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "leracecarveracecarl" "leasymricalel" ("v", True)
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "aasymmetacebcaal" "ev" ("aasymmtacbcaal", False)
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "abaxylmyzmeyz" "xylmyzmeyz" ("aba", True)
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "ylasymmetrical" "ylasymmetrical" ("", True)
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "arrxyzacecacr" "arxyzacecaeaiar" ("", True)
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "asymmriical" "xxylmeyzy" ("asriica", False)
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "abcaceeb" "bab" ("ccee", False)
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "caaceeb" "arxyzacecaeaiar" ("b", True)
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "asasymmeetricalytrical" "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba" ("", True)
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "bcdfghjkllwxyz" "xylmeyz" ("bcdfghjkw", False)
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "rotatorxylmmeyz" "z" ("rotatorxylmmey", False)
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "bab" "rmamadamacrotbcdfghjklmnpqvwxyzatorecaraeei" ("", True)
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "racecaar" "cracecaar" ("", True)
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "cecaraadam" "xyz" ("cecaraadam", False)
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "lelel" "madaamasymetical" ("", True)
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "madaamasymmetical" "bcdfghjklmnpqvwxyz" ("aaaasetia", False)
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "ev" "aasymmetacebcaal" ("v", True)
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "asymmetmadaamrxyxzical" "aasymmetaycbasytricalebcaal" ("dxxz", False)
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "lelvel" "abceedeba" ("llvl", False)
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "yasymmetal" "aracecaaaar" ("ysymmtl", False)
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "aseaeiymrica" "aseaeiymrica" ("", True)
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "xyabrmamadamacecarz" "aracecar" ("xybmmdmz", False)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "aeiasymriical" "asymamadaamatattarrattatevsyaseaeiymricalmmeticalbcedebaiical" ("", True)
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "aaei" "cecaraadam" ("i", True)
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "basymmetrbmaadaamasymmeticalicala" "abba" ("symmetrmdmsymmeticlicl", False)
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "asymmetical" "asymrical" ("et", False)
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "madaamasyaseaeiymrtattarrattatevicalammetical" "aacecar" ("mdmsysiymttttttvilmmtil", False)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "aei" "ev" ("ai", False)
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "madaamasymmetical" "leevel" ("madaamasymmtica", False)
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "iasymmetical" "asymmetrical" ("", True)
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "abracecear" "madmaam" ("brcecer", False)
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "xtyaammetrz" "xyzaaei" ("tmmtr", False)
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "XtMIzX" "tMaceebIzX" ("", True)
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "xxymlmmeyyzy" "asytricalabcedasym" ("xxz", False)
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "ltricaasymmeticel" "ltricaasymmeticel" ("", True)
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "abcedasym" "abmadaamasyasceaeiymricalmmeticalcedasymmra" ("", True)
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "rmamadamacecar" "abcedasymmriicaleba" ("", True)
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "bcdfghjklmnpqvwxlyz" "abcedasym" ("fghjklnpqvwxlz", False)
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "mamdaam" "madaam" ("", True)
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "asasymmeetriasymmeticalicalytrical" "asyormmeetricalkayak" ("", True)
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "asymmeetrical" "asymmeetricasl" ("", True)
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "xbcdfghjklmrmamadamacecarnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("raaaaear", False)
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "madaam" "mbcdfghjebazaam" ("", True)
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "aasymmaetrical" "ylmasymmetrical" ("", True)
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "abcedeba" "xabracecartatatarrattatyz" ("d", True)
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "tricaasymmeeticalacasymriicaleebl" "aaor" ("ticsymmeeticlcsymiicleebl", False)
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "bcdfghjebaz" "bcdfghjebaz" ("", True)
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "arxyzazcecacr" "arxyzacecar" ("", True)
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "level" "eleevel" ("", True)
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 "tricaasymmeticalacasymriicaleebl" "tricaasymmeticalacasymriicaebl" ("", True)
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "aaeasyormmeettricaaasymmeetricalkayarksymmeticallricalkayaki" "aaei" ("syormmttrcsymmtrclkyrksymmtcllrclkyk", False)
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "aasymmaetrical" "ylacal" ("smmetri", False)
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "arxyzazcecacr" "ylmasymmettricaasymmeticalacasymriicaleeblrical" ("xzz", False)
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "xyabcedebabaz" "kayak" ("xbcedebbz", False)
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 "maam" "xylmmeyz" ("aa", True)
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 "abba" "abba" ("", True)
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 "amamada" "lmxbcdfghjklmnpqvwxyzzaa" ("", True)
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletricalam" "am" ("sysyetrotbcdfghjklpqvwxyztorricletricl", False)
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 "arxyzacecacr" "xllmeyz" ("araccacr", False)
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 "mamabmrmamadamacecaradambmrmamadamacm" "mabmrmamadamacm" ("e", True)
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 "asasymmeetricalytrical" "yasymmetical" ("rr", True)
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 "XtMIzX" "xllmeyz" ("XtMIX", False)
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 "madaamasyasearoreiymricalmmetical" "tatatarlasymyriyicaltricaasymmeticeltat" ("do", False)
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 "cacebasymmetrbicalaeb" "cacebasymmetrbicalaeb" ("", True)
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
