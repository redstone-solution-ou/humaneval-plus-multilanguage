module Test

open System
open Solution

let check (c: int) (word: string) (pattern: string) (expected: bool) : unit =
    let result = cycPatternCheck word pattern

    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected

let chunk0000 () =
    check 0 "xyzw" "xyw" false
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "yello" "ell" true
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "whattup" "ptut" false
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "efef" "fee" true
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "abab" "aabb" false
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "winemtt" "tinem" true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "hello" "olelh" false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "abcdefg" "cde" true
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "banana" "nab" false
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "python" "nthy" false
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "onomatopoeia" "onat" false
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "racecar" "race" true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "mississippi" "sis" true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "coffee" "ffeco" true
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "programming" "ammiprogr" true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "anagram" "margana" false
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "mississipi" "mississipi" true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "scdeis" "sis" false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "python" "nythy" false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "marganaa" "marganaa" true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "anagram" "anagram" true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "nthny" "nythny" false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "ntnabhny" "nthny" false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "nthnyanagram" "nythny" false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "racanagramecar" "race" false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "racanagrameca" "race" false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "banana" "nthnyanagram" false
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "pyammscdeisiprogrthon" "pyammiprogrthon" false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "mississipi" "mississipionomatopoeia" false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "missiissippi" "sis" true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "race" "race" true
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "racanagramecaanagram" "anagram" true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "mississippi" "siss" true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "coffee" "ffolelheco" false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "miffecossissipi" "miffescossissipi" false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "ntnabhny" "anagrammiffescossissipi" false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "mississispi" "mississispi" true
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "marganaaffolelheco" "marganaaffolelheco" true
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "mississispi" "mississispii" false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "abcdefg" "cmississipionomatopoeiade" false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "bananamissiissippi" "nthnyanagram" false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "coffeemississpi" "coffeemississpi" true
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "mississispi" "i" true
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "hoeollo" "olelh" false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "nythy" "miffecossissipi" false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "onomatopoeia" "nythy" false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "abcdefdg" "abcdefg" false
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "nthny" "xbQkq" false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "mnythnyisssissipi" "mississicdepi" false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "racanagrameca" "racanagrameeca" false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "racecar" "marganaamarganaaffolelheco" false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "olelnab" "olelh" false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "marganaaffolelheico" "marganaaffolelheico" true
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "hoeollo" "olelolelnabh" false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "sffecocdeis" "sis" false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "onamississipit" "onat" false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "racmarganaamarganaaffolelheco" "rac" true
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "onomatopoeia" "olelh" false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "racanagrameca" "racanagrameca" true
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "b" "nthnyanagram" false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "marganaamarganaaffolelhe" "marganaamarganaaffolelheco" false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "xbQkq" "xbQkq" true
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "onmargafolelhecoat" "onomatopoeia" false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "rac" "racmarganaamarganaaffolelheco" false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "" "" true
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "pyon" "nythy" false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "nythy" "anagrammiffescossissipi" false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "scmarganadeis" "sis" false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "ammiprogr" "marganaaffolelheco" false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "cdde" "cde" false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "scmargeanadeis" "scmarganadeis" false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "pyon" "nythnythnyy" false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "onomatopoeia" "onomatopoeia" true
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "onat" "sis" false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "coffeemississpisis" "sis" true
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "onomatopoeia" "olelhh" false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "abcdefg" "cmississispide" false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "siss" "iscracecardeis" false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "ntnabhny" "nthbananany" false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "siolelhhs" "siolelhhs" true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "onamississipit" "onamiffescossissipit" false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "ffeco" "coffee" false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "cdde" "coffee" false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "fffeco" "coffee" false
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "sisss" "siiss" false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "anagraracescmarganadeiscarmmiffescossissipi" "anagraracecarmmiffescossissipi" false
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "anagraracescmarganadeiscarmmiffescossisisipi" "anagraracecarmmiffescossissipi" false
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "ntonamiffescossissipithbfffenany" "nthbfffenany" false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "python" "nyth" false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "scmarganadeis" "scmarganadeis" true
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "oleelh" "olelh" false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "racanagramecar" "" true
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "racanagrameeca" "mississispi" false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "cmissipssispide" "cmississispide" false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "nabb" "nab" true
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "misracanagramecarsissispi" "mississispi" false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "misracanagramecarsissispi" "mississiispi" false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "coffecoffeemississpisianagrams" "siss" true
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "mississipi" "mississmisracanagramecarsissispiipi" false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "pyammscdeisiprogrthon" "mississippi" false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "coffee" "coffee" true
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "sisssonamississipit" "siis" true
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "hhelnythyo" "olelh" false
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "mississipi" "mississmisracanagramecarsisssispiipi" false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "coffeemississpisis" "ssmarganaaffolelhecois" false
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "marganaaffolelheco" "racanagrameeca" false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "abcdefghijklm" "njkl" false
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "lmno" "onom" false
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "abcd" "cdab" true
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "powerful" "furpowl" false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "abcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwx" true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "abcdefg" "gabc" false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "manipulation" "ationmani" false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "logarithmic" "thmicgloa" false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "thmicgloa" "thmicgloa" true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "thmicgloa" "othmicgloa" false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "onom" "onom" true
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "onnom" "onom" false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" true
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "abcdefghijklm" "njknjkl" false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "lthmic" "thmicgloa" false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "abcdefghijklm" "njkononm" false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "abcdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "abcdefghijklm" "thmicgloagabc" false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "hijklm" "njknjkl" false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "oonom" "thmicgloagabc" false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "thmicgl" "othmicgloa" false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "abecdefg" "abcdefg" false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "oonom" "oonom" true
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "cdb" "abcd" false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "logarithmic" "cdb" false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "njknjkjl" "njknjkl" false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "onnom" "lthmic" false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "manipulation" "thmicgloagabc" false
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "abthmicgloacdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "oonom" "njknjkl" false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "abcdefghijklm" "abcdefghijklm" true
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "logarithmic" "oonom" false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "manipulation" "oonom" false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "abcdlthmicefg" "gabc" false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "powerful" "thmicgloa" false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "ationmani" "ationmani" true
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "othmicgloa" "ationmaninom" false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "abcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "cdb" "abdcd" false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "powerful" "njknjkl" false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "abecdefg" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "onom" false
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "ationmanninom" "ationmanninom" true
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "lmono" "onom" true
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "cdab" "cdab" true
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "yzabcdefghijklmnopqrstuvwx" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "cda" "ationmani" false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmaninom" false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "abcdefghijklm" "abecdefg" false
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "furpowl" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "hijklm" "abcdefghijklm" false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "thmicgloa" "abthmicgloacdefghijklm" false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "oonom" "njknjk" false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "lmono" "lmono" true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "cda" "njknjkl" false
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "cddb" "abdcd" false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "manpipulation" "ationmani" false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abationmaninomecdefg" false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "ationmanninom" "aionmanninom" false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "aionmanniino" "aionmannino" false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "thicgloanjkothmicgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "thmicgl" "powerful" false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "manpipulacdation" "ationmani" false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "onnom" "logarithmic" false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "abcdefghijklmnopqrstuvwxyz" "njknjkl" false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "onnom" "onnom" true
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "hijklm" "ononom" false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "njknjkl" "njknjkl" true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "abcdefghijkllmonom" "abcdefghijkllmonom" true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "gabc" "gabc" true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "abationmaninomecdefg" "onom" false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "abcdefg" "abcdefg" true
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "cdbb" "abcd" false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" true
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "cdb" "cdb" true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cdb" true
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "hithicgloanjkothmicgloanjkljklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "abcdlthmicefg" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc" false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "thmicgl" "powerfabthmicgloacdefghijklmul" false
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdefghijklm" true
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" false
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "abcdefghlijklmnopqrstuvwx" "njknjkl" false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc" false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "abwcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "thmicgloa" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "abthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcccccbbaothmiccgloaaacccabcdcbbaaabc" false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "oonom" false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "abcdefghijlm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "cdab" "cbdab" false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "manpipulacdation" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "njkononm" "njkononm" true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "abecdefg" "abccdefg" false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "abwcdefghijklmnopqrstuvwxyz" "njkononm" false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "dcdb" "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "dcdb" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "lthmicthmicgl" "thmicgloagabc" false
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdefghijklm" true
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "ationmtann" false
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "aionmanninom" "onom" false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "abcd" "cdaaionmanniino" false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "abcdefghijlm" "manipulation" false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "adbcd" "ababthmicgloacdefghijklmcd" false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "abwcdefghijcklmnopqrsthuvwxyz" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklabationmaninomecdefgm" false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abc" false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "aaionmanninotii" "aaionmanninotii" true
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "gabc" "abdcd" false
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "abbcd" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "njknjkl" false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "njknjkjl" "ationmani" false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmaninomecdefgtionmaninom" false
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "furpowol" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "njkl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "thmicgl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc" false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "njknjkjl" "lthmicthmicgl" false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "oonooom" "njknjk" false
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "powerful" "furporwl" false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "dabbcd" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "lmno" false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "cddb" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "acbbbcd" "abbbcd" false
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmanninom" false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "othmicgloa" "othmicgloa" true
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "abcdefghijklmnopqaionmanninorstuvwxyz" "njknjkl" false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "hijklm" "hijklm" true
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "hijkl" "ononom" false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "lthmic" "ationmani" false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "abcdefghijlm" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl" false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "oonm" "oonm" true
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cbdb" false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "abcudefghlijklmnopqrstuvwx" "abcudefghlijklmnopqrstuvwx" true
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "ationmtann" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "abababababababababababbbbaaaaccbbaaaccccabbaaaccbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abcdhijklm" false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "abcd" false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationmtann" false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "abcdefg" "ggabc" false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "furpowl" "abationmaninomecdefg" false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "bbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "manpipulation" "ationman" false
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "abcdefghijlm" "abcd" true
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "njkl" "hijklm" false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" true
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "aionmannino" "manipulation" false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "abcdefghijklmnopqaionmanninorstuvwxyz" "njadbcdknjk" false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "hijklm" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg" false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "manpipualation" "ationman" false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "ationmaninom" "furpowl" false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "manpipualation" "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx" false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "abbcbd" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "cdab" "njknjkl" false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "antionmani" "ationmani" false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "abcdefghijklmnopqrstuvwxyz" "njknjk" false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "abcadefghijklm" "cdab" false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "furpowl" false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "ationmanninom" "ationnninom" false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "gabc" true
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" true
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "njknjkmanipulation" "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" false
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "ationmani" "ationmanninom" false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "njadbcdknjk" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "abcdefghijkllmonom" "abcdefghijkll" true
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "aionmannino" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaaicgloaaaccccbbaaabc" false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "abc" "abc" true
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "ationnninom" "abthmicgloacdefghijklm" false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "ababthmicgloacdefghijklmcd" "abcdltabpcdefghijklmnopqrstuvwxyzhmicefg" false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "thmicgloa" false
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "abcdefghijlm" "njkononm" false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "adbcd" "abcdefghijlm" false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "abcdefghijklm" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful" false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "powerfabthmicgloacdefghijklmul" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "thmicgloa" "thicgloanjkothmicgloanjkl" false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "thimicgloa" "othmicgloa" false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "abcadefghijklm" "dcdab" false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "aaionmanninotii" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "ationnninom" "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd" false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "manipation" "ationmani" false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "njknjabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaakl" false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "manpipulacdation" "njkl" false
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "manipulation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "thmicmgloa" "abthmicgloacdefghijklm" false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "ononom" "ononom" true
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "abbcbd" false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "lthmicdac" "ationmani" false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "thmigcgloa" "thmicgloa" false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "furpornjknjkwl" "furpowl" false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "abcdefcdaaionmanniinoghijklm" "abcdefcdaaionmanniinoghijklm" true
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "ithmicgloanjkotcbdabmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloanjkl" false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "abcdefghijklmnopkqrstuvwxyz" "njknjkl" false
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "abwcdefghijcklmnopqrsthuvwxyz" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz" false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "abcdefhijklm" "abcdefghijklm" false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklabationmaninnomecdefgm" false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "hijklabationmaninomecdefgm" "abcdefghijlm" false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" "abcdefghijklm" false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "abcadefghijklm" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "abcd" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "abcdceffg" "ggabc" false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "aionmanninom" "aihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznronmanninom" false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "manpipulacdation" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "cbdb" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "hijkl" "njkononm" false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "ationmtann" "ationmani" false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacabcdefghijkllmonomaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "abkwcdefghijcklmnopqrsthuvwxyz" "abwcdefghijcklmnopqrsthuvwxyz" false
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccationnninombothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "thl" "thmicgl" false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "abcdefghijklmnopqrstuvwxyz" "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "aionmanninom" "abcdefghijlm" false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "cbdab" "cbdab" true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic" "ationmani" false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "aaionmanni" "aaionaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmmanninotii" false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "ccbbbacccbbaothmaicgloaaaccccbbaaabcdbda" "abcdefghijklmnopkqrstuvwxyz" false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "abcdefghijlthlm" "manipulation" false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "cbdab" "cdab" false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "thmiacgloa" "abthmicgloacdefghijklm" false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "abcdefghijklmnopqrstuvwxyz" "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" true
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" true
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "ationnninom" "thmigcgloa" false
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" false
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggthmicgloagabcunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" false
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "lmono" false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloagabccgloanjkl" false
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "powerful" "fpurpowl" false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "njabcdefghijklmnopkqrstuvwxyzknjkl" "njknjkl" false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "abcdefghijlm" "thmicgl" false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "abijlm" "thmicgl" false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "njadbcdknjk" "abcdefghlijklmnopqrstuvwx" false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "onnom" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "manpipualation" "thmicmgloa" false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "abcudefghlijklmnopqrstuvwx" "acbbbcd" false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" "ationman" false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "aionmanninomationmtann" "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "hmicgloa" "thmicgloa" false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "thmi" "thmicgl" false
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl" "cbbbacccbbaothmaicgloaaacccdb" false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "abdcbd" "thmicgloa" false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "lomno" "lomno" true
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "aioonmannino" "manipulation" false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "thmicmmgloa" "thmicmgloa" false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" true
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "njknjkabcdefghijkllmdonom" "abcdefghijkllmonom" false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" "atiodabbcdnman" false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "llthmicdac" "lthmicdac" true
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "thimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloa" "thimicgloa" false
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "cdb" true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "manipulation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd" false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" "lmono" false
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abcdltabcdefghijklmnopqrstuvwxyzhmicefg" false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "cbbbacccbbaothmaicgloaaacccdb" false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "njnknjkononmnjk" "njnknjk" true
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "thmiacgloa" "aationmaninomcbbbcd" false
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "ationnninom" "njknjkl" false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "llthmicdaationmtannc" "llthmicdac" false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "bbbaaaaccbbaaaccccabbbaaaccccccbbzderfulbaionmanninombaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabc" false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "njadbcdknjk" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklm" "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" true
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "opowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderfuloonom" "ooonom" false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlhirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "cbdab" "njknjkl" false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "abcudefghlijklmnopqrstuvwxcbdab" "njknjkl" false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "aationmaninomcbbbcdabcdefghijklmnopqrstuvwxyz" "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "powerful" "powerful" true
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "ooonom" false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "othmicabcdefghijklmloa" "othmicgloa" false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "antionmani" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "adbcd" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "cbbbacccbbathmaicgloaaaccccbbaaabcdb" "abbcbd" false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "bbbaaaaionnjknjkmanipulationbaaabc" "ationmanninom" false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaafurpornjknjkwlcccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg" "thmicgl" false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" true
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "hijkjlabationmaninomecdefgm" "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic" false
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "llmno" false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "cbdb" "cdab" false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "onnom" "lththmicmmgloaic" false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "gabrcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" false
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "abcd" "ccdab" false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "cddab" "cddab" true
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb" "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" false
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc" "aionomanninom" false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "lthmicthmicgl" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "abdcaionomanninm" "abdcd" false
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" false
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ooonom" false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "abcdefghijkll" false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "abkwcdefghijabcdcklmnopqrsthuvwxyz" "adbcd" false
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "alam" "abdcbd" false
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "nl" "njknjkl" false
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "abcdefghijklmnopkqrstuvwxyz" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" false
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "abbcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "manpipulacdation" "acbbbcd" false
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "oonom" false
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "gabc" "gabwcdefghijcklmnopqrsthuvwzabc" false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "ooonomonom" "onom" true
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "hijklm" "furpowl" false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "abcdlthcmicefg" "gabc" false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "abcd" "abcd" true
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "abcdefghijlthlm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "thmicgl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac" false
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaionmanninomationmtannaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" "oonom" false
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "thmi" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "furpornjknjkwl" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "thmigcggloa" "thmigcgloa" false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "abwcdefghijcklmnopqrsthuvwxyz" false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "ativnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzdonnninom" "vnzrhmweyyvvinugnaolmshzd" false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "abcdefghijlm" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" false
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz" "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "thmicgl" "thmiabcdltabpcdefghijklmnopqrstuvwxyzhmicefgcgl" false
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "lthmic" "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "abbcbad" "abbcbd" false
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "hijkjlabationmaninomecdefgm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" true
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "furpornjknjkwl" "njkononm" false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz" true
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "oonooom" "oonooom" true
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx" true
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "njknjkl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" false
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" true
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "antiongabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcmani" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "njknjkjl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdipulacdation" "njkl" false
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "furbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwl" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "ationmani" false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "ationmtann" "ononooom" false
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "abcudefghlijklmnopqrstuvwxcbdab" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa" false
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" "abcdefghijlm" false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "abcdefghijklmnopkqrstuvwxyz" "abcdefg" true
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful" true
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "frurpowol" "frurpowol" true
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "cdab" "cdabb" false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "ationmanni" "ationmani" false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "dcdb" "ationmani" false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "hmicgloa" "thmicgabcdefgoa" false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "abcdlthmicebbbaaaaccbbthmicgabcdefgoaaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg" "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "aionmanninocdab" "cdab" true
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "abcadefghijklm" "cbbbacccbbaothmaicgloaaaccccbbaaabcdb" false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "thmicgloanjkotthmicgloagabccgloanjkl" "thmicgloanjkotthmicgloagabccgloabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabkwcdefghijcklmnopqrsthuvwxyzabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcnjkl" false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaaccccacbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "l" "njkl" false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "thmicgloanjkotthmicgloagabccgloanjkl" "thmlicgloanjkotthmicgloagabccgloanjkl" false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm" "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm" true
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "njkononm" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "abkwpowerfabthmdicgloacdefghijklmulcdefghijcklmnopqrsthuvwxyz" "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom" false
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "abcdefghijlm" "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic" false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "lthmicthmicgl" "lththmicmmgloaic" false
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "logarithmic" "njknjk" false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "manilpulation" "oonom" false
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "maanipulation" "manipulation" false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "furpornjknjkwl" "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb" false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "aioonmanninom" "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom" false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" true
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" "njknjkjl" false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "abcd" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "abcd" "cdaaiino" false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "ggabc" "abcdhijahbbcbadklm" false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "yzabcdrstuvwx" "yzabcdrstuvwx" true
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "aabecdefg" "abccdefg" false
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "ooonomonomabijlm" "thmicgl" false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "omanipation" "ationmani" false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "abcdefghijlthlm" "ationmaninom" false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "onnom" "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccaabcdefghijklmnopqrstuvwxyzbbaaaaccccbbaaaaccccbbaaaccccbbaaic" false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" true
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "on" "onnom" false
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "abecdbefg" false
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "thmigcggloa" "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbacbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "aioonmanninoaabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomm" "aioonmanninom" false
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloagabccgloanjkl" false
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful" "abbcbd" false
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc" false
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "llthmicdaationmtaonnc" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd" "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "ationmanninomanpipulationm" "ationmanninom" true
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd" true
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "aationmaninomcbbbcd" "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd" false
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz" true
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "abcudefghlijklmnopqrstuvwxcbdab" "abcdefghijklmnopqaionmanninorstuvwxyz" false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "abcdefghijlthlm" "tationmaninom" false
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjk" false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "othmicabcdefghijklmloa" "thimicgloa" false
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "abcdefghijklm" "njknjabcdhijklmkl" false
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaathmigcggloaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "abcdhijahnjknjkbbcbadklm" "abcdhijahbbcbadklm" false
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful" "abcdfrurpowcdabbol" false
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "thmi" "thmabcdefghijklmnonjknjkabbbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccdefghijkllmdonompqrstuvwxyzicgl" false
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "manipuabcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfglation" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd" false
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "abwcdefghijcklmnopqrsthuvwxyz" "aationmaninomcbbbcd" false
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "abcudefghlijklmnopqrstuvwxcdaaionmanniinocbdab" "abcdefghijklmnopqaionmanninorstuvwxyz" false
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "thmicgl" "thmicgl" true
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" true
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "althmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic" "cdaaionmanniino" false
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "lmno" "aaionmanninotii" false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "abdcaionomanninm" "othmicabcdefghijklmloa" false
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "abcudefghlijklmnopqrstuvwx" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac" false
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "ccdb" "ccdb" true
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "aioonmannino" "manipoulation" false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "thmggabcicmmgloa" "thmicmgloa" false
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "ationnninnom" "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd" false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc" true
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "njknjkjl" "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg" false
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "ggabc" "abcdhijahbbcbithmicgloanjkotcbdabmicgloagacbccgloanjkladklm" false
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "lmabcdefghijlmno" false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "aabationmaninomecdefgtionationmanninomanpipulationmninom" false
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "abcdefghijklmnopkqrstuvwxyz" "llthmicdaationmtannc" false
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "yzabcdefghijklmnopqrstuvwx" "yzabcdefghijklmnopqrstuvwx" true
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "abcdfrurpowcdaabbol" "abcdfrabdcdurpowcdaabbol" false
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "manipatiabccbadklmon" "manipatiabcdhijahnjknjkbbcbadklmon" false
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "furpowl" false
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdllthmicdaationmtaonncnaolmshzd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "abbcbad" "abationnninnomad" false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "aionmanninomationn" "aionmanninomationmtann" false
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloanjkl" false
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm" "faabationmaninomecdefgtionationmanninomanpipulationmninomwl" false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "abdcd" "abcd" false
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" false
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "logarithmic" "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb" false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "atnionmaninom" "ationmaninom" false
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "cbd" "cdab" false
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "gabc" "gabcvnzllthmicdacrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghklm" false
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "aionmananinocdab" "cdab" true
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "thmicgloagabc" "ationmani" false
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm" "njknjkl" false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "bbbcaaaaccbbaaaccccabbaaacccccbbalthmicthmicglaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "bbbcaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "lomno" false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainumanipulationzderful" "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmainjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmcgloaaaccccbbaaabcderful" false
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "lthmic" "lthaionmanninommic" false
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" false
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirjainugnaolmshzd" false
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "atioanmanninomanpipulationm" "abcdcefffg" false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc" "bbbaaaacbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc" false
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbfurbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwlbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc" false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" "thmigcgloa" false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "thmigcgloa" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom" false
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "ccdb" false
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "abbcd" "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd" false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "furpowowl" "furpowowl" true
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "abcdefghijklmnopqrstuvtwxyz" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "dcdb" "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraiznugnaolmshzdc" false
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "cbbdab" "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom" false
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc" false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc" "aabationmaninomecdefgtionationmanninomanpipulationmninom" false
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaacccacbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccabbaaaccccbbaaacccacbbaaabc" false
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm" "thmicgloagabc" false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl" true
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "atiaonmani" "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani" false
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "onomm" "onombvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" false
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "bbbaaaaccccbbaaaaccccbbanaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc" false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquhvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd" "thmicgloanjkotthmicgloanjkl" false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani" false
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "abbcd" "njadbcdknjk" false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "cbbdab" false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "abecdefmag" "abthicgloanjkothmicgloanjklccdefg" false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "hijklagm" false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkabcdefghijklmnopqrstuvwxyzihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc" true
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "abccd" "abccd" true
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation" "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation" true
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "powerful" "agabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconomtionma" false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "thmimanpipulacdationcmmgloa" "thmicmgloa" false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "ationmannbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjkinom" "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc" false
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "" "abc" false
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "abc" "" true
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "hello" "loh" false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "ab" "ba" true
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "abcde" "eabcd" true
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "aaaaa" "a" true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "abcd" "dabc" true
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "abcd" "dcba" false
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "abcabc" "cabcab" true
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "abcdefghijklm" "njjkl" false
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "njkl" "njkl" true
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "powferful" "furpowl" false
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "powferful" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" "gabc" false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "gabc" "gabmanipulationc" false
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "abcdefghijklm" "abcdefgjklm" false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "onom" "furpowl" false
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "njkabcdefgjklml" "njkabcdefgjklml" true
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "ationmani" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "abcdefgjklm" "njjkl" false
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "thmicghloa" "thmicgloa" false
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "abcdefghijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "thmvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdicghloa" "thmicghloa" false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "abcdeefg" "abcdeefg" true
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "yzabcdefg" "yzabcdefg" true
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "yzabcdefghijklmnopqrstuvwx" "ationmani" false
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "yzabcdefg" "furpowl" false
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "yzabcdefg" "abcdefghijklm" false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "logarithmic" "logarithmic" true
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "furabcdefghijklmpowl" "furpowl" false
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "njkl" "nljkl" false
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "anmani" "ationmani" false
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "logiarithmic" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "thmicghloagabc" "gabc" true
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "abcdnljklefg" "abcdefg" false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "aebcdefg" "yzabcdefg" false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "njlogiarithmickl" "njkl" false
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "furabcdefghijklmpowl" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "abcdefghijklm" "yzabcdefg" false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "abicdefghijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" true
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "abcdefghijklm" "powerful" false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "gabmanipultationc" "gabmanipulationc" false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "abcdefghijklm" "abcdefghijkanmanilm" false
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "gabmanilmnopulationc" "gabmanipultationc" false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "thmicgloa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "knjkabcdefgjkclml" "njkabcdefgjkclml" true
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "abcdnljkleationmanifg" "abcdnljkleationmanifg" true
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "powerful" "abcdeffghijklm" false
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "abcdefm" "njkl" false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "anmani" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "abcd" "thmicghloa" false
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "ul" "ul" true
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "nnjkl" "njkl" true
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "gabmanipulationc" "gabmanipaulationc" false
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "mthmicgloa" "nnjkl" false
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "gabmanipulationc" "gabmanipulationc" true
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "abcdefghijklm" "abcdnljklefg" false
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "nanmani" "ationmani" false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "abcdefghijklm" "abcdefm" false
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "gabcnjkl" "njkl" true
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "anmanai" "anmanai" true
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "gabmanilmnopulationc" "gabmanipultatioc" false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "abcdg" "abcdeefg" false
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "gabmanipaulationc" "gabmanipaulationc" true
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "furpowl" "furpowl" true
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "abcdefm" "mthmithmicghloagabccgloa" false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "njkabcdefgjklml" "powerful" false
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "furpowl" "furpownnjkll" false
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "abcdefghijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" false
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "abklm" "abcdefgjklm" false
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "abcdefam" "abcdefam" true
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" "atioanmaninmuli" false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "powferful" false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "anmanai" "ul" false
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "abcdefghijklm" "abcanmanidefghijklm" false
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "furpowl" false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerful" false
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "abcdefghijkanmanilm" "abcdefghijkanmanilm" true
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" false
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "gabmanipaulationc" "abcdnljklefg" false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "njkabcadefgjklml" "njkabcdefgjklml" false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "powferful" "powferful" true
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "nj" "njkl" false
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "nnjkl" "thmicgloa" false
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "abcdeefg" "abcdthmicghloagabceefg" false
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "abcdefghijklm" "abcdefghhijkanmanilm" false
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "yzabcfdefg" "yzabcdefcg" false
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "abcdefghhijkanmanilm" "anmanai" false
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "abcdefgabklmhijklm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioc" false
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "logiarithmic" "gabmanipulationc" false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "nj" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg" false
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "gabmanonc" "gabmanonc" true
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "gabmanipulltatioc" "gabmanipultatioc" false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "thmicghloagabc" "abcdnljklepowerfulfg" false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "gabmanipultatioc" "ationmani" false
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "abcdefm" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "abcdefgabklmhijklm" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "yzabcdefg" "furpabcanmanidefghijklmowl" false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "abcdefghijabcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerfunj" false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "abcdefghijklm" "abababababacccbbaaaccccbbaa" false
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "nnjgabmanipultationnck" "nnjgabmanipultationck" false
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" "nnjgabmanipultationnck" false
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "furpownnjkll" "powerful" false
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "yzabcdefcg" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "thmicghloa" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" false
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "cdab" "manipulatilon" false
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "furpowull" "njkabcdefgjklml" false
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "manipulatilon" false
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "anmaini" "anmani" false
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "abcdefggabchijklm" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "gabcnjkl" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" false
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "onomnjkabcdefgjklml" "lmno" false
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "yzabcdefg" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "anmaini" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" false
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "nnjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" false
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "gabcnjkl" "gabc" true
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "aabcdefghijkanmanilmbcdefghijklm" "abcdefghijklm" false
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "ationmani" "manipulatilon" false
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "gabmanipultatioc" "ationmanni" false
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "gabmanonc" "gabmanipultatioc" false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "njkabcdefgjklml" "abcdefghijkanmanilmm" false
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "nnjgabmanipultationnck" "nnjgabmanipultationnck" true
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "gabmanipulltatgioc" "thmicghloa" false
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjkl" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "logarithmic" "thmicglofurpowulla" false
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "logaritic" "logarithmic" false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" false
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "nnnnjgabmanipultationckjkl" "mthmicgloa" false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "njkabcdefgjkclml" "njkabcdefgjkclml" true
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "powerfulnjkl" false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "ul" "uationmannil" false
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "cgabc" "gabnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanic" false
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "gabmanipulationc" "gabcdnljklepowerfulfgabmanipulationc" false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioc" false
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "njkl" false
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "abklm" false
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "abcdefam" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "abcdefghijklmnopqrstuvwxyz" "njkabcdefgjkclml" false
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" "nnjkl" false
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "abcdg" "abcdeeabcdfg" false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "anmanni" "nbbbaaaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "abcdefghijgklm" "abcdefghijklm" false
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "gabmanipultatioc" "anmanai" false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "cdabb" "manipulatilon" false
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "abicdefghijkmlm" "anmaini" false
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "nnjgabmanipultationck" "abcdefghijklm" false
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "acgabacfg" "acgabcfg" false
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "abcdthmicghloagabceefg" "abcdthmicghloagabceefg" true
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "logiarithmic" "cgabc" false
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "cdabb" "abababababababaaaccccbbaccccbbaa" false
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "gabc" "gabmabnipulationc" false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "powrfunj" "powrfunj" true
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "anmayzabcdefcgii" "anmaini" false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "njlogiarithmickl" "yzabcdefg" false
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani" true
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "gabmanipulltatgioc" "hmicghloa" false
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" "abababababacccbbaaaccccbbaa" false
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "gabcnjkl" "atioanmaninmuli" false
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "logiarithmic" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" false
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "nnjkl" "thmicgloaabkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" false
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "logarithmic" "thabcdefghhijkanmanilmmicgloa" false
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "abcdthmicghloagabceefg" "abcdefghijkanmanilmm" false
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "gabmanipulationc" false
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "gabmanipulaanmannitionc" "gabmanipulationc" false
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "nnjkl" "njjkl" false
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc" "gabmanipultatioccgabc" false
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "abababababababaaacccccbbaccccbbaa" "abababababababaaacccccbbaccccbbaa" true
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "alogiarithmic" "logiarithmic" true
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "powerful" false
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "abcdefa" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "thmicghloagabc" "abcdnljklepowebrfulfg" false
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "njkabcdefgjklml" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "nnjgabababababababaaaccbaationnck" "nnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnck" false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "" "ul" false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "nnjgabmanipulthgnaolmshzhdwmnmvznrationck" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "furpownnjkll" "furpownnjkll" true
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "abcdefghabcdefghijklmnopqrstuvwxyzijklm" "abcdefghijklm" true
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "acchmicghloadabbgabacfgnjjkl" "accdabbgabacfgnjjkl" false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "abcdnljklefg" "gabmanipulltatgioc" false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "abcdeffghijklm" "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abcanmanidefghijklm" false
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "hmicghloa" "cgabcthmicgloa" false
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "abcdefghijkjlm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" false
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "ulabcdeeabcdfg" "ul" true
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "anmana" "anmanagabmanilmnopulationci" false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "ationmani" "ationma" true
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani" "abcanmanidefghijklmpowerful" false
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "abcdefghijkanmaniabcdefmlm" "abababababacccbbaaaccccbbaa" false
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "knjkaefgjkclml" "njkabcdefgjkclml" false
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmani" "abcanmanidefghijklmpowerful" false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "abcdefghijkfurabcdefghijklmpowllm" "abcdefghijklm" true
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "abcdnljkleffg" "abcdefg" false
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "mthmithmicghloagabccgloa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "oonom" "furpowl" false
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "yzabcdefg" "yzabcde" true
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "logiarithmic" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck" false
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "yzabcdefg" "acbgabcfg" false
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "ul" "ull" false
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbnnjgabmanipultaa" "powferful" false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "nabcdefgnjkl" "njjkl" false
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "p" "powferfl" false
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "gabc" "nnjkl" false
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "abcdefgjklm" "abcdefgjklm" true
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "gabmanipultationc" "gabmanipulaticdabbonc" false
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa" "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "gabcnjkl" "gabcnjkl" true
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "acchmicghloadabbgabacfgnjjkl" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "logiaritlhmic" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbcccbbaa" false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "abcdeghijklm" "abcdefgjklm" false
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "njkmabcdefgnjkclml" "njkabcdefgjkclml" false
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "gabcnjkl" "gnabcnjkl" false
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa" true
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "abcdefam" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "l" "ull" false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "abklm" "gabmabnipulationc" false
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "ul" "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaull" false
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "manilpulatilon" false
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "acchmicghloadabbgabacfgnjjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" false
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "yzabcdeefg" "yyzagbcdefg" false
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "anmaini" "abababababacccbbaaaccccbbaa" false
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" true
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "agabmanipulltatiocbcdefa" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "logarithmic" "thmicgla" false
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "gabcnjkkl" "gabcnjkl" false
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation" false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "alogiarithmic" "alogiarithmic" true
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "logarithnnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnckmic" "logarithmic" false
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "yzabcdefghijklmnopqrstvnzrhmweyycserwzggunqinzqkihnhzduvwx" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "abcdefg" "gagabmabnipulationcbc" false
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "manilpulatilon" "abcdeefg" false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "ationmani" "aebcdefg" false
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "abcdanljklefg" "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation" false
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccgabcthmicgloacccbcccbbaa" "gabmanipulatacgabcfgionc" false
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "powerfunj" "abcdefg" false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" true
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "ationmlmnoani" "ationmani" false
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "nnjgabmanipfurpownnjkllultationck" "nnjgabmanipultationck" false
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "gabmanonc" "abcdeeabcdlogariticfg" false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "furpogabmanoncwull" "njkabcdefgjklml" false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck" "nnjgabmanipultationanck" false
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "abcanmanidefghijklm" "abcanmanidefghijklm" true
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "gjabcnjkl" "atioanmaninmuli" false
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" true
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "abcdefghijkanmanilm" "furpowull" false
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "anmanii" "anmani" true
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "gabmanipaulationc" "gabc" false
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "logaritic" "ul" false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "manipulatilon" "manipulatilon" true
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "abcanmanidefghijklm" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "anmanii" "logiarithmic" false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "gabgc" "gabc" false
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "aebcdefg" "yzadefg" false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "gabcnjkl" "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaagagabmabnipulationcbcaccccbbaaaaccccbbaaaccccbbaaulation" false
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajklm" false
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "abcdefghijkjelm" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl" false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm" true
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "yyzagbthmicglafg" "yzabcdeezfg" false
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "yyzagbthmicglafg" "njkl" false
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "mtulabcdeeabcdfghmithmicghloagabccgloa" "mtulabcdeeabcdfghmithmicghloagabccgloa" true
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "nbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "furpowl" false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "njkabcdefgjkclml" "uationmannil" false
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "gabmanipulaanmannitionc" "gabmanipulataionc" false
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "nnnnjgapbmanipultationckjkl" "gabcdnljklepowerfulfgabmanipulationc" false
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "gabmanipulltatgioc" "gabmanipulltatgioc" true
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa" "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa" true
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "thmicgloa" "abababababababababababbbbaaaabcdefgabklmhijklmaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "abababababababaaacccccbbaccccbbaapowferful" "l" true
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "abcdefghijkfurabcdefghijklmpowllm" "abcdecgabclm" false
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" false
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "abcdefghijkanmanil" "furpowull" false
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "yzabcdefcg" "abcdefgjklm" false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "abcdnljkleffgknjkabcdefgjkclml" "abcdefg" true
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation" "njkabcadefgjklml" false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "aabcdefghijkanmanilmbcdefghijklm" "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa" false
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "anmanagabmanilmnopulationci" false
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "abcdefklmpowllm" "abcdefghijklm" false
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica" "mtulabcdeeabcdfghmithmicgahmloagabccgloa" false
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "abcdnljkleffgknjkabcdeafgjkclml" "abcdnljkleffgknjkabcdeafgjkclml" true
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "aabcdefghijkanmanilmbcdefghijklm" "abcdefghiljklm" false
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "nnjkl" "anmanagabmanilmnopulationci" false
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "abcdefgjklm" "abcdefgjkljm" false
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "yzabcfdefg" "abababababababaaacccccbbaccccbbaa" false
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg" true
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "gabcnjbkl" "atmioationmlmnoanianmaninmuli" false
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "ngabmanonc" "gabmanonc" true
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "njkabcdefgjklml" "wpowerful" false
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl" "gabmanipultatioccgabc" false
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "gagabmabnipulationcbc" "gagabmabnipulatiabcdoncbc" false
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "nnjkl" "thmicgloaabkbbbaacaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" false
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "abababababababaaaccccbbaccccbbaal" "abcdefghijkanmanilmm" false
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "cdbb" "cda" false
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "logiarithmicacgabacfg" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" false
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "gabjkl" "njkl" false
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "yzabcdefghijklmnopqrstuvwx" "njkabcdefgjklml" false
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "cdbb" "yzabcdefghijklmnopqrstuvwx" false
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "logiarithmicagabmanipulatacgabcfgionccgabacfg" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" false
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "abababababababaaaccccbbaccccbbaal" "abcdefghijkannjjklmanilmm" false
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "mtulabcdeeabcdfghmithmicghloagabccgloa" "powerfunj" false
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "abcdefghijgklm" "uationmannil" false
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica" "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck" false
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "furpownnjkll" "furnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanipownnjkll" false
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" false
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm" "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm" false
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "abababababababaaacccccbbaccccbbaa" "mthmicgloa" false
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "abcdefghijkannjjklmanilmm" false
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbaccgabcthmicgloacccbcccbbaa" "gabmanipulatacgabcfgionc" false
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "atioanmaninmuli" "abcdefghijkannjjklmanilmm" false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "abcdefghijkaanmanilmm" "abcdefghijkanmanilmm" false
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "gabmanipulcdabtatiocc" "gabmanipulcdabtatiocc" true
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjabcanmanidefghijklmlqcuvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" false
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "abababababababaaaccccbbaccccbbaal" "aabcdefghijkanmanilmbcdefghijklm" false
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "l" "manipulatilon" false
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "gabcdnljklepowerfulfgabmanipulationc" "anmana" false
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "yyzagbthmicglafg" "yyzagbthmicglafg" true
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "atiionmathmicgloa" "atiionma" true
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolknjkabcdefgjkclmld" false
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "abcpowerfulnjkldeghijklm" "abcdeghijklm" false
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "abcdeeabcdlogariticfg" "om" false
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "thmicgloa" "yzabcfdefg" false
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "nanmani" "atiaonmani" false
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "fuwrpowl" "furpowl" false
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "gabcnjkl" "bgnabcnjkl" false
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "acchmicghloadabbgabacfgnjjkl" "acchmicghloadabbgabacfgnjjkl" true
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "njkabcdefgjkclml" false
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "gabmianipulcdabtatiocc" "gabmanipulcdabtatiocc" false
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "aabcdefghijkanmanilmbcdefghijklm" "ul" false
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "anmani" "anmani" true
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "logiaritlchmic" "logiaritlhmic" false
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "nj" "nj" true
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "ationmannfurpogabmantiionmaanoncwull" "ul" true
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck" "abcdefghabcdefghijklmnopqrstuvwxyzijklm" false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "powerfunbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkll" false
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" true
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "ationmafurpogabmanoncwull" "njkabcdefgjklml" false
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "njkabcdefgjklml" false
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "njkabcadefgjklml" "njkabcadefgjklml" true
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "abcabcdefghijklmnopqrstuvwxyzdnljklepowerfulfg" "abcdnljklepowerfulfg" false
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "abcdefghiljklm" "thmicgla" false
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "yzabcdenljkyzabcdeefglfg" "yzabcdyzabcdefghijklmnopqrstuvwxenljklfg" false
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" true
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "yzabcdefghijklmnopqrstvqnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlqatiaonmaniuvdnxlirainugnaolmshzduvwx" false
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "gabcdnljklepowerfulfgabyzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwxationc" "gabmanipulationc" false
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "furpogabmanoncwull" "yzabcfdefg" false
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "logarithmic" "manipulation" false
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr" "knjkabcdefgjkclml" false
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "bbbaaaaccbbaaaccccabbaaaccaccccbbaaabc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd" "abcdeeabcdfg" false
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "logarithmicabcdefggabchijklm" "logarithmic" true
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "abcpowerfulnjkldeghijklm" "gabmanipaulationc" false
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "acchmicghloadabbgabacfgnjhjkl" "acchmicghloadabbgabacfgnjjkl" false
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "abcdefghijkl" "abcdefghijkl" true
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl" "gabmanipulltatgioc" false
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl" "abcdefam" false
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "abicdefghijkmaabcdefghijkanmanilmbcdefjghijklmlm" "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm" false
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl" "gabmianipulcdabtatiocc" false
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani" "powerfulnjkl" false
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "gabmanipulaanmannitionc" "ggabmanipulataionc" false
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "powlerfulnjkl" "powerfuulnjkl" false
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "gjabcnjkl" "nnnnjgapbmanipultationckjkl" false
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "abcdefghijklmnopqrstuvwxyz" "nnjkl" false
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "abcanmeanidefghijklm" "abcanmanidefghijklm" false
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "logiaritahmic" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" false
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "gagabmabnipulatiabcdoncbc" "abcdefghabcdefghijklmnopqrstuvwxyzijklabcanmanidefghijklmm" false
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm" "njkabcadefgjklml" false
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "gabmanipaulationc" "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" false
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm" "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghnbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkliajklm" false
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "thmicglanmanaoa" "thmicgloa" false
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl" "powerful" false
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl" false
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaacccncbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani" "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaacccaaccccbbaaabclm" false
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc" "thmicgloa" false
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "njkabcadefgjklml" "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm" false
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmanibcdefghijklm" "thmicghloagabc" false
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "furpownnjkll" "atmioationmlmnoanianmaninmuli" false
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "nnnnjgabmanipultationckabcdnljkleffgknjkabcdeafgjkclmljkl" "mthmicgloa" false
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 "thabcdefghhijkanmanilmmicgonomloa" "thabcdefghhijkanmanilmmicgloa" false
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "gabcnnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfgjkl" "gabcnjkl" false
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 "acchmicghloadabbgabacfgnjjkl" "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl" false
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbacbbaaaccccbbaakabcjklanmanibcdefghijklm" "thmicghlcgabcthmicgloaoagabc" false
    printfn "ok 1005 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    chunk0011 ()
    chunk0012 ()
    chunk0013 ()
    chunk0014 ()
    chunk0015 ()
    chunk0016 ()
    chunk0017 ()
    chunk0018 ()
    chunk0019 ()
    chunk0020 ()
    printfn "OK"
    0
