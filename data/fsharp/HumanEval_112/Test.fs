module Test

open System
open Solution

let check (c: int) (s: string) (chars: string) (expected: string * bool) : unit =
    let result = reverseDelete s chars
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 "abcde" "ae" ("bcd", false)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "abcdef" "b" ("acdef", false)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "abcdedcba" "ab" ("cdedc", true)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "dwik" "w" ("dik", false)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "a" "a" ("", true)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "abcdedcba" "" ("abcdedcba", true)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "abcdedcba" "v" ("abcdedcba", true)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "vabba" "v" ("abba", true)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "mamma" "mia" ("", true)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "racecar" "ace" ("rr", true)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "level" "ve" ("ll", true)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "noon" "on" ("", true)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "abcba" "bc" ("aa", true)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "kayak" "ka" ("y", true)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "deified" "de" ("ifi", true)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "radar" "ad" ("rr", true)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "tenet" "ne" ("tt", true)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "reviver" "er" ("viv", true)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "refer" "fe" ("rr", true)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "non" "on" ("", true)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "abcba" "ne" ("abcba", true)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "radar" "a" ("rdr", true)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "vee" "ve" ("", true)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "ave" "ve" ("a", true)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "level" "ave" ("ll", true)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "ve" "ve" ("", true)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "er" "ervee" ("", true)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "bc" "ervee" ("bc", false)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "noon" "ve" ("noon", true)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "ve" "v" ("e", true)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "" "ve" ("", true)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "deified" "ne" ("difid", true)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "WqHkuRXIf" "WqHkuRXIf" ("", true)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "ervee" "vrefere" ("", true)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "vnonrefere" "ve" ("nonrfr", false)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "nooon" "noon" ("", true)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "vrevivere" "ve" ("rir", true)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "racecar" "racecar" ("", true)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "ratcetenetcar" "racetenetcar" ("", true)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "deified" "deifiedracecar" ("", true)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "vnonrefere" "v" ("nonrefere", false)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "er" "e" ("r", true)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "noonoa" "noona" ("", true)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "ve" "WqHkuRXIf" ("ve", false)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "racetenetcar" "racetenetcar" ("", true)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "" "e" ("", true)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "tenet" "tenet" ("", true)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "vreviveere" "vrevivere" ("", true)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "tenet" "radar" ("tenet", true)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "racecar" "deace" ("rr", true)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "refer" "er" ("f", true)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "racecar" "vrevivere" ("acca", true)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "dei" "deified" ("", true)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "re" "rer" ("", true)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "vnonvreviveererefere" "v" ("nonreieererefere", false)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "accce" "acce" ("", true)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "vnoone" "v" ("noone", false)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "deifiedve" "deified" ("v", true)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "noner" "ervee" ("non", true)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "refer" "vfe" ("rr", true)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "refer" "vnonvreviveererefere" ("", true)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "deifeied" "deified" ("", true)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "racet" "racetenetcar" ("", true)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "abcba" "abcba" ("", true)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "radar" "" ("radar", true)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "refer" "refer" ("", true)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "" "" ("", true)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "vnoone" "xUJIA" ("vnoone", false)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "onooon" "nooon" ("", true)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "tdetenet" "tenet" ("d", true)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "ve" "WqHXIf" ("ve", false)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "dveeifieacced" "dveeified" ("acc", false)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "tenetvnonvreviveererefere" "tenet" ("vovrvivrrfr", false)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "dedi" "e" ("ddi", false)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "dedi" "dedi" ("", true)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "r" "reviver" ("", true)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "referr" "refer" ("", true)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "kaonyak" "kayak" ("on", false)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "radarr" "radar" ("", true)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "tdetenet" "ve" ("tdtnt", false)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "reviver" "de" ("rvivr", true)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "radarr" "radarr" ("", true)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "non" "non" ("", true)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "raderveenar" "deifiedracecara" ("vn", false)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "dei" "ne" ("di", false)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "racetenvfeetcar" "racetenettcar" ("vf", false)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "ne" "" ("ne", false)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "avreviveerebcba" "bc" ("avreviveerea", false)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "erve" "ervee" ("", true)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "noxUJIAn" "non" ("xUJIA", false)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "racecar" "ne" ("raccar", true)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "vffe" "vfe" ("", true)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "bc" "bc" ("", true)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "e" "ee" ("", true)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "none" "vfe" ("non", true)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "vnonreeferrer" "v" ("nonreeferrer", false)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "onooon" "onooon" ("", true)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "raderveenar" "raderveenar" ("", true)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "ve" "eve" ("", true)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "nonnon" "nonnon" ("", true)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "raderveenar" "ve" ("radrnar", false)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "vee" "vee" ("", true)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "lelvel" "ave" ("lll", true)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "vededie" "vee" ("ddi", false)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "raceetenvfeetcar" "" ("raceetenvfeetcar", false)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "refer" "fee" ("rr", true)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "acreferrcce" "accce" ("rfrr", false)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "racetenvftcar" "noxUJIAn" ("racetevftcar", false)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "dde" "deified" ("", true)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "racecar" "aei" ("rccr", true)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "kayak" "xyz" ("kaak", true)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "madam" "ab" ("mdm", true)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "rotator" "z" ("rotator", true)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "tattarrattat" "bcdfghjklmnpqvwxyz" ("tattarrattat", true)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "abcedeba" "aceb" ("d", true)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "level" "ev" ("ll", true)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "racecar" "a" ("rcecr", true)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "rotator" "t" ("roaor", true)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "asymmetrical" "lme" ("asytrica", false)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "asymmetr" "asymmetrical" ("", true)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "mmadam" "ab" ("mmdm", false)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "lme" "lme" ("", true)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "aceb" "lme" ("acb", false)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "kayak" "lme" ("kayak", true)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "racecaeir" "racecaeir" ("", true)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "abcedeba" "abcedeba" ("", true)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "t" "t" ("", true)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "xyz" "xyz" ("", true)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "racecar" "raccecar" ("", true)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "racecaeir" "t" ("racecaeir", false)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "kkayk" "xyz" ("kkak", false)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "mmadadm" "mmaadam" ("", true)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "kayakaceb" "abcedeba" ("kyk", true)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "mmadadm" "dmmaadam" ("", true)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "racecaeir" "racmadamecaeir" ("", true)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "lme" "a" ("lme", false)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "mmadadm" "bcdfghjklmnpqvwxyz" ("aa", true)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "rotator" "asymmetr" ("oo", true)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "kayak" "ev" ("kayak", true)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "madam" "aab" ("mdm", true)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "racecaeir" "ev" ("raccair", false)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "mmadaaeim" "dmmaadam" ("ei", false)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "aab" "asymmetrical" ("b", true)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "kayak" "racmadamecaeir" ("kyk", true)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "ammadadm" "mmadadm" ("", true)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "asymmetrical" "lmme" ("asytrica", false)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "kayakasymmetr" "kayak" ("smmetr", false)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "t" "xxyz" ("t", true)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "aei" "mmaadam" ("ei", false)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "bcdfghjklmnpqvqwxyz" "mmadadm" ("bcfghjklnpqvqwxyz", false)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "bcdfghraccecarjklmnpqvkkaykwxyz" "bcdfghjklmnpqvwxyz" ("raeara", false)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "adm" "mmaadam" ("", true)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "madbcdfghraccecarjklmnpqvkkaykwxyzam" "madam" ("bcfghrccecrjklnpqvkkykwxyz", false)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "kaadmyak" "xyz" ("kaadmak", false)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "aceb" "aceb" ("", true)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "rotrator" "rotrator" ("", true)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "bcdfghjklmnpqvwxyz" "ev" ("bcdfghjklmnpqwxyz", false)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "ab" "ab" ("", true)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwxyz" ("", true)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "tattarrattat" "xxyz" ("tattarrattat", true)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "racecar" "" ("racecar", true)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "elevelv" "ev" ("ll", true)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "ev" "ev" ("", true)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "racecaeir" "rotator" ("cecei", false)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "mmaadam" "mdam" ("", true)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "asymmetrical" "bcdfghraccecarjklmnpqvkkaykwxyz" ("sti", false)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "kayakaceb" "" ("kayakaceb", false)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "rotrator" "ab" ("rotrtor", true)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "elevzelv" "emadbcdfghraccecarjklmnpqvkkaykwxyzamv" ("", true)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "racecar" "racecear" ("", true)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "mmaddadm" "mmadadm" ("", true)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "tattarrattat" "mdam" ("tttrrttt", true)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "madbcdfghraccecarjklmnpqvkkaykwxyzam" "maraceceardam" ("bfghjklnpqvkkykwxyz", false)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "madam" "acebb" ("mdm", true)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "bcdfghjklmnpqvqwxyz" "eacebbv" ("dfghjklmnpqqwxyz", false)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "lme" "xyz" ("lme", false)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "tattarrattat" "mddmam" ("tttrrttt", true)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "ammadadme" "ev" ("ammadadm", false)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "t" "xadmxzyz" ("t", true)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "rotator" "racecear" ("otto", true)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "kaadmyak" "kaadmyak" ("", true)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "abcedeba" "a" ("bcedeb", false)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "bcdfqvwxyz" "bcdfghjklmnpqvwxyz" ("", true)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "madam" "elevzelv" ("madam", true)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "abceadmdeba" "abceadmdeba" ("", true)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "mmadadm" "mmadadm" ("", true)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "kayak" "lmxxyz" ("kaak", true)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "abctattarrattatedeba" "abcedeba" ("tttrrttt", true)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "racecaeir" "xadmxzyz" ("rceceir", false)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "kayaak" "lmemmadam" ("kyk", true)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "ammadadm" "madam" ("", true)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "kayakaceb" "mmadadm" ("kykceb", false)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "asymmetrical" "l" ("asymmetrica", false)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "mmadadm" "rotrator" ("mmddm", false)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "bcdfghraccecarjklmmnpqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", true)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "maraceceardam" "racecear" ("mdm", true)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "asymmetrical" "asymmetrical" ("", true)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwxz" ("y", true)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "tattarrattaasymmetricalt" "xxyz" ("tattarrattaasmmetricalt", false)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "xadmxzyz" "lmemmadam" ("xxzyz", false)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "dmmaaeacebbvdam" "mmadaaeim" ("cbbv", false)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "raceccear" "racecear" ("", true)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "raccecar" "a" ("rccecr", false)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "asymmetr" "asymmetr" ("", true)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "aab" "racecarab" ("", true)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "kkayk" "tattarrattat" ("kkyk", false)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "racecaeir" "racmadameceaeir" ("", true)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "kayak" "lmemmadam" ("kyk", true)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "bcdfghraccecakrjklmnpqvkkaykwxyz" "adm" ("bcfghrcceckrjklnpqvkkykwxyz", false)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "elevzelv" "xxyz" ("elevelv", false)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "bcdfghraccecarjklmmnpqvkkaykwxyz" "mdam" ("bcfghrccecrjklnpqvkkykwxyz", false)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "mddmam" "bcdfghjklmnpqasymmetricalvwxyz" ("", true)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "bcdfqvwxyz" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", true)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "teacebbvattarrraattat" "tattarraattat" ("ecebbv", false)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "maraceceardam" "maraceceaarda" ("", true)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "xylmxxyzz" "lme" ("xyxxyzz", false)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "asytr" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("s", true)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "madbcdfghraccecarjklmnpqvkkkaykwxyzam" "madam" ("bcfghrccecrjklnpqvkkkykwxyz", false)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "bcdfghraccecarjklmanpqvkkaykwxyzxyz" "bcdfghraccecarjklmnpqvkkaykwxyzxyz" ("", true)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "racecaeir" "" ("racecaeir", false)
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "asymmetrical" "teacebbvattarrraattat" ("symmil", false)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "xxyz" "abcedeba" ("xxyz", false)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "ammadadm" "maraceceaarda" ("", true)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "racaecaeir" "racmadameceaeir" ("", true)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "asytrmmadam" "ab" ("sytrmmdm", false)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "rotrator" "kayaak" ("rotrtor", true)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "rotrr" "rotraatasymmetrr" ("", true)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "racecear" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", true)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "tattarrakayakasymmetrttat" ("bcdfghcccjlnpqvwxz", false)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "racmadameceaeabcedebair" "racmadameceaeir" ("bb", true)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "tattarrattat" "bcdfghjlmnpqvwxyz" ("tattarrattat", true)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "abcedebaxxyzxadmxzyz" "abcedebaxadmxzyz" ("", true)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "abcedebaxxyzxadmxzyz" "racmadameceaeir" ("bbxxyzxxzyz", false)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "eccecar" "madbcdfghraccecarjklmnpqvkkkaykwxyzam" ("", true)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "asymmetr" "mdam" ("syetr", false)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "lmxxyz" "bcdfghjklmnpqvqwxz" ("y", true)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "t" "tt" ("", true)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "tattarrammaddadmttat" "tattarrattat" ("mmdddm", false)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "asymmetr" "aceb" ("symmtr", false)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "kayakaceb" "abcedceba" ("kyk", true)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "kaadmyak" "madbcdfghraccecarjklmnpqvkkkaykwxyzam" ("", true)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "elevze" "xxyrotator" ("elevze", false)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "xxyz" "ab" ("xxyz", false)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "ammadadm" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", true)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "ledmmaadamvel" "level" ("dmmaadam", false)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "xadmxzyz" "bcdfghraccecarjklmnpqvkkaykwxyzxyz" ("", true)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "rotat" "rotator" ("", true)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "eelevze" "lmemmadam" ("vz", false)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "xadmxzy" "xadmxzyz" ("", true)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "l" "tattarrattat" ("l", true)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "ab" "lme" ("ab", false)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "tattarrattammadadmat" "tattarrattat" ("mmddm", false)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "elevzelv" "elevzelv" ("", true)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "kayakaceb" "mmadmmadadmadm" ("kykceb", false)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "tattarrattat" "abcedeba" ("tttrrttt", true)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "mdam" "t" ("mdam", false)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "eteacebbvattarrraattatv" "eteacebbvattarrradmmaadamattatv" ("", true)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "racmaeteacebbvattarrraattatvdebair" "racmadameceaeabcedebair" ("tvtttttv", false)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "kmmadaaeimk" "xyz" ("kmmadaaeimk", false)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "mmaddadm" "eteacebbvattarrradmmaadamattatv" ("", true)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "lmme" "mamadadm" ("le", false)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "asymttical" "asymttical" ("", true)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "eelevzelv" "eelevzelv" ("", true)
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "racmadameceaeir" "lmemmadam" ("rccir", false)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "racecr" "ammadaadm" ("rcecr", true)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racmadameceaeir" ("btttttsytltb", false)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "kaadmyak" "kaadmak" ("y", true)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "mmadam" "batattarrammaddadmttatb" ("", true)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "mdam" "xxyz" ("mdam", false)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "mmaasymmetrdadkmmadaaeimk" "mmmadadm" ("syetrkeik", false)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "kayamamadadmk" "xyz" ("kaamamadadmk", false)
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "asytrmmadam" "adm" ("sytr", false)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "ammadadm" "tattarrattartbcdfghraccdecarjklmmnpz" ("", true)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "mmaadamm" "mmaadamm" ("", true)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "xxydmmaaeacebbvdamz" "xxyz" ("dmmaaeacebbvdam", false)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "eteacebbvattarrraattatv" "eteacebbvattarrradmmaadamaelevzettatv" ("", true)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "racecea" "racecear" ("", true)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "kkayk" "xyracecarz" ("kkk", true)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "lmem" "lmemmadam" ("", true)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "asytrmmadam" "tattarrammaddadmttat" ("sy", false)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "dmmmmaadamam" "dmmaadam" ("", true)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "racrecaeeir" "racrecaeir" ("", true)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "abcedebaxadmxzyz" "mmaadam" ("bceebxxzyz", false)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "racecarab" "" ("racecarab", false)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "mdam" "ledmmaadamvel" ("", true)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "aceracecarabbb" "acebb" ("rr", true)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "acbcdfghjklmnpqvqwxyzeb" "aceb" ("dfghjklmnpqvqwxyz", false)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "raccecar" "raccecar" ("", true)
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "mdam" "asymttical" ("d", true)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "mmadadm" "lmemmadam" ("", true)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "eteacebbvattarrradmmaadamattatv" "abcedeba" ("tvttrrrmmmtttv", false)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "ace" "asymmetr" ("c", true)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "tattrotrrarrakayakasymmetrttat" ("bcdfghcccjlnpqvwxz", false)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "abceadmdeba" "ev" ("abcadmdba", false)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "" "xxyz" ("", true)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "kaadmak" "raccecar" ("kdmk", false)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "ammadalmxxyz" "abcedceba" ("mmlmxxyz", false)
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "mmadadm" "mmaadadm" ("", true)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "acracecare" "asymmetr" ("ccc", true)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "asymmrical" "lme" ("asyrica", false)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "ammadalmxxyz" "kayakaceb" ("mmdlmxxz", false)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "asymmetrical" "lmee" ("asytrica", false)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "abctattrtrattatedeba" "abcedeba" ("tttrtrttt", true)
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "kayamkamadadmk" "xyz" ("kaamkamadadmk", false)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "abcedebaxxyzxadmxzyz" "tattarraattat" ("bcedebxxyzxdmxzyz", false)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "level" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", true)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "lmee" "lmee" ("", true)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "asytrmmadam" "lmxxyz" ("astrada", false)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "asymmetriabcedebaxxyzxadmxzyzl" "" ("asymmetriabcedebaxxyzxadmxzyzl", false)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "lmee" "xyz" ("lmee", false)
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "asymtr" "mdaxadmxzyzm" ("str", false)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "eelevlevelzelv" "eelevzzelv" ("", true)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "rrotrator" "ammmadaadmmdam" ("rrotrtor", false)
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "ledmmaadamvel" "ll" ("edmmaadamve", false)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "acebb" "kayakattceb" ("", true)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "lmee" "eteacebbvattarrradmmaadamattatv" ("l", true)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "abcedaeba" "tattarrattat" ("bcedeb", false)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "lme" "xxyrotator" ("lme", false)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "bcdfghjklmnpqvwxyz" "lmeeev" ("bcdfghjknpqwxyz", false)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "lmme" "asymtticaldadm" ("e", true)
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "asymdaxadmxzyzmtrmmadam" "asytrmmadam" ("xxzz", false)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "lmme" "abcedeba" ("lmm", false)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "mmadam" "madam" ("", true)
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "acracecare" "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv" ("", true)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "racmmaddadmmadameceaeir" "racmadameceaeir" ("", true)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "levevl" "ledmmaadamvel" ("", true)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "tattrarrattat" "racecea" ("tttttt", true)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "xxx" "xxyz" ("", true)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "tattarrattat" "abcedaeba" ("tttrrttt", true)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "teacebbvattarrraattat" "xyracecarz" ("tbbvttttt", false)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "bcdfghjklmnpqvqwxyz" "bcdfghjklmnpqvqwabxyz" ("", true)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "abceadmacebdeba" "abceadmdeba" ("", true)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "kkaadmyak" "madbcdfghraccecarjklmnpqvkaykwxyzam" ("", true)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "xxyzlmemmadam" "abccedeba" ("xxyzlmmmm", false)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "kayakasymmetr" "a" ("kyksymmetr", false)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "mddmam" "tattarrattat" ("mddmm", false)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv" "acracecare" ("mdbdfghjklmnpqvkkykwlmmxyzmv", false)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "eteacebbvattarrraattabatattarrammaddadmttatbtv" "eteacebbvattarrradmmaadamattatv" ("", true)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "abcezadmdeba" "rotator" ("bcezdmdeb", false)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "lmemmadam" "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" ("", true)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "t" "lmemmadam" ("t", true)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "lme" "ledmmaadamvel" ("", true)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam" "acracecare" ("mdbdfghjklmnpqvkkykwlmmxyzmsytmmdm", false)
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racecea" ("mdmbtttttsymmtiltdbi", false)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "ammadaadm" "rotator" ("mmddm", false)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "mddam" "asymtticaxyzl" ("dd", true)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "lmme" "lme" ("", true)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "asymtdticaldadm" "asyimtticaldadm" ("", true)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "asyimtticaldadm" "asyimtticaldadm" ("", true)
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "lmee" "ledmmaadamvel" ("", true)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "mamadadm" "mmaasymmetrdadkmmadaaeimk" ("", true)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "asymmetriabcedebaxxyzxadmxzyzl" "asymmetriabcedebaxxyzxadmxzyzl" ("", true)
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "racecarab" "racecarab" ("", true)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "ledmmaadamvel" "leve" ("dmmaadam", false)
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "rotator" "rotator" ("", true)
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "rrotrator" "lme" ("rrotrator", false)
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "asyimtticaldadm" "a" ("syimtticlddm", false)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "xxyzlmemmadam" "rotator" ("xxyzlmemmdm", false)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "ma" "madam" ("", true)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "elevze" "xxyraceceartor" ("lvz", false)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "bcdfghjklmnpqvqwxyz" "emamadadmacebbv" ("fghjklnpqqwxyz", false)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "reteacebbvattarrradmmaadamattatvotrator" "rotrator" ("eecebbvdmmdmv", false)
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "abcedaeba" ("mfghrrjklmnpqvkkykwxyzm", false)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "raceckayakaceb" "abcedceba" ("rkyk", false)
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "mmdam" "mdam" ("", true)
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "mamadaeacebbv" "mmaasymmetrdadkmmadaaeimk" ("cbbv", false)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "abcdeba" "abcedeba" ("", true)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "adm" "tattarrammaddadmttat" ("", true)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "lmem" "raceckayakaceb" ("lmm", false)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "xxyraceceartor" ("bdfghjklmmnpqvkkkwz", false)
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "madbcdfghracabcdebaadmcecnarjklmnpqvkaykwxyzam" "madbcdfghracabcdebaadmbcdfghjklmnpqvwxyzcecarjklmnpqvkaykwxyzam" ("", true)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "abcdeba" "racecaeir" ("bdb", true)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "maeccecardmam" "acebb" ("mrdmm", false)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "kaadmyak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", true)
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "asymmetr" "lmxxyz" ("asetr", false)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "ammadalmxxyz" "abcedcracmadameceaeabtattarrattaasymmetricaltcedebaira" ("xxz", false)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam" "mmaadam" ("bcecrceceebtttrrttsyetricltceebir", false)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "mddmamyz" "xyz" ("mddmam", false)
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "tattrarrattat" "xymxxyzz" ("tattrarrattat", false)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "ammadalmxxyz" "ammadalmxxyz" ("", true)
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "asytrmmadam" "asytrmmadam" ("", true)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "madbcdfghraccecarjklmnpqvkkkaykwxyzam" "y" ("madbcdfghraccecarjklmnpqvkkkakwxzam", false)
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "elerotratore" "tattarrattammadadmat" ("eleooe", false)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "racmadameceaeabtattarrattaasymmetricaltcedebair" "racmadameceaeabtattarrattaasymmetricaltcedebair" ("", true)
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "racecar" "asymmrical" ("e", true)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "lme" "xadmxzyz" ("le", false)
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "asymmmetr" "asymmetr" ("", true)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam" "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairasymmetram" ("", true)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "abctattrtrattatedeba" "tt" ("abcarraaedeba", false)
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "bcdfghjklmnpqvqwxyz" "batattarrammaddadmttatb" ("cfghjklnpqvqwxyz", false)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "mddam" "bcdfghjlmnpqvwxyz" ("a", true)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "racecar" "rtattarrattaasymmetricaltacecear" ("", true)
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "tattrarrattat" "racecekayakaceb" ("tttttt", true)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "adm" "tattarrammaddadmtatat" ("", true)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "xylmxxyzz" "lmme" ("xyxxyzz", false)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "ledmmaadamvel" "racecekayakaceb" ("ldmmdmvl", false)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "eelevzzelv" "rtattarrattaasymmetricaltacecear" ("vzzv", true)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "bcdfghraccecarjklmnpqvkkaykwxyzxyz" "dmmaadam" ("bcfghrccecrjklnpqvkkykwxyzxyz", false)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "ammadadm" "maraceceaardra" ("", true)
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "kaadmak" ("bcfghrccecrjlnpqvywxyzbceeb", false)
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "eelevlevelzelv" "racecr" ("lvlvlzlv", false)
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "mmadmmadadmadm" "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" ("", true)
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "ll" "ev" ("ll", true)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "teacebbvattarrraattat" "elevze" ("tacbbattarrraattat", false)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "rrotrator" "rrotrator" ("", true)
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "ll" "vev" ("ll", true)
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "emamadadmacebbv" "elelvze" ("mamadadmacbb", false)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "kkaadmyak" "xyz" ("kkaadmak", false)
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "tattarrattaasymmetricalt" "tattarrattaasymmetricalt" ("", true)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "lmacebraccecarbe" "lme" ("acbracccarb", false)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "mmlme" "mlme" ("", true)
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "rotrr" "aa" ("rotrr", false)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "kaayakasymmetr" "kayakasymmetr" ("", true)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "xylmxxyzzz" "xylmxxyzz" ("", true)
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "kkakyk" "kkayk" ("", true)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "abcezadmdeba" "adm" ("bcezeb", false)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "ma" "lmxxyz" ("a", true)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "eteacebbvattarrraattatv" "eteacebbvattarrmaadamattatv" ("", true)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "bcdfghjklmnpqvqwxz" "bcdfghjklmnpqvqwxyz" ("", true)
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "ical" "asymmettrical" ("", true)
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "kayakattceb" "acebbb" ("kyktt", false)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "asymtdticaldadm" "rotat" ("symdiclddm", false)
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "arelerotratoresymmetr" "asymmetr" ("loo", false)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "ev" "evlmacebraccecarbe" ("", true)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" "aa" ("tttrrttrtbcdfghrccecrjklmmnpqvkkykwxyz", false)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "abcedeceba" "abcedceba" ("", true)
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "rotatr" "rotar" ("", true)
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "mmaddadm" "abcezadmdeba" ("", true)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "lmee" "raceecarab" ("lm", false)
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "kkaykmddmam" "eabcedcebav" ("kkykmmm", false)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "bcdfghraccecarjklmnpaqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", true)
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "t" "" ("t", true)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "asymtdticaldadm" "asymtdtticaldadm" ("", true)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "lmmlmeme" "lme" ("", true)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "rotraatasymmetrr" "abcedcracmadamece" ("ottsyt", false)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "tattkaayakasymmetrarrattat" "abcedeba" ("tttkyksymmtrrrttt", false)
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "kayakasymmetr" "kayaammadadmk" ("setr", false)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "kkaakdmyak" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", true)
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" "abcedebaxxyzxadmxzyz" ("fghrrjklnpqvkkkw", false)
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "teacebbvattarrraattat" "teacebbvattarrraattat" ("", true)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "eteacebbvattarrraattatv" "eteacebbvkaadmyakattarrradmmaadamv" ("", true)
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "abdcedeba" "abcedeba" ("", true)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "lmeacebe" "asymmetrical" ("b", true)
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "asymmetr" "asymmetrtattarrattaasymmetricaltacecearriabcedebaxxyzxadmxzyzl" ("", true)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "kaadmadmyak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", true)
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "t" "xxxyz" ("t", true)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "mddmam" "atattarrattat" ("mddmm", false)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "raacecar" "racecar" ("", true)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "abcedceba" "abcedceba" ("", true)
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "kaadmadmyak" "asymmetr" ("kddk", true)
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "dmmaaelerotratoreadam" "dmmaaelerotratoreadam" ("", true)
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "abcedeba" "rrotratracecarabor" ("d", true)
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "raccecar" "bcdfghraccecarjklmmnpqvkkaykwx" ("", true)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "mrrotratormaadam" "lmxxyz" ("rrotratoraada", false)
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "raceckayakaceb" "asymdaxadmxzyzmtrmmadam" ("ceckkceb", false)
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk" ("", true)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "elerotratore" "abcedebaxadmxzyz" ("lrotrtor", false)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "mmaddadm" "xyz" ("mmaddadm", false)
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "racecaeir" "ttemadbcdfghraccecarjklmnpqvkkaykwlmmexyzv" ("i", true)
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "tattarraattat" "tattarraattat" ("", true)
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "aa" "lmmlmeme" ("aa", true)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "racracecrecaeir" "lmeeev" ("racraccrcair", false)
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "kaadkmyak" "rotalmeetxyz" ("kdkk", false)
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "raceckayakaceb" "eteacebbvkaadmyakattarrradmmaadamv" ("", true)
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" "kkaykmddmam" ("bcfghrccecrjlnpqvwxzbceeb", false)
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "z" "racmadameceaeir" ("z", true)
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "madbcdfghraccecarjm" "kaaadmyak" ("bcfghrccecrj", false)
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "mmlmtattaammadadmrrattate" "mmlmtattarrattate" ("dd", true)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "madbcdfghraccecarjklmasymmetricalnpqvkkaykwxyzam" "madbcdfghraccecarjklmnpqvkkaykwxyzam" ("sti", false)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "maraceceardam" "mmlme" ("araccarda", false)
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "ammdadadm" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", true)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "mddraceceaam" "asymtticaxyzl" ("ddree", false)
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "dmmaadam" "mmadam" ("", true)
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "asymdaxadmxzyzmtrmmadam" "abcezadmdeba" ("syxxytr", false)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "kayaameteacebbvattarrmaadamattatvmadadmk" "kayaammadadmk" ("etecebbvttrrtttv", false)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "racecear" "racece" ("", true)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "racmadamecaeir" "bcdfghraccecarjklmmnpqvkkaykwxyz" ("i", true)
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "xyz" "yxyz" ("", true)
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "tattarratttat" "xymxxyzz" ("tattarratttat", false)
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "maceddam" "raacecar" ("mddm", true)
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "aacbebbb" "acebbb" ("", true)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "mmlmtattaammadadmrrattate" "lmxxyz" ("tattaaadadrrattate", false)
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "t" "racrecaeeir" ("t", true)
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "raacecar" "ammadalmxxyz" ("rcecr", true)
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "tattararattammadadmat" "elerotratore" ("mmddm", false)
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "tattrotrrarrakayakasymmetrttat" "tattarrammaddadmttat" ("okyksye", false)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "teacebbvattarrraattat" "taraceckayakacebttarraattat" ("v", true)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "kayak" "elevelv" ("kayak", true)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "racmadameceaeir" "mmaadamm" ("rceceeir", false)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "mdm" "mdm" ("", true)
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "racmmaddadmmadameceaeir" "abcedceba" ("rmmmmmir", false)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "asytrmlevelmadam" "adm" ("sytrlevel", false)
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "abcattateba" "abceadmdtattarraattateba" ("", true)
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "eelevlevelzzeelv" "eelevlevelzeelv" ("", true)
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "emadbcdfdghracczecarjklmnpqvkkaykwlmmexyzamv" "acracecare" ("mdbdfdghzjklmnpqvkkykwlmmxyzmv", false)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "asymmetriabcedebaxxyzxadmxzyzl" "ev" ("asymmtriabcdbaxxyzxadmxzyzl", false)
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "bcdfghjlmnpqvwxyz" "abcdeba" ("fghjlmnpqvwxyz", false)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "asymmetriabcedebaxxyzxadmxzyzl" "acracecareev" ("symmtibdbxxyzxdmxzyzl", false)
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "abceadmdebbcdfghjklmnpqvwxyza" "abceadmdeba" ("fghjklnpqvwxyz", false)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam" "bcdfghjklmnpqvwxyz" ("earaearaeaastraa", false)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "ammadayz" "ammadalmxxyz" ("", true)
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "bcdfdqvwxyz" "bcdfqvwxeccecaryz" ("", true)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "atattarrattat" "mmaddadm" ("tttrrttt", true)
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "racmadamecaeir" "bcdfghraccecarjklmmnpqvkkaytattarrakayakasymmetrttatkwxyz" ("i", true)
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "tt" "racrecaeeir" ("tt", true)
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "kayakaaceb" "kayakaaceb" ("", true)
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "rrotrator" "ma" ("rrotrtor", false)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "bcdfghfjklmnpqvqwabxyz" "bcdfghjklmnpqvqwxyz" ("a", true)
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "eteacebbvattdmmaadamattatvkaadmyaceak" "eteacebbvattarrradmmaadamattatvkaadmyaceak" ("", true)
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "kayaracecarameteacebbvattarrmaadamattatvmadadmk" "kayaammadadmk" ("rcecretecebbvttrrtttv", false)
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "lmbcdfghraccecakrjklmnpqvkkaykwxyze" "asymmetrical" ("bdfghkjknpqvkkkwxz", false)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "y" "aab" ("y", true)
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "lmeeev" "lmeeev" ("", true)
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "abceadmdebaaba" "ev" ("abcadmdbaaba", false)
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "raabcedebaxxyzxadmxzyzcecaeir" "racecaeir" ("bdbxxyzxdmxzyz", false)
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "racracecrecaeir" "bcdfgasymtticaldadmhjklmnpqvwxyz" ("rrereer", false)
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "asymtticaldadm" "raceccear" ("symttilddm", false)
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "mmaadam" "mmaadaam" ("", true)
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "bcdfghraccecakrjklmnpqvkkaykwxyz" "admxymxxyzz" ("bcfghrcceckrjklnpqvkkkw", false)
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "tattarraattat" "lme" ("tattarraattat", false)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "abcezadmdeba" "l" ("abcezadmdeba", false)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "mddam" "mddam" ("", true)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "bcdfghraccecarjklmnpqvkkaykwxrotatoryz" "xxyraceceartor" ("bdfghjklmnpqvkkkwz", false)
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "tattarrammaddadmtatat" "dmmaadam" ("tttrrttt", true)
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "maraceceardam" "maracecekayaracecarameteacebbvattarrmaadamattatvmadadmkaarda" ("", true)
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "pqvkkaykwxyz" "bcdfghraccecarjklmnpqvkkaykwxyz" ("", true)
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "abcedebaxxyzxadmxzyz" "tattarraatatat" ("bcedebxxyzxdmxzyz", false)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "ba" "mmadadm" ("b", true)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "kaayakasymmetr" "" ("kaayakasymmetr", false)
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "asymmettricammadalmxxyzal" "abcedebaxadmxzyz" ("sttrill", false)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "reaeir" "lmemmadam" ("rir", true)
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "asymdaxadmxzyzmtrmmadam" "aab" ("symdxdmxzyzmtrmmdm", false)
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "racceecar" "bcdfghracceckwx" ("", true)
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "mdam" "tattarrattat" ("mdm", true)
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "eteacebbvattarrradmmaadamattatv" "dabcedeba" ("tvttrrrmmmtttv", false)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "bcdfghjklmnpqvqwxyz" "tattarrakayakasymmetrttat" ("bcdfghjlnpqvqwxz", false)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "asymemexxydmmaaeacebbvdamzr" "asymmetr" ("xxdcbbvdz", false)
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar" "rtattarrattaasymmetricaltar" ("dbdfghjknpqvkkkwxzbdbk", false)
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "" "xadmxzyz" ("", true)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "kaadmak" "kaaadmak" ("", true)
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "xabcattatebayz" "xyz" ("abcattateba", false)
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "aracecaraba" "aa" ("rcecrb", false)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "maraceceaardra" "maraceceaardra" ("", true)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "mmadim" "dmmaaeacebbvdam" ("i", true)
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "mmadadm" "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba" ("", true)
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "mmaadaam" "bcdfghfjklmnpqvqwabxyz" ("", true)
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "bcdfghraccecarjklmnpqvkkaykwxyzxyz" "dmmmaadam" ("bcfghrccecrjklnpqvkkykwxyzxyz", false)
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "kayamamadadmk" "kayakaceb" ("mmddm", false)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair" "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair" ("", true)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "tattrarrattat" "racecmaeccecardmam" ("tttttt", true)
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "ledmmaadamvebcdfqvwxeccecaryzl" "xadmxzyz" ("levebcfqvweccecrl", false)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "abceadmdebbcdfghjklmnpqhvwxyza" "abceadmdeba" ("fghjklnpqhvwxyz", false)
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "bcdfghfjklmnpqvqwabxyz" "bcdfghjklmnpqvvqwxyz" ("a", true)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "mmaadaam" "bcdfghklmnpqvqwabxyz" ("", true)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "reacecaeir" "" ("reacecaeir", false)
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "acbcdfghjklmnpqvqwxyzeb" "dmmaadam" ("cbcfghjklnpqvqwxyzeb", false)
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "racecara" "racecarab" ("", true)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "lmeeev" "eelevlevelzeelv" ("m", true)
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "lmmemmadam" "lmemmadam" ("", true)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "mmle" "mmlme" ("", true)
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "asymmrical" "asymmrical" ("", true)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "kayaameteeacebbvattarrmaadamattatvmadadmk" "reaeir" ("kymtcbbvttmdmtttvmddmk", false)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "emamadadmacebbv" "reaeirmmaddadm" ("cbbv", false)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "asyimtticasymemexxydmmaaeacebbvdamzr" "asyimtticaldadm" ("eexxeebbvzr", false)
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "admm" "tattarrammaddadmttat" ("", true)
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "tattarrattartbcdfghraccekayakattcebcarjklmmnpqvkkaykwxyz" "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz" ("", true)
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "asymmrical" "rtattarrattaasymmetricaltacemaceddamcear" ("", true)
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "kyak" "llme" ("kyak", false)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "mdam" "ll" ("mdam", false)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "lmemmamadam" "lmemmadam" ("", true)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "abcedebaxxyzxadmxzyz" "tattarraatata" ("bcedebxxyzxdmxzyz", false)
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "abceadmdtattarraattateba" "asymmrical" ("beddtttttteb", false)
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "mrotararaceceardam" "maraceceardam" ("ot", false)
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "asytrmmadam" "atattarrattat" ("symmdm", false)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "racceecar" "racecear" ("", true)
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "ammadamlmxz" "ammadalmxz" ("", true)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "tattarraattat" "lm" ("tattarraattat", false)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "asymtdticaldadm" "kmmadaaeimmk" ("syttcl", false)
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "asymdaxadmxzyzmtrmmadaeteacebbvattdmmaadamattatvkaadmyaceak" "asymdaxadmxzyzmtrmmadam" ("eecebbvvkcek", false)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "elevzvelv" "elevzvelv" ("", true)
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "racmadamecaeir" "racmadamecaeir" ("", true)
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "lmme" "asymttticaldadm" ("e", true)
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "abcedebaxadmlmeacebeyzxadmxzyz" "abcedebaxxyzxadmxzyz" ("l", true)
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "el" "elevzelv" ("", true)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "xxyrotator" "xxyrotator" ("", true)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "abcedeba" "akaaadmyakceb" ("", true)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "racmmaddadmmadameceaeirtattarraattat" "teacebbvattarrraattat" ("mmdddmmdmi", false)
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "asymttticaldadm" "racrecaeir" ("symtttlddm", false)
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "asymtdtticaldadm" "asymtdtticaldadm" ("", true)
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "lme" "abcedcracmadamece" ("l", true)
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" "abcedebaxxyzxbbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz" ("", true)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "mdamyz" "abcedeba" ("mmyz", false)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "axymxxyzzsymdaxadmxzyzmtrmmadam" "asymdaxadmxzymzmtrmmadam" ("", true)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "tearcebbvattarrraattat" "teacebbvattarrraattat" ("", true)
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "abcedexbaxxyzxadmxzyz" "tattarasymtticaldadmata" ("beexbxxzxxzz", false)
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "asymmrical" "mmlmtattaammadadmrrattate" ("syic", false)
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "mdamm" "mdam" ("", true)
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "ammdadadm" "tattarrattartbcdqvkkaykwxyz" ("mmm", true)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "rrokaayakasymmetrtor" "aeai" ("rrokyksymmtrtor", false)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "abcezadmdeba" "abcezadmdeba" ("", true)
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "asymmettrical" "mmaadam" ("syettricl", false)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "mledmmaadamvebcdfqvwxeccecaryzleardam" "mledmmaadamvebcdfqvwxeccecaryzleardam" ("", true)
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "kkaykmddmam" "rotrator" ("kkykmddmm", false)
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "bcdfghjklmnpqvqwxasymmricalyz" "eacebbv" ("dfghjklmnpqqwxsymmrilyz", false)
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "racceecar" "bcdfghrakcceckwx" ("", true)
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "mledmmaadamvebcdfqvwxeccecaryzleardam" "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar" ("", true)
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "kayakackaayakasymmetreb" "abcedceba" ("kykkyksymmtr", false)
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "reaeirmmaddadm" "reaeirmmaddadm" ("", true)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "tattarrakayakasymmetrttat" "tattarrakayakasymmetrttat" ("", true)
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "elevlv" "elevlv" ("", true)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "tattarraaattat" "acracecareev" ("tttttt", true)
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "raceecarab" "raceecarab" ("", true)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "xadmxzyz" "kaaadmyak" ("xxzz", false)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "abcdebea" "madbcdfghraccecarjklmnpqvkaykwxyzam" ("", true)
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "racceecar" "asymmetr" ("ccc", true)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "asymttticttaldadm" "asymttticttaldadm" ("", true)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "abc" "" ("abc", false)
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "abc" "abc" ("", true)
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "aaaaaaaaaa" "b" ("aaaaaaaaaa", true)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "abcde" "fghij" ("abcde", false)
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "abcb" "b" ("ac", false)
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "abcdcba" "ac" ("bdb", true)
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "aasymmetrical" "asymmetrical" ("", true)
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "racecar" "aa" ("rcecr", true)
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "madaam" "ab" ("mdm", true)
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "asymmetrical" "asymmetical" ("r", true)
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "bcdfghjklmnpqvwxyz" "bcdfghjklmnpqvwxyz" ("", true)
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "asymmetical" "asymmetrical" ("", true)
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "racecar" "eaei" ("rccr", true)
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "asymmeetrical" "asymmetical" ("r", true)
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "aasymmetrical" "lasymmetrical" ("", true)
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "asymrical" "asymmetical" ("r", true)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "abcedeba" "xyz" ("abcedeba", false)
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "ba" "xyz" ("ba", false)
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "aasymmetacebcal" "lasymmetrical" ("b", true)
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "aei" "aei" ("", true)
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "level" "level" ("", true)
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "asymriical" "asymrical" ("", true)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "aasyammetrical" "aasyammetrical" ("", true)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "tattarrattat" "asymriical" ("tttttt", true)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "eaei" "aasyamcal" ("eei", false)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "aei" "aasymmetacebcal" ("i", true)
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "a" "bcdfghjklmnpqvwxyz" ("a", true)
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "madaamasymmetical" "ab" ("mdmsymmeticl", false)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "basymmetrbicala" "ba" ("symmetricl", false)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "abcedeba" "aceeb" ("d", true)
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "tricaasymmeticall" "asymmetrical" ("", true)
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "z" "or" ("z", true)
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "tricaatsymmeticall" "asymmetrical" ("", true)
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "xyyz" "xyz" ("", true)
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "abcedeba" "xy" ("abcedeba", false)
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "mamdam" "abracecar" ("mmdm", false)
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "level" "tattarrattatev" ("ll", true)
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "aceb" "z" ("aceb", false)
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "mamadam" "abracecar" ("mmdm", false)
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "tricaatsymmeteicall" "tricaatsymmeticall" ("", true)
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "aei" "tatxyyzatev" ("i", true)
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "asymmeetricalkayak" "xyz" ("asmmeetricalkaak", false)
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "bcdfghjklwxyz" "ab" ("cdfghjklwxyz", false)
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "mamadaam" "abracecar" ("mmdm", false)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "mamad" "abracaecar" ("mmd", false)
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "aasymmetrical" "mamadam" ("syetricl", false)
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "asymmeetrtattarrattaticalkayak" "asymmeetricalkayak" ("", true)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "ba" "level" ("ba", false)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "tatxyyzatev" "xyz" ("tatatev", false)
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "aseaeiymrical" "madaamasymmetical" ("r", true)
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "xlmeyz" "xyz" ("lme", false)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "abcedebaba" "xy" ("abcedebaba", false)
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "abracaecar" "abracaecmamadaamar" ("", true)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "xyz" "xyxz" ("", true)
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "asyormmeetricalkayak" "level" ("asyormmtricakayak", false)
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "xbcdfghjklmnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("", true)
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "ev" "tricaatsymmeteicall" ("v", true)
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "asymriical" "level" ("asymriica", false)
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "ror" "level" ("ror", true)
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "bcdfghjklwxyz" "ba" ("cdfghjklwxyz", false)
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "madaamasymmetical" "xlmeyz" ("adaaastica", false)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "aasymmetrical" "tricaatsymmeticall" ("", true)
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "asymmriical" "asymriical" ("", true)
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "t" "aa" ("t", true)
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "tattarrattat" "tattarrattat" ("", true)
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "abrmamadamacecar" "abracecar" ("mmdm", false)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "abmrmamadamacecar" "abracecar" ("mmmdm", false)
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "abcedasymmriicaleba" "asymmeetricalkayak" ("bdb", true)
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "basymmetrbicala" "basymmetrbicala" ("", true)
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "asymriical" "asymriical" ("", true)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "aeai" "aeei" ("", true)
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "aasymmetrical" "aracecar" ("symmtil", false)
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "level" "leevel" ("", true)
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "mamadaaam" "abracecar" ("mmdm", false)
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "xyxz" "asyormmeetricalkayak" ("xxz", false)
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "abracecar" "mamadam" ("brcecr", false)
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "aasymmetrical" "aasymmetrical" ("", true)
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "abasymriical" "mabmrmamadamacecaradam" ("syiil", false)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "arxyzacecacr" "arxyzacecar" ("", true)
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "aasymmetrical" "madaam" ("syetricl", false)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "asymmeetricalkayark" "asymmeetricalkayak" ("", true)
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "abracaecar" "mamad" ("brcecr", false)
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "abmrmamadamacecar" "ab" ("mrmmdmcecr", false)
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "kayak" "kayak" ("", true)
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "abracecar" "abracecar" ("", true)
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "xyxz" "xyz" ("", true)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "asymtmetrical" "caceeb" ("symtmtril", false)
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "caceeb" "bcdfghjklmnpqvwxyz" ("aee", false)
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "aei" "aasymmetacebcaal" ("i", true)
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "abracecar" "abrmamadamacecar" ("", true)
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "asymmetical" "asytrical" ("mme", false)
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "bcdfghjklmnpqvwxyfz" "bcdfghjklmnpqvwxyz" ("", true)
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "aeai" "aasymmetrical" ("", true)
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "mamadaam" "xlmeyz" ("aadaa", true)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "asyormmeetricalkayak" "aasymmetacebcal" ("orrikk", false)
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "asymmeetrical" "mabmrmamadamacecaradam" ("sytil", false)
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "aasymmetacebcaal" "abracecar" ("symmtl", false)
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "arxyzacecacrxy" "arxyzacecacr" ("", true)
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "mabmrmamadamacecaradam" "xyz" ("mabmrmamadamacecaradam", false)
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "xy" "xy" ("", true)
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "level" "ltricaasymmeticalleevel" ("", true)
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "tattarrattat" "level" ("tattarrattat", true)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "aei" "aasymmaeaietacebcaal" ("", true)
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "tatxyyzatev" "aasyamcal" ("ttxztev", false)
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "z" "z" ("", true)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "rmamadamacecar" "abracecar" ("mmdm", false)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "lme" "HM" ("lme", false)
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "caceeb" "t" ("caceeb", false)
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "abcedeba" "xtattarrattat" ("bcedeb", false)
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "abcedeba" "acasymriicaleeb" ("d", true)
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "madaamasymmetical" "xllmeyz" ("adaaastica", false)
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "caceeb" "caceeb" ("", true)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "arxyzacecacr" "arxyzacecaeaiar" ("", true)
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "eaei" "" ("eaei", false)
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "xtyz" "xyxz" ("t", true)
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "tricaasymmeticalacasymriicaleebl" "xyz" ("tricaasmmeticalacasmriicaleebl", false)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "asytrical" "ab" ("sytricl", false)
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "aeei" "kayak" ("eei", false)
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "ab" "madaamasymmetical" ("b", true)
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "asymyriyical" "asymriyical" ("", true)
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "xyabcedebabaz" "xyabcedebabaz" ("", true)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "rotbcdfghjklmnpqvwxyzator" "rotator" ("bcdfghjklmnpqvwxyz", false)
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "asymtmetrical" "asymtmetrical" ("", true)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "rmamadamacecaraeei" "aaei" ("rmmdmccr", false)
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "arxyzacecacrxy" "arxyzaccecaacr" ("", true)
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "mabmrmamadamacecaraadam" "xyz" ("mabmrmamadamacecaraadam", false)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "madaamasiymmetical" "ab" ("mdmsiymmeticl", false)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "aasymmaaasyammeatricaleaietacebcaal" "aasymmaaasyammeatricaleaietacebcaal" ("", true)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "tricaasymmeticall" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", true)
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "aasyamcal" "aasyamcal" ("", true)
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "aasymmetmrical" "aasymmetrical" ("", true)
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "arxyzacecacr" "arxyzacecacr" ("", true)
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "aseaeiymrica" "madaamasyaseaeiymricalmmetical" ("", true)
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "aasymmaeaietacebcaal" "aaesymmaeaeietacebcaal" ("", true)
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "aasymmetrical" "madmaam" ("syetricl", false)
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "bcdfghjklmnpqvwxypz" "bcdfghjklmnpqvwxyz" ("", true)
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "z" "abracecar" ("z", true)
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "aseaeiymrical" "aseaeiymrical" ("", true)
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "aasymmetacebcal" "xyz" ("aasmmetacebcal", false)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "level" "leel" ("v", true)
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "asymriyical" "eaei" ("symrycl", false)
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "tricaasymmeticalacasymriicaaleebl" "xyz" ("tricaasmmeticalacasmriicaaleebl", false)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "tattarrattat" "aasymmetrical" ("", true)
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "asymmeetrical" "mabmrmamadamacecaram" ("sytil", false)
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "level" "arxyzaccecaacrleevel" ("", true)
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "aammetrical" "aracecar" ("mmtil", false)
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "madaamasyaseaeiymricalmmetical" "tattarrattat" ("mdmsyseeiymiclmmeicl", false)
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "mamad" "xylmmeyz" ("aad", false)
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "aammetrical" "aacecar" ("mmtil", false)
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "aa" "z" ("aa", true)
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "xtyz" "xtyz" ("", true)
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "madaamasymmetical" "asytrical" ("mdmmme", false)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "madaam" "madaam" ("", true)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "bcdfghjklmnpqvwxypz" "asytrical" ("bdfghjkmnpqvwxpz", false)
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "marxyzaccecaacmrmadamabmrmamadamacecaram" "mabmrmamadamacecaram" ("xyz", false)
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "madaamasyasceaeiymricalmmetical" "madaamasyaseaeiymricalmmetical" ("", true)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "xyz" "asymmeetrical" ("xz", false)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "zz" "abracecar" ("zz", true)
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "asyaasymmetacebcalmmetrical" "rotato" ("sysymmecebclmmeicl", false)
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "xtyz" "xtymadmaamz" ("", true)
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "aeiaasymmetacebcaal" "aei" ("symmtcbcl", false)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "rmamadamacecaraeei" "mabmrmamadamacecaraadam" ("i", true)
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "lelvel" "level" ("", true)
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "caceeb" "aasyamcal" ("eeb", false)
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "aeiaasymmetacebcaal" "madam" ("eisyetcebcl", false)
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "asymmeetricalkayark" "asymmeetricalkayark" ("", true)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "abceedeba" "abcedeba" ("", true)
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "abceedeba" "abcedaeaia" ("", true)
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "arxyzcacecacrxy" "arxyzacecacrxy" ("", true)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "iaei" "iaei" ("", true)
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "arxyzacecacrxy" "madam" ("rxyzceccrxy", false)
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "asymmriical" "ev" ("asymmriical", false)
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "bcdfghjklwxyz" "bcdfghjklwxyz" ("", true)
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "tricaasymmeticalacasymriicaleebl" "madmaam" ("tricsyeticlcsyriicleebl", false)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "iaeiasyaasymmetacebcalmmetrical" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", true)
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "xbcdfghjklmnpqvwxyzzaa" "aa" ("xbcdfghjklmnpqvwxyzz", false)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "asymmeetrical" "amadaamasyaseaeiymricalmmeticalbcedeba" ("", true)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "asymmetrotbcdfghjklmnpqvwxyzatorrical" "madaam" ("syetrotbcfghjklnpqvwxyztorricl", false)
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "aaor" "z" ("aaor", false)
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "XtMIzX" "tMIzX" ("", true)
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "rotator" "ba" ("rottor", true)
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "asymrical" "abcedebaasymmetical" ("r", true)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "aasymmetaycbasytricalebcaal" "aasymmetaycasytricalebcaal" ("", true)
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "asymmeetrical" "asymmeetrical" ("", true)
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "leel" "leel" ("", true)
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "mabmrmamadamacm" "xyz" ("mabmrmamadamacm", false)
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "tatxyyzatev" "t" ("axyyzaev", false)
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "arxyzacecar" "xyz" ("aracecar", false)
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "madaamasyasceaeiymricalmmetical" "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical" ("", true)
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "madaam" "madaamasyaseaeiymricalmmetical" ("", true)
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "bcdfcghjklwxaacecatryz" "baba" ("cdfcghjklwxcectryz", false)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "tatxyyzatev" "xyabrmamadamacecarz" ("tttv", false)
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "asytricalasytrical" "asytricalasytrical" ("", true)
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "aaor" "aaor" ("", true)
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "asymmriical" "abracecar" ("symmiil", false)
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "abracaecar" "abracaecmamadaaasymmaeaietaceabcaalamar" ("", true)
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "ambmrmamadamcar" "ab" ("mmrmmdmcr", false)
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "aseaeiymrical" "aseaeriymrical" ("", true)
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "bcdfghjkllwxyz" "ab" ("cdfghjkllwxyz", false)
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "abceedeba" "abceedeba" ("", true)
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "asymmeetricalkayak" "abracecar" ("symmtilkyk", false)
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "aasymmetacebcaal" "aracbecar" ("symmtl", false)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "mamadaam" "mamadaam" ("", true)
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "mamadaaamabceedeba" "abcedaeaia" ("mmm", true)
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "rotbcdfghjklmnplqvwxyzator" "rotbcdfghjklmnpqvwxyzator" ("", true)
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "tricaaasymmeetricalkayarksymmeticall" "tricaatsymmeteicall" ("kk", true)
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "ba" "bcdfghjklwxyz" ("a", true)
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "asymmetrotbcdfghjklmnpqvwxyzatorrical" "asymmetrotbcdfghjklmnpqvwxyzatorrical" ("", true)
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "ambmrmamadamcarXtMIzX" "XtMIzX" ("ambmrmamadamcar", false)
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "abraccecar" "abracecar" ("", true)
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "bcdpfghjklmnpqvwxypz" "bcdfghjklmnpqvwxypz" ("", true)
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "xylmeyyz" "xylmeyz" ("", true)
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "level" "leasymricalel" ("v", true)
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "asymrical" "asymrical" ("", true)
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "abceedeba" "lelvel" ("abcdba", false)
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "madaamasyaseaeiymricalmmetical" "tatatarrattat" ("mdmsyseeiymiclmmeicl", false)
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "ev" "asymmetrical" ("v", true)
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "rmamadamacecaraeei" "aei" ("rmmdmccr", false)
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "xtyaammetricalz" "asymmetical" ("xrz", false)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "mamada" "abracecar" ("mmd", false)
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "ba" "basymmetrbicala" ("", true)
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "mabmrmamadamacm" "xy" ("mabmrmamadamacm", false)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "arxyzacecarxy" "madam" ("rxyzcecrxy", false)
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "z" "zz" ("", true)
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "asymmetical" "yasymmetical" ("", true)
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "xyz" "xabracecartatatarrattatyz" ("", true)
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "taaasymmetmricalrrattat" "level" ("taaasymmtmricarrattat", false)
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "xtyaammetrz" "xtyaammetricalz" ("", true)
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "zz" "or" ("zz", true)
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "ev" "evabraccecar" ("", true)
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "aasyammetrical" "aseaeiymrical" ("t", true)
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "aaeeisymrical" "Jlxtasymmecal" ("iri", true)
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "xbcdfghjklmabmrmamadamacecarnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("araaaaear", false)
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "kaayak" "kaayak" ("", true)
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "tricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaall" "xyz" ("tricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaall", false)
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "aei" "arxyzacecacrxy" ("i", true)
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "aasymmetacebcaal" "bcdfghjebaz" ("symmtl", false)
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "maamad" "xylmmeyz" ("aaad", false)
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "rotattor" "rotator" ("", true)
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "madaamasymmetical" "ror" ("madaamasymmetical", false)
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "aasymmaetrical" "lasymmetrical" ("", true)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "abracaecmamadaamaer" "abracaecmamadaamar" ("", true)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "asymmetical" "madaamasiymmeticalasymmetical" ("", true)
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "aceb" "xy" ("aceb", false)
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "racecar" "aaa" ("rcecr", true)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical" "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical" ("", true)
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "maadaammadamasymmetical" "maadaamasymmetical" ("", true)
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "racecaar" "eaei" ("rccr", true)
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "asyormmeetricalkayak" "asyormmeetricalkayak" ("", true)
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "mabmrmamadamacm" "xtricaasymmeticall" ("bd", false)
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "tricaasymmeeticalacasymriicaleebl" "madmaam" ("tricsyeeticlcsyriicleebl", false)
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "aammetirical" "aracecar" ("mmtiil", false)
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "ba" "bcdfghjklwxy" ("a", true)
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "asymmeetrical" "mabmrmamadamacecaradamasymmeetrtattarrattaticalkayak" ("", true)
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "madaammammadaambcdfghjklmnpqvwxyfzasymmetical" "madaammammadaamasymmetical" ("bfghjknpqvwxfz", false)
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "z" "oor" ("z", true)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "asyaasymmaeeietacebcalmmetrical" "asyaasymmetacebcmalmmetrical" ("", true)
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba" "tricaatsymmeticall" ("dvbdb", false)
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "bcdfghjklwabracaecmamadaaasymmaeaietaceabcaalamarxyz" "bcdfghjklwxyz" ("araaemamaaaasmmaeaietaeaaaamar", false)
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "aatricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaallsymmetacebcal" "xyz" ("aatricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaallsmmetacebcal", false)
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "asasymmeetricalytrical" "asyormmeetricalkayak" ("", true)
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "eaeei" "aasyamcal" ("eeei", false)
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "bcdpfghjklmnpqvwxypz" "madaamasyaseaeiymricalmmetical" ("bpfghjknpqvwxpz", false)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "aasymmaetrical" "ylasymmetrical" ("", true)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "asymriyical" "abracaecar" ("symiyil", false)
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "bcdpfghjklmnpqvwxypz" "madaamasyaseaeiymricalammetical" ("bpfghjknpqvwxpz", false)
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "aasymmaetrical" "aasymmaetrical" ("", true)
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "mabmrmamadamacm" "mabmrmamadamacm" ("", true)
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "asykormmeetricalkayak" "madmaam" ("sykoreetriclkyk", false)
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "eaei" "mabmrmamadamacecaJlxtadam" ("i", true)
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "xyxz" "xyxz" ("", true)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "madam" "aabracaecarb" ("mdm", true)
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "aseaeiymrical" "madaamasymetical" ("r", true)
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "bba" "ba" ("", true)
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "basymmetrbmaadaamasymmeticalicala" "aba" ("symmetrmdmsymmeticlicl", false)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "tatxyyzatev" "tatxyyzatev" ("", true)
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "bcdfghjklmnpkqvwxypvz" "bcdfghjklmnpqvwxyz" ("", true)
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "aaei" "aaei" ("", true)
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "mamad" "mamad" ("", true)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "madaamasyasceaeiymricalmmetical" "asymmetrical" ("d", true)
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "yasymmetal" "aracecar" ("ysymmtl", false)
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "bba" "aracecar" ("bb", true)
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "abracaecmamadaaasymmaeaietaceabcaalam" "abracaecmamadaaasymmaeaietaceabcaalamar" ("", true)
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "tatxyyzzatev" "tatxyyzatev" ("", true)
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "rotator" "abracecar" ("otto", true)
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "aseasymmeticalaeasymmriicalmrical" "aseaemrical" ("yty", true)
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "tricasymmeticall" "tricaatsymmeticall" ("", true)
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "aaeeisymrical" "bcdfghjklmnpqvwxyz" ("aaeeisria", false)
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "bcdfghjklmnpqvwxyz" "or" ("bcdfghjklmnpqvwxyz", false)
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "tattarttat" "aasymmetrical" ("", true)
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "yasymmetical" "tricaaasymmeetricalkayarksymmeticall" ("", true)
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical" "kayak" ("smmsmmetrotbcdfghjlmnpqvwxztorricletricl", false)
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "mamdam" "oylasymmetricalasykormmeetricalkayak" ("d", true)
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "aassymmetrical" "aracecar" ("ssymmtil", false)
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "asymmeetrtattarrattaticalkayak" "aei" ("symmtrtttrrtttclkyk", false)
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "aeiasymriical" "asymriical" ("e", true)
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak" "aasymmetacebcal" ("orririkrkirikk", false)
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "asyormmalkayak" "asyormmeetricalkayak" ("", true)
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "lasymmetrical" "lasymmetrical" ("", true)
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "tricaasymmeticalacasymriicaleebl" "tricaasymmeticalacasymriicaleebl" ("", true)
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "level" "ltricaasymmeticel" ("v", true)
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "xtattarrattleasymricalelt" "xtattarrattleasymricalelt" ("", true)
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "xtattarrattat" "z" ("xtattarrattat", false)
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "abracecar" "abrmabcdfghjebazcecar" ("", true)
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "asymmetricalz" "oor" ("asymmeticalz", false)
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "acaeb" "xyy" ("acaeb", false)
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "abcedasym" "abcedasymmra" ("", true)
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "xxymlmmeyyzy" "xxylmeyzy" ("", true)
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "lasymmetrical" "aasymmetacebcal" ("ri", false)
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "zz" "asymical" ("zz", true)
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "tatxyyzatev" "aeai" ("ttxyyztv", false)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "iaeiasyaasymmetacebcalmmetrical" "iaeiasyaasymmetacebcalmmetrical" ("", true)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "abmrmamadamacecar" "bcdfghjklwxyz" ("amrmamaamaear", false)
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "alsymriyical" "asymriyical" ("", true)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "xtyz" "xty" ("z", true)
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "or" "or" ("", true)
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "z" "abracecear" ("z", true)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "asymrical" "tricaasymmeticalacasymriicaleebl" ("", true)
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "aasymmetrical" "aasymmetmrical" ("", true)
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "easymmeetricalkayark" "asymmeetricalkayarkev" ("", true)
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletrical" "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical" ("", true)
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "z" "amadaamasyaseaeiymricalmmeticalbcedeba" ("z", true)
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "z" "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical" ("z", true)
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "rotator" "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak" ("", true)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "xyxz" "xlmeyz" ("", true)
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "leracecarveracecarl" "leasymricalel" ("v", true)
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "aasymmetacebcaal" "ev" ("aasymmtacbcaal", false)
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "abaxylmyzmeyz" "xylmyzmeyz" ("aba", true)
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "ylasymmetrical" "ylasymmetrical" ("", true)
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "arrxyzacecacr" "arxyzacecaeaiar" ("", true)
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "asymmriical" "xxylmeyzy" ("asriica", false)
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "abcaceeb" "bab" ("ccee", false)
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "caaceeb" "arxyzacecaeaiar" ("b", true)
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "asasymmeetricalytrical" "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba" ("", true)
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "bcdfghjkllwxyz" "xylmeyz" ("bcdfghjkw", false)
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "rotatorxylmmeyz" "z" ("rotatorxylmmey", false)
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "bab" "rmamadamacrotbcdfghjklmnpqvwxyzatorecaraeei" ("", true)
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "racecaar" "cracecaar" ("", true)
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "cecaraadam" "xyz" ("cecaraadam", false)
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "lelel" "madaamasymetical" ("", true)
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "madaamasymmetical" "bcdfghjklmnpqvwxyz" ("aaaasetia", false)
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "ev" "aasymmetacebcaal" ("v", true)
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "asymmetmadaamrxyxzical" "aasymmetaycbasytricalebcaal" ("dxxz", false)
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "lelvel" "abceedeba" ("llvl", false)
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "yasymmetal" "aracecaaaar" ("ysymmtl", false)
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "aseaeiymrica" "aseaeiymrica" ("", true)
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "xyabrmamadamacecarz" "aracecar" ("xybmmdmz", false)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "aeiasymriical" "asymamadaamatattarrattatevsyaseaeiymricalmmeticalbcedebaiical" ("", true)
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "aaei" "cecaraadam" ("i", true)
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "basymmetrbmaadaamasymmeticalicala" "abba" ("symmetrmdmsymmeticlicl", false)
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "asymmetical" "asymrical" ("et", false)
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "madaamasyaseaeiymrtattarrattatevicalammetical" "aacecar" ("mdmsysiymttttttvilmmtil", false)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "aei" "ev" ("ai", false)
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "madaamasymmetical" "leevel" ("madaamasymmtica", false)
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "iasymmetical" "asymmetrical" ("", true)
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "abracecear" "madmaam" ("brcecer", false)
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "xtyaammetrz" "xyzaaei" ("tmmtr", false)
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "XtMIzX" "tMaceebIzX" ("", true)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "xxymlmmeyyzy" "asytricalabcedasym" ("xxz", false)
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "ltricaasymmeticel" "ltricaasymmeticel" ("", true)
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "abcedasym" "abmadaamasyasceaeiymricalmmeticalcedasymmra" ("", true)
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "rmamadamacecar" "abcedasymmriicaleba" ("", true)
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "bcdfghjklmnpqvwxlyz" "abcedasym" ("fghjklnpqvwxlz", false)
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "mamdaam" "madaam" ("", true)
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "asasymmeetriasymmeticalicalytrical" "asyormmeetricalkayak" ("", true)
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "asymmeetrical" "asymmeetricasl" ("", true)
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "xbcdfghjklmrmamadamacecarnpqvwxyzz" "xbcdfghjklmnpqvwxyzz" ("raaaaear", false)
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "madaam" "mbcdfghjebazaam" ("", true)
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "aasymmaetrical" "ylmasymmetrical" ("", true)
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "abcedeba" "xabracecartatatarrattatyz" ("d", true)
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "tricaasymmeeticalacasymriicaleebl" "aaor" ("ticsymmeeticlcsymiicleebl", false)
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "bcdfghjebaz" "bcdfghjebaz" ("", true)
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "arxyzazcecacr" "arxyzacecar" ("", true)
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "level" "eleevel" ("", true)
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "tricaasymmeticalacasymriicaleebl" "tricaasymmeticalacasymriicaebl" ("", true)
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "aaeasyormmeettricaaasymmeetricalkayarksymmeticallricalkayaki" "aaei" ("syormmttrcsymmtrclkyrksymmtcllrclkyk", false)
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "aasymmaetrical" "ylacal" ("smmetri", false)
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "arxyzazcecacr" "ylmasymmettricaasymmeticalacasymriicaleeblrical" ("xzz", false)
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "xyabcedebabaz" "kayak" ("xbcedebbz", false)
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "maam" "xylmmeyz" ("aa", true)
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "abba" "abba" ("", true)
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "amamada" "lmxbcdfghjklmnpqvwxyzzaa" ("", true)
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletricalam" "am" ("sysyetrotbcdfghjklpqvwxyztorricletricl", false)
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "arxyzacecacr" "xllmeyz" ("araccacr", false)
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "mamabmrmamadamacecaradambmrmamadamacm" "mabmrmamadamacm" ("e", true)
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "asasymmeetricalytrical" "yasymmetical" ("rr", true)
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 "XtMIzX" "xllmeyz" ("XtMIX", false)
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "madaamasyasearoreiymricalmmetical" "tatatarlasymyriyicaltricaasymmeticeltat" ("do", false)
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 "cacebasymmetrbicalaeb" "cacebasymmetrbicalaeb" ("", true)
    printfn "ok 1004 HEP_OK_TOKEN"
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
