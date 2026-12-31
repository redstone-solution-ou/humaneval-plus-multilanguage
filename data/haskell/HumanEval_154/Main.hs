module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> String -> Bool -> IO ()
check c a b expected = do
  let result = cycpatternCheck a b
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "xyzw" "xyw" False
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "yello" "ell" True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "whattup" "ptut" False
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "efef" "fee" True
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "abab" "aabb" False
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "winemtt" "tinem" True
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "hello" "olelh" False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "abcdefg" "cde" True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "banana" "nab" False
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "python" "nthy" False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "onomatopoeia" "onat" False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "racecar" "race" True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "mississippi" "sis" True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "coffee" "ffeco" True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "programming" "ammiprogr" True
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "anagram" "margana" False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "mississipi" "mississipi" True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "scdeis" "sis" False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "python" "nythy" False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "marganaa" "marganaa" True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "anagram" "anagram" True
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "nthny" "nythny" False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "ntnabhny" "nthny" False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "nthnyanagram" "nythny" False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "racanagramecar" "race" False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "racanagrameca" "race" False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "banana" "nthnyanagram" False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "pyammscdeisiprogrthon" "pyammiprogrthon" False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "mississipi" "mississipionomatopoeia" False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "missiissippi" "sis" True
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "race" "race" True
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "racanagramecaanagram" "anagram" True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "mississippi" "siss" True
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "coffee" "ffolelheco" False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "miffecossissipi" "miffescossissipi" False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "ntnabhny" "anagrammiffescossissipi" False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "mississispi" "mississispi" True
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "marganaaffolelheco" "marganaaffolelheco" True
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "mississispi" "mississispii" False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "abcdefg" "cmississipionomatopoeiade" False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "bananamissiissippi" "nthnyanagram" False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "coffeemississpi" "coffeemississpi" True
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "mississispi" "i" True
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "hoeollo" "olelh" False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "nythy" "miffecossissipi" False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "onomatopoeia" "nythy" False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "abcdefdg" "abcdefg" False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "nthny" "xbQkq" False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "mnythnyisssissipi" "mississicdepi" False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "racanagrameca" "racanagrameeca" False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "racecar" "marganaamarganaaffolelheco" False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "olelnab" "olelh" False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "marganaaffolelheico" "marganaaffolelheico" True
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "hoeollo" "olelolelnabh" False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "sffecocdeis" "sis" False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "onamississipit" "onat" False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "racmarganaamarganaaffolelheco" "rac" True
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "onomatopoeia" "olelh" False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "racanagrameca" "racanagrameca" True
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "b" "nthnyanagram" False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "marganaamarganaaffolelhe" "marganaamarganaaffolelheco" False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "xbQkq" "xbQkq" True
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "onmargafolelhecoat" "onomatopoeia" False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "rac" "racmarganaamarganaaffolelheco" False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "" "" True
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "pyon" "nythy" False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "nythy" "anagrammiffescossissipi" False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "scmarganadeis" "sis" False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "ammiprogr" "marganaaffolelheco" False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "cdde" "cde" False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "scmargeanadeis" "scmarganadeis" False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "pyon" "nythnythnyy" False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "onomatopoeia" "onomatopoeia" True
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "onat" "sis" False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "coffeemississpisis" "sis" True
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "onomatopoeia" "olelhh" False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "abcdefg" "cmississispide" False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "siss" "iscracecardeis" False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "ntnabhny" "nthbananany" False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "siolelhhs" "siolelhhs" True
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "onamississipit" "onamiffescossissipit" False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "ffeco" "coffee" False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "cdde" "coffee" False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "fffeco" "coffee" False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "sisss" "siiss" False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "anagraracescmarganadeiscarmmiffescossissipi" "anagraracecarmmiffescossissipi" False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "anagraracescmarganadeiscarmmiffescossisisipi" "anagraracecarmmiffescossissipi" False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "ntonamiffescossissipithbfffenany" "nthbfffenany" False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "python" "nyth" False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "scmarganadeis" "scmarganadeis" True
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "oleelh" "olelh" False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "racanagramecar" "" True
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "racanagrameeca" "mississispi" False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "cmissipssispide" "cmississispide" False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "nabb" "nab" True
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "misracanagramecarsissispi" "mississispi" False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "misracanagramecarsissispi" "mississiispi" False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "coffecoffeemississpisianagrams" "siss" True
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "mississipi" "mississmisracanagramecarsissispiipi" False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "pyammscdeisiprogrthon" "mississippi" False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "coffee" "coffee" True
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "sisssonamississipit" "siis" True
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "hhelnythyo" "olelh" False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "mississipi" "mississmisracanagramecarsisssispiipi" False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "coffeemississpisis" "ssmarganaaffolelhecois" False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "marganaaffolelheco" "racanagrameeca" False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "abcdefghijklm" "njkl" False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "lmno" "onom" False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "abcd" "cdab" True
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "powerful" "furpowl" False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "abcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwx" True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "abcdefg" "gabc" False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "manipulation" "ationmani" False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "logarithmic" "thmicgloa" False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "thmicgloa" "thmicgloa" True
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "thmicgloa" "othmicgloa" False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "onom" "onom" True
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "onnom" "onom" False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" True
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "abcdefghijklm" "njknjkl" False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "lthmic" "thmicgloa" False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "abcdefghijklm" "njkononm" False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "abcdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "abcdefghijklm" "thmicgloagabc" False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "hijklm" "njknjkl" False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "oonom" "thmicgloagabc" False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "thmicgl" "othmicgloa" False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "abecdefg" "abcdefg" False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "oonom" "oonom" True
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "cdb" "abcd" False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "logarithmic" "cdb" False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "njknjkjl" "njknjkl" False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "onnom" "lthmic" False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "manipulation" "thmicgloagabc" False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "abthmicgloacdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "oonom" "njknjkl" False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "abcdefghijklm" "abcdefghijklm" True
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "logarithmic" "oonom" False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "manipulation" "oonom" False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "abcdlthmicefg" "gabc" False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "powerful" "thmicgloa" False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "ationmani" "ationmani" True
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "othmicgloa" "ationmaninom" False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "abcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "cdb" "abdcd" False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "powerful" "njknjkl" False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "abecdefg" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "onom" False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "ationmanninom" "ationmanninom" True
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "lmono" "onom" True
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "cdab" "cdab" True
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "yzabcdefghijklmnopqrstuvwx" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "cda" "ationmani" False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmaninom" False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "abcdefghijklm" "abecdefg" False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "furpowl" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "hijklm" "abcdefghijklm" False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "thmicgloa" "abthmicgloacdefghijklm" False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "oonom" "njknjk" False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "lmono" "lmono" True
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "cda" "njknjkl" False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "cddb" "abdcd" False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "manpipulation" "ationmani" False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abationmaninomecdefg" False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "ationmanninom" "aionmanninom" False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "aionmanniino" "aionmannino" False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "thicgloanjkothmicgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "thmicgl" "powerful" False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "manpipulacdation" "ationmani" False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "onnom" "logarithmic" False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "abcdefghijklmnopqrstuvwxyz" "njknjkl" False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "onnom" "onnom" True
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "hijklm" "ononom" False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "njknjkl" "njknjkl" True
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "abcdefghijkllmonom" "abcdefghijkllmonom" True
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "gabc" "gabc" True
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "abationmaninomecdefg" "onom" False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "abcdefg" "abcdefg" True
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "cdbb" "abcd" False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" True
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "cdb" "cdb" True
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cdb" True
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "hithicgloanjkothmicgloanjkljklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "abcdlthmicefg" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc" False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "thmicgl" "powerfabthmicgloacdefghijklmul" False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdefghijklm" True
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" False
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "abcdefghlijklmnopqrstuvwx" "njknjkl" False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc" False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "abwcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "thmicgloa" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "abthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcccccbbaothmiccgloaaacccabcdcbbaaabc" False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "oonom" False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "abcdefghijlm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "cdab" "cbdab" False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "manpipulacdation" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "njkononm" "njkononm" True
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "abecdefg" "abccdefg" False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "abwcdefghijklmnopqrstuvwxyz" "njkononm" False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "dcdb" "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "dcdb" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "lthmicthmicgl" "thmicgloagabc" False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdefghijklm" True
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "ationmtann" False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "aionmanninom" "onom" False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "abcd" "cdaaionmanniino" False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "abcdefghijlm" "manipulation" False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "adbcd" "ababthmicgloacdefghijklmcd" False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "abwcdefghijcklmnopqrsthuvwxyz" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklabationmaninomecdefgm" False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abc" False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "aaionmanninotii" "aaionmanninotii" True
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "gabc" "abdcd" False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "abbcd" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "njknjkl" False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "njknjkjl" "ationmani" False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmaninomecdefgtionmaninom" False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "furpowol" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "njkl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "thmicgl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc" False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" True
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "njknjkjl" "lthmicthmicgl" False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "oonooom" "njknjk" False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "powerful" "furporwl" False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "dabbcd" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "lmno" False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "cddb" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "acbbbcd" "abbbcd" False
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmanninom" False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "othmicgloa" "othmicgloa" True
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "abcdefghijklmnopqaionmanninorstuvwxyz" "njknjkl" False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "hijklm" "hijklm" True
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "hijkl" "ononom" False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "lthmic" "ationmani" False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "abcdefghijlm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "oonm" "oonm" True
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cbdb" False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "abcudefghlijklmnopqrstuvwx" "abcudefghlijklmnopqrstuvwx" True
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "ationmtann" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "abababababababababababbbbaaaaccbbaaaccccabbaaaccbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdhijklm" False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "abcd" False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmtann" False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "abcdefg" "ggabc" False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "furpowl" "abationmaninomecdefg" False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "bbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "manpipulation" "ationman" False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "abcdefghijlm" "abcd" True
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "njkl" "hijklm" False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" True
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "aionmannino" "manipulation" False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "abcdefghijklmnopqaionmanninorstuvwxyz" "njadbcdknjk" False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "hijklm" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg" False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "manpipualation" "ationman" False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "ationmaninom" "furpowl" False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "manpipualation" "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "abbcbd" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "cdab" "njknjkl" False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "antionmani" "ationmani" False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "abcdefghijklmnopqrstuvwxyz" "njknjk" False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "abcadefghijklm" "cdab" False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "furpowl" False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "ationmanninom" "ationnninom" False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "gabc" True
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" True
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "njknjkmanipulation" "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "ationmani" "ationmanninom" False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "njadbcdknjk" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "abcdefghijkllmonom" "abcdefghijkll" True
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "aionmannino" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaaicgloaaaccccbbaaabc" False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "abc" "abc" True
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "ationnninom" "abthmicgloacdefghijklm" False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "ababthmicgloacdefghijklmcd" "abcdltabpcdefghijklmnopqrstuvwxyzhmicefg" False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "thmicgloa" False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "abcdefghijlm" "njkononm" False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "adbcd" "abcdefghijlm" False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "abcdefghijklm" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful" False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "powerfabthmicgloacdefghijklmul" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "thmicgloa" "thicgloanjkothmicgloanjkl" False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "thimicgloa" "othmicgloa" False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "abcadefghijklm" "dcdab" False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "aaionmanninotii" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "ationnninom" "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd" False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "manipation" "ationmani" False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "njknjabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaakl" False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "manpipulacdation" "njkl" False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "manipulation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "thmicmgloa" "abthmicgloacdefghijklm" False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "ononom" "ononom" True
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "abbcbd" False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "lthmicdac" "ationmani" False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "thmigcgloa" "thmicgloa" False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "furpornjknjkwl" "furpowl" False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "abcdefcdaaionmanniinoghijklm" "abcdefcdaaionmanniinoghijklm" True
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "ithmicgloanjkotcbdabmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "abcdefghijklmnopkqrstuvwxyz" "njknjkl" False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "abwcdefghijcklmnopqrsthuvwxyz" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz" False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "abcdefhijklm" "abcdefghijklm" False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklabationmaninnomecdefgm" False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "hijklabationmaninomecdefgm" "abcdefghijlm" False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" "abcdefghijklm" False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "abcadefghijklm" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "abcd" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "abcdceffg" "ggabc" False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "aionmanninom" "aihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznronmanninom" False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "manpipulacdation" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "cbdb" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "hijkl" "njkononm" False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "ationmtann" "ationmani" False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacabcdefghijkllmonomaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "abkwcdefghijcklmnopqrsthuvwxyz" "abwcdefghijcklmnopqrsthuvwxyz" False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccationnninombothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "thl" "thmicgl" False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "abcdefghijklmnopqrstuvwxyz" "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "aionmanninom" "abcdefghijlm" False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "cbdab" "cbdab" True
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic" "ationmani" False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "aaionmanni" "aaionaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmmanninotii" False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "ccbbbacccbbaothmaicgloaaaccccbbaaabcdbda" "abcdefghijklmnopkqrstuvwxyz" False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "abcdefghijlthlm" "manipulation" False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "cbdab" "cdab" False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "thmiacgloa" "abthmicgloacdefghijklm" False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "abcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" True
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" True
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "ationnninom" "thmigcgloa" False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggthmicgloagabcunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "lmono" False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "powerful" "fpurpowl" False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "njabcdefghijklmnopkqrstuvwxyzknjkl" "njknjkl" False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "abcdefghijlm" "thmicgl" False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "abijlm" "thmicgl" False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "njadbcdknjk" "abcdefghlijklmnopqrstuvwx" False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "onnom" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "manpipualation" "thmicmgloa" False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "abcudefghlijklmnopqrstuvwx" "acbbbcd" False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" "ationman" False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "aionmanninomationmtann" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "hmicgloa" "thmicgloa" False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "thmi" "thmicgl" False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl" "cbbbacccbbaothmaicgloaaacccdb" False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "abdcbd" "thmicgloa" False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "lomno" "lomno" True
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "aioonmannino" "manipulation" False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "thmicmmgloa" "thmicmgloa" False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" True
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "njknjkabcdefghijkllmdonom" "abcdefghijkllmonom" False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" "atiodabbcdnman" False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "llthmicdac" "lthmicdac" True
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "thimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloa" "thimicgloa" False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "cdb" True
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "manipulation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd" False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" "lmono" False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cbbbacccbbaothmaicgloaaacccdb" False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "njnknjkononmnjk" "njnknjk" True
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "thmiacgloa" "aationmaninomcbbbcd" False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "ationnninom" "njknjkl" False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "llthmicdaationmtannc" "llthmicdac" False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "bbbaaaaccbbaaaccccabbbaaaccccccbbzderfulbaionmanninombaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabc" False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "njadbcdknjk" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklm" "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" True
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "opowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderfuloonom" "ooonom" False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlhirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "cbdab" "njknjkl" False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "abcudefghlijklmnopqrstuvwxcbdab" "njknjkl" False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "aationmaninomcbbbcdabcdefghijklmnopqrstuvwxyz" "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "powerful" "powerful" True
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "ooonom" False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "othmicabcdefghijklmloa" "othmicgloa" False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "antionmani" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "adbcd" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "cbbbacccbbathmaicgloaaaccccbbaaabcdb" "abbcbd" False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "bbbaaaaionnjknjkmanipulationbaaabc" "ationmanninom" False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaafurpornjknjkwlcccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg" "thmicgl" False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" True
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "hijkjlabationmaninomecdefgm" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "llmno" False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "cbdb" "cdab" False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "onnom" "lththmicmmgloaic" False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "gabrcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "abcd" "ccdab" False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "cddab" "cddab" True
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc" "aionomanninom" False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "lthmicthmicgl" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "abdcaionomanninm" "abdcd" False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ooonom" False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "abcdefghijkll" False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "abkwcdefghijabcdcklmnopqrsthuvwxyz" "adbcd" False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "alam" "abdcbd" False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "nl" "njknjkl" False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "abcdefghijklmnopkqrstuvwxyz" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "abbcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "manpipulacdation" "acbbbcd" False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "oonom" False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "gabc" "gabwcdefghijcklmnopqrsthuvwzabc" False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "ooonomonom" "onom" True
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "hijklm" "furpowl" False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "abcdlthcmicefg" "gabc" False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "abcd" "abcd" True
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "abcdefghijlthlm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "thmicgl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac" False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaionmanninomationmtannaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "oonom" False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "thmi" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "furpornjknjkwl" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "thmigcggloa" "thmigcgloa" False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abwcdefghijcklmnopqrsthuvwxyz" False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "ativnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzdonnninom" "vnzrhmweyyvvinugnaolmshzd" False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "abcdefghijlm" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz" "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "thmicgl" "thmiabcdltabpcdefghijklmnopqrstuvwxyzhmicefgcgl" False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "lthmic" "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "abbcbad" "abbcbd" False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "hijkjlabationmaninomecdefgm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" True
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "furpornjknjkwl" "njkononm" False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" True
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "oonooom" "oonooom" True
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" True
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "njknjkl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" True
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "antiongabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcmani" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "njknjkjl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdipulacdation" "njkl" False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "furbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwl" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "ationmani" False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "ationmtann" "ononooom" False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "abcudefghlijklmnopqrstuvwxcbdab" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" "abcdefghijlm" False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "abcdefghijklmnopkqrstuvwxyz" "abcdefg" True
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" True
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "frurpowol" "frurpowol" True
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "cdab" "cdabb" False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "ationmanni" "ationmani" False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "dcdb" "ationmani" False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "hmicgloa" "thmicgabcdefgoa" False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "abcdlthmicebbbaaaaccbbthmicgabcdefgoaaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "aionmanninocdab" "cdab" True
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "abcadefghijklm" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabkwcdefghijcklmnopqrsthuvwxyzabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcnjkl" False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaaccccacbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "l" "njkl" False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "thmicgloanjkotthmicgloagabccgloanjkl" "thmlicgloanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm" True
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "njkononm" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "abkwpowerfabthmdicgloacdefghijklmulcdefghijcklmnopqrsthuvwxyz" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "abcdefghijlm" "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic" False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "lthmicthmicgl" "lththmicmmgloaic" False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "logarithmic" "njknjk" False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "manilpulation" "oonom" False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "maanipulation" "manipulation" False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "furpornjknjkwl" "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "aioonmanninom" "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom" False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" True
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" "njknjkjl" False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "abcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "abcd" "cdaaiino" False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "ggabc" "abcdhijahbbcbadklm" False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "yzabcdrstuvwx" "yzabcdrstuvwx" True
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "aabecdefg" "abccdefg" False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "ooonomonomabijlm" "thmicgl" False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "omanipation" "ationmani" False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "abcdefghijlthlm" "ationmaninom" False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "onnom" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccaabcdefghijklmnopqrstuvwxyzbbaaaaccccbbaaaaccccbbaaaccccbbaaic" False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" True
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "on" "onnom" False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "thmigcggloa" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbacbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "aioonmanninoaabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomm" "aioonmanninom" False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloagabccgloanjkl" False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" "abbcbd" False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc" False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "llthmicdaationmtaonnc" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd" "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "ationmanninomanpipulationm" "ationmanninom" True
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" True
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "aationmaninomcbbbcd" "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd" False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz" True
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "abcudefghlijklmnopqrstuvwxcbdab" "abcdefghijklmnopqaionmanninorstuvwxyz" False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "abcdefghijlthlm" "tationmaninom" False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjk" False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "othmicabcdefghijklmloa" "thimicgloa" False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "abcdefghijklm" "njknjabcdhijklmkl" False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaathmigcggloaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "abcdhijahnjknjkbbcbadklm" "abcdhijahbbcbadklm" False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful" "abcdfrurpowcdabbol" False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "thmi" "thmabcdefghijklmnonjknjkabbbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccdefghijkllmdonompqrstuvwxyzicgl" False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "manipuabcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfglation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd" False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "abwcdefghijcklmnopqrsthuvwxyz" "aationmaninomcbbbcd" False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "abcudefghlijklmnopqrstuvwxcdaaionmanniinocbdab" "abcdefghijklmnopqaionmanninorstuvwxyz" False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "thmicgl" "thmicgl" True
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" True
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "althmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" "cdaaionmanniino" False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "lmno" "aaionmanninotii" False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "abdcaionomanninm" "othmicabcdefghijklmloa" False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "abcudefghlijklmnopqrstuvwx" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac" False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "ccdb" "ccdb" True
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "aioonmannino" "manipoulation" False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "thmggabcicmmgloa" "thmicmgloa" False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "ationnninnom" "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd" False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" True
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "njknjkjl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "ggabc" "abcdhijahbbcbithmicgloanjkotcbdabmicgloagacbccgloanjkladklm" False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "lmabcdefghijlmno" False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmaninomecdefgtionationmanninomanpipulationmninom" False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "abcdefghijklmnopkqrstuvwxyz" "llthmicdaationmtannc" False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "yzabcdefghijklmnopqrstuvwx" "yzabcdefghijklmnopqrstuvwx" True
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "abcdfrurpowcdaabbol" "abcdfrabdcdurpowcdaabbol" False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "manipatiabccbadklmon" "manipatiabcdhijahnjknjkbbcbadklmon" False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "furpowl" False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdllthmicdaationmtaonncnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "abbcbad" "abationnninnomad" False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "aionmanninomationn" "aionmanninomationmtann" False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloanjkl" False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "faabationmaninomecdefgtionationmanninomanpipulationmninomwl" False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "abdcd" "abcd" False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "logarithmic" "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb" False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "atnionmaninom" "ationmaninom" False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "cbd" "cdab" False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "gabc" "gabcvnzllthmicdacrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghklm" False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "aionmananinocdab" "cdab" True
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "thmicgloagabc" "ationmani" False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" "njknjkl" False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "bbbcaaaaccbbaaaccccabbaaacccccbbalthmicthmicglaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbcaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "lomno" False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainumanipulationzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmainjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmcgloaaaccccbbaaabcderful" False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "lthmic" "lthaionmanninommic" False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirjainugnaolmshzd" False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "atioanmanninomanpipulationm" "abcdcefffg" False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaacbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbfurbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwlbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc" False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" "thmigcgloa" False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "thmigcgloa" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "ccdb" False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "abbcd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "furpowowl" "furpowowl" True
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "abcdefghijklmnopqrstuvtwxyz" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "dcdb" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraiznugnaolmshzdc" False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "cbbdab" "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom" False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc" "aabationmaninomecdefgtionationmanninomanpipulationmninom" False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccabbaaaccccbbaaacccacbbaaabc" False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "thmicgloagabc" False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" True
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "atiaonmani" "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani" False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "onomm" "onombvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "bbbaaaaccccbbaaaaccccbbanaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquhvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloanjkl" False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani" False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "abbcd" "njadbcdknjk" False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "cbbdab" False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "abecdefmag" "abthicgloanjkothmicgloanjklccdefg" False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklagm" False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkabcdefghijklmnopqrstuvwxyzihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" True
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "abccd" "abccd" True
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation" "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation" True
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "powerful" "agabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconomtionma" False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "thmimanpipulacdationcmmgloa" "thmicmgloa" False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "ationmannbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjkinom" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc" False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "" "abc" False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "abc" "" True
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "hello" "loh" False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "ab" "ba" True
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "abcde" "eabcd" True
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "aaaaa" "a" True
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "abcd" "dabc" True
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "abcd" "dcba" False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "abcabc" "cabcab" True
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "abcdefghijklm" "njjkl" False
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "njkl" "njkl" True
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "powferful" "furpowl" False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "powferful" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "gabc" False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "gabc" "gabmanipulationc" False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "abcdefghijklm" "abcdefgjklm" False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "onom" "furpowl" False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "njkabcdefgjklml" "njkabcdefgjklml" True
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "ationmani" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "abcdefgjklm" "njjkl" False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "thmicghloa" "thmicgloa" False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "abcdefghijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "thmvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdicghloa" "thmicghloa" False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "abcdeefg" "abcdeefg" True
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "yzabcdefg" "yzabcdefg" True
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "yzabcdefghijklmnopqrstuvwx" "ationmani" False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "yzabcdefg" "furpowl" False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "yzabcdefg" "abcdefghijklm" False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "logarithmic" "logarithmic" True
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "furabcdefghijklmpowl" "furpowl" False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "njkl" "nljkl" False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "anmani" "ationmani" False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "logiarithmic" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "thmicghloagabc" "gabc" True
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "abcdnljklefg" "abcdefg" False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "aebcdefg" "yzabcdefg" False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "njlogiarithmickl" "njkl" False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "furabcdefghijklmpowl" "abcdefghijklmnopqrstuvwxyz" False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "abcdefghijklm" "yzabcdefg" False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "abicdefghijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" True
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "abcdefghijklm" "powerful" False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "gabmanipultationc" "gabmanipulationc" False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "abcdefghijklm" "abcdefghijkanmanilm" False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "gabmanilmnopulationc" "gabmanipultationc" False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "thmicgloa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "knjkabcdefgjkclml" "njkabcdefgjkclml" True
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "abcdnljkleationmanifg" "abcdnljkleationmanifg" True
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "powerful" "abcdeffghijklm" False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "abcdefm" "njkl" False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "anmani" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "abcd" "thmicghloa" False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "ul" "ul" True
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "nnjkl" "njkl" True
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "gabmanipulationc" "gabmanipaulationc" False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "mthmicgloa" "nnjkl" False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "gabmanipulationc" "gabmanipulationc" True
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "abcdefghijklm" "abcdnljklefg" False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "nanmani" "ationmani" False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "abcdefghijklm" "abcdefm" False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "gabcnjkl" "njkl" True
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "anmanai" "anmanai" True
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "gabmanilmnopulationc" "gabmanipultatioc" False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "abcdg" "abcdeefg" False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "gabmanipaulationc" "gabmanipaulationc" True
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "furpowl" "furpowl" True
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "abcdefm" "mthmithmicghloagabccgloa" False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "njkabcdefgjklml" "powerful" False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "furpowl" "furpownnjkll" False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "abklm" "abcdefgjklm" False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "abcdefam" "abcdefam" True
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" "atioanmaninmuli" False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "powferful" False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "anmanai" "ul" False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "abcdefghijklm" "abcanmanidefghijklm" False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "furpowl" False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerful" False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "abcdefghijkanmanilm" "abcdefghijkanmanilm" True
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "gabmanipaulationc" "abcdnljklefg" False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "njkabcadefgjklml" "njkabcdefgjklml" False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "powferful" "powferful" True
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "nj" "njkl" False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "nnjkl" "thmicgloa" False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "abcdeefg" "abcdthmicghloagabceefg" False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "abcdefghijklm" "abcdefghhijkanmanilm" False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "yzabcfdefg" "yzabcdefcg" False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "abcdefghhijkanmanilm" "anmanai" False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "abcdefgabklmhijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioc" False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "logiarithmic" "gabmanipulationc" False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "nj" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg" False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "gabmanonc" "gabmanonc" True
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "gabmanipulltatioc" "gabmanipultatioc" False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "thmicghloagabc" "abcdnljklepowerfulfg" False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "gabmanipultatioc" "ationmani" False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "abcdefm" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "abcdefgabklmhijklm" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "yzabcdefg" "furpabcanmanidefghijklmowl" False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "abcdefghijabcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerfunj" False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "abcdefghijklm" "abababababacccbbaaaccccbbaa" False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "nnjgabmanipultationnck" "nnjgabmanipultationck" False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" "nnjgabmanipultationnck" False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "furpownnjkll" "powerful" False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "yzabcdefcg" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "thmicghloa" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" False
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "cdab" "manipulatilon" False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "furpowull" "njkabcdefgjklml" False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "manipulatilon" False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "anmaini" "anmani" False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "abcdefggabchijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "gabcnjkl" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "onomnjkabcdefgjklml" "lmno" False
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "yzabcdefg" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "anmaini" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "nnjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "gabcnjkl" "gabc" True
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "aabcdefghijkanmanilmbcdefghijklm" "abcdefghijklm" False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "ationmani" "manipulatilon" False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "gabmanipultatioc" "ationmanni" False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "gabmanonc" "gabmanipultatioc" False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "njkabcdefgjklml" "abcdefghijkanmanilmm" False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "nnjgabmanipultationnck" "nnjgabmanipultationnck" True
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "gabmanipulltatgioc" "thmicghloa" False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjkl" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "logarithmic" "thmicglofurpowulla" False
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "logaritic" "logarithmic" False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "nnnnjgabmanipultationckjkl" "mthmicgloa" False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "njkabcdefgjkclml" "njkabcdefgjkclml" True
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "powerfulnjkl" False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "ul" "uationmannil" False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "cgabc" "gabnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanic" False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "gabmanipulationc" "gabcdnljklepowerfulfgabmanipulationc" False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioc" False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "njkl" False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "abklm" False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "abcdefam" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "abcdefghijklmnopqrstuvwxyz" "njkabcdefgjkclml" False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" "nnjkl" False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "abcdg" "abcdeeabcdfg" False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "anmanni" "nbbbaaaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "abcdefghijgklm" "abcdefghijklm" False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "gabmanipultatioc" "anmanai" False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "cdabb" "manipulatilon" False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "abicdefghijkmlm" "anmaini" False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "nnjgabmanipultationck" "abcdefghijklm" False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "acgabacfg" "acgabcfg" False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "abcdthmicghloagabceefg" "abcdthmicghloagabceefg" True
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "logiarithmic" "cgabc" False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "cdabb" "abababababababaaaccccbbaccccbbaa" False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "gabc" "gabmabnipulationc" False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "powrfunj" "powrfunj" True
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "anmayzabcdefcgii" "anmaini" False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "njlogiarithmickl" "yzabcdefg" False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" True
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "gabmanipulltatgioc" "hmicghloa" False
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "abababababacccbbaaaccccbbaa" False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "gabcnjkl" "atioanmaninmuli" False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "logiarithmic" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "nnjkl" "thmicgloaabkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "logarithmic" "thabcdefghhijkanmanilmmicgloa" False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "abcdthmicghloagabceefg" "abcdefghijkanmanilmm" False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "gabmanipulationc" False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "gabmanipulaanmannitionc" "gabmanipulationc" False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "nnjkl" "njjkl" False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioccgabc" False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "abababababababaaacccccbbaccccbbaa" "abababababababaaacccccbbaccccbbaa" True
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "alogiarithmic" "logiarithmic" True
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "powerful" False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "abcdefa" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "thmicghloagabc" "abcdnljklepowebrfulfg" False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "njkabcdefgjklml" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "nnjgabababababababaaaccbaationnck" "nnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnck" False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "" "ul" False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "nnjgabmanipulthgnaolmshzhdwmnmvznrationck" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "furpownnjkll" "furpownnjkll" True
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "abcdefghabcdefghijklmnopqrstuvwxyzijklm" "abcdefghijklm" True
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "acchmicghloadabbgabacfgnjjkl" "accdabbgabacfgnjjkl" False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "abcdnljklefg" "gabmanipulltatgioc" False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "abcdeffghijklm" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abcanmanidefghijklm" False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "hmicghloa" "cgabcthmicgloa" False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "abcdefghijkjlm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" False
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "ulabcdeeabcdfg" "ul" True
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "anmana" "anmanagabmanilmnopulationci" False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "ationmani" "ationma" True
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "abcanmanidefghijklmpowerful" False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "abcdefghijkanmaniabcdefmlm" "abababababacccbbaaaccccbbaa" False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "knjkaefgjkclml" "njkabcdefgjkclml" False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmani" "abcanmanidefghijklmpowerful" False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "abcdefghijkfurabcdefghijklmpowllm" "abcdefghijklm" True
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "abcdnljkleffg" "abcdefg" False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "mthmithmicghloagabccgloa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "oonom" "furpowl" False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "yzabcdefg" "yzabcde" True
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "logiarithmic" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "yzabcdefg" "acbgabcfg" False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "ul" "ull" False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbnnjgabmanipultaa" "powferful" False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "nabcdefgnjkl" "njjkl" False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "p" "powferfl" False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "gabc" "nnjkl" False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "abcdefgjklm" "abcdefgjklm" True
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "gabmanipultationc" "gabmanipulaticdabbonc" False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa" "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "gabcnjkl" "gabcnjkl" True
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "acchmicghloadabbgabacfgnjjkl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "logiaritlhmic" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbcccbbaa" False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "abcdeghijklm" "abcdefgjklm" False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "njkmabcdefgnjkclml" "njkabcdefgjkclml" False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "gabcnjkl" "gnabcnjkl" False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa" True
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "abcdefam" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "l" "ull" False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "abklm" "gabmabnipulationc" False
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "ul" "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaull" False
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "manilpulatilon" False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "acchmicghloadabbgabacfgnjjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "yzabcdeefg" "yyzagbcdefg" False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "anmaini" "abababababacccbbaaaccccbbaa" False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" True
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "agabmanipulltatiocbcdefa" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "logarithmic" "thmicgla" False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "gabcnjkkl" "gabcnjkl" False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation" False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "alogiarithmic" "alogiarithmic" True
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "logarithnnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnckmic" "logarithmic" False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "yzabcdefghijklmnopqrstvnzrhmweyycserwzggunqinzqkihnhzduvwx" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "abcdefg" "gagabmabnipulationcbc" False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "manilpulatilon" "abcdeefg" False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "ationmani" "aebcdefg" False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "abcdanljklefg" "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation" False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccgabcthmicgloacccbcccbbaa" "gabmanipulatacgabcfgionc" False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "powerfunj" "abcdefg" False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" True
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "ationmlmnoani" "ationmani" False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "nnjgabmanipfurpownnjkllultationck" "nnjgabmanipultationck" False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "gabmanonc" "abcdeeabcdlogariticfg" False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "furpogabmanoncwull" "njkabcdefgjklml" False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck" "nnjgabmanipultationanck" False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "abcanmanidefghijklm" "abcanmanidefghijklm" True
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "gjabcnjkl" "atioanmaninmuli" False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" True
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "abcdefghijkanmanilm" "furpowull" False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "anmanii" "anmani" True
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "gabmanipaulationc" "gabc" False
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "logaritic" "ul" False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "manipulatilon" "manipulatilon" True
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "abcanmanidefghijklm" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "anmanii" "logiarithmic" False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "gabgc" "gabc" False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "aebcdefg" "yzadefg" False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "gabcnjkl" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaagagabmabnipulationcbcaccccbbaaaaccccbbaaaccccbbaaulation" False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajklm" False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "abcdefghijkjelm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm" True
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "yyzagbthmicglafg" "yzabcdeezfg" False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "yyzagbthmicglafg" "njkl" False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "mtulabcdeeabcdfghmithmicghloagabccgloa" "mtulabcdeeabcdfghmithmicghloagabccgloa" True
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "nbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "furpowl" False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "njkabcdefgjkclml" "uationmannil" False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "gabmanipulaanmannitionc" "gabmanipulataionc" False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "nnnnjgapbmanipultationckjkl" "gabcdnljklepowerfulfgabmanipulationc" False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "gabmanipulltatgioc" "gabmanipulltatgioc" True
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa" True
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "thmicgloa" "abababababababababababbbbaaaabcdefgabklmhijklmaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "abababababababaaacccccbbaccccbbaapowferful" "l" True
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "abcdefghijkfurabcdefghijklmpowllm" "abcdecgabclm" False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "abcdefghijkanmanil" "furpowull" False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "yzabcdefcg" "abcdefgjklm" False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "abcdnljkleffgknjkabcdefgjkclml" "abcdefg" True
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "njkabcadefgjklml" False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "aabcdefghijkanmanilmbcdefghijklm" "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "anmanagabmanilmnopulationci" False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "abcdefklmpowllm" "abcdefghijklm" False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica" "mtulabcdeeabcdfghmithmicgahmloagabccgloa" False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "abcdnljkleffgknjkabcdeafgjkclml" "abcdnljkleffgknjkabcdeafgjkclml" True
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "aabcdefghijkanmanilmbcdefghijklm" "abcdefghiljklm" False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "nnjkl" "anmanagabmanilmnopulationci" False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "abcdefgjklm" "abcdefgjkljm" False
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "yzabcfdefg" "abababababababaaacccccbbaccccbbaa" False
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" True
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "gabcnjbkl" "atmioationmlmnoanianmaninmuli" False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "ngabmanonc" "gabmanonc" True
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "njkabcdefgjklml" "wpowerful" False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" "gabmanipultatioccgabc" False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "gagabmabnipulationcbc" "gagabmabnipulatiabcdoncbc" False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "nnjkl" "thmicgloaabkbbbaacaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" False
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "abababababababaaaccccbbaccccbbaal" "abcdefghijkanmanilmm" False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "cdbb" "cda" False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "logiarithmicacgabacfg" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "gabjkl" "njkl" False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "yzabcdefghijklmnopqrstuvwx" "njkabcdefgjklml" False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "cdbb" "yzabcdefghijklmnopqrstuvwx" False
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "logiarithmicagabmanipulatacgabcfgionccgabacfg" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "abababababababaaaccccbbaccccbbaal" "abcdefghijkannjjklmanilmm" False
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "mtulabcdeeabcdfghmithmicghloagabccgloa" "powerfunj" False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "abcdefghijgklm" "uationmannil" False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "furpownnjkll" "furnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanipownnjkll" False
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm" "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm" False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "abababababababaaacccccbbaccccbbaa" "mthmicgloa" False
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "abcdefghijkannjjklmanilmm" False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbaccgabcthmicgloacccbcccbbaa" "gabmanipulatacgabcfgionc" False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "atioanmaninmuli" "abcdefghijkannjjklmanilmm" False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "abcdefghijkaanmanilmm" "abcdefghijkanmanilmm" False
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "gabmanipulcdabtatiocc" "gabmanipulcdabtatiocc" True
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjabcanmanidefghijklmlqcuvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" False
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "abababababababaaaccccbbaccccbbaal" "aabcdefghijkanmanilmbcdefghijklm" False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "l" "manipulatilon" False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "gabcdnljklepowerfulfgabmanipulationc" "anmana" False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "yyzagbthmicglafg" "yyzagbthmicglafg" True
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "atiionmathmicgloa" "atiionma" True
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolknjkabcdefgjkclmld" False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "abcpowerfulnjkldeghijklm" "abcdeghijklm" False
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "abcdeeabcdlogariticfg" "om" False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "thmicgloa" "yzabcfdefg" False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "nanmani" "atiaonmani" False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "fuwrpowl" "furpowl" False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "gabcnjkl" "bgnabcnjkl" False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "acchmicghloadabbgabacfgnjjkl" "acchmicghloadabbgabacfgnjjkl" True
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "njkabcdefgjkclml" False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "gabmianipulcdabtatiocc" "gabmanipulcdabtatiocc" False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "aabcdefghijkanmanilmbcdefghijklm" "ul" False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "anmani" "anmani" True
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "logiaritlchmic" "logiaritlhmic" False
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "nj" "nj" True
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "ationmannfurpogabmantiionmaanoncwull" "ul" True
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck" "abcdefghabcdefghijklmnopqrstuvwxyzijklm" False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerfunbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkll" False
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" True
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "ationmafurpogabmanoncwull" "njkabcdefgjklml" False
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "njkabcdefgjklml" False
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "njkabcadefgjklml" "njkabcadefgjklml" True
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "abcabcdefghijklmnopqrstuvwxyzdnljklepowerfulfg" "abcdnljklepowerfulfg" False
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "abcdefghiljklm" "thmicgla" False
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "yzabcdenljkyzabcdeefglfg" "yzabcdyzabcdefghijklmnopqrstuvwxenljklfg" False
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" True
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "yzabcdefghijklmnopqrstvqnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlqatiaonmaniuvdnxlirainugnaolmshzduvwx" False
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "gabcdnljklepowerfulfgabyzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwxationc" "gabmanipulationc" False
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "furpogabmanoncwull" "yzabcfdefg" False
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "logarithmic" "manipulation" False
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "knjkabcdefgjkclml" False
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "bbbaaaaccbbaaaccccabbaaaccaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abcdeeabcdfg" False
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "logarithmicabcdefggabchijklm" "logarithmic" True
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "abcpowerfulnjkldeghijklm" "gabmanipaulationc" False
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "acchmicghloadabbgabacfgnjhjkl" "acchmicghloadabbgabacfgnjjkl" False
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "abcdefghijkl" "abcdefghijkl" True
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl" "gabmanipulltatgioc" False
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl" "abcdefam" False
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "abicdefghijkmaabcdefghijkanmanilmbcdefjghijklmlm" "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm" False
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl" "gabmianipulcdabtatiocc" False
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani" "powerfulnjkl" False
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "gabmanipulaanmannitionc" "ggabmanipulataionc" False
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "powlerfulnjkl" "powerfuulnjkl" False
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "gjabcnjkl" "nnnnjgapbmanipultationckjkl" False
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "abcdefghijklmnopqrstuvwxyz" "nnjkl" False
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "abcanmeanidefghijklm" "abcanmanidefghijklm" False
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "logiaritahmic" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" False
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "gagabmabnipulatiabcdoncbc" "abcdefghabcdefghijklmnopqrstuvwxyzijklabcanmanidefghijklmm" False
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" "njkabcadefgjklml" False
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "gabmanipaulationc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" False
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghnbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkliajklm" False
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "thmicglanmanaoa" "thmicgloa" False
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl" "powerful" False
  putStrLn "ok 994 HEP_OK_TOKEN"
  check 995 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" False
  putStrLn "ok 995 HEP_OK_TOKEN"
  check 996 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaacccncbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaacccaaccccbbaaabclm" False
  putStrLn "ok 996 HEP_OK_TOKEN"
  check 997 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "thmicgloa" False
  putStrLn "ok 997 HEP_OK_TOKEN"
  check 998 "njkabcadefgjklml" "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm" False
  putStrLn "ok 998 HEP_OK_TOKEN"
  check 999 "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmanibcdefghijklm" "thmicghloagabc" False
  putStrLn "ok 999 HEP_OK_TOKEN"

chunk0020 :: IO ()
chunk0020 = do
  check 1000 "furpownnjkll" "atmioationmlmnoanianmaninmuli" False
  putStrLn "ok 1000 HEP_OK_TOKEN"
  check 1001 "nnnnjgabmanipultationckabcdnljkleffgknjkabcdeafgjkclmljkl" "mthmicgloa" False
  putStrLn "ok 1001 HEP_OK_TOKEN"
  check 1002 "thabcdefghhijkanmanilmmicgonomloa" "thabcdefghhijkanmanilmmicgloa" False
  putStrLn "ok 1002 HEP_OK_TOKEN"
  check 1003 "gabcnnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfgjkl" "gabcnjkl" False
  putStrLn "ok 1003 HEP_OK_TOKEN"
  check 1004 "acchmicghloadabbgabacfgnjjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" False
  putStrLn "ok 1004 HEP_OK_TOKEN"
  check 1005 "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbacbbaaaccccbbaakabcjklanmanibcdefghijklm" "thmicghlcgabcthmicgloaoagabc" False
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
