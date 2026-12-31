source ./solution.sh

# check N S C EXPECTED_STRING EXPECTED_FLAG
check() {
  local c=$1; shift
  local got want
  want=$3$'\n'$4
  got=$(reverse_delete "$1" "$2")
  if [[ $got != "$want" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "${got@Q}" "${want@Q}"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'abcde' $'ae' $'bcd' false
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'abcdef' $'b' $'acdef' false
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'abcdedcba' $'ab' $'cdedc' true
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'dwik' $'w' $'dik' false
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'a' $'a' $'' true
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'abcdedcba' $'' $'abcdedcba' true
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'abcdedcba' $'v' $'abcdedcba' true
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'vabba' $'v' $'abba' true
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'mamma' $'mia' $'' true
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'racecar' $'ace' $'rr' true
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'level' $'ve' $'ll' true
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'noon' $'on' $'' true
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'abcba' $'bc' $'aa' true
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'kayak' $'ka' $'y' true
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'deified' $'de' $'ifi' true
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'radar' $'ad' $'rr' true
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'tenet' $'ne' $'tt' true
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'reviver' $'er' $'viv' true
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'refer' $'fe' $'rr' true
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'non' $'on' $'' true
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'abcba' $'ne' $'abcba' true
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'radar' $'a' $'rdr' true
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'vee' $'ve' $'' true
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'ave' $'ve' $'a' true
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'level' $'ave' $'ll' true
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'ve' $'ve' $'' true
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'er' $'ervee' $'' true
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'bc' $'ervee' $'bc' false
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'noon' $'ve' $'noon' true
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'ve' $'v' $'e' true
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'' $'ve' $'' true
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'deified' $'ne' $'difid' true
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'WqHkuRXIf' $'WqHkuRXIf' $'' true
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'ervee' $'vrefere' $'' true
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'vnonrefere' $'ve' $'nonrfr' false
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'nooon' $'noon' $'' true
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'vrevivere' $'ve' $'rir' true
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'racecar' $'racecar' $'' true
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'ratcetenetcar' $'racetenetcar' $'' true
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'deified' $'deifiedracecar' $'' true
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'vnonrefere' $'v' $'nonrefere' false
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'er' $'e' $'r' true
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'noonoa' $'noona' $'' true
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'ve' $'WqHkuRXIf' $'ve' false
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'racetenetcar' $'racetenetcar' $'' true
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'' $'e' $'' true
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'tenet' $'tenet' $'' true
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'vreviveere' $'vrevivere' $'' true
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'tenet' $'radar' $'tenet' true
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'racecar' $'deace' $'rr' true
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'refer' $'er' $'f' true
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'racecar' $'vrevivere' $'acca' true
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'dei' $'deified' $'' true
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'re' $'rer' $'' true
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'vnonvreviveererefere' $'v' $'nonreieererefere' false
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'accce' $'acce' $'' true
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'vnoone' $'v' $'noone' false
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'deifiedve' $'deified' $'v' true
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'noner' $'ervee' $'non' true
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'refer' $'vfe' $'rr' true
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'refer' $'vnonvreviveererefere' $'' true
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'deifeied' $'deified' $'' true
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'racet' $'racetenetcar' $'' true
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'abcba' $'abcba' $'' true
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'radar' $'' $'radar' true
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'refer' $'refer' $'' true
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'' $'' $'' true
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'vnoone' $'xUJIA' $'vnoone' false
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'onooon' $'nooon' $'' true
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'tdetenet' $'tenet' $'d' true
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'ve' $'WqHXIf' $'ve' false
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'dveeifieacced' $'dveeified' $'acc' false
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'tenetvnonvreviveererefere' $'tenet' $'vovrvivrrfr' false
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'dedi' $'e' $'ddi' false
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'dedi' $'dedi' $'' true
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'r' $'reviver' $'' true
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'referr' $'refer' $'' true
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'kaonyak' $'kayak' $'on' false
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'radarr' $'radar' $'' true
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'tdetenet' $'ve' $'tdtnt' false
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'reviver' $'de' $'rvivr' true
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'radarr' $'radarr' $'' true
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'non' $'non' $'' true
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'raderveenar' $'deifiedracecara' $'vn' false
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'dei' $'ne' $'di' false
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'racetenvfeetcar' $'racetenettcar' $'vf' false
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'ne' $'' $'ne' false
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'avreviveerebcba' $'bc' $'avreviveerea' false
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'erve' $'ervee' $'' true
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'noxUJIAn' $'non' $'xUJIA' false
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'racecar' $'ne' $'raccar' true
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'vffe' $'vfe' $'' true
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'bc' $'bc' $'' true
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'e' $'ee' $'' true
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'none' $'vfe' $'non' true
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'vnonreeferrer' $'v' $'nonreeferrer' false
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'onooon' $'onooon' $'' true
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'raderveenar' $'raderveenar' $'' true
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'ve' $'eve' $'' true
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'nonnon' $'nonnon' $'' true
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'raderveenar' $'ve' $'radrnar' false
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'vee' $'vee' $'' true
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'lelvel' $'ave' $'lll' true
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'vededie' $'vee' $'ddi' false
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'raceetenvfeetcar' $'' $'raceetenvfeetcar' false
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'refer' $'fee' $'rr' true
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'acreferrcce' $'accce' $'rfrr' false
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'racetenvftcar' $'noxUJIAn' $'racetevftcar' false
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'dde' $'deified' $'' true
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'racecar' $'aei' $'rccr' true
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'kayak' $'xyz' $'kaak' true
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'madam' $'ab' $'mdm' true
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'rotator' $'z' $'rotator' true
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'tattarrattat' $'bcdfghjklmnpqvwxyz' $'tattarrattat' true
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'abcedeba' $'aceb' $'d' true
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'level' $'ev' $'ll' true
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'racecar' $'a' $'rcecr' true
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'rotator' $'t' $'roaor' true
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'asymmetrical' $'lme' $'asytrica' false
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'asymmetr' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'mmadam' $'ab' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'lme' $'lme' $'' true
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'aceb' $'lme' $'acb' false
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'kayak' $'lme' $'kayak' true
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'racecaeir' $'racecaeir' $'' true
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'abcedeba' $'abcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'t' $'t' $'' true
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'xyz' $'xyz' $'' true
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'racecar' $'raccecar' $'' true
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'racecaeir' $'t' $'racecaeir' false
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'kkayk' $'xyz' $'kkak' false
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'mmadadm' $'mmaadam' $'' true
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'kayakaceb' $'abcedeba' $'kyk' true
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'mmadadm' $'dmmaadam' $'' true
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'racecaeir' $'racmadamecaeir' $'' true
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'lme' $'a' $'lme' false
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'mmadadm' $'bcdfghjklmnpqvwxyz' $'aa' true
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'rotator' $'asymmetr' $'oo' true
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'kayak' $'ev' $'kayak' true
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'madam' $'aab' $'mdm' true
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'racecaeir' $'ev' $'raccair' false
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'mmadaaeim' $'dmmaadam' $'ei' false
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'aab' $'asymmetrical' $'b' true
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'kayak' $'racmadamecaeir' $'kyk' true
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'ammadadm' $'mmadadm' $'' true
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'asymmetrical' $'lmme' $'asytrica' false
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'kayakasymmetr' $'kayak' $'smmetr' false
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'t' $'xxyz' $'t' true
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'aei' $'mmaadam' $'ei' false
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'bcdfghjklmnpqvqwxyz' $'mmadadm' $'bcfghjklnpqvqwxyz' false
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'bcdfghraccecarjklmnpqvkkaykwxyz' $'bcdfghjklmnpqvwxyz' $'raeara' false
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'adm' $'mmaadam' $'' true
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'madbcdfghraccecarjklmnpqvkkaykwxyzam' $'madam' $'bcfghrccecrjklnpqvkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'kaadmyak' $'xyz' $'kaadmak' false
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'aceb' $'aceb' $'' true
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'rotrator' $'rotrator' $'' true
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'bcdfghjklmnpqvwxyz' $'ev' $'bcdfghjklmnpqwxyz' false
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'ab' $'ab' $'' true
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'bcdfghjklmnpqvqwxyz' $'bcdfghjklmnpqvqwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'tattarrattat' $'xxyz' $'tattarrattat' true
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'racecar' $'' $'racecar' true
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'elevelv' $'ev' $'ll' true
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'ev' $'ev' $'' true
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'racecaeir' $'rotator' $'cecei' false
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'mmaadam' $'mdam' $'' true
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'asymmetrical' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'sti' false
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'kayakaceb' $'' $'kayakaceb' false
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'rotrator' $'ab' $'rotrtor' true
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'elevzelv' $'emadbcdfghraccecarjklmnpqvkkaykwxyzamv' $'' true
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'racecar' $'racecear' $'' true
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'mmaddadm' $'mmadadm' $'' true
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'tattarrattat' $'mdam' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'madbcdfghraccecarjklmnpqvkkaykwxyzam' $'maraceceardam' $'bfghjklnpqvkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'madam' $'acebb' $'mdm' true
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'bcdfghjklmnpqvqwxyz' $'eacebbv' $'dfghjklmnpqqwxyz' false
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'lme' $'xyz' $'lme' false
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'tattarrattat' $'mddmam' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'ammadadme' $'ev' $'ammadadm' false
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'t' $'xadmxzyz' $'t' true
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'rotator' $'racecear' $'otto' true
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'kaadmyak' $'kaadmyak' $'' true
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'abcedeba' $'a' $'bcedeb' false
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'bcdfqvwxyz' $'bcdfghjklmnpqvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'madam' $'elevzelv' $'madam' true
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'abceadmdeba' $'abceadmdeba' $'' true
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'mmadadm' $'mmadadm' $'' true
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'kayak' $'lmxxyz' $'kaak' true
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'abctattarrattatedeba' $'abcedeba' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'racecaeir' $'xadmxzyz' $'rceceir' false
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'kayaak' $'lmemmadam' $'kyk' true
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'ammadadm' $'madam' $'' true
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'kayakaceb' $'mmadadm' $'kykceb' false
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'asymmetrical' $'l' $'asymmetrica' false
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'mmadadm' $'rotrator' $'mmddm' false
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'bcdfghraccecarjklmmnpqvkkaykwxyz' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'maraceceardam' $'racecear' $'mdm' true
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'asymmetrical' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'bcdfghjklmnpqvqwxyz' $'bcdfghjklmnpqvqwxz' $'y' true
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'tattarrattaasymmetricalt' $'xxyz' $'tattarrattaasmmetricalt' false
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'xadmxzyz' $'lmemmadam' $'xxzyz' false
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'dmmaaeacebbvdam' $'mmadaaeim' $'cbbv' false
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'raceccear' $'racecear' $'' true
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'raccecar' $'a' $'rccecr' false
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'asymmetr' $'asymmetr' $'' true
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'aab' $'racecarab' $'' true
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'kkayk' $'tattarrattat' $'kkyk' false
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'racecaeir' $'racmadameceaeir' $'' true
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'kayak' $'lmemmadam' $'kyk' true
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'bcdfghraccecakrjklmnpqvkkaykwxyz' $'adm' $'bcfghrcceckrjklnpqvkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'elevzelv' $'xxyz' $'elevelv' false
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'bcdfghraccecarjklmmnpqvkkaykwxyz' $'mdam' $'bcfghrccecrjklnpqvkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'mddmam' $'bcdfghjklmnpqasymmetricalvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'bcdfqvwxyz' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'teacebbvattarrraattat' $'tattarraattat' $'ecebbv' false
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'maraceceardam' $'maraceceaarda' $'' true
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'xylmxxyzz' $'lme' $'xyxxyzz' false
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'asytr' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'s' true
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'madbcdfghraccecarjklmnpqvkkkaykwxyzam' $'madam' $'bcfghrccecrjklnpqvkkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'bcdfghraccecarjklmanpqvkkaykwxyzxyz' $'bcdfghraccecarjklmnpqvkkaykwxyzxyz' $'' true
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'racecaeir' $'' $'racecaeir' false
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'asymmetrical' $'teacebbvattarrraattat' $'symmil' false
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'xxyz' $'abcedeba' $'xxyz' false
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'ammadadm' $'maraceceaarda' $'' true
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'racaecaeir' $'racmadameceaeir' $'' true
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'asytrmmadam' $'ab' $'sytrmmdm' false
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'rotrator' $'kayaak' $'rotrtor' true
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'rotrr' $'rotraatasymmetrr' $'' true
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'racecear' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'tattarrakayakasymmetrttat' $'bcdfghcccjlnpqvwxz' false
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'racmadameceaeabcedebair' $'racmadameceaeir' $'bb' true
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'tattarrattat' $'bcdfghjlmnpqvwxyz' $'tattarrattat' true
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'abcedebaxxyzxadmxzyz' $'abcedebaxadmxzyz' $'' true
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'abcedebaxxyzxadmxzyz' $'racmadameceaeir' $'bbxxyzxxzyz' false
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'eccecar' $'madbcdfghraccecarjklmnpqvkkkaykwxyzam' $'' true
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'asymmetr' $'mdam' $'syetr' false
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'lmxxyz' $'bcdfghjklmnpqvqwxz' $'y' true
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'t' $'tt' $'' true
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'tattarrammaddadmttat' $'tattarrattat' $'mmdddm' false
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'asymmetr' $'aceb' $'symmtr' false
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'kayakaceb' $'abcedceba' $'kyk' true
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'kaadmyak' $'madbcdfghraccecarjklmnpqvkkkaykwxyzam' $'' true
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'elevze' $'xxyrotator' $'elevze' false
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'xxyz' $'ab' $'xxyz' false
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'ammadadm' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'ledmmaadamvel' $'level' $'dmmaadam' false
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'xadmxzyz' $'bcdfghraccecarjklmnpqvkkaykwxyzxyz' $'' true
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'rotat' $'rotator' $'' true
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'eelevze' $'lmemmadam' $'vz' false
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'xadmxzy' $'xadmxzyz' $'' true
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'l' $'tattarrattat' $'l' true
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'ab' $'lme' $'ab' false
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'tattarrattammadadmat' $'tattarrattat' $'mmddm' false
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'elevzelv' $'elevzelv' $'' true
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'kayakaceb' $'mmadmmadadmadm' $'kykceb' false
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'tattarrattat' $'abcedeba' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'mdam' $'t' $'mdam' false
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'eteacebbvattarrraattatv' $'eteacebbvattarrradmmaadamattatv' $'' true
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'racmaeteacebbvattarrraattatvdebair' $'racmadameceaeabcedebair' $'tvtttttv' false
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'kmmadaaeimk' $'xyz' $'kmmadaaeimk' false
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'mmaddadm' $'eteacebbvattarrradmmaadamattatv' $'' true
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'lmme' $'mamadadm' $'le' false
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'asymttical' $'asymttical' $'' true
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'eelevzelv' $'eelevzelv' $'' true
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'racmadameceaeir' $'lmemmadam' $'rccir' false
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'racecr' $'ammadaadm' $'rcecr' true
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'racmadameceaeabtattarrattaasymmetricaltcedebair' $'racmadameceaeir' $'btttttsytltb' false
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'kaadmyak' $'kaadmak' $'y' true
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'mmadam' $'batattarrammaddadmttatb' $'' true
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'mdam' $'xxyz' $'mdam' false
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'mmaasymmetrdadkmmadaaeimk' $'mmmadadm' $'syetrkeik' false
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'kayamamadadmk' $'xyz' $'kaamamadadmk' false
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'asytrmmadam' $'adm' $'sytr' false
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'ammadadm' $'tattarrattartbcdfghraccdecarjklmmnpz' $'' true
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'mmaadamm' $'mmaadamm' $'' true
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'xxydmmaaeacebbvdamz' $'xxyz' $'dmmaaeacebbvdam' false
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'eteacebbvattarrraattatv' $'eteacebbvattarrradmmaadamaelevzettatv' $'' true
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'racecea' $'racecear' $'' true
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'kkayk' $'xyracecarz' $'kkk' true
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'lmem' $'lmemmadam' $'' true
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'asytrmmadam' $'tattarrammaddadmttat' $'sy' false
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'dmmmmaadamam' $'dmmaadam' $'' true
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'racrecaeeir' $'racrecaeir' $'' true
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'abcedebaxadmxzyz' $'mmaadam' $'bceebxxzyz' false
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'racecarab' $'' $'racecarab' false
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'mdam' $'ledmmaadamvel' $'' true
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'aceracecarabbb' $'acebb' $'rr' true
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'acbcdfghjklmnpqvqwxyzeb' $'aceb' $'dfghjklmnpqvqwxyz' false
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'raccecar' $'raccecar' $'' true
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'mdam' $'asymttical' $'d' true
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'mmadadm' $'lmemmadam' $'' true
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'eteacebbvattarrradmmaadamattatv' $'abcedeba' $'tvttrrrmmmtttv' false
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'ace' $'asymmetr' $'c' true
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'tattrotrrarrakayakasymmetrttat' $'bcdfghcccjlnpqvwxz' false
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'abceadmdeba' $'ev' $'abcadmdba' false
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'' $'xxyz' $'' true
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'kaadmak' $'raccecar' $'kdmk' false
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'ammadalmxxyz' $'abcedceba' $'mmlmxxyz' false
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'mmadadm' $'mmaadadm' $'' true
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'acracecare' $'asymmetr' $'ccc' true
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'asymmrical' $'lme' $'asyrica' false
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'ammadalmxxyz' $'kayakaceb' $'mmdlmxxz' false
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'asymmetrical' $'lmee' $'asytrica' false
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'abctattrtrattatedeba' $'abcedeba' $'tttrtrttt' true
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'kayamkamadadmk' $'xyz' $'kaamkamadadmk' false
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'abcedebaxxyzxadmxzyz' $'tattarraattat' $'bcedebxxyzxdmxzyz' false
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'level' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'lmee' $'lmee' $'' true
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'asytrmmadam' $'lmxxyz' $'astrada' false
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'asymmetriabcedebaxxyzxadmxzyzl' $'' $'asymmetriabcedebaxxyzxadmxzyzl' false
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'lmee' $'xyz' $'lmee' false
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'asymtr' $'mdaxadmxzyzm' $'str' false
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'eelevlevelzelv' $'eelevzzelv' $'' true
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'rrotrator' $'ammmadaadmmdam' $'rrotrtor' false
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'ledmmaadamvel' $'ll' $'edmmaadamve' false
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'acebb' $'kayakattceb' $'' true
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'lmee' $'eteacebbvattarrradmmaadamattatv' $'l' true
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'abcedaeba' $'tattarrattat' $'bcedeb' false
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'lme' $'xxyrotator' $'lme' false
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'bcdfghjklmnpqvwxyz' $'lmeeev' $'bcdfghjknpqwxyz' false
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'lmme' $'asymtticaldadm' $'e' true
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'asymdaxadmxzyzmtrmmadam' $'asytrmmadam' $'xxzz' false
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'lmme' $'abcedeba' $'lmm' false
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'mmadam' $'madam' $'' true
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'acracecare' $'emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv' $'' true
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'racmmaddadmmadameceaeir' $'racmadameceaeir' $'' true
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'levevl' $'ledmmaadamvel' $'' true
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'tattrarrattat' $'racecea' $'tttttt' true
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'xxx' $'xxyz' $'' true
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'tattarrattat' $'abcedaeba' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'teacebbvattarrraattat' $'xyracecarz' $'tbbvttttt' false
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'bcdfghjklmnpqvqwxyz' $'bcdfghjklmnpqvqwabxyz' $'' true
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'abceadmacebdeba' $'abceadmdeba' $'' true
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'kkaadmyak' $'madbcdfghraccecarjklmnpqvkaykwxyzam' $'' true
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'xxyzlmemmadam' $'abccedeba' $'xxyzlmmmm' false
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'kayakasymmetr' $'a' $'kyksymmetr' false
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'mddmam' $'tattarrattat' $'mddmm' false
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv' $'acracecare' $'mdbdfghjklmnpqvkkykwlmmxyzmv' false
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'eteacebbvattarrraattabatattarrammaddadmttatbtv' $'eteacebbvattarrradmmaadamattatv' $'' true
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'abcezadmdeba' $'rotator' $'bcezdmdeb' false
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'lmemmadam' $'kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk' $'' true
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'t' $'lmemmadam' $'t' true
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'lme' $'ledmmaadamvel' $'' true
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam' $'acracecare' $'mdbdfghjklmnpqvkkykwlmmxyzmsytmmdm' false
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'racmadameceaeabtattarrattaasymmetricaltcedebair' $'racecea' $'mdmbtttttsymmtiltdbi' false
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'ammadaadm' $'rotator' $'mmddm' false
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'mddam' $'asymtticaxyzl' $'dd' true
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'lmme' $'lme' $'' true
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'asymtdticaldadm' $'asyimtticaldadm' $'' true
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'asyimtticaldadm' $'asyimtticaldadm' $'' true
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'lmee' $'ledmmaadamvel' $'' true
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'mamadadm' $'mmaasymmetrdadkmmadaaeimk' $'' true
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'asymmetriabcedebaxxyzxadmxzyzl' $'asymmetriabcedebaxxyzxadmxzyzl' $'' true
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'racecarab' $'racecarab' $'' true
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'ledmmaadamvel' $'leve' $'dmmaadam' false
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'rotator' $'rotator' $'' true
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'rrotrator' $'lme' $'rrotrator' false
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'asyimtticaldadm' $'a' $'syimtticlddm' false
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'xxyzlmemmadam' $'rotator' $'xxyzlmemmdm' false
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'ma' $'madam' $'' true
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'elevze' $'xxyraceceartor' $'lvz' false
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'bcdfghjklmnpqvqwxyz' $'emamadadmacebbv' $'fghjklnpqqwxyz' false
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'reteacebbvattarrradmmaadamattatvotrator' $'rotrator' $'eecebbvdmmdmv' false
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba' $'abcedaeba' $'mfghrrjklmnpqvkkykwxyzm' false
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'raceckayakaceb' $'abcedceba' $'rkyk' false
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'mmdam' $'mdam' $'' true
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'mamadaeacebbv' $'mmaasymmetrdadkmmadaaeimk' $'cbbv' false
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'abcdeba' $'abcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'adm' $'tattarrammaddadmttat' $'' true
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'lmem' $'raceckayakaceb' $'lmm' false
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'xxyraceceartor' $'bdfghjklmmnpqvkkkwz' false
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'madbcdfghracabcdebaadmcecnarjklmnpqvkaykwxyzam' $'madbcdfghracabcdebaadmbcdfghjklmnpqvwxyzcecarjklmnpqvkaykwxyzam' $'' true
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'abcdeba' $'racecaeir' $'bdb' true
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'maeccecardmam' $'acebb' $'mrdmm' false
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'kaadmyak' $'eteacebbvattarrradmmaadamattatvkaadmyaceak' $'' true
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'asymmetr' $'lmxxyz' $'asetr' false
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'ammadalmxxyz' $'abcedcracmadameceaeabtattarrattaasymmetricaltcedebaira' $'xxz' false
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam' $'mmaadam' $'bcecrceceebtttrrttsyetricltceebir' false
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'mddmamyz' $'xyz' $'mddmam' false
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'tattrarrattat' $'xymxxyzz' $'tattrarrattat' false
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'ammadalmxxyz' $'ammadalmxxyz' $'' true
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'asytrmmadam' $'asytrmmadam' $'' true
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'madbcdfghraccecarjklmnpqvkkkaykwxyzam' $'y' $'madbcdfghraccecarjklmnpqvkkkakwxzam' false
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'elerotratore' $'tattarrattammadadmat' $'eleooe' false
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'racmadameceaeabtattarrattaasymmetricaltcedebair' $'racmadameceaeabtattarrattaasymmetricaltcedebair' $'' true
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'racecar' $'asymmrical' $'e' true
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'lme' $'xadmxzyz' $'le' false
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'asymmmetr' $'asymmetr' $'' true
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam' $'mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairasymmetram' $'' true
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'abctattrtrattatedeba' $'tt' $'abcarraaedeba' false
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'bcdfghjklmnpqvqwxyz' $'batattarrammaddadmttatb' $'cfghjklnpqvqwxyz' false
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'mddam' $'bcdfghjlmnpqvwxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'racecar' $'rtattarrattaasymmetricaltacecear' $'' true
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'tattrarrattat' $'racecekayakaceb' $'tttttt' true
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'adm' $'tattarrammaddadmtatat' $'' true
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'xylmxxyzz' $'lmme' $'xyxxyzz' false
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'ledmmaadamvel' $'racecekayakaceb' $'ldmmdmvl' false
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'eelevzzelv' $'rtattarrattaasymmetricaltacecear' $'vzzv' true
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'bcdfghraccecarjklmnpqvkkaykwxyzxyz' $'dmmaadam' $'bcfghrccecrjklnpqvkkykwxyzxyz' false
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'ammadadm' $'maraceceaardra' $'' true
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba' $'kaadmak' $'bcfghrccecrjlnpqvywxyzbceeb' false
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'eelevlevelzelv' $'racecr' $'lvlvlzlv' false
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'mmadmmadadmadm' $'amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba' $'' true
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'ll' $'ev' $'ll' true
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'teacebbvattarrraattat' $'elevze' $'tacbbattarrraattat' false
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'rrotrator' $'rrotrator' $'' true
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'ll' $'vev' $'ll' true
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'emamadadmacebbv' $'elelvze' $'mamadadmacbb' false
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'kkaadmyak' $'xyz' $'kkaadmak' false
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'tattarrattaasymmetricalt' $'tattarrattaasymmetricalt' $'' true
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'lmacebraccecarbe' $'lme' $'acbracccarb' false
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'mmlme' $'mlme' $'' true
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'rotrr' $'aa' $'rotrr' false
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'kaayakasymmetr' $'kayakasymmetr' $'' true
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'xylmxxyzzz' $'xylmxxyzz' $'' true
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'kkakyk' $'kkayk' $'' true
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'abcezadmdeba' $'adm' $'bcezeb' false
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'ma' $'lmxxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'eteacebbvattarrraattatv' $'eteacebbvattarrmaadamattatv' $'' true
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'bcdfghjklmnpqvqwxz' $'bcdfghjklmnpqvqwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'ical' $'asymmettrical' $'' true
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'kayakattceb' $'acebbb' $'kyktt' false
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'asymtdticaldadm' $'rotat' $'symdiclddm' false
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'arelerotratoresymmetr' $'asymmetr' $'loo' false
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'ev' $'evlmacebraccecarbe' $'' true
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'aa' $'tttrrttrtbcdfghrccecrjklmmnpqvkkykwxyz' false
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'abcedeceba' $'abcedceba' $'' true
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'rotatr' $'rotar' $'' true
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'mmaddadm' $'abcezadmdeba' $'' true
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'lmee' $'raceecarab' $'lm' false
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'kkaykmddmam' $'eabcedcebav' $'kkykmmm' false
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'bcdfghraccecarjklmnpaqvkkaykwxyz' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'t' $'' $'t' true
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'asymtdticaldadm' $'asymtdtticaldadm' $'' true
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'lmmlmeme' $'lme' $'' true
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'rotraatasymmetrr' $'abcedcracmadamece' $'ottsyt' false
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'tattkaayakasymmetrarrattat' $'abcedeba' $'tttkyksymmtrrrttt' false
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'kayakasymmetr' $'kayaammadadmk' $'setr' false
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'kkaakdmyak' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz' $'abcedebaxxyzxadmxzyz' $'fghrrjklnpqvkkkw' false
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'teacebbvattarrraattat' $'teacebbvattarrraattat' $'' true
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'eteacebbvattarrraattatv' $'eteacebbvkaadmyakattarrradmmaadamv' $'' true
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'abdcedeba' $'abcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'lmeacebe' $'asymmetrical' $'b' true
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'asymmetr' $'asymmetrtattarrattaasymmetricaltacecearriabcedebaxxyzxadmxzyzl' $'' true
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'kaadmadmyak' $'eteacebbvattarrradmmaadamattatvkaadmyaceak' $'' true
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'t' $'xxxyz' $'t' true
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'mddmam' $'atattarrattat' $'mddmm' false
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'raacecar' $'racecar' $'' true
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'abcedceba' $'abcedceba' $'' true
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'kaadmadmyak' $'asymmetr' $'kddk' true
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'dmmaaelerotratoreadam' $'dmmaaelerotratoreadam' $'' true
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'abcedeba' $'rrotratracecarabor' $'d' true
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'raccecar' $'bcdfghraccecarjklmmnpqvkkaykwx' $'' true
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'mrrotratormaadam' $'lmxxyz' $'rrotratoraada' false
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'raceckayakaceb' $'asymdaxadmxzyzmtrmmadam' $'ceckkceb' false
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk' $'kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk' $'' true
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'elerotratore' $'abcedebaxadmxzyz' $'lrotrtor' false
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'mmaddadm' $'xyz' $'mmaddadm' false
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'racecaeir' $'ttemadbcdfghraccecarjklmnpqvkkaykwlmmexyzv' $'i' true
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'tattarraattat' $'tattarraattat' $'' true
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'aa' $'lmmlmeme' $'aa' true
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'racracecrecaeir' $'lmeeev' $'racraccrcair' false
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'kaadkmyak' $'rotalmeetxyz' $'kdkk' false
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'raceckayakaceb' $'eteacebbvkaadmyakattarrradmmaadamv' $'' true
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba' $'kkaykmddmam' $'bcfghrccecrjlnpqvwxzbceeb' false
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'z' $'racmadameceaeir' $'z' true
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'madbcdfghraccecarjm' $'kaaadmyak' $'bcfghrccecrj' false
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'mmlmtattaammadadmrrattate' $'mmlmtattarrattate' $'dd' true
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'madbcdfghraccecarjklmasymmetricalnpqvkkaykwxyzam' $'madbcdfghraccecarjklmnpqvkkaykwxyzam' $'sti' false
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'maraceceardam' $'mmlme' $'araccarda' false
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'ammdadadm' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'mddraceceaam' $'asymtticaxyzl' $'ddree' false
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'dmmaadam' $'mmadam' $'' true
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'asymdaxadmxzyzmtrmmadam' $'abcezadmdeba' $'syxxytr' false
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'kayaameteacebbvattarrmaadamattatvmadadmk' $'kayaammadadmk' $'etecebbvttrrtttv' false
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'racecear' $'racece' $'' true
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'racmadamecaeir' $'bcdfghraccecarjklmmnpqvkkaykwxyz' $'i' true
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'xyz' $'yxyz' $'' true
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'tattarratttat' $'xymxxyzz' $'tattarratttat' false
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'maceddam' $'raacecar' $'mddm' true
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'aacbebbb' $'acebbb' $'' true
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'mmlmtattaammadadmrrattate' $'lmxxyz' $'tattaaadadrrattate' false
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'t' $'racrecaeeir' $'t' true
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'raacecar' $'ammadalmxxyz' $'rcecr' true
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'tattararattammadadmat' $'elerotratore' $'mmddm' false
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'tattrotrrarrakayakasymmetrttat' $'tattarrammaddadmttat' $'okyksye' false
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'teacebbvattarrraattat' $'taraceckayakacebttarraattat' $'v' true
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'kayak' $'elevelv' $'kayak' true
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'racmadameceaeir' $'mmaadamm' $'rceceeir' false
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'mdm' $'mdm' $'' true
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'racmmaddadmmadameceaeir' $'abcedceba' $'rmmmmmir' false
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'asytrmlevelmadam' $'adm' $'sytrlevel' false
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'abcattateba' $'abceadmdtattarraattateba' $'' true
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'eelevlevelzzeelv' $'eelevlevelzeelv' $'' true
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'emadbcdfdghracczecarjklmnpqvkkaykwlmmexyzamv' $'acracecare' $'mdbdfdghzjklmnpqvkkykwlmmxyzmv' false
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'asymmetriabcedebaxxyzxadmxzyzl' $'ev' $'asymmtriabcdbaxxyzxadmxzyzl' false
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'bcdfghjlmnpqvwxyz' $'abcdeba' $'fghjlmnpqvwxyz' false
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'asymmetriabcedebaxxyzxadmxzyzl' $'acracecareev' $'symmtibdbxxyzxdmxzyzl' false
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'abceadmdebbcdfghjklmnpqvwxyza' $'abceadmdeba' $'fghjklnpqvwxyz' false
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam' $'bcdfghjklmnpqvwxyz' $'earaearaeaastraa' false
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'ammadayz' $'ammadalmxxyz' $'' true
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'bcdfdqvwxyz' $'bcdfqvwxeccecaryz' $'' true
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'atattarrattat' $'mmaddadm' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'racmadamecaeir' $'bcdfghraccecarjklmmnpqvkkaytattarrakayakasymmetrttatkwxyz' $'i' true
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'tt' $'racrecaeeir' $'tt' true
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'kayakaaceb' $'kayakaaceb' $'' true
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'rrotrator' $'ma' $'rrotrtor' false
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'bcdfghfjklmnpqvqwabxyz' $'bcdfghjklmnpqvqwxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'eteacebbvattdmmaadamattatvkaadmyaceak' $'eteacebbvattarrradmmaadamattatvkaadmyaceak' $'' true
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'kayaracecarameteacebbvattarrmaadamattatvmadadmk' $'kayaammadadmk' $'rcecretecebbvttrrtttv' false
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'lmbcdfghraccecakrjklmnpqvkkaykwxyze' $'asymmetrical' $'bdfghkjknpqvkkkwxz' false
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'y' $'aab' $'y' true
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'lmeeev' $'lmeeev' $'' true
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'abceadmdebaaba' $'ev' $'abcadmdbaaba' false
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'raabcedebaxxyzxadmxzyzcecaeir' $'racecaeir' $'bdbxxyzxdmxzyz' false
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'racracecrecaeir' $'bcdfgasymtticaldadmhjklmnpqvwxyz' $'rrereer' false
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'asymtticaldadm' $'raceccear' $'symttilddm' false
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'mmaadam' $'mmaadaam' $'' true
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'bcdfghraccecakrjklmnpqvkkaykwxyz' $'admxymxxyzz' $'bcfghrcceckrjklnpqvkkkw' false
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'tattarraattat' $'lme' $'tattarraattat' false
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'abcezadmdeba' $'l' $'abcezadmdeba' false
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'mddam' $'mddam' $'' true
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'bcdfghraccecarjklmnpqvkkaykwxrotatoryz' $'xxyraceceartor' $'bdfghjklmnpqvkkkwz' false
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'tattarrammaddadmtatat' $'dmmaadam' $'tttrrttt' true
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'maraceceardam' $'maracecekayaracecarameteacebbvattarrmaadamattatvmadadmkaarda' $'' true
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'pqvkkaykwxyz' $'bcdfghraccecarjklmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'abcedebaxxyzxadmxzyz' $'tattarraatatat' $'bcedebxxyzxdmxzyz' false
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'ba' $'mmadadm' $'b' true
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'kaayakasymmetr' $'' $'kaayakasymmetr' false
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'asymmettricammadalmxxyzal' $'abcedebaxadmxzyz' $'sttrill' false
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'reaeir' $'lmemmadam' $'rir' true
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'asymdaxadmxzyzmtrmmadam' $'aab' $'symdxdmxzyzmtrmmdm' false
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'racceecar' $'bcdfghracceckwx' $'' true
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'mdam' $'tattarrattat' $'mdm' true
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'eteacebbvattarrradmmaadamattatv' $'dabcedeba' $'tvttrrrmmmtttv' false
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'bcdfghjklmnpqvqwxyz' $'tattarrakayakasymmetrttat' $'bcdfghjlnpqvqwxz' false
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'asymemexxydmmaaeacebbvdamzr' $'asymmetr' $'xxdcbbvdz' false
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar' $'rtattarrattaasymmetricaltar' $'dbdfghjknpqvkkkwxzbdbk' false
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'' $'xadmxzyz' $'' true
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'kaadmak' $'kaaadmak' $'' true
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'xabcattatebayz' $'xyz' $'abcattateba' false
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'aracecaraba' $'aa' $'rcecrb' false
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'maraceceaardra' $'maraceceaardra' $'' true
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'mmadim' $'dmmaaeacebbvdam' $'i' true
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'mmadadm' $'amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba' $'' true
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'mmaadaam' $'bcdfghfjklmnpqvqwabxyz' $'' true
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'bcdfghraccecarjklmnpqvkkaykwxyzxyz' $'dmmmaadam' $'bcfghrccecrjklnpqvkkykwxyzxyz' false
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'kayamamadadmk' $'kayakaceb' $'mmddm' false
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair' $'racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair' $'' true
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'tattrarrattat' $'racecmaeccecardmam' $'tttttt' true
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'ledmmaadamvebcdfqvwxeccecaryzl' $'xadmxzyz' $'levebcfqvweccecrl' false
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'abceadmdebbcdfghjklmnpqhvwxyza' $'abceadmdeba' $'fghjklnpqhvwxyz' false
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'bcdfghfjklmnpqvqwabxyz' $'bcdfghjklmnpqvvqwxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'mmaadaam' $'bcdfghklmnpqvqwabxyz' $'' true
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'reacecaeir' $'' $'reacecaeir' false
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'acbcdfghjklmnpqvqwxyzeb' $'dmmaadam' $'cbcfghjklnpqvqwxyzeb' false
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'racecara' $'racecarab' $'' true
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'lmeeev' $'eelevlevelzeelv' $'m' true
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'lmmemmadam' $'lmemmadam' $'' true
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'mmle' $'mmlme' $'' true
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'asymmrical' $'asymmrical' $'' true
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'kayaameteeacebbvattarrmaadamattatvmadadmk' $'reaeir' $'kymtcbbvttmdmtttvmddmk' false
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'emamadadmacebbv' $'reaeirmmaddadm' $'cbbv' false
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'asyimtticasymemexxydmmaaeacebbvdamzr' $'asyimtticaldadm' $'eexxeebbvzr' false
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'admm' $'tattarrammaddadmttat' $'' true
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'tattarrattartbcdfghraccekayakattcebcarjklmmnpqvkkaykwxyz' $'tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'asymmrical' $'rtattarrattaasymmetricaltacemaceddamcear' $'' true
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'kyak' $'llme' $'kyak' false
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'mdam' $'ll' $'mdam' false
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'lmemmamadam' $'lmemmadam' $'' true
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'abcedebaxxyzxadmxzyz' $'tattarraatata' $'bcedebxxyzxdmxzyz' false
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'abceadmdtattarraattateba' $'asymmrical' $'beddtttttteb' false
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'mrotararaceceardam' $'maraceceardam' $'ot' false
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'asytrmmadam' $'atattarrattat' $'symmdm' false
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'racceecar' $'racecear' $'' true
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'ammadamlmxz' $'ammadalmxz' $'' true
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'tattarraattat' $'lm' $'tattarraattat' false
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'asymtdticaldadm' $'kmmadaaeimmk' $'syttcl' false
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'asymdaxadmxzyzmtrmmadaeteacebbvattdmmaadamattatvkaadmyaceak' $'asymdaxadmxzyzmtrmmadam' $'eecebbvvkcek' false
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'elevzvelv' $'elevzvelv' $'' true
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'racmadamecaeir' $'racmadamecaeir' $'' true
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'lmme' $'asymttticaldadm' $'e' true
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'abcedebaxadmlmeacebeyzxadmxzyz' $'abcedebaxxyzxadmxzyz' $'l' true
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'el' $'elevzelv' $'' true
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'xxyrotator' $'xxyrotator' $'' true
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'abcedeba' $'akaaadmyakceb' $'' true
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'racmmaddadmmadameceaeirtattarraattat' $'teacebbvattarrraattat' $'mmdddmmdmi' false
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'asymttticaldadm' $'racrecaeir' $'symtttlddm' false
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'asymtdtticaldadm' $'asymtdtticaldadm' $'' true
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'lme' $'abcedcracmadamece' $'l' true
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz' $'abcedebaxxyzxbbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz' $'' true
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'mdamyz' $'abcedeba' $'mmyz' false
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'axymxxyzzsymdaxadmxzyzmtrmmadam' $'asymdaxadmxzymzmtrmmadam' $'' true
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'tearcebbvattarrraattat' $'teacebbvattarrraattat' $'' true
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'abcedexbaxxyzxadmxzyz' $'tattarasymtticaldadmata' $'beexbxxzxxzz' false
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'asymmrical' $'mmlmtattaammadadmrrattate' $'syic' false
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'mdamm' $'mdam' $'' true
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'ammdadadm' $'tattarrattartbcdqvkkaykwxyz' $'mmm' true
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'rrokaayakasymmetrtor' $'aeai' $'rrokyksymmtrtor' false
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'abcezadmdeba' $'abcezadmdeba' $'' true
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'asymmettrical' $'mmaadam' $'syettricl' false
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'mledmmaadamvebcdfqvwxeccecaryzleardam' $'mledmmaadamvebcdfqvwxeccecaryzleardam' $'' true
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'kkaykmddmam' $'rotrator' $'kkykmddmm' false
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'bcdfghjklmnpqvqwxasymmricalyz' $'eacebbv' $'dfghjklmnpqqwxsymmrilyz' false
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'racceecar' $'bcdfghrakcceckwx' $'' true
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'mledmmaadamvebcdfqvwxeccecaryzleardam' $'raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar' $'' true
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'kayakackaayakasymmetreb' $'abcedceba' $'kykkyksymmtr' false
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'reaeirmmaddadm' $'reaeirmmaddadm' $'' true
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'tattarrakayakasymmetrttat' $'tattarrakayakasymmetrttat' $'' true
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'elevlv' $'elevlv' $'' true
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'tattarraaattat' $'acracecareev' $'tttttt' true
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'raceecarab' $'raceecarab' $'' true
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'xadmxzyz' $'kaaadmyak' $'xxzz' false
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'abcdebea' $'madbcdfghraccecarjklmnpqvkaykwxyzam' $'' true
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'racceecar' $'asymmetr' $'ccc' true
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'asymttticttaldadm' $'asymttticttaldadm' $'' true
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'abc' $'' $'abc' false
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'abc' $'abc' $'' true
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'aaaaaaaaaa' $'b' $'aaaaaaaaaa' true
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'abcde' $'fghij' $'abcde' false
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'abcb' $'b' $'ac' false
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'abcdcba' $'ac' $'bdb' true
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'aasymmetrical' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'racecar' $'aa' $'rcecr' true
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'madaam' $'ab' $'mdm' true
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'asymmetrical' $'asymmetical' $'r' true
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'bcdfghjklmnpqvwxyz' $'bcdfghjklmnpqvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'asymmetical' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'racecar' $'eaei' $'rccr' true
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'asymmeetrical' $'asymmetical' $'r' true
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'aasymmetrical' $'lasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'asymrical' $'asymmetical' $'r' true
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'abcedeba' $'xyz' $'abcedeba' false
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'ba' $'xyz' $'ba' false
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'aasymmetacebcal' $'lasymmetrical' $'b' true
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'aei' $'aei' $'' true
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'level' $'level' $'' true
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'asymriical' $'asymrical' $'' true
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'aasyammetrical' $'aasyammetrical' $'' true
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'tattarrattat' $'asymriical' $'tttttt' true
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'eaei' $'aasyamcal' $'eei' false
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'aei' $'aasymmetacebcal' $'i' true
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'a' $'bcdfghjklmnpqvwxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'madaamasymmetical' $'ab' $'mdmsymmeticl' false
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'basymmetrbicala' $'ba' $'symmetricl' false
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'abcedeba' $'aceeb' $'d' true
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'tricaasymmeticall' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'z' $'or' $'z' true
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'tricaatsymmeticall' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'xyyz' $'xyz' $'' true
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'abcedeba' $'xy' $'abcedeba' false
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'mamdam' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'level' $'tattarrattatev' $'ll' true
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'aceb' $'z' $'aceb' false
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'mamadam' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'tricaatsymmeteicall' $'tricaatsymmeticall' $'' true
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'aei' $'tatxyyzatev' $'i' true
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'asymmeetricalkayak' $'xyz' $'asmmeetricalkaak' false
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'bcdfghjklwxyz' $'ab' $'cdfghjklwxyz' false
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'mamadaam' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'mamad' $'abracaecar' $'mmd' false
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'aasymmetrical' $'mamadam' $'syetricl' false
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'asymmeetrtattarrattaticalkayak' $'asymmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'ba' $'level' $'ba' false
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'tatxyyzatev' $'xyz' $'tatatev' false
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'aseaeiymrical' $'madaamasymmetical' $'r' true
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'xlmeyz' $'xyz' $'lme' false
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'abcedebaba' $'xy' $'abcedebaba' false
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'abracaecar' $'abracaecmamadaamar' $'' true
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'xyz' $'xyxz' $'' true
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'asyormmeetricalkayak' $'level' $'asyormmtricakayak' false
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'xbcdfghjklmnpqvwxyzz' $'xbcdfghjklmnpqvwxyzz' $'' true
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'ev' $'tricaatsymmeteicall' $'v' true
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'asymriical' $'level' $'asymriica' false
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'ror' $'level' $'ror' true
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'bcdfghjklwxyz' $'ba' $'cdfghjklwxyz' false
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'madaamasymmetical' $'xlmeyz' $'adaaastica' false
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'aasymmetrical' $'tricaatsymmeticall' $'' true
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'asymmriical' $'asymriical' $'' true
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'t' $'aa' $'t' true
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'tattarrattat' $'tattarrattat' $'' true
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'abrmamadamacecar' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'abmrmamadamacecar' $'abracecar' $'mmmdm' false
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'abcedasymmriicaleba' $'asymmeetricalkayak' $'bdb' true
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'basymmetrbicala' $'basymmetrbicala' $'' true
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'asymriical' $'asymriical' $'' true
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'aeai' $'aeei' $'' true
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'aasymmetrical' $'aracecar' $'symmtil' false
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'level' $'leevel' $'' true
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'mamadaaam' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'xyxz' $'asyormmeetricalkayak' $'xxz' false
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'abracecar' $'mamadam' $'brcecr' false
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'aasymmetrical' $'aasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'abasymriical' $'mabmrmamadamacecaradam' $'syiil' false
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'arxyzacecacr' $'arxyzacecar' $'' true
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'aasymmetrical' $'madaam' $'syetricl' false
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'asymmeetricalkayark' $'asymmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'abracaecar' $'mamad' $'brcecr' false
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'abmrmamadamacecar' $'ab' $'mrmmdmcecr' false
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'kayak' $'kayak' $'' true
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'abracecar' $'abracecar' $'' true
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'xyxz' $'xyz' $'' true
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'asymtmetrical' $'caceeb' $'symtmtril' false
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'caceeb' $'bcdfghjklmnpqvwxyz' $'aee' false
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'aei' $'aasymmetacebcaal' $'i' true
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'abracecar' $'abrmamadamacecar' $'' true
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'asymmetical' $'asytrical' $'mme' false
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'bcdfghjklmnpqvwxyfz' $'bcdfghjklmnpqvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'aeai' $'aasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'mamadaam' $'xlmeyz' $'aadaa' true
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'asyormmeetricalkayak' $'aasymmetacebcal' $'orrikk' false
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'asymmeetrical' $'mabmrmamadamacecaradam' $'sytil' false
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'aasymmetacebcaal' $'abracecar' $'symmtl' false
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'arxyzacecacrxy' $'arxyzacecacr' $'' true
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'mabmrmamadamacecaradam' $'xyz' $'mabmrmamadamacecaradam' false
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'xy' $'xy' $'' true
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'level' $'ltricaasymmeticalleevel' $'' true
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'tattarrattat' $'level' $'tattarrattat' true
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'aei' $'aasymmaeaietacebcaal' $'' true
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'tatxyyzatev' $'aasyamcal' $'ttxztev' false
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'z' $'z' $'' true
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'rmamadamacecar' $'abracecar' $'mmdm' false
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'lme' $'HM' $'lme' false
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'caceeb' $'t' $'caceeb' false
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'abcedeba' $'xtattarrattat' $'bcedeb' false
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'abcedeba' $'acasymriicaleeb' $'d' true
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'madaamasymmetical' $'xllmeyz' $'adaaastica' false
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'caceeb' $'caceeb' $'' true
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'arxyzacecacr' $'arxyzacecaeaiar' $'' true
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'eaei' $'' $'eaei' false
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'xtyz' $'xyxz' $'t' true
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'tricaasymmeticalacasymriicaleebl' $'xyz' $'tricaasmmeticalacasmriicaleebl' false
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'asytrical' $'ab' $'sytricl' false
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'aeei' $'kayak' $'eei' false
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'ab' $'madaamasymmetical' $'b' true
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'asymyriyical' $'asymriyical' $'' true
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'xyabcedebabaz' $'xyabcedebabaz' $'' true
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'rotbcdfghjklmnpqvwxyzator' $'rotator' $'bcdfghjklmnpqvwxyz' false
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'asymtmetrical' $'asymtmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'rmamadamacecaraeei' $'aaei' $'rmmdmccr' false
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'arxyzacecacrxy' $'arxyzaccecaacr' $'' true
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'mabmrmamadamacecaraadam' $'xyz' $'mabmrmamadamacecaraadam' false
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'madaamasiymmetical' $'ab' $'mdmsiymmeticl' false
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'aasymmaaasyammeatricaleaietacebcaal' $'aasymmaaasyammeatricaleaietacebcaal' $'' true
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'tricaasymmeticall' $'asymmetrotbcdfghjklmnpqvwxyzatorrical' $'' true
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'aasyamcal' $'aasyamcal' $'' true
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'aasymmetmrical' $'aasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'arxyzacecacr' $'arxyzacecacr' $'' true
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'aseaeiymrica' $'madaamasyaseaeiymricalmmetical' $'' true
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'aasymmaeaietacebcaal' $'aaesymmaeaeietacebcaal' $'' true
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'aasymmetrical' $'madmaam' $'syetricl' false
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'bcdfghjklmnpqvwxypz' $'bcdfghjklmnpqvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'z' $'abracecar' $'z' true
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'aseaeiymrical' $'aseaeiymrical' $'' true
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'aasymmetacebcal' $'xyz' $'aasmmetacebcal' false
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'level' $'leel' $'v' true
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'asymriyical' $'eaei' $'symrycl' false
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'tricaasymmeticalacasymriicaaleebl' $'xyz' $'tricaasmmeticalacasmriicaaleebl' false
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'tattarrattat' $'aasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'asymmeetrical' $'mabmrmamadamacecaram' $'sytil' false
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'level' $'arxyzaccecaacrleevel' $'' true
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'aammetrical' $'aracecar' $'mmtil' false
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'madaamasyaseaeiymricalmmetical' $'tattarrattat' $'mdmsyseeiymiclmmeicl' false
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'mamad' $'xylmmeyz' $'aad' false
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'aammetrical' $'aacecar' $'mmtil' false
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'aa' $'z' $'aa' true
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'xtyz' $'xtyz' $'' true
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'madaamasymmetical' $'asytrical' $'mdmmme' false
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'madaam' $'madaam' $'' true
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'bcdfghjklmnpqvwxypz' $'asytrical' $'bdfghjkmnpqvwxpz' false
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'marxyzaccecaacmrmadamabmrmamadamacecaram' $'mabmrmamadamacecaram' $'xyz' false
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'madaamasyasceaeiymricalmmetical' $'madaamasyaseaeiymricalmmetical' $'' true
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'xyz' $'asymmeetrical' $'xz' false
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'zz' $'abracecar' $'zz' true
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'asyaasymmetacebcalmmetrical' $'rotato' $'sysymmecebclmmeicl' false
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'xtyz' $'xtymadmaamz' $'' true
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'aeiaasymmetacebcaal' $'aei' $'symmtcbcl' false
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'rmamadamacecaraeei' $'mabmrmamadamacecaraadam' $'i' true
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'lelvel' $'level' $'' true
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'caceeb' $'aasyamcal' $'eeb' false
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'aeiaasymmetacebcaal' $'madam' $'eisyetcebcl' false
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'asymmeetricalkayark' $'asymmeetricalkayark' $'' true
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'abceedeba' $'abcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'abceedeba' $'abcedaeaia' $'' true
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'arxyzcacecacrxy' $'arxyzacecacrxy' $'' true
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'iaei' $'iaei' $'' true
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'arxyzacecacrxy' $'madam' $'rxyzceccrxy' false
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'asymmriical' $'ev' $'asymmriical' false
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'bcdfghjklwxyz' $'bcdfghjklwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'tricaasymmeticalacasymriicaleebl' $'madmaam' $'tricsyeticlcsyriicleebl' false
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'iaeiasyaasymmetacebcalmmetrical' $'asymmetrotbcdfghjklmnpqvwxyzatorrical' $'' true
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'xbcdfghjklmnpqvwxyzzaa' $'aa' $'xbcdfghjklmnpqvwxyzz' false
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'asymmeetrical' $'amadaamasyaseaeiymricalmmeticalbcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'asymmetrotbcdfghjklmnpqvwxyzatorrical' $'madaam' $'syetrotbcfghjklnpqvwxyztorricl' false
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'aaor' $'z' $'aaor' false
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'XtMIzX' $'tMIzX' $'' true
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'rotator' $'ba' $'rottor' true
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'asymrical' $'abcedebaasymmetical' $'r' true
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'aasymmetaycbasytricalebcaal' $'aasymmetaycasytricalebcaal' $'' true
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'asymmeetrical' $'asymmeetrical' $'' true
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'leel' $'leel' $'' true
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'mabmrmamadamacm' $'xyz' $'mabmrmamadamacm' false
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'tatxyyzatev' $'t' $'axyyzaev' false
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'arxyzacecar' $'xyz' $'aracecar' false
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'madaamasyasceaeiymricalmmetical' $'madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical' $'' true
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'madaam' $'madaamasyaseaeiymricalmmetical' $'' true
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'bcdfcghjklwxaacecatryz' $'baba' $'cdfcghjklwxcectryz' false
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'tatxyyzatev' $'xyabrmamadamacecarz' $'tttv' false
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'asytricalasytrical' $'asytricalasytrical' $'' true
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'aaor' $'aaor' $'' true
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'asymmriical' $'abracecar' $'symmiil' false
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'abracaecar' $'abracaecmamadaaasymmaeaietaceabcaalamar' $'' true
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'ambmrmamadamcar' $'ab' $'mmrmmdmcr' false
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'aseaeiymrical' $'aseaeriymrical' $'' true
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'bcdfghjkllwxyz' $'ab' $'cdfghjkllwxyz' false
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'abceedeba' $'abceedeba' $'' true
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'asymmeetricalkayak' $'abracecar' $'symmtilkyk' false
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'aasymmetacebcaal' $'aracbecar' $'symmtl' false
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'mamadaam' $'mamadaam' $'' true
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'mamadaaamabceedeba' $'abcedaeaia' $'mmm' true
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'rotbcdfghjklmnplqvwxyzator' $'rotbcdfghjklmnpqvwxyzator' $'' true
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'tricaaasymmeetricalkayarksymmeticall' $'tricaatsymmeteicall' $'kk' true
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'ba' $'bcdfghjklwxyz' $'a' true
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'asymmetrotbcdfghjklmnpqvwxyzatorrical' $'asymmetrotbcdfghjklmnpqvwxyzatorrical' $'' true
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'ambmrmamadamcarXtMIzX' $'XtMIzX' $'ambmrmamadamcar' false
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'abraccecar' $'abracecar' $'' true
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'bcdpfghjklmnpqvwxypz' $'bcdfghjklmnpqvwxypz' $'' true
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'xylmeyyz' $'xylmeyz' $'' true
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'level' $'leasymricalel' $'v' true
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'asymrical' $'asymrical' $'' true
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'abceedeba' $'lelvel' $'abcdba' false
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'madaamasyaseaeiymricalmmetical' $'tatatarrattat' $'mdmsyseeiymiclmmeicl' false
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'ev' $'asymmetrical' $'v' true
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'rmamadamacecaraeei' $'aei' $'rmmdmccr' false
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'xtyaammetricalz' $'asymmetical' $'xrz' false
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'mamada' $'abracecar' $'mmd' false
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'ba' $'basymmetrbicala' $'' true
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'mabmrmamadamacm' $'xy' $'mabmrmamadamacm' false
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'arxyzacecarxy' $'madam' $'rxyzcecrxy' false
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'z' $'zz' $'' true
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'asymmetical' $'yasymmetical' $'' true
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'xyz' $'xabracecartatatarrattatyz' $'' true
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'taaasymmetmricalrrattat' $'level' $'taaasymmtmricarrattat' false
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'xtyaammetrz' $'xtyaammetricalz' $'' true
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'zz' $'or' $'zz' true
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'ev' $'evabraccecar' $'' true
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'aasyammetrical' $'aseaeiymrical' $'t' true
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'aaeeisymrical' $'Jlxtasymmecal' $'iri' true
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'xbcdfghjklmabmrmamadamacecarnpqvwxyzz' $'xbcdfghjklmnpqvwxyzz' $'araaaaear' false
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'kaayak' $'kaayak' $'' true
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'tricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaall' $'xyz' $'tricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaall' false
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'aei' $'arxyzacecacrxy' $'i' true
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'aasymmetacebcaal' $'bcdfghjebaz' $'symmtl' false
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'maamad' $'xylmmeyz' $'aaad' false
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'rotattor' $'rotator' $'' true
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'madaamasymmetical' $'ror' $'madaamasymmetical' false
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'aasymmaetrical' $'lasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'abracaecmamadaamaer' $'abracaecmamadaamar' $'' true
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'asymmetical' $'madaamasiymmeticalasymmetical' $'' true
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'aceb' $'xy' $'aceb' false
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'racecar' $'aaa' $'rcecr' true
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical' $'asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical' $'' true
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'maadaammadamasymmetical' $'maadaamasymmetical' $'' true
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'racecaar' $'eaei' $'rccr' true
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'asyormmeetricalkayak' $'asyormmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'mabmrmamadamacm' $'xtricaasymmeticall' $'bd' false
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'tricaasymmeeticalacasymriicaleebl' $'madmaam' $'tricsyeeticlcsyriicleebl' false
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'aammetirical' $'aracecar' $'mmtiil' false
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'ba' $'bcdfghjklwxy' $'a' true
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'asymmeetrical' $'mabmrmamadamacecaradamasymmeetrtattarrattaticalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'madaammammadaambcdfghjklmnpqvwxyfzasymmetical' $'madaammammadaamasymmetical' $'bfghjknpqvwxfz' false
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'z' $'oor' $'z' true
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'asyaasymmaeeietacebcalmmetrical' $'asyaasymmetacebcmalmmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba' $'tricaatsymmeticall' $'dvbdb' false
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'bcdfghjklwabracaecmamadaaasymmaeaietaceabcaalamarxyz' $'bcdfghjklwxyz' $'araaemamaaaasmmaeaietaeaaaamar' false
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'aatricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaallsymmetacebcal' $'xyz' $'aatricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaallsmmetacebcal' false
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'asasymmeetricalytrical' $'asyormmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'eaeei' $'aasyamcal' $'eeei' false
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'bcdpfghjklmnpqvwxypz' $'madaamasyaseaeiymricalmmetical' $'bpfghjknpqvwxpz' false
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'aasymmaetrical' $'ylasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'asymriyical' $'abracaecar' $'symiyil' false
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'bcdpfghjklmnpqvwxypz' $'madaamasyaseaeiymricalammetical' $'bpfghjknpqvwxpz' false
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'aasymmaetrical' $'aasymmaetrical' $'' true
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'mabmrmamadamacm' $'mabmrmamadamacm' $'' true
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'asykormmeetricalkayak' $'madmaam' $'sykoreetriclkyk' false
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'eaei' $'mabmrmamadamacecaJlxtadam' $'i' true
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'xyxz' $'xyxz' $'' true
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'madam' $'aabracaecarb' $'mdm' true
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'aseaeiymrical' $'madaamasymetical' $'r' true
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'bba' $'ba' $'' true
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'basymmetrbmaadaamasymmeticalicala' $'aba' $'symmetrmdmsymmeticlicl' false
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'tatxyyzatev' $'tatxyyzatev' $'' true
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'bcdfghjklmnpkqvwxypvz' $'bcdfghjklmnpqvwxyz' $'' true
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'aaei' $'aaei' $'' true
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'mamad' $'mamad' $'' true
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'madaamasyasceaeiymricalmmetical' $'asymmetrical' $'d' true
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'yasymmetal' $'aracecar' $'ysymmtl' false
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'bba' $'aracecar' $'bb' true
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'abracaecmamadaaasymmaeaietaceabcaalam' $'abracaecmamadaaasymmaeaietaceabcaalamar' $'' true
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'tatxyyzzatev' $'tatxyyzatev' $'' true
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'rotator' $'abracecar' $'otto' true
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'aseasymmeticalaeasymmriicalmrical' $'aseaemrical' $'yty' true
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'tricasymmeticall' $'tricaatsymmeticall' $'' true
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'aaeeisymrical' $'bcdfghjklmnpqvwxyz' $'aaeeisria' false
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'bcdfghjklmnpqvwxyz' $'or' $'bcdfghjklmnpqvwxyz' false
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'tattarttat' $'aasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'yasymmetical' $'tricaaasymmeetricalkayarksymmeticall' $'' true
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical' $'kayak' $'smmsmmetrotbcdfghjlmnpqvwxztorricletricl' false
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'mamdam' $'oylasymmetricalasykormmeetricalkayak' $'d' true
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'aassymmetrical' $'aracecar' $'ssymmtil' false
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'asymmeetrtattarrattaticalkayak' $'aei' $'symmtrtttrrtttclkyk' false
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'aeiasymriical' $'asymriical' $'e' true
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak' $'aasymmetacebcal' $'orririkrkirikk' false
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'asyormmalkayak' $'asyormmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'lasymmetrical' $'lasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'tricaasymmeticalacasymriicaleebl' $'tricaasymmeticalacasymriicaleebl' $'' true
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'level' $'ltricaasymmeticel' $'v' true
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'xtattarrattleasymricalelt' $'xtattarrattleasymricalelt' $'' true
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'xtattarrattat' $'z' $'xtattarrattat' false
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'abracecar' $'abrmabcdfghjebazcecar' $'' true
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'asymmetricalz' $'oor' $'asymmeticalz' false
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'acaeb' $'xyy' $'acaeb' false
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'abcedasym' $'abcedasymmra' $'' true
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'xxymlmmeyyzy' $'xxylmeyzy' $'' true
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'lasymmetrical' $'aasymmetacebcal' $'ri' false
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'zz' $'asymical' $'zz' true
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'tatxyyzatev' $'aeai' $'ttxyyztv' false
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'iaeiasyaasymmetacebcalmmetrical' $'iaeiasyaasymmetacebcalmmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'abmrmamadamacecar' $'bcdfghjklwxyz' $'amrmamaamaear' false
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'alsymriyical' $'asymriyical' $'' true
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'xtyz' $'xty' $'z' true
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'or' $'or' $'' true
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'z' $'abracecear' $'z' true
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'asymrical' $'tricaasymmeticalacasymriicaleebl' $'' true
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'aasymmetrical' $'aasymmetmrical' $'' true
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'easymmeetricalkayark' $'asymmeetricalkayarkev' $'' true
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'asymmasymmetrotbcdfghjklmpqvwxyzatorricaletrical' $'asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical' $'' true
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'z' $'amadaamasyaseaeiymricalmmeticalbcedeba' $'z' true
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'z' $'madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical' $'z' true
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'rotator' $'asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'xyxz' $'xlmeyz' $'' true
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'leracecarveracecarl' $'leasymricalel' $'v' true
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'aasymmetacebcaal' $'ev' $'aasymmtacbcaal' false
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'abaxylmyzmeyz' $'xylmyzmeyz' $'aba' true
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'ylasymmetrical' $'ylasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'arrxyzacecacr' $'arxyzacecaeaiar' $'' true
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'asymmriical' $'xxylmeyzy' $'asriica' false
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'abcaceeb' $'bab' $'ccee' false
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'caaceeb' $'arxyzacecaeaiar' $'b' true
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'asasymmeetricalytrical' $'amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba' $'' true
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'bcdfghjkllwxyz' $'xylmeyz' $'bcdfghjkw' false
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'rotatorxylmmeyz' $'z' $'rotatorxylmmey' false
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'bab' $'rmamadamacrotbcdfghjklmnpqvwxyzatorecaraeei' $'' true
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'racecaar' $'cracecaar' $'' true
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'cecaraadam' $'xyz' $'cecaraadam' false
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'lelel' $'madaamasymetical' $'' true
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'madaamasymmetical' $'bcdfghjklmnpqvwxyz' $'aaaasetia' false
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'ev' $'aasymmetacebcaal' $'v' true
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'asymmetmadaamrxyxzical' $'aasymmetaycbasytricalebcaal' $'dxxz' false
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'lelvel' $'abceedeba' $'llvl' false
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'yasymmetal' $'aracecaaaar' $'ysymmtl' false
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'aseaeiymrica' $'aseaeiymrica' $'' true
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'xyabrmamadamacecarz' $'aracecar' $'xybmmdmz' false
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'aeiasymriical' $'asymamadaamatattarrattatevsyaseaeiymricalmmeticalbcedebaiical' $'' true
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'aaei' $'cecaraadam' $'i' true
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'basymmetrbmaadaamasymmeticalicala' $'abba' $'symmetrmdmsymmeticlicl' false
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'asymmetical' $'asymrical' $'et' false
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'madaamasyaseaeiymrtattarrattatevicalammetical' $'aacecar' $'mdmsysiymttttttvilmmtil' false
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'aei' $'ev' $'ai' false
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'madaamasymmetical' $'leevel' $'madaamasymmtica' false
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'iasymmetical' $'asymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'abracecear' $'madmaam' $'brcecer' false
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'xtyaammetrz' $'xyzaaei' $'tmmtr' false
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'XtMIzX' $'tMaceebIzX' $'' true
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'xxymlmmeyyzy' $'asytricalabcedasym' $'xxz' false
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'ltricaasymmeticel' $'ltricaasymmeticel' $'' true
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'abcedasym' $'abmadaamasyasceaeiymricalmmeticalcedasymmra' $'' true
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'rmamadamacecar' $'abcedasymmriicaleba' $'' true
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'bcdfghjklmnpqvwxlyz' $'abcedasym' $'fghjklnpqvwxlz' false
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'mamdaam' $'madaam' $'' true
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'asasymmeetriasymmeticalicalytrical' $'asyormmeetricalkayak' $'' true
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'asymmeetrical' $'asymmeetricasl' $'' true
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'xbcdfghjklmrmamadamacecarnpqvwxyzz' $'xbcdfghjklmnpqvwxyzz' $'raaaaear' false
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'madaam' $'mbcdfghjebazaam' $'' true
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'aasymmaetrical' $'ylmasymmetrical' $'' true
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'abcedeba' $'xabracecartatatarrattatyz' $'d' true
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'tricaasymmeeticalacasymriicaleebl' $'aaor' $'ticsymmeeticlcsymiicleebl' false
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'bcdfghjebaz' $'bcdfghjebaz' $'' true
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'arxyzazcecacr' $'arxyzacecar' $'' true
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'level' $'eleevel' $'' true
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'tricaasymmeticalacasymriicaleebl' $'tricaasymmeticalacasymriicaebl' $'' true
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'aaeasyormmeettricaaasymmeetricalkayarksymmeticallricalkayaki' $'aaei' $'syormmttrcsymmtrclkyrksymmtcllrclkyk' false
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'aasymmaetrical' $'ylacal' $'smmetri' false
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'arxyzazcecacr' $'ylmasymmettricaasymmeticalacasymriicaleeblrical' $'xzz' false
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'xyabcedebabaz' $'kayak' $'xbcedebbz' false
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'maam' $'xylmmeyz' $'aa' true
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'abba' $'abba' $'' true
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'amamada' $'lmxbcdfghjklmnpqvwxyzzaa' $'' true
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'asymmasymmetrotbcdfghjklmpqvwxyzatorricaletricalam' $'am' $'sysyetrotbcdfghjklpqvwxyztorricletricl' false
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'arxyzacecacr' $'xllmeyz' $'araccacr' false
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'mamabmrmamadamacecaradambmrmamadamacm' $'mabmrmamadamacm' $'e' true
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'asasymmeetricalytrical' $'yasymmetical' $'rr' true
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'XtMIzX' $'xllmeyz' $'XtMIX' false
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'madaamasyasearoreiymricalmmetical' $'tatatarlasymyriyicaltricaasymmeticeltat' $'do' false
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'cacebasymmetrbicalaeb' $'cacebasymmetrbicalaeb' $'' true
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
hep_chunk_0006
hep_chunk_0007
hep_chunk_0008
hep_chunk_0009
hep_chunk_0010
hep_chunk_0011
hep_chunk_0012
hep_chunk_0013
hep_chunk_0014
hep_chunk_0015
hep_chunk_0016
hep_chunk_0017
hep_chunk_0018
hep_chunk_0019
hep_chunk_0020
echo OK
