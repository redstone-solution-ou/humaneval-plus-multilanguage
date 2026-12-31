source ./solution.sh

# check N EXPECTED A B: EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( cycpattern_check "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false $'xyzw' $'xyw'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 true $'yello' $'ell'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 false $'whattup' $'ptut'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true $'efef' $'fee'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 false $'abab' $'aabb'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true $'winemtt' $'tinem'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false $'hello' $'olelh'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 true $'abcdefg' $'cde'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 false $'banana' $'nab'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false $'python' $'nthy'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 false $'onomatopoeia' $'onat'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 true $'racecar' $'race'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true $'mississippi' $'sis'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 true $'coffee' $'ffeco'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true $'programming' $'ammiprogr'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 false $'anagram' $'margana'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 true $'mississipi' $'mississipi'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false $'scdeis' $'sis'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false $'python' $'nythy'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true $'marganaa' $'marganaa'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true $'anagram' $'anagram'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false $'nthny' $'nythny'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false $'ntnabhny' $'nthny'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false $'nthnyanagram' $'nythny'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false $'racanagramecar' $'race'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false $'racanagrameca' $'race'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false $'banana' $'nthnyanagram'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false $'pyammscdeisiprogrthon' $'pyammiprogrthon'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false $'mississipi' $'mississipionomatopoeia'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 true $'missiissippi' $'sis'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 true $'race' $'race'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true $'racanagramecaanagram' $'anagram'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 true $'mississippi' $'siss'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false $'coffee' $'ffolelheco'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false $'miffecossissipi' $'miffescossissipi'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false $'ntnabhny' $'anagrammiffescossissipi'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 true $'mississispi' $'mississispi'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 true $'marganaaffolelheco' $'marganaaffolelheco'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false $'mississispi' $'mississispii'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false $'abcdefg' $'cmississipionomatopoeiade'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false $'bananamissiissippi' $'nthnyanagram'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 true $'coffeemississpi' $'coffeemississpi'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 true $'mississispi' $'i'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false $'hoeollo' $'olelh'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false $'nythy' $'miffecossissipi'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false $'onomatopoeia' $'nythy'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 false $'abcdefdg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false $'nthny' $'xbQkq'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false $'mnythnyisssissipi' $'mississicdepi'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false $'racanagrameca' $'racanagrameeca'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false $'racecar' $'marganaamarganaaffolelheco'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false $'olelnab' $'olelh'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 true $'marganaaffolelheico' $'marganaaffolelheico'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false $'hoeollo' $'olelolelnabh'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false $'sffecocdeis' $'sis'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false $'onamississipit' $'onat'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 true $'racmarganaamarganaaffolelheco' $'rac'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false $'onomatopoeia' $'olelh'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 true $'racanagrameca' $'racanagrameca'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false $'b' $'nthnyanagram'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false $'marganaamarganaaffolelhe' $'marganaamarganaaffolelheco'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 true $'xbQkq' $'xbQkq'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false $'onmargafolelhecoat' $'onomatopoeia'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false $'rac' $'racmarganaamarganaaffolelheco'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 true $'' $''
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false $'pyon' $'nythy'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false $'nythy' $'anagrammiffescossissipi'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 false $'scmarganadeis' $'sis'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false $'ammiprogr' $'marganaaffolelheco'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false $'cdde' $'cde'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false $'scmargeanadeis' $'scmarganadeis'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false $'pyon' $'nythnythnyy'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 true $'onomatopoeia' $'onomatopoeia'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false $'onat' $'sis'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 true $'coffeemississpisis' $'sis'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false $'onomatopoeia' $'olelhh'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false $'abcdefg' $'cmississispide'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false $'siss' $'iscracecardeis'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false $'ntnabhny' $'nthbananany'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true $'siolelhhs' $'siolelhhs'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false $'onamississipit' $'onamiffescossissipit'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false $'ffeco' $'coffee'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false $'cdde' $'coffee'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 false $'fffeco' $'coffee'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false $'sisss' $'siiss'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 false $'anagraracescmarganadeiscarmmiffescossissipi' $'anagraracecarmmiffescossissipi'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false $'anagraracescmarganadeiscarmmiffescossisisipi' $'anagraracecarmmiffescossissipi'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false $'ntonamiffescossissipithbfffenany' $'nthbfffenany'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false $'python' $'nyth'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 true $'scmarganadeis' $'scmarganadeis'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false $'oleelh' $'olelh'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 true $'racanagramecar' $''
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 false $'racanagrameeca' $'mississispi'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false $'cmissipssispide' $'cmississispide'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 true $'nabb' $'nab'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false $'misracanagramecarsissispi' $'mississispi'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false $'misracanagramecarsissispi' $'mississiispi'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 true $'coffecoffeemississpisianagrams' $'siss'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false $'mississipi' $'mississmisracanagramecarsissispiipi'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false $'pyammscdeisiprogrthon' $'mississippi'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 true $'coffee' $'coffee'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 true $'sisssonamississipit' $'siis'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false $'hhelnythyo' $'olelh'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false $'mississipi' $'mississmisracanagramecarsisssispiipi'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 false $'coffeemississpisis' $'ssmarganaaffolelhecois'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false $'marganaaffolelheco' $'racanagrameeca'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 false $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false $'abcdefghijklm' $'njkl'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false $'lmno' $'onom'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 true $'abcd' $'cdab'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false $'powerful' $'furpowl'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 true $'abcdefghijklmnopqrstuvwxyz' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false $'abcdefg' $'gabc'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false $'manipulation' $'ationmani'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false $'logarithmic' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 true $'thmicgloa' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 false $'thmicgloa' $'othmicgloa'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 true $'onom' $'onom'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 false $'onnom' $'onom'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 true $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false $'abcdefghijklm' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false $'lthmic' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false $'abcdefghijklm' $'njkononm'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false $'abcdefghijklm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false $'abcdefghijklm' $'thmicgloagabc'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false $'hijklm' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false $'oonom' $'thmicgloagabc'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 false $'thmicgl' $'othmicgloa'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 false $'abecdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true $'oonom' $'oonom'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 false $'cdb' $'abcd'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false $'logarithmic' $'cdb'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false $'njknjkjl' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 false $'onnom' $'lthmic'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 false $'manipulation' $'thmicgloagabc'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false $'abthmicgloacdefghijklm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false $'oonom' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 true $'abcdefghijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false $'logarithmic' $'oonom'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 false $'manipulation' $'oonom'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 false $'abcdlthmicefg' $'gabc'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false $'powerful' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 true $'ationmani' $'ationmani'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 false $'othmicgloa' $'ationmaninom'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false $'abcd' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false $'cdb' $'abdcd'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 false $'powerful' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 false $'abecdefg' $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'onom'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 true $'ationmanninom' $'ationmanninom'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 true $'lmono' $'onom'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 true $'cdab' $'cdab'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 false $'yzabcdefghijklmnopqrstuvwx' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 false $'cda' $'ationmani'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'ationmaninom'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 false $'abcdefghijklm' $'abecdefg'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false $'furpowl' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 false $'hijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 false $'thmicgloa' $'abthmicgloacdefghijklm'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 false $'oonom' $'njknjk'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true $'lmono' $'lmono'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 false $'cda' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false $'cddb' $'abdcd'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false $'manpipulation' $'ationmani'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'abationmaninomecdefg'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 false $'ationmanninom' $'aionmanninom'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 false $'aionmanniino' $'aionmannino'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 false $'thicgloanjkothmicgloanjkl' $'thmicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 false $'thmicgl' $'powerful'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 false $'manpipulacdation' $'ationmani'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 false $'onnom' $'logarithmic'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 false $'abcdefghijklmnopqrstuvwxyz' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 true $'onnom' $'onnom'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 false $'hijklm' $'ononom'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true $'njknjkl' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true $'abcdefghijkllmonom' $'abcdefghijkllmonom'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 true $'gabc' $'gabc'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 false $'abationmaninomecdefg' $'onom'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 true $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false $'cdbb' $'abcd'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 true $'thmicgloanjkotthmicgloagabccgloanjkl' $'thmicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 true $'cdb' $'cdb'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 true $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb' $'cdb'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 false $'hithicgloanjkothmicgloanjkljklm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 false $'abcdlthmicefg' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 false $'thmicgl' $'powerfabthmicgloacdefghijklmul'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 true $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 false $'bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 false $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderful' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false $'abcdefghlijklmnopqrstuvwx' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 false $'abwcdefghijklmnopqrstuvwxyz' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 false $'thmicgloa' $'lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 false $'abthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcccccbbaothmiccgloaaacccabcdcbbaaabc'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'oonom'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 false $'abcdefghijlm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 false $'cdab' $'cbdab'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 false $'manpipulacdation' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 true $'njkononm' $'njkononm'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 false $'abecdefg' $'abccdefg'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false $'abwcdefghijklmnopqrstuvwxyz' $'njkononm'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 false $'dcdb' $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 false $'dcdb' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 false $'lthmicthmicgl' $'thmicgloagabc'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 true $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 false $'aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'ationmtann'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 false $'aionmanninom' $'onom'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false $'abcd' $'cdaaionmanniino'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 false $'abcdefghijlm' $'manipulation'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 false $'adbcd' $'ababthmicgloacdefghijklmcd'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 false $'abwcdefghijcklmnopqrsthuvwxyz' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false $'vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'hijklabationmaninomecdefgm'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'abc'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 true $'aaionmanninotii' $'aaionmanninotii'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 false $'gabc' $'abdcd'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 false $'abbcd' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 false $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 false $'njknjkjl' $'ationmani'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'aabationmaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 false $'bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabc' $'bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 false $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful' $'bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 false $'furpowol' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg' $'abcdltabcdefghijklmnopqrstuvwxyzhmicefg'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 false $'njkl' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 false $'thmicgl' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 true $'yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx' $'yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 false $'njknjkjl' $'lthmicthmicgl'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 false $'oonooom' $'njknjk'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false $'powerful' $'furporwl'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false $'dabbcd' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'lmno'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 false $'cddb' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 false $'acbbbcd' $'abbbcd'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 false $'bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'ationmanninom'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 true $'othmicgloa' $'othmicgloa'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 false $'abcdefghijklmnopqaionmanninorstuvwxyz' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 true $'hijklm' $'hijklm'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false $'hijkl' $'ononom'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 false $'lthmic' $'ationmani'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 false $'abcdefghijlm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 false $'thmicgloanjkotthmicgloagabccgloanjkl' $'thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 true $'oonm' $'oonm'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 false $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb' $'cbdb'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 true $'abcudefghlijklmnopqrstuvwx' $'abcudefghlijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 false $'ationmtann' $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 false $'abababababababababababbbbaaaaccbbaaaccccabbaaaccbaa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abcdhijklm'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'abcd'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 false $'nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'ationmtann'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 false $'abcdefg' $'ggabc'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 false $'furpowl' $'abationmaninomecdefg'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 false $'bbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 false $'manpipulation' $'ationman'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 true $'abcdefghijlm' $'abcd'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 false $'njkl' $'hijklm'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 false $'aionmannino' $'manipulation'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 false $'abcdefghijklmnopqaionmanninorstuvwxyz' $'njadbcdknjk'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 false $'hijklm' $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg' $'abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 false $'manpipualation' $'ationman'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 false $'ationmaninom' $'furpowl'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 false $'manpipualation' $'yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 false $'abbcbd' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false $'cdab' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 false $'antionmani' $'ationmani'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 false $'abcdefghijklmnopqrstuvwxyz' $'njknjk'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 false $'abcadefghijklm' $'cdab'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 false $'aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'furpowl'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 false $'ationmanninom' $'ationnninom'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 true $'gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'gabc'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 true $'abcdefghijklmnopqrstuvwxyz' $'abcdefghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 false $'bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 false $'njknjkmanipulation' $'gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 false $'ationmani' $'ationmanninom'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 false $'njadbcdknjk' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 true $'abcdefghijkllmonom' $'abcdefghijkll'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 false $'aionmannino' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 true $'abc' $'abc'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 false $'ationnninom' $'abthmicgloacdefghijklm'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false $'ababthmicgloacdefghijklmcd' $'abcdltabpcdefghijklmnopqrstuvwxyzhmicefg'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 false $'abcdefghijlm' $'njkononm'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false $'adbcd' $'abcdefghijlm'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 false $'abcdefghijklm' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 false $'powerfabthmicgloacdefghijklmul' $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 false $'thmicgloa' $'thicgloanjkothmicgloanjkl'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 false $'thimicgloa' $'othmicgloa'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 false $'abcadefghijklm' $'dcdab'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 false $'aaionmanninotii' $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 false $'ationnninom' $'vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false $'manipation' $'ationmani'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 false $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'njknjabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaakl'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 false $'manpipulacdation' $'njkl'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 false $'manipulation' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 false $'thmicmgloa' $'abthmicgloacdefghijklm'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 true $'ononom' $'ononom'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'abbcbd'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 false $'lthmicdac' $'ationmani'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 false $'thmigcgloa' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 false $'furpornjknjkwl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 true $'abcdefcdaaionmanniinoghijklm' $'abcdefcdaaionmanniinoghijklm'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 false $'ithmicgloanjkotcbdabmicgloagabccgloanjkl' $'thmicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 false $'abcdefghijklmnopkqrstuvwxyz' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 false $'abwcdefghijcklmnopqrsthuvwxyz' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 false $'abcdefhijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'hijklabationmaninnomecdefgm'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 false $'hijklabationmaninomecdefgm' $'abcdefghijlm'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 false $'abcadefghijklm' $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 false $'abcd' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false $'abcdceffg' $'ggabc'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 false $'aionmanninom' $'aihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznronmanninom'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 false $'manpipulacdation' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 false $'cbdb' $'cbbbacccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false $'hijkl' $'njkononm'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 false $'ationmtann' $'ationmani'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacabcdefghijkllmonomaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 false $'abkwcdefghijcklmnopqrsthuvwxyz' $'abwcdefghijcklmnopqrsthuvwxyz'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccationnninombothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 false $'thl' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 false $'abcdefghijklmnopqrstuvwxyz' $'njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 false $'aionmanninom' $'abcdefghijlm'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true $'cbdab' $'cbdab'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 false $'ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic' $'ationmani'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 false $'aaionmanni' $'aaionaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmmanninotii'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 false $'ccbbbacccbbaothmaicgloaaaccccbbaaabcdbda' $'abcdefghijklmnopkqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false $'abcdefghijlthlm' $'manipulation'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 false $'cbdab' $'cdab'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 false $'thmiacgloa' $'abthmicgloacdefghijklm'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 false $'abcdefghijklmnopqrstuvwxyz' $'yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 true $'lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic' $'lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 true $'vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 false $'ationnninom' $'thmigcgloa'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abecdbefg'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggthmicgloagabcunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abecdbefg'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 false $'bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'lmono'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'thmicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 false $'powerful' $'fpurpowl'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false $'njabcdefghijklmnopkqrstuvwxyzknjkl' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false $'abcdefghijlm' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 false $'abijlm' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false $'njadbcdknjk' $'abcdefghlijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 false $'onnom' $'lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 false $'manpipualation' $'thmicmgloa'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 false $'abcudefghlijklmnopqrstuvwx' $'acbbbcd'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 false $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom' $'ationman'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 false $'aionmanninomationmtann' $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false $'hmicgloa' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 false $'thmi' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 false $'thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl' $'cbbbacccbbaothmaicgloaaacccdb'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 false $'abdcbd' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 true $'lomno' $'lomno'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 false $'aioonmannino' $'manipulation'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 false $'thmicmmgloa' $'thmicmgloa'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false $'njknjkabcdefghijkllmdonom' $'abcdefghijkllmonom'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom' $'atiodabbcdnman'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 true $'llthmicdac' $'lthmicdac'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 false $'thimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloa' $'thimicgloa'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'cdb'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 false $'manipulation' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 false $'abcdltabcdefghijklmnopqrstuvwxyzhmicefg' $'lmono'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg' $'abcdltabcdefghijklmnopqrstuvwxyzhmicefg'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 false $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb' $'cbbbacccbbaothmaicgloaaacccdb'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 true $'njnknjkononmnjk' $'njnknjk'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 false $'thmiacgloa' $'aationmaninomcbbbcd'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 false $'ationnninom' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 false $'llthmicdaationmtannc' $'llthmicdac'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 false $'bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 false $'bbbaaaaccbbaaaccccabbbaaaccccccbbzderfulbaionmanninombaaabc' $'bbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabc'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 false $'njadbcdknjk' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklm' $'vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 false $'opowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderfuloonom' $'ooonom'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlhirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false $'cbdab' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 false $'abcudefghlijklmnopqrstuvwxcbdab' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 false $'aationmaninomcbbbcdabcdefghijklmnopqrstuvwxyz' $'njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 true $'powerful' $'powerful'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 false $'bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'ooonom'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 false $'othmicabcdefghijklmloa' $'othmicgloa'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 false $'antionmani' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 false $'adbcd' $'lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 false $'cbbbacccbbathmaicgloaaaccccbbaaabcdb' $'abbcbd'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 false $'bbbaaaaionnjknjkmanipulationbaaabc' $'ationmanninom'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaafurpornjknjkwlcccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 false $'abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false $'abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 true $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 false $'hijkjlabationmaninomecdefgm' $'lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'llmno'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 false $'cbdb' $'cdab'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 false $'onnom' $'lththmicmmgloaic'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 false $'abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'gabrcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 false $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false $'abcd' $'ccdab'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 true $'cddab' $'cddab'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 false $'cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb' $'abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc' $'aionomanninom'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 false $'lthmicthmicgl' $'nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 false $'abdcaionomanninm' $'abdcd'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 false $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'ooonom'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'abcdefghijkll'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 false $'abkwcdefghijabcdcklmnopqrsthuvwxyz' $'adbcd'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 false $'alam' $'abdcbd'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 false $'nl' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 false $'abcdefghijklmnopkqrstuvwxyz' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 false $'abbcd' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 false $'manpipulacdation' $'acbbbcd'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 false $'vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'oonom'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 false $'gabc' $'gabwcdefghijcklmnopqrsthuvwzabc'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 true $'ooonomonom' $'onom'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 false $'hijklm' $'furpowl'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 false $'abcdlthcmicefg' $'gabc'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 true $'abcd' $'abcd'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 false $'abcdefghijlthlm' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 false $'thmicgl' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaionmanninomationmtannaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg' $'oonom'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 false $'gabcvnzrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 false $'thmi' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false $'furpornjknjkwl' $'cbbbacccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 false $'thmigcggloa' $'thmigcgloa'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 false $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg' $'abwcdefghijcklmnopqrsthuvwxyz'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 false $'ativnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzdonnninom' $'vnzrhmweyyvvinugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 false $'abcdefghijlm' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 false $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz' $'abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 false $'thmicgl' $'thmiabcdltabpcdefghijklmnopqrstuvwxyzhmicefgcgl'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 false $'lthmic' $'bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 false $'abbcbad' $'abbcbd'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 false $'hijkjlabationmaninomecdefgm' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 true $'bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 false $'furpornjknjkwl' $'njkononm'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 true $'abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz' $'abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 true $'oonooom' $'oonooom'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 true $'yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx' $'yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 false $'njknjkl' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 false $'antiongabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcmani' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 false $'njknjkjl' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 false $'manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdipulacdation' $'njkl'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 false $'furbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwl' $'cbbbacccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 false $'lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd' $'ationmani'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 false $'ationmtann' $'ononooom'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 false $'abcudefghlijklmnopqrstuvwxcbdab' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 false $'bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc' $'abcdefghijlm'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 true $'abcdefghijklmnopkqrstuvwxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 true $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 true $'frurpowol' $'frurpowol'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 false $'cdab' $'cdabb'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 false $'ationmanni' $'ationmani'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 false $'dcdb' $'ationmani'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 false $'hmicgloa' $'thmicgabcdefgoa'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 false $'abcdlthmicebbbaaaaccbbthmicgabcdefgoaaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg' $'bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 true $'aionmanninocdab' $'cdab'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 false $'abcadefghijklm' $'cbbbacccbbaothmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 false $'thmicgloanjkotthmicgloagabccgloanjkl' $'thmicgloanjkotthmicgloagabccgloabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabkwcdefghijcklmnopqrsthuvwxyzabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcnjkl'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaaccccacbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 false $'l' $'njkl'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 false $'thmicgloanjkotthmicgloagabccgloanjkl' $'thmlicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 true $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm' $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 false $'njkononm' $'nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 false $'abkwpowerfabthmdicgloacdefghijklmulcdefghijcklmnopqrsthuvwxyz' $'aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 false $'abcdefghijlm' $'ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 false $'lthmicthmicgl' $'lththmicmmgloaic'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 false $'logarithmic' $'njknjk'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 false $'manilpulation' $'oonom'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 false $'maanipulation' $'manipulation'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 false $'furpornjknjkwl' $'cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 false $'aioonmanninom' $'obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 true $'vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 false $'lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl' $'njknjkjl'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 false $'abcd' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 false $'abcd' $'cdaaiino'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 false $'ggabc' $'abcdhijahbbcbadklm'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 true $'yzabcdrstuvwx' $'yzabcdrstuvwx'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 false $'aabecdefg' $'abccdefg'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 false $'ooonomonomabijlm' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 false $'omanipation' $'ationmani'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false $'vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false $'abcdefghijlthlm' $'ationmaninom'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 false $'onnom' $'lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccaabcdefghijklmnopqrstuvwxyzbbaaaaccccbbaaaaccccbbaaaccccbbaaic'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 true $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 false $'on' $'onnom'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'abecdbefg'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 false $'thmigcggloa' $'bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 false $'abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbacbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 false $'aioonmanninoaabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomm' $'aioonmanninom'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'thmicgloanjkotthmicgloagabccgloanjkl'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 false $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful' $'abbcbd'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 false $'bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc' $'nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 false $'llthmicdaationmtaonnc' $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 false $'vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd' $'vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 true $'ationmanninomanpipulationm' $'ationmanninom'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 true $'lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd' $'lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 false $'aationmaninomcbbbcd' $'vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 true $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 false $'abcudefghlijklmnopqrstuvwxcbdab' $'abcdefghijklmnopqaionmanninorstuvwxyz'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 false $'abcdefghijlthlm' $'tationmaninom'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjk'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 false $'othmicabcdefghijklmloa' $'thimicgloa'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 false $'abcdefghijklm' $'njknjabcdhijklmkl'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 false $'njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaathmigcggloaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'abcdefghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 false $'abcdhijahnjknjkbbcbadklm' $'abcdhijahbbcbadklm'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 false $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful' $'abcdfrurpowcdabbol'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 false $'thmi' $'thmabcdefghijklmnonjknjkabbbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccdefghijkllmdonompqrstuvwxyzicgl'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 false $'manipuabcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfglation' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 false $'abwcdefghijcklmnopqrsthuvwxyz' $'aationmaninomcbbbcd'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 false $'abcudefghlijklmnopqrstuvwxcdaaionmanniinocbdab' $'abcdefghijklmnopqaionmanninorstuvwxyz'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 true $'thmicgl' $'thmicgl'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 true $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 false $'althmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic' $'cdaaionmanniino'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 false $'lmno' $'aaionmanninotii'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 false $'abdcaionomanninm' $'othmicabcdefghijklmloa'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 false $'abcudefghlijklmnopqrstuvwx' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 true $'ccdb' $'ccdb'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 false $'aioonmannino' $'manipoulation'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 false $'thmggabcicmmgloa' $'thmicmgloa'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 false $'ationnninnom' $'vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 true $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 false $'njknjkjl' $'abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 false $'ggabc' $'abcdhijahbbcbithmicgloanjkotcbdabmicgloagacbccgloanjkladklm'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 false $'bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 false $'aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'lmabcdefghijlmno'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'aabationmaninomecdefgtionationmanninomanpipulationmninom'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 false $'abcdefghijklmnopkqrstuvwxyz' $'llthmicdaationmtannc'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 true $'yzabcdefghijklmnopqrstuvwx' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 false $'abcdfrurpowcdaabbol' $'abcdfrabdcdurpowcdaabbol'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 false $'manipatiabccbadklmon' $'manipatiabcdhijahnjknjkbbcbadklmon'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 false $'aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'furpowl'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 false $'vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdllthmicdaationmtaonncnaolmshzd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 false $'abbcbad' $'abationnninnomad'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 false $'aionmanninomationn' $'aionmanninomationmtann'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'thmicgloanjkotthmicgloanjkl'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 false $'aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm' $'faabationmaninomecdefgtionationmanninomanpipulationmninomwl'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 false $'abdcd' $'abcd'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 false $'logarithmic' $'cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 false $'atnionmaninom' $'ationmaninom'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 true $'bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 false $'cbd' $'cdab'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 false $'gabc' $'gabcvnzllthmicdacrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghklm'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 true $'aionmananinocdab' $'cdab'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 false $'thmicgloagabc' $'ationmani'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm' $'njknjkl'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 false $'bbbcaaaaccbbaaaccccabbaaacccccbbalthmicthmicglaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'bbbcaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 false $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'lomno'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 false $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainumanipulationzderful' $'powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmainjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmcgloaaaccccbbaaabcderful'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 false $'lthmic' $'lthaionmanninommic'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 false $'bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 false $'vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirjainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 false $'atioanmanninomanpipulationm' $'abcdcefffg'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc' $'bbbaaaacbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbfurbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwlbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 false $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom' $'thmigcgloa'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 false $'thmigcgloa' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'ccdb'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 false $'abbcd' $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 true $'furpowowl' $'furpowowl'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 false $'abcdefghijklmnopqrstuvtwxyz' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 false $'dcdb' $'gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraiznugnaolmshzdc'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 false $'cbbdab' $'obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 false $'bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc' $'aabationmaninomecdefgtionationmanninomanpipulationmninom'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaacccacbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccabbaaaccccbbaaacccacbbaaabc'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 false $'gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm' $'thmicgloagabc'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 true $'lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl' $'lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 false $'atiaonmani' $'ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 false $'bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 false $'onomm' $'onombvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false $'bbbaaaaccccbbaaaaccccbbanaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 false $'vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquhvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd' $'thmicgloanjkotthmicgloanjkl'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 false $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 false $'abbcd' $'njadbcdknjk'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'cbbdab'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 false $'abecdefmag' $'abthicgloanjkothmicgloanjklccdefg'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'hijklagm'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 false $'bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkabcdefghijklmnopqrstuvwxyzihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 true $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc' $'cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 true $'abccd' $'abccd'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 true $'manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation' $'manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 false $'powerful' $'agabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconomtionma'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 false $'thmimanpipulacdationcmmgloa' $'thmicmgloa'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 false $'ationmannbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjkinom' $'nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 false $'' $'abc'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 true $'abc' $''
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 false $'hello' $'loh'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 true $'ab' $'ba'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 true $'abcde' $'eabcd'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 true $'aaaaa' $'a'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 true $'abcd' $'dabc'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 false $'abcd' $'dcba'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 true $'abcabc' $'cabcab'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 false $'abcdefghijklm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 false $'abcdefghijklm' $'njjkl'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 true $'njkl' $'njkl'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 false $'powferful' $'furpowl'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 false $'powferful' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa' $'gabc'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 false $'gabc' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false $'abcdefghijklm' $'abcdefgjklm'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 false $'onom' $'furpowl'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 true $'njkabcdefgjklml' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 false $'abcdefghijklm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 false $'ationmani' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 false $'abcdefgjklm' $'njjkl'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 false $'thmicghloa' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 false $'abcdefghijklm' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 false $'thmvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdicghloa' $'thmicghloa'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 true $'abcdeefg' $'abcdeefg'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 true $'yzabcdefg' $'yzabcdefg'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 false $'yzabcdefghijklmnopqrstuvwx' $'ationmani'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 false $'yzabcdefg' $'furpowl'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 false $'yzabcdefg' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 true $'logarithmic' $'logarithmic'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 false $'furabcdefghijklmpowl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 false $'njkl' $'nljkl'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 false $'anmani' $'ationmani'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 false $'logiarithmic' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 true $'thmicghloagabc' $'gabc'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 false $'abcdnljklefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 false $'aebcdefg' $'yzabcdefg'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 false $'njlogiarithmickl' $'njkl'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 false $'furabcdefghijklmpowl' $'abcdefghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 false $'abcdefghijklm' $'yzabcdefg'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 false $'abicdefghijklm' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 true $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation' $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 false $'abcdefghijklm' $'powerful'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 false $'gabmanipultationc' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 false $'abcdefghijklm' $'abcdefghijkanmanilm'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 false $'gabmanilmnopulationc' $'gabmanipultationc'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 false $'thmicgloa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 true $'knjkabcdefgjkclml' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 true $'abcdnljkleationmanifg' $'abcdnljkleationmanifg'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 false $'powerful' $'abcdeffghijklm'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 false $'abcdefm' $'njkl'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 false $'anmani' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 false $'abcd' $'thmicghloa'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 true $'ul' $'ul'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 true $'nnjkl' $'njkl'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 false $'gabmanipulationc' $'gabmanipaulationc'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 false $'mthmicgloa' $'nnjkl'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 true $'gabmanipulationc' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 false $'abcdefghijklm' $'abcdnljklefg'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 false $'nanmani' $'ationmani'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 false $'abcdefghijklm' $'abcdefm'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 true $'gabcnjkl' $'njkl'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 true $'anmanai' $'anmanai'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 false $'gabmanilmnopulationc' $'gabmanipultatioc'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 false $'abcdg' $'abcdeefg'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 true $'gabmanipaulationc' $'gabmanipaulationc'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 true $'furpowl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 false $'abcdefm' $'mthmithmicghloagabccgloa'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 false $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 false $'njkabcdefgjklml' $'powerful'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 false $'furpowl' $'furpownnjkll'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 false $'abcdefghijklm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 false $'abklm' $'abcdefgjklm'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 false $'abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 true $'abcdefam' $'abcdefam'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl' $'atioanmaninmuli'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa' $'powferful'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 false $'anmanai' $'ul'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 false $'abcdefghijklm' $'abcanmanidefghijklm'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 false $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'powerful'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 true $'abcdefghijkanmanilm' $'abcdefghijkanmanilm'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfg' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 false $'gabmanipaulationc' $'abcdnljklefg'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 false $'njkabcadefgjklml' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 true $'powferful' $'powferful'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 false $'nj' $'njkl'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 false $'nnjkl' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 false $'abcdeefg' $'abcdthmicghloagabceefg'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 false $'abcdefghijklm' $'abcdefghhijkanmanilm'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 false $'yzabcfdefg' $'yzabcdefcg'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 false $'abcdefghhijkanmanilm' $'anmanai'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 false $'abcdefgabklmhijklm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'gabmanipultatioc'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 false $'logiarithmic' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 false $'nj' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 true $'gabmanonc' $'gabmanonc'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 false $'gabmanipulltatioc' $'gabmanipultatioc'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 false $'thmicghloagabc' $'abcdnljklepowerfulfg'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 false $'gabmanipultatioc' $'ationmani'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 false $'abcdefm' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 false $'abcdefgabklmhijklm' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 false $'yzabcdefg' $'furpabcanmanidefghijklmowl'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 false $'abcdefghijabcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'powerfunj'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 false $'abcdefghijklm' $'abababababacccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 false $'nnjgabmanipultationnck' $'nnjgabmanipultationck'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 false $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck' $'nnjgabmanipultationnck'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 false $'furpownnjkll' $'powerful'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 false $'yzabcdefcg' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 false $'thmicghloa' $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 false $'cdab' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 false $'furpowull' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 false $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 false $'anmaini' $'anmani'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 false $'abcdefggabchijklm' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 false $'gabcnjkl' $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 false $'onomnjkabcdefgjklml' $'lmno'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 false $'yzabcdefg' $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 false $'anmaini' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 false $'nnjkl' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 true $'gabcnjkl' $'gabc'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 false $'aabcdefghijkanmanilmbcdefghijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 false $'ationmani' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 false $'gabmanipultatioc' $'ationmanni'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 false $'gabmanonc' $'gabmanipultatioc'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 false $'njkabcdefgjklml' $'abcdefghijkanmanilmm'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 true $'nnjgabmanipultationnck' $'nnjgabmanipultationnck'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 false $'gabmanipulltatgioc' $'thmicghloa'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 false $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjkl' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 false $'logarithmic' $'thmicglofurpowulla'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 false $'logaritic' $'logarithmic'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 false $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani' $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 false $'nnnnjgabmanipultationckjkl' $'mthmicgloa'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 true $'njkabcdefgjkclml' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 false $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani' $'powerfulnjkl'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 false $'ul' $'uationmannil'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 false $'cgabc' $'gabnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanic'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 false $'gabmanipulationc' $'gabcdnljklepowerfulfgabmanipulationc'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc' $'gabmanipultatioc'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa' $'njkl'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 false $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani' $'abklm'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 false $'abcdefam' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 false $'abcdefghijklmnopqrstuvwxyz' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg' $'nnjkl'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 false $'abcdg' $'abcdeeabcdfg'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 false $'anmanni' $'nbbbaaaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 false $'abcdefghijgklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 false $'gabmanipultatioc' $'anmanai'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 false $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 false $'cdabb' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 false $'abicdefghijkmlm' $'anmaini'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 false $'nnjgabmanipultationck' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 false $'acgabacfg' $'acgabcfg'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 true $'abcdthmicghloagabceefg' $'abcdthmicghloagabceefg'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 false $'logiarithmic' $'cgabc'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 false $'cdabb' $'abababababababaaaccccbbaccccbbaa'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 false $'gabc' $'gabmabnipulationc'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 true $'powrfunj' $'powrfunj'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 false $'anmayzabcdefcgii' $'anmaini'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 false $'njlogiarithmickl' $'yzabcdefg'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 true $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani' $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 false $'gabmanipulltatgioc' $'hmicghloa'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa' $'abababababacccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 false $'gabcnjkl' $'atioanmaninmuli'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 false $'logiarithmic' $'abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 false $'nnjkl' $'thmicgloaabkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 false $'logarithmic' $'thabcdefghhijkanmanilmmicgloa'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 false $'abcdthmicghloagabceefg' $'abcdefghijkanmanilmm'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 false $'njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 false $'gabmanipulaanmannitionc' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 false $'nnjkl' $'njjkl'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc' $'gabmanipultatioccgabc'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 true $'abababababababaaacccccbbaccccbbaa' $'abababababababaaacccccbbaccccbbaa'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 true $'alogiarithmic' $'logiarithmic'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 false $'njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani' $'powerful'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 false $'abcdefa' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 false $'thmicghloagabc' $'abcdnljklepowebrfulfg'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 false $'njkabcdefgjklml' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 false $'nnjgabababababababaaaccbaationnck' $'nnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnck'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 false $'' $'ul'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 false $'nnjgabmanipulthgnaolmshzhdwmnmvznrationck' $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 true $'furpownnjkll' $'furpownnjkll'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 true $'abcdefghabcdefghijklmnopqrstuvwxyzijklm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 false $'acchmicghloadabbgabacfgnjjkl' $'accdabbgabacfgnjjkl'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 false $'abcdnljklefg' $'gabmanipulltatgioc'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 false $'abcdeffghijklm' $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'abcanmanidefghijklm'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 false $'hmicghloa' $'cgabcthmicgloa'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 false $'abcdefghijkjlm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 true $'ulabcdeeabcdfg' $'ul'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 false $'anmana' $'anmanagabmanilmnopulationci'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 true $'ationmani' $'ationma'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 false $'njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani' $'abcanmanidefghijklmpowerful'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 false $'abcdefghijkanmaniabcdefmlm' $'abababababacccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 false $'knjkaefgjkclml' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 false $'njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmani' $'abcanmanidefghijklmpowerful'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 true $'abcdefghijkfurabcdefghijklmpowllm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 false $'abcdnljkleffg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 false $'mthmithmicghloagabccgloa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 false $'oonom' $'furpowl'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 true $'yzabcdefg' $'yzabcde'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 false $'logiarithmic' $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 false $'yzabcdefg' $'acbgabcfg'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 false $'ul' $'ull'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbnnjgabmanipultaa' $'powferful'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 false $'nabcdefgnjkl' $'njjkl'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 false $'p' $'powferfl'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 false $'gabc' $'nnjkl'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 true $'abcdefgjklm' $'abcdefgjklm'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 false $'gabmanipultationc' $'gabmanipulaticdabbonc'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 false $'abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa' $'abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 true $'gabcnjkl' $'gabcnjkl'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 false $'acchmicghloadabbgabacfgnjjkl' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 false $'logiaritlhmic' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbcccbbaa'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 false $'abcdeghijklm' $'abcdefgjklm'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 false $'njkmabcdefgnjkclml' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 false $'gabcnjkl' $'gnabcnjkl'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 true $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 false $'abcdefam' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 false $'l' $'ull'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 false $'abklm' $'gabmabnipulationc'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 false $'ul' $'abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaull'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 false $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr' $'manilpulatilon'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 false $'acchmicghloadabbgabacfgnjjkl' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 false $'yzabcdeefg' $'yyzagbcdefg'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 false $'anmaini' $'abababababacccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 true $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 false $'agabmanipulltatiocbcdefa' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 false $'logarithmic' $'thmicgla'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 false $'gabcnjkkl' $'gabcnjkl'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 false $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation' $'manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 true $'alogiarithmic' $'alogiarithmic'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 false $'logarithnnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnckmic' $'logarithmic'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 false $'yzabcdefghijklmnopqrstvnzrhmweyycserwzggunqinzqkihnhzduvwx' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 false $'abcdefg' $'gagabmabnipulationcbc'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 false $'manilpulatilon' $'abcdeefg'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 false $'ationmani' $'aebcdefg'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 false $'abcdanljklefg' $'manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccgabcthmicgloacccbcccbbaa' $'gabmanipulatacgabcfgionc'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 false $'powerfunj' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 true $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 false $'ationmlmnoani' $'ationmani'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 false $'nnjgabmanipfurpownnjkllultationck' $'nnjgabmanipultationck'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 false $'gabmanonc' $'abcdeeabcdlogariticfg'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 false $'furpogabmanoncwull' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 false $'nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck' $'nnjgabmanipultationanck'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 true $'abcanmanidefghijklm' $'abcanmanidefghijklm'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 false $'gjabcnjkl' $'atioanmaninmuli'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 true $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 false $'abcdefghijkanmanilm' $'furpowull'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 true $'anmanii' $'anmani'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 false $'gabmanipaulationc' $'gabc'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 false $'logaritic' $'ul'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 true $'manipulatilon' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 false $'abcanmanidefghijklm' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 false $'anmanii' $'logiarithmic'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 false $'gabgc' $'gabc'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 false $'aebcdefg' $'yzadefg'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 false $'gabcnjkl' $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaagagabmabnipulationcbcaccccbbaaaaccccbbaaaccccbbaaulation'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 false $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajklm'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 false $'abcdefghijkjelm' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 true $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm' $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 false $'yyzagbthmicglafg' $'yzabcdeezfg'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 false $'yyzagbthmicglafg' $'njkl'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 true $'mtulabcdeeabcdfghmithmicghloagabccgloa' $'mtulabcdeeabcdfghmithmicghloagabccgloa'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 false $'nbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 false $'njkabcdefgjkclml' $'uationmannil'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 false $'gabmanipulaanmannitionc' $'gabmanipulataionc'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 false $'nnnnjgapbmanipultationckjkl' $'gabcdnljklepowerfulfgabmanipulationc'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 true $'gabmanipulltatgioc' $'gabmanipulltatgioc'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 true $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa' $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 false $'thmicgloa' $'abababababababababababbbbaaaabcdefgabklmhijklmaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 true $'abababababababaaacccccbbaccccbbaapowferful' $'l'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 false $'abcdefghijkfurabcdefghijklmpowllm' $'abcdecgabclm'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 false $'nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl' $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 false $'abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa' $'abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 false $'abcdefghijkanmanil' $'furpowull'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 false $'yzabcdefcg' $'abcdefgjklm'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 true $'abcdnljkleffgknjkabcdefgjkclml' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 false $'manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation' $'njkabcadefgjklml'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 false $'aabcdefghijkanmanilmbcdefghijklm' $'abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'anmanagabmanilmnopulationci'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 false $'abcdefklmpowllm' $'abcdefghijklm'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 false $'mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica' $'mtulabcdeeabcdfghmithmicgahmloagabccgloa'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 true $'abcdnljkleffgknjkabcdeafgjkclml' $'abcdnljkleffgknjkabcdeafgjkclml'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 false $'aabcdefghijkanmanilmbcdefghijklm' $'abcdefghiljklm'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 false $'nnjkl' $'anmanagabmanilmnopulationci'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 false $'abcdefgjklm' $'abcdefgjkljm'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 false $'yzabcfdefg' $'abababababababaaacccccbbaccccbbaa'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 true $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 false $'gabcnjbkl' $'atmioationmlmnoanianmaninmuli'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 true $'ngabmanonc' $'gabmanonc'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 false $'njkabcdefgjklml' $'wpowerful'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl' $'gabmanipultatioccgabc'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 false $'gagabmabnipulationcbc' $'gagabmabnipulatiabcdoncbc'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 false $'nnjkl' $'thmicgloaabkbbbaacaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 false $'abababababababaaaccccbbaccccbbaal' $'abcdefghijkanmanilmm'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 false $'cdbb' $'cda'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 false $'logiarithmicacgabacfg' $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 false $'gabjkl' $'njkl'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 false $'yzabcdefghijklmnopqrstuvwx' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 false $'cdbb' $'yzabcdefghijklmnopqrstuvwx'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 false $'logiarithmicagabmanipulatacgabcfgionccgabacfg' $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 false $'abababababababaaaccccbbaccccbbaal' $'abcdefghijkannjjklmanilmm'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 false $'mtulabcdeeabcdfghmithmicghloagabccgloa' $'powerfunj'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 false $'abcdefghijgklm' $'uationmannil'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 false $'mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica' $'nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 false $'furpownnjkll' $'furnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanipownnjkll'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 false $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 false $'abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm' $'abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 false $'abababababababaaacccccbbaccccbbaa' $'mthmicgloa'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 false $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'abcdefghijkannjjklmanilmm'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 false $'abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbaccgabcthmicgloacccbcccbbaa' $'gabmanipulatacgabcfgionc'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 false $'atioanmaninmuli' $'abcdefghijkannjjklmanilmm'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 false $'abcdefghijkaanmanilmm' $'abcdefghijkanmanilmm'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 true $'gabmanipulcdabtatiocc' $'gabmanipulcdabtatiocc'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 false $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjabcanmanidefghijklmlqcuvdnxlirainugnaolmshzduvwx' $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 false $'abababababababaaaccccbbaccccbbaal' $'aabcdefghijkanmanilmbcdefghijklm'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 false $'l' $'manipulatilon'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 false $'gabcdnljklepowerfulfgabmanipulationc' $'anmana'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 true $'yyzagbthmicglafg' $'yyzagbthmicglafg'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 true $'atiionmathmicgloa' $'atiionma'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolknjkabcdefgjkclmld'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 false $'abcpowerfulnjkldeghijklm' $'abcdeghijklm'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 false $'abcdeeabcdlogariticfg' $'om'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 false $'thmicgloa' $'yzabcfdefg'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 false $'nanmani' $'atiaonmani'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 false $'fuwrpowl' $'furpowl'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 false $'gabcnjkl' $'bgnabcnjkl'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 true $'acchmicghloadabbgabacfgnjjkl' $'acchmicghloadabbgabacfgnjjkl'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 false $'nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'njkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 false $'gabmianipulcdabtatiocc' $'gabmanipulcdabtatiocc'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 false $'aabcdefghijkanmanilmbcdefghijklm' $'ul'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 true $'anmani' $'anmani'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 false $'logiaritlchmic' $'logiaritlhmic'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 true $'nj' $'nj'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 true $'ationmannfurpogabmantiionmaanoncwull' $'ul'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 false $'nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck' $'abcdefghabcdefghijklmnopqrstuvwxyzijklm'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 false $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'powerfunbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkll'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 true $'nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl' $'nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 false $'ationmafurpogabmanoncwull' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 false $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr' $'njkabcdefgjklml'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 true $'njkabcadefgjklml' $'njkabcadefgjklml'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 false $'abcabcdefghijklmnopqrstuvwxyzdnljklepowerfulfg' $'abcdnljklepowerfulfg'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 false $'abcdefghiljklm' $'thmicgla'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 false $'yzabcdenljkyzabcdeefglfg' $'yzabcdyzabcdefghijklmnopqrstuvwxenljklfg'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 true $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 false $'yzabcdefghijklmnopqrstvqnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlqatiaonmaniuvdnxlirainugnaolmshzduvwx'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 false $'gabcdnljklepowerfulfgabyzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwxationc' $'gabmanipulationc'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 false $'furpogabmanoncwull' $'yzabcfdefg'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 false $'logarithmic' $'manipulation'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 false $'hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr' $'knjkabcdefgjkclml'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 false $'bbbaaaaccbbaaaccccabbaaaccaccccbbaaabc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 false $'vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd' $'abcdeeabcdfg'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 true $'logarithmicabcdefggabchijklm' $'logarithmic'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 false $'abcpowerfulnjkldeghijklm' $'gabmanipaulationc'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 false $'acchmicghloadabbgabacfgnjhjkl' $'acchmicghloadabbgabacfgnjjkl'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 true $'abcdefghijkl' $'abcdefghijkl'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 false $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl' $'gabmanipulltatgioc'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 false $'nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl' $'abcdefam'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 false $'abicdefghijkmaabcdefghijkanmanilmbcdefjghijklmlm' $'abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 false $'nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl' $'gabmianipulcdabtatiocc'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 false $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani' $'powerfulnjkl'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 false $'gabmanipulaanmannitionc' $'ggabmanipulataionc'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 false $'powlerfulnjkl' $'powerfuulnjkl'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 false $'gjabcnjkl' $'nnnnjgapbmanipultationckjkl'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 false $'abcdefghijklmnopqrstuvwxyz' $'nnjkl'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 false $'abcanmeanidefghijklm' $'abcanmanidefghijklm'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 false $'logiaritahmic' $'abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 false $'gagabmabnipulatiabcdoncbc' $'abcdefghabcdefghijklmnopqrstuvwxyzijklabcanmanidefghijklmm'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 false $'abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm' $'njkabcadefgjklml'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 false $'gabmanipaulationc' $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 false $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm' $'abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghnbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkliajklm'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 false $'thmicglanmanaoa' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 false $'nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl' $'powerful'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 false $'yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 false $'njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaacccncbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani' $'abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaacccaaccccbbaaabclm'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 false $'bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc' $'thmicgloa'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 false $'njkabcadefgjklml' $'abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 false $'anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmanibcdefghijklm' $'thmicghloagabc'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 false $'furpownnjkll' $'atmioationmlmnoanianmaninmuli'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 false $'nnnnjgabmanipultationckabcdnljkleffgknjkabcdeafgjkclmljkl' $'mthmicgloa'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 false $'thabcdefghhijkanmanilmmicgonomloa' $'thabcdefghhijkanmanilmmicgloa'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 false $'gabcnnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfgjkl' $'gabcnjkl'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 false $'acchmicghloadabbgabacfgnjjkl' $'nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 false $'anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbacbbaaaccccbbaakabcjklanmanibcdefghijklm' $'thmicghlcgabcthmicgloaoagabc'
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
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
