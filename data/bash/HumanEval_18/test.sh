source ./solution.sh

# check CASE STRING SUBSTRING EXPECTED
check() {
  local c=$1; shift
  local expected=$3 got
  got=$(how_many_times "$1" "$2")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'' $'x' 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'xyxyxyx' $'x' 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'cacacacac' $'cac' 4
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'john doe' $'john' 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'ababa' $'aba' 2
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'abcdefg' $'efg' 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'abababab' $'aba' 3
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'hello world' $'o' 2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'aaaabbbbcccc' $'bb' 3
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'12211221122' $'122' 3
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'racecar' $'car' 1
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'mississippi' $'ss' 2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'thequickbrownfox' $'fox' 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'fizzbuzz' $'zz' 2
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'aaaabbbbccccc' $'bb' 3
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'bbb' $'bb' 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'zz' $'bbb' 0
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'122' $'zz' 0
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'bb' $'bb' 1
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'misracecarsissippi' $'ss' 1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'abababab' $'fox' 0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'e' $'e' 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'thequickbrownfox' $'thequickbrownfox' 1
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'bb' $'thequickbrownfox' 0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'fizzbuzz' $'fizzbuzz' 1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'122' $'12mississippi2' 0
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'aaacarabbbbcccc' $'efg' 0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'hello world' $'fox' 0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'ababa' $'ababa' 1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'fizzbuzz' $'fizzzbuzz' 0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'12mississippi2' $'efg' 0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'hello worrld' $'ababao' 0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'thebquickbrownfox' $'thequickbrownfox' 0
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'aaacarabbbbcccc' $'aaacabrabbbbcccc' 0
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'zz' $'ababao' 0
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'thequickbrrownfox' $'thequickbrrownfox' 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'hello woorrld' $'abaabaaoo' 0
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'aaaabbbbcccc' $'thequickbrownfox' 0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'abababab' $'hello woorrld' 0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'zz' $'efhello worrldssg' 0
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'fiuzzbuzz' $'efg' 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'aaaabbbcbcccc' $'hello woorrld' 0
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'bb' $'bssb' 0
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'zz' $'zz' 1
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'12hello woorrld' $'zz' 0
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'bbaaaabbbcbcccc' $'bssb' 0
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'sss' $'sefhello worrldssgs' 0
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'fiuzzbuzz' $'aaaabbbbccccc' 0
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'efg' $'hello woorrld' 0
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'ababathequickbrownfox' $'abaaba' 0
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'efgg' $'12mtheqabaabaaoouickbrrownfoxississippi2' 0
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'bb' $'mississippababao' 0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'fizzbuzz' $'fizzzbbbzz' 0
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'sss' $'sfizzzbbbzzss' 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'ccar' $'rccar' 0
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'efg' $'abaabaabcdefg' 0
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'bbaaaabbbcbccc' $'bbb' 1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'hello world' $'oo' 0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'fizzbuz' $'zzz' 0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'aaaabbbcbcccc' $'aaaaabbbcbcccc' 0
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'hello lwoorrld' $'hello lwoorr' 1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'eg' $'egccarfiuzzbuzz' 0
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'12211221122' $'1222' 0
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'efg' $'efg' 1
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'ss' $'ssfizzzbbbzzsss' 0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'zz' $'zzz' 0
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'s1222bssbs' $'s1222bssbbs' 0
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'12hello woo1rrcarld' $'zz' 0
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'hello worrlod' $'ababao' 0
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'sfizabaabazbbbzzss' $'sfizabaabazbbbzzsabcdefg' 0
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'ezzbuzz' $'essfizzzbbbzzssszzbuzz' 0
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'zz' $'zmississippababaoz' 0
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'mississiezzbuzzpi' $'ss' 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'eg' $'eg' 1
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'abababab' $'ab' 4
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'12hello woorrld' $'zzz' 0
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'efgbbaaaabbbcbcccc' $'efgbbaaababbbcbcccc' 0
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'hello woorrld' $'hello worldaaacarabbbbcccc' 0
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'aba' $'aba' 1
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'ef12mtheqabaabaaoouickbrrownfoxississippi2g' $'effg' 0
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'ezzbuzz' $'efg' 0
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'cgareg' $'careg122' 0
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'122bbaaaabbbcbcccc11221122' $'1221122112aaaabbbcbcccc2' 0
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'sefhello worrldssgs' $'aaaaabbbcbcccc' 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'fiuababathequickbrownfoxzzbuzz' $'fiuizzbuzz' 0
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'zzz' $'z' 3
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'fizzbuzz' $'effg' 0
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'caregsfizabaabazbbbzzss122' $'cggareg' 0
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'fiuzzbuzz' $'egfg' 0
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'hellol lwoorr' $'hellol lw' 1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'12mtheqabaabaaoouickbrrownfoxississippi2' $'efgg' 0
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'12hello whello lwoorroorrld' $'zabababab' 0
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'zz' $'zzzz' 0
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'hello lwoorr' $'zz' 0
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'efg' $'effizzbuzzfg' 0
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'efg' $'egfg' 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'zef12mtheqabaabaaoouickbrrownfoxississippi2gz' $'zz' 0
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'hello woorrld' $'whello woorrld' 0
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'thequickbrownfox' $'thequickbrownracecarfox' 0
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'bb' $'thequickbrownracecarfoxbbb' 0
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'fiessfizzzbbbzzssszzbuzzuababathequickbrownfoxzzbuzz' $'fiuizzbuzz' 0
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'bbaaaabbbcb12hello whello lwoorroorrldcccc' $'bssb' 0
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'therbquickbrownfox' $'thequickbrownfox' 0
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'bbaaaabbbcbccc' $'oo' 0
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'aaaaabbbbaaaa' $'aaa' 5
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'abcdefghijklmnopqrstuvwxyzabc' $'abc' 2
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'The quick brown fox jumps over the lazy dog.' $'the' 1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'aaaaaaaabaaaaaaa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'banana' $'ana' 2
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'cacccccac' $'cac' 2
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'fofofofofofofof' $'of' 7
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'racecarapenapapayapineapple' $'ap' 5
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAAAA' 44
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'dog.' $'ap' 0
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'aaabrownaaaa' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'The quicfoxk brown fox jumps over the lazy dog.' $'the' 1
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'The quick brown fox jumps over the lazy dog.' $'foipsumx' 0
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'.dogfox.' $'dogfox.' 1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'ba' $'aaaaadogfox.aa' 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'quickraceacarapenapapayapineapple' $'quickracecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'AAAAAAA' $'ap' 0
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'The quick brown fox jumps over the lazy dog.' $'aaaaofabbbbtheaaaa' 0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'the' $'the' 1
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'The quick brown fox jumps over the lazy dog.' $'aaaaofabbbbtheaelit.aaa' 0
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'aaaaaaaabaaaabrownaaaaaaaaaa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'abc' $'abc' 1
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'quicfox' $'ba' 0
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'sit' $'sit' 1
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'The quick brown fox jumps over the lazy dog.' $'The quick brown fox jumps over the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'gg.' $'dog.' 0
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'cac' $'cac' 1
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'quickraceacarapenapapayapineapple' $'quickraceacarapenapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'amlazyet,' $'ba' 0
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'cacccccac' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'.dogfox.' $'quickcfoxk' 0
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 1
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'quicfoxcacccccac' $'quicfoxcacccccac' 1
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'aaabrownaaaa' $'over' 0
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'The quicfoxk brown fox jumps over the lazy dog.' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'cacccccac' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'cacccccaac' $'cac' 1
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'the' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'The quicfoxk brown fox jumps over the lazy dog.' $'The quick brown fox jumps over the  lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'AAAAAAA' $'foipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'AAAAA' $'abc' 0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'ataaaaaaaabaaaabrownaaaaaaaaaa' $'thequickracecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'AAAAA' $'elit.' 0
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'taaaaofabbbbtheaelit.aaahe' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'The quick brown fox jumps over the  lazy dog.' $'brown' 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'baccac' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'ccccacc' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'cacccccaac' $'quickraecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'taaaaofabbe' $'ccccacc' 0
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'amet,' $'cac' 0
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'consectetur' $'ataaaaaaaabaaaabrownaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' $'taaaaofabbbbtheaelit.abrownaahe' 0
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'ap' $'of' 0
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'quicaccfox' $'ba' 0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'The quicfoxk brown fox jumps over the lazy dog.' $'cacccccacipsum' 0
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'quickraceacarapenapapayapineapple' $'eapple' 1
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' $'ielit.psum' 0
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'aaabrownaaaa' $'aaabrownaaaa' 1
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'aaaaadogfox.aa' $'ccccacc' 0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'consectetur' $'consectetur' 1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'over' $'over' 1
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'.dogfox' $'dogfdox.' 0
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'abcdefghijklmnopqrstuvwxyzabc' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'foipsumx' $'foipsumx' 1
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'aaaaaaaabaaaabrownaaaaaaaaaa' $'aaaaaaaabaaaabrownaaaaaaaaaa' 1
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'ipsum' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'consectetur' $'consecur' 0
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'foipsumx' $'cacccccaac' 0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa' $'ba' 0
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'b' $'b' 1
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'sit' $'foipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'aaAAAAAaaaaaabaaaabrownaaaaaaaaaa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'foipsuconsecteturmx' $'foipsuconsecteturmx' 1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'aaAAAAAaaaaaabaaLorem ipsum dolor sit amet, consectetur adipiscing elit.aaaaaaaa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'eapple' $'ap' 1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'AAAAAAA' 44
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'bThe quick brown fox jumps over the lazycacccccacipsum dog.a' $'bThe quick brown fox jumps over the lazy dog.a' 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'c' $'cac' 0
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'amlazyet,' $'amlazyet,' 1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'bThe quick brown fox jumps over the lazy dog.a' $'banana' 0
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'consectetur' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'cacccccac' $'cacbaaaaofabbbbtheaelit.aaaa' 0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'aaaaaaaabaaaaaaa' $'jumps' 0
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'ccccacc' $'ccccacc' 1
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Lorem ipsum dolor sit amt, consectetur adipiscing elit.' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'quicfoxcaccccccac' $'quicfoxcacccccac' 0
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'abcdefghijklmnopqrstuvwxsityzabc' $'abc' 2
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'bb' $'bba' 0
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'cac' 0
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'AAAAA' $'AAAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'banana' $'.dogfox.' 0
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'quicaccfox' $'quicaccfox' 1
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'abcdefghijklmnopqrstuvwxsvityzabct' $'abcdefghijklmnopqrstuvwxsityzabct' 0
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'foipsumx' $'abcdefghijklmnopqrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'AAA' $'ipsum' 0
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'cacccccac' $'caac' 0
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'bbb' $'bbbb' 0
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'Lorem ipsum dolor sit amt, consectetur adipiscing elit.' $'cacccccaac' 0
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'taaaaofabcacccccacipsumbbbtheaelit.aaahe' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'abcdefghijklmnopqrstuvwxsvityzabct' 0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'aaabbaaabbbbaaaa' $'aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' 0
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'laz' $'lazy' 0
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'caac' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'foipsuconsequickcfoxkurmx' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'bana' $'thequickracecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'ipoversum' $'aaaaadogfox.aa' 0
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'foipsuconsequickcfoxkurmx' $'foipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'amt,' 0
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'aaaaadogfLoremox.aa' $'ccccacc' 0
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'quicfoxcacccccacc' $'quicfoxcacccccacc' 1
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'The quicfoxk brown fox jumps over the lazy dog.' $'quicaccfox' 0
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'thequickracecarapenapapayapineapple' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'over' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'b' $'cac' 0
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'eapple' $'.dogfox.' 0
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'consecur' $'aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa' 0
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'quickraceacarapenapapayapineapple' $'eaAAApple' 0
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'bba' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa' $'bbaba' 0
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'aap' $'ap' 1
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'abcdefghijklmnopqrstuvwxsityzabc' $'The' 0
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'amlazyet,' $'amlazyety,' 0
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'ccccacc' $'cacac' 0
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'banaipsum' $'thequickracecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'ccaccccccac' $'caccccccac' 1
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'bana' $'cquicfoxkacc' 0
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'ovlazycacccccacipsumer' $'over' 0
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a' $'ba' 0
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'cacccccac' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'bb' $'cac' 0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'aaaaadogfox.aa' $'aaaaadogfox.aa' 1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'foipsumx' $'abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'bbaccac' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'ataaaaaaaabaaaabrownaaaaaaaaaa' $'aaabrownaaaa' 1
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'cacbaaaaofabbbbtheaelit.aaaa' $'cacccccacipsum' 0
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'fofofofofofofofaaabrownaaaa' $'oof' 0
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'amlazyety,' $'amlazyety,' 1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'taaaaofabbbbtheaelit.aaahbThee' $'taaaaofabbbbtheaelit.aaahe' 0
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'amet,' $'AAAAA' 0
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'over' $'dog.' 0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'aaAAAAAaaaaaabaaLorem' $'quicfox' 0
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'oveamt,' $'dog.' 0
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'tAAAAAAAAAAAbanaAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'ovlazycacccccacipsumer' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'cacbaaaaofabbbbtheaelit.aaaa' $'aap' 0
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'The quick brown fox jumps over the lazy dog.' $'sit' 0
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'consectetur' $'bLorem ipsum dolor sit amet, consetctetur adipiscing elit.aconsecur' 0
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'dog.' $'dog.' 1
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'aaaamt,' $'amt,' 1
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'cacbaaaaofabbbbtheaelit.aaaa' $'cacbaaaaofabbbbtheaelit.aaaa' 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'AAAAAAA' $'AAAAAAA' 1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'bb' $'sit' 0
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'qLoremuicaccfox' $'ba' 0
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'taaaaofabbe' $'celit.acccacc' 0
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'baccac' $'ccacccccac' 0
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'aaaamt,' $'cacccccacamt,' 0
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'cacccccac' $'cacccccac' 1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'caac' $'caac' 1
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'ap' $'quick' 0
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'quicaccfox' $'aa' 0
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.' $'Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.' 1
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'thequickracecarapenapapayaquicfoxcacccccaccpineapple' $'thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple' 0
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.' $'over' 0
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'abcdefghijklmnopqrstuvwxyzabc' $'oever' 0
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'.dogfox.' $'quicfoxcacccccacc' 0
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'AAAAA' $'ba' 0
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'banana' $'bbaba' 0
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa' $'oof' 0
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'consectetur' $'The' 0
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'AAA' $'cac' 0
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'dog.a' $'epjs' 0
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'ipoccccaccversum' $'aaaaadogfox.aa' 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'aap' $'cacbaaaaofabbbbtheaelibLoremaaaa' 0
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'ataaaaaaaabaaaabrownaaaaaaaaaa' $'The quicfoxk brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'amt,' $'sit' 0
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'.dogfox' $'dogfox.' 0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'Lorem ipsum dolor sit amet, consetctetur adipiscing eliot.' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'cac' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'taaaaofabbbbtheaelit.aaahbThee' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'AAAAAAA' $'AAAAAA' 2
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'elit.a' $'foipsuconsequickcfoxquicfoxcaccccccackurmx' 0
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'consecteur' $'ataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'cquicfoxkacc' $'quick' 0
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'AAAAAA' $'AAAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'AAA' $'bbelit.a' 0
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'Lorem ipsum dolor sit amet, consetctetur aditamet,piscing elit.' $'quicaccfoxsit amet, consetctetur adiamet,piscing elit.' 0
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'The quicfoxk brown fobbaccacx jumps over the lazy dog.' $'The quick brown fox jumps over the  lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'aaaaabbbbaaaa' $'aaaaabbbbaaaa' 1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'fofoothequickracecarapenapapayapineapplefoofof' $'of' 3
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'The quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.' $'The quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.' 0
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'foipsuconsecteturmx' $'foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'quicfoxcacccccac' $'cacccccac' 1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'cac' $'cafoipsuconsecteturmxc' 0
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'foipsumx' $'abcdefghijklmnopqrstuvwxsvityzabct' 0
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'the' $'AAAAAA' 0
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'ba' $'ba' 1
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'cacccccacamt,' $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'quicfoxcacccccacc' $'quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc' 0
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'cacccccaac' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'quicaccfox' $'elit.a' 0
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'bba' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'consectetur' $'consuecur' 0
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'ccccacc' $'fofofofofofofof' 0
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.' $'fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'etaaaaofabbe' $'taaaaofabbe' 1
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'anab' $'ana' 1
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'boverb' $'sit' 0
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'ovlazycacccccer' $'over' 0
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'fobccacx' $'aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa' 0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'gg.' $'dodg.' 0
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,' $'amet,' 2
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'quickcfoxk' $'qLoremuicaccfox' 0
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'taaaaobfabbbbtheaelit.aaahe' $'TThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'Lorem ipsum odolor sit amet, consetctetur adipiscing elit.' $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'Thconsecteture' $'The' 0
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'bba' $'aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'AAA' $'ap' 0
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'ipsu' 1
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'quicfoxacccccac' $'quicfoxcacccccac' 0
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'aaabrownaaaaa' $'over' 0
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'aaAAAAAaaaaaabaaaabrownaaaaaaaaaa' $'foataaLorem' 0
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'cccacc' $'cccquicfoxcacccccaccacc' 0
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'aaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaa' $'ccacccccac' 0
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'caccccc' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'AAAAAAA' $'aap' 0
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'cafkoipsuconsequickcfoxkurmxcac' $'cafoipsuconsequickcfoxkurmxcac' 0
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'quickcfoxk' $'quickcfoxk' 1
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'aaaamt,' $'aaaamt,' 1
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'dodg.' $'abc' 0
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'AA' $'Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.' 0
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'abc' $'ab' 1
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'aaaaababbbaaaa' $'aaa' 5
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'abcdefghijklmnopqrstuvwxsityzabc' $'abcdefghijklmnopqrstuvwxsityzabc' 1
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'aaabrownaaaaa' $'aaabrownaaaa' 1
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'fofofofofofofof' $'AAAAAAAthequickracecaraaaapenapapayaquicfoxcacccccaccpineappleAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'eliot.' $'ap' 0
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'cccacc' $'ccaccccccac' 0
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'Lorem ipsum dolor sit amet, consetctetur adipiscilang elit.' $'dolor' 1
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'aaaabrownaaaa' $'aaabrownaaaa' 1
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'quuicaccfox' $'elit.a' 0
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'quickraceacarapenapapayapineapplee' $'quickraceacarapenapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'cac' $'cacccccaac' 0
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn' $'brothequickracecarapenapapayaquicfoxcacccccaccpineapplewwn' 0
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'gg' $'brownfoipsuconsequickcfoxquicfoxcaccccccackurmx' 0
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'amet,' $'aemet,' 0
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'caacc' $'caac' 1
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'AAA' 0
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAelit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmxAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn' $'brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn' 0
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'o.dogffox' $'aaaaofabbbbtheaaaa' 0
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'foipsuconsecteturmx' $'faaaaaaaabaaaaaaaoiconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'foipsumx' $'eaAAApple' 0
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'dog.he' $'consuecur' 0
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'racecarapenapapayapineapple' $'quickcfoxk' 0
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'dodg.' $'b' 0
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'bbc' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'elit.aconsecur' $'bbbbquicfoxcacccccacap' 0
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'brown' $'brown' 1
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'foipsuconsecteturmx' $'faaaaaaaabaaaaoiconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple' $'quickracecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'The qfoxuick brown fox jumps over the lazy dog.' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'of' $'brown' 0
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'fmoipsumx' $'foipsumx' 0
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'elit.aconsecur' $'ab' 0
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccThconsectetureccccackurmx fox jumps over azy dog.oxcacccccacc' $'amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc' 0
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'ovver' $'oveThe quicfoxk brown fobbaccacx jumps over the lazy dog.r' 0
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'cacccc' $'caac' 0
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'amt,' $'aaabrownaaaa' 0
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' 1
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'tAAAAAAAAAAdolorAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'The quick brownn fox jumps over the lazy dog.' $'the' 1
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe' 1
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'quickraceacarapeabcnapapayapineapple' $'eapple' 1
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe' 1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'cacccccacccac' $'cacc' 2
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'baditamet,piscinga' $'quicaccfox' 0
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'etaaaaofabbe' $'etaaaaofaeapplee' 0
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'ipsu' $'cacc' 0
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'elit.aconsecur' $'elit.aconsecur' 1
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'foipsumx' $'cfofoothequickracecarapenapapayapineapplefoofofacccccaac' 0
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'ccaccccccac' $'ccaccccccac' 1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'foipsuconsecamlazyety,teturmx' $'foipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'aaaabrownaaaa' $'brown' 1
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'elit.aaaaaaaa' $'quicfox' 0
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'etaaaaofaeapplee' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'oveamt,' $'aemet,' 0
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'foipsuconsecteturtmx' $'foipsuconsecteturtmx' 1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'.cafoipsuconsecteturmxcdogfox.' $'.dogfox.' 0
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'aaaaabbbbaaaa' $'aaaaabbbbaaaaa' 0
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'gg.' $'Thconsecteture' 0
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' $'taaaaofabbbcfofoothequickracecaracaaccpenapapayapineapbbaccacplefoofofacccccaacbtheaelit.abrownaahe' 0
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'bannana' $'banana' 0
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'cacccccc' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'dog.r' $'cquicfoxkacc' 0
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'ba' $'abcdefghijklmnopqrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'cacccccacipsum' $'cacccccacipsum' 1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'sist' $'sist' 1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'cafoipsuconsequickcfoxkurmxcac' $'cafoipsuconsequickcfoxkurmxcac' 1
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a' $'bThe quick brown fox jumps over the lazycacccccacipsum dog.a' 0
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'laz' $'cacccccacipsum' 0
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'caccccccaac' $'cacccccaac' 0
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'ovvr' $'ovver' 0
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'foipsucAAAAAx' $'foipsuconsecteturtmx' 0
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'foipsuconsecteturmx' $'aquicaccfoxsit' 0
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'quicfoxcacccccocac' $'quicfoxcaccccThe quicfoxk brown fox jumps over the lazy dog.cac' 0
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'bbbbquicfoxcacccccacap' $'bbbbquicfoxcacccccacap' 1
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'bbb' $'oever' 0
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'taaabbaaabbbbaaaahe' $'the' 0
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'browwn' $'brown' 0
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'Lorem' $'banana' 0
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'foipsuconsecteturmx' $'fquickcfoxkaaaaaaaabaaaaoiconsecTThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog.teturmx' 0
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'eappleThe qfoxuick brown fox jumps over the lazy dog.' $'The qfoxuick brown fox jumps over the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'quicaccfoxsit amet, consetctetur adiamet,piscing elit.' $'quicaccfoxsit amet, consetctetur adiamet,piscing telit.' 0
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'acaac' $'caac' 1
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'ataaaaaaaabaaaabrownaaaaaaaaaa' $'thequickracelcarapenapapayapineappl' 0
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'quicfoxdolor' $'The' 0
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'ccaccccccac' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'ipsu' $'sit' 0
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'caac' $'ba' 0
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'baccac' $'baccac' 1
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'caaaabrownaaaaac' $'ccccacc' 0
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'Lorem ipsum dolor sit amet, consectetur adip.iscing elit.' $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'faaaaaaaabasecteturmx' $'faaaaaaaabasecteturmx' 1
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'dog.aaaaaofabbbbtheaaaa' $'epjs' 0
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'browwn' $'browwn' 1
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple' 0
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'racecarapenapapayapineapple' $'racecarapenapapaeyapineapple' 0
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'oof' $'bThe quick brown fox jumps over the lazy dog.a' 0
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'Lorem ipmet, consectetur adip.iscing elit.' $'Lorem ipsum dol adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'amet,' $'aemaditamet,piscing' 0
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,' $'amlazyet,' 0
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'caccccccacac' $'cacccccacac' 0
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'quickcfoxk' $'quic' 1
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' $'ana' 0
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'ccabbbccccccac' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'brothequirckracecarapenapapayaquicconsetcteturfoxcacccccaccpineapplewwn' $'brothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn' 0
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'AAAAAA' $'sist' 0
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'dol' $'a' 0
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'aaaamt,' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'fofoothequickracecarapenapapayapineapplefoofof' $'abcdefghijklmnopqrstuvwxsvityzabct' 0
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'dog.a' $'cacc' 0
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'taaaaofoipsumxfabbbbtheaelit.aaahe' $'The quick brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'aaAAAAAaaaaaabaaaabrownaaaaaaaaaaa' $'quicfoxamlazyet,k' 0
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'cacccccacccac' $'banana' 0
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc' $'cacccccacccac' 0
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'foipsruconsecteturmquicfoxcaccccccacx' $'foipsuconsecteturmquicfoxcaccccccacx' 0
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'elit.aaaaaaa' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'dogfdox.' $'quickraceacarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'dog.' $'gdog.' 0
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'qLoremuicaccfox' $'of' 0
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'Lor' $'Lorem' 0
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'aaabrowanaaaa' $'aaabrowanaaaa' 1
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'caccccaaataaLoremc' $'caccccaaataaLoremc' 1
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'ccafkoipsuconsequickcfoxkurmxcac' $'ccafkoipsuconsequickcfoxkurmxcac' 1
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'banana' $'g.dogfox.' 0
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'AquicfoxAAAAA' $'cafkoipsuconsequickcfoxkurmxcac' 0
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'cacccccc' $'aaaaofabbbbtheaelit.aaa' 0
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'faaaaaaaabaaaaoiconsecteturmx' $'foipsucoonsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'adipiscingcor' $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' 0
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'quiickraecarapenapapayapineapple' $'quickraecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or' $'LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or' 1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'cccquicfoxcacccccaccacc' $'b' 0
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'banna' $'anna' 1
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc' $'cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc' 1
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'ieliLorem ipsum dol adipiscing elit.t.psum' $'ielit.psum' 0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'bananna' $'bThe quick brown fox jumps over the lazy dog.a' 0
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'vvr' $'vvr' 1
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'The quick brown fox jumps over the lazy dog.' $'The quick brown fox jumps ovefr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'taaaaofabbbbtheaelit.aaahbThee' $'tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' 0
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'aaabrowanaaaa' $'aaaabrowanaaaa' 0
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'ovver' $'sit' 0
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'aqeuicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,' $'aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,' 0
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'aaaaabbbbaaaaa' $'aaaaabbbbaaaa' 1
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'thequickracelcarapenapapayapineappl' $'the' 1
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'' $'adipiscilang' 0
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'tAAAAAAAAAAAAAAapAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'c' 0
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'Lorem ipsum dol adipiscing elit.' $'Lorem ipsum dol adipiscing elit.' 1
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or' $'Lorem ipsum dol adipiscing adip.iscingit.' 0
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'fofoothequickracecarapenapapayapineapplefoofof' $'abcdeuvwxsvityzabct' 0
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'Lorem ipsum dolor sit amet, consetctetur adipiscilng eolit.' $'Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.' 0
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,' $'bba' 0
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'consecttetur' $'The' 0
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'fofoothequickracecarapenapapayapineapplefoofof' $'oabcdefghijklmnopqrstuvwxsvityzabctf' 0
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'b' $'bbbb' 0
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'amet,' $'aemaditametn,piscing' 0
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'aemet,' $'aemet,' 1
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'dooveamt,dg.' $'dodg.' 0
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'Lorem ipsum dolor sit amet, consetcteadipiscilangtur adipiscing elit.' $'Lorem ipsum dolor sit amet, consetctetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'etaaaaaofabbe' $'etaaaaofabbe' 0
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'abcc' $'abcc' 1
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'bananna' $'bananna' 1
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'faaaaaaaabasecteturmx' $'aaabrowanaaaa' 0
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'quickraceacarapenapapayapineapple' $'quickraceacarapenapapayapineappple' 0
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'dolor' $'Lorem ipsum dol adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'Lorem ipmet, consectetur adip.iscing elit.' $'Lorem ipmet, consectetur adip.iscing elit.' 1
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' 1
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'aaaaoaaabbThefabbbbtheaelit.aaa' $'cacccccc' 0
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'aaabbaaabbbbaaaa' $'browwn' 0
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'ipsum' $'quicbbbbquicfoxcacccccacapk' 0
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'quickraceacarapenapapayapineapelit.t.psumple' 0
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'aaaaabbbbaaaa' $'aacaccccccacacaaabbbbaaaaa' 0
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'quuicaccfox' $'faaaaaaaabasecteturmx' 0
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'abcdefghijklmnopqrstuvwxyzabc' $'quicfoxcacccccacc' 0
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'abcc' $'elit.aconsecur' 0
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'browwn' $'etaaaaaofabbe' 0
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'foipsucaaabbaaabbbbaaaaonsecteturmx' $'foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx' 0
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'dogetaaaaofaeapplee.cac' $'dog.cac' 0
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'dolor' $'ana' 0
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'laz' $'laz' 1
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'banaipsum' $'acaadog.rc' 0
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'thte' $'the' 0
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a' $'bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a' 1
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or' $'aemaditametn,piscing' 0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'caacc' $'abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'AA' $'AA' 1
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'caaaabrownaaaaac' $'aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'cquicfoxkacc' $'dog.r' 0
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'banaana' $'banaacaccccccacacaaabbbbaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc' $'bThe quick brown fox jumps over the lazycacccccacipsum dog.a' 0
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'AAA' $'bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a' 0
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'caaaabrownaaaaaac' $'aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa' 0
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or' $'taaaaofoipsumxfabbbbtheaelit.aaahe' 0
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'fobccacx' $'taaaaobfabbbbtheaelit.aaahe' 0
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'cacbaaaaofabbbbtheaelibLoremaaaa' $'Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.' 0
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'caccccc' $'AA' 0
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'The quicfoxk brown fox jumpxs over the lazy dog.' $'quicaccfoxsit' 0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'acaagdog.rc' $'acaadog.quickraceacarapeabcnapapayapineapplerc' 0
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'bbbb' $'bbbb' 1
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'dog.aaaaaofabbbbtheaaaa' $'ovvr' 0
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'adiamet,piscing' $'bannana' 0
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'ccaac' $'caac' 1
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'cacccccac' $'cacccccacipsum' 0
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'eielit.psumfabbe' $'etaaaaofaeapplee' 0
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,' $'bThe quick brown fox jumps over the lazycacccccacipsum dog.a' 0
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'racecarapernapapayapineapple' $'racecarapernapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'tAAAAAAquicfoxAAAAAeAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'a' $'AAAAAA' 0
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'bbelit.a' $'acaadog.rc' 0
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a' $'bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a' 1
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'bba' $'quicfox' 0
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'.cafoipsuconfobbaccacxsecteturmxcdogfox.' $'.cafoipsuconsecteturmxcdogfox.' 0
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'ccabcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabcccacc' $'fofofofofofofof' 0
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'browbwn' $'browwn' 0
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'aaaaamt,' $'bbc' 0
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'banaana' $'aaa' 0
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'bbbbb' $'bbbb' 2
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'banaipsum' $'banaipsum' 1
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'dogovlazycaccccAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.' $'dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.' 0
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'abcc' $'aabcc' 0
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'anab' $'adiamet,pistcing' 0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'cacccccaac' $'cacccccaac' 1
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'caacccccac' $'caacccccac' 1
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'aap' $'aaabbThe quicfoxamlazyet,k brownfoipsucolnsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaaap' 0
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcacccccaac' $'caac' 1
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'quicfoxcacccccac' $'racecarapenapapaeyapineapple' 0
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'aaAAAAAaaaaaabaaaabrownaaaaaaaaaa' $'quickcfoxk' 0
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'foipsumx' $'dodg.' 0
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa' $'fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa' 1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'abcdefghijklmnopqrstuvwxsityzabc' $'ThLorem ipsum dolor sit amet, consetctetur adipiscilang elit.e' 0
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'aaAAAAAaaaaaabaaLorem' $'daog.a' 0
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'vvr' $'ba' 0
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx' $'faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx' 1
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc' $'dgog.cac' 0
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'The quicfoxk brown fox jumps over the lazy dog.' $'cacccccabThe quick brown fox jumps over the lazy dog.ac' 0
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'laz' $'cccaacacccccacipsum' 0
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'Lorem ipsccccaccum dolor sit amet, consetctetg elit.' $'Lorem ipsum dooveamt,or sit ametfaaaaaaaabaaaaaaaoiconsecteturmx, consetctetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'The quicfoxk brown foxbrothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn jumps over the lazy dog.' $'The quicfoxk brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'elit.' $'Lor' 0
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'gg.' $'dogg.dg.' 0
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'bbaba' $'bbaba' 1
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'aaabrquicbbbbquicfoxcacccccacapkaquicaccfoxsitowanaaaa' $'aaabrowanaaaa' 0
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'quicfoxcacccccacc' $'taaabbaaabbbbaaaahe' 0
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'The quicfoxkthe brown fox jumps over the lazy dog.' $'The quicfoxk brown fox jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'cacccccabThe' $'ab' 1
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'The quick brown fps over the lazy dog.' $'The quick brown fps over the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'aaaaabbaaAAAAfoipsuconsequickcfoxkurmxAaaaaaabaaaabrownaaccccaccaaabbaaaa' $'aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' 0
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc' $'abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc' 1
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'abcdefghijklmnopqovlazycacccccacipsumerrstuvkwxyzabc' $'abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'quicacthequickracecarapenapapayapineapplecfox' $'quicaccaaaaaaaabaaaabrownaaaaaaaaaafox' 0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'cccaacacccccacipsum' $'etaaaaofaeapplee' 0
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'fofofbLorem ipsum dolor sit amet, consetctetur adipiscing elit.aofofofofof' $'fofofofofofofof' 0
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'consuecurAquicfoxAAAAA' $'consuecur' 1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'aaaaaaelit.aaaaaaaaabaaaabrownaaaaaaaaaa' $'aaaaaaaabaaaabrownaaaaaaaaaa' 1
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'of' $'ccaac' 0
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'elit.aconsbbbbecu' $'elit.aconsecu' 0
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'g.dogfox.' $'aaaabofabbbbtheaaaa' 0
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'quicaccfoxsit amet, consetctetur adiamet,piscing elit.' $'quicaccfoxsit amet, consetctetur adiamet,piscing elit.' 1
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe' 1
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' $'acaagdog.rc' 0
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'ab' $'ba' 0
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'cafoipsuconsequickcfoxkurmxcac' $'consuecur' 0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'quiaaaaoaaabbThefabbbbtheaelit.aaacfoxcacccccac' $'cacccccaquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dofoxcaccc' 0
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' $'taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe' 0
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapcaaabbaaaa' $'tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa' 0
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc' $'dgog.cacc' 0
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'Lorem ipsum dolor sit amt, consectetur adipiscing elit.' $'cac' 0
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'abaccac' $'ccacccccac' 0
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'theequickracecarapenapapayaquicfoxcacccccaccpineapple' $'theequickracecarapenapapayaquicfoxcacccccaccpineapple' 1
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.' $'Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.' 1
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'' $'xyz' 0
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'hello' $'hello world' 0
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'apple' $'pineapple' 0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'12$34$56' $'$' 2
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'x' $'x' 1
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'x' $'y' 0
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $' ' $' ' 1
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'hellohello' $'hello' 2
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'aaaaaa' $'aa' 5
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'abcabcabc' $'abcabc' 2
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'racecarapenapapayapineapple' $'ana' 0
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'The quick brown foxamet, jumps over the lazy dog.' $'the' 1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'anaap' $'ana' 1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'racecarapenapapayapineapple' $'The quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'elit.' $'abcdefghijklmnopqrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'racecarrapenapapayapineapple' $'ana' 0
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'aAAAAAAAna' $'racecaracecarrapenapapayapineapplerrapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'aaaaaaaabaaaaaaa' $'jumpsba' 0
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'ipsum' $'the' 0
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'racecarapenapapayapineapple' $'appp' 0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'AAAAaaaaaaaabaaaaaaaAAA' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'anabanana' $'ana' 3
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'anracecarapenapapayapineapplea' $'ana' 0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'of' $'fofofofofofofof' 0
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'racecarapenaapapayapineapple' $'ap' 5
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'ipsum' $'sit' 0
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAAAAA' 43
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'ba' $'basit' 0
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'ap' $'ap' 1
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'consectetur' $'racecaracecarrapenapapayapineapplerrapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'of' $'of' 1
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'ana' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'anaba' $'anabanana' 0
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'consecteturr' $'consectetur' 1
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'foxamet,' $'foxamet,' 1
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'anracecarapenapapayapineapplea' $'an' 1
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'AAAAAAAA' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'racecarrapenapapayapineapple' $'racecarrapenapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'aaaa' $'aaa' 2
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'aaaaaaaabaaaaaaa' $'jfoxumpsba' 0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'racecaAAAAAAArapenapapayapineapple' $'ana' 0
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'Lorem' $'aAAAAaaaaaaaabaaaaaaaAAAaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'fofofofofofofof' $'Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'oof' $'of' 1
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'anracecarapenapapayapineapplea' $'lazzy' 0
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'fofofofofofofof' $'lazy' 0
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'sit' 1
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'foxaet,' $'quick' 0
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'foxamconsecteturet,' $'foxamet,' 0
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'abcdefghijklmnopqrstuvwxyzabc' $'abcdefghijklmnopqrstuvwxyzabc' 1
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'anaap' $'aaaaaaaabaaaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'racecarapenapapayapineapple' $'na' 1
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'racecarapenanpapayapineapple' $'foxaet,' 0
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'AAAAAAA' $'consecteturr' 0
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'aaaaabbbbaaaa' $'of' 0
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'anaap' $'anaap' 1
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'Lorem' $'ipsum' 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'consecrteturr' $'consecteturr' 0
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'ba' $'of' 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'racecarapenaapapayapineapple' $'The quick brown foLoremxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'The' $'ap' 0
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'ajumpsaaa' $'jumps' 1
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'abcdefghijklmnopqrstuvwxyzabcipsum' $'ipsum' 1
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'aaaaaaaabaaaaaaa' $'ana' 0
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'na' $'racecaracecarrapenapapayapineapapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'ba' $'an' 0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'abasitna' $'ana' 0
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'abasitna' $'racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'obrownf' $'anabanana' 0
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'ajumpsaaa' $'racecaracecarrapenapapayapineapapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'racecarapenanpapayapineapeple' $'foxfaet,' 0
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'fofofofofofofof' $'dog.' 0
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'abcdefghijklmnopqrstuvwxyzabcipsum' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'Thazy dog.' $'the' 0
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'racepcaAAAAAAArapenapapayapineapplee' $'ana' 0
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'The' $'dog.' 0
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'racecarapenapapayapineapple' $'ba' 0
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'appp' $'apppp' 0
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'racecarapenaapapayapineapple' $'racecarapenaapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'abasitna' $'ba' 1
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'of' $'aaaaabbbbaaaa' 0
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'appp' $'appp' 1
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'cacccccac' $'appp' 0
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'AAAAaaaaaaaabaaaaaaaAAA' $'racepcaAAAAAAArapenapapayapineapplee' 0
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'racepcaAAAAAAArapenapaadipiscingpayapineapplee' $'aaaaaaaabaaaaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'cacc' $'cacc' 1
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'elit.' $'abcdefghijklmnopqrappppstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'the' $'lazy' 0
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'ajumpsaaa' $'anaba' 0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'AAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAA' $'Aelit.AAAAAA' 0
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'foxamconsecteturet,' $'p' 0
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'na' $'sit' 0
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'appppconsAelit.AAAAAAectetur' $'consecteturr' 0
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'consecteturr' $'consecteturr' 1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'na' $'anaba' 0
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'aaaaabbbbaaaa' $'consectedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'The quick brown fox jumps over the lazy dotheg.' $'racecarapenaapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'racecarapenanpapayapineapple' $'foxfaet,' 0
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'ba' $'babcdefghijklmnopqrstuvwxyzabcsit' 0
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'fofofofofofofof' $'dolorof' 0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'oof' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'appp' $'app' 1
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'cacccccac' $'foxaet,' 0
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'The quick brown fox jumps over the lazy dotheg.' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'foxfaect,consecteturr' $'appppconsAelit.AAAAAAectetur' 0
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'appppconsAelit.AAAAAAectetur' $'conse ctedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'aAAAAAAAna' $'aAAAAAAAnaracecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'foxamconsecteturet,' $'Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'oof' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'foxamconsecteturet,' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'Aelit.AAAAAAA' $'Aelit.AAAAAA' 1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'AAAAAAAA' $'AAAAAAA' 2
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'aaaaabbbbaaaa' $'e' 0
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'conse ctedturThe quick brown foxamet, jumps over the lazy dog.' $'abcdefghijklmnopqrappppstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'foxamconsecteturet,' $'pp' 0
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'aaaaabbbbafofofofofofofofaaa' $'aaaaabbbbafofofofofofofofaaa' 1
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'aaaaaaaabaaaaaaa' $'appp' 0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'jumpsba' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'aaaaabbba' $'aaa' 3
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'elit.' $'jumpsba' 0
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'racecarapenaapapayapineappale' $'racecarapenaapapayapineappale' 1
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'consecteturr' $'racecarapenaapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'foxaomconsecteturet,' $'foxamconsecteturet,' 0
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog.' $'aaa' 0
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'pcacp' $'AAAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'fofofofofofofof' $'racecaAAAAAAArapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'aaaaracecarapenanpapayapineapeplea' $'aaaaa' 0
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'Lorem' $'cac' 0
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'The quick brown foLoremxamet, jumps over the lazy dog.' $'an' 0
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'aanaap' $'aaaaaaaabaaaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'conse ctedturThsit over the lazy dog.' $'conse ctedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'AAAAAAAanaba' $'AAAAAAAanaba' 1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'racecarapenaapapayapineapple' $'The quick brown fox jumps over the lazy dotheg.' 0
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'dog.' $'foxamconsecteturet,' 0
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'quAAAAAAAAA' $'quAAAAAAAAA' 1
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'elit.' $'basit' 0
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'consectetuabcdefghijklmnopqrappppstuvwxyzabcrr' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'babcdefghijklmnopqrstuvwxyzabcsit' $'consecuteturr' 0
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' 1
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'racecarapenapapayeapineapple' $'ba' 0
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'foxaet,' $'foxaet,' 1
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'cacccccac' $'consecteturr' 0
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'baa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'anaaa' $'anaaa' 1
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'racecarapenaapapayapineappale' $'an' 0
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'anaap' $'apfoox' 0
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'app' $'apppp' 0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'quick' $'quicik' 0
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'conse' $'The quick brown foxamet, jumps over the lazy doTg.' 0
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'sbasit' $'an' 0
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'nna' $'racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'anaaaLorem' $'anaaa' 1
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'conse' $'coonse' 0
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'consectetur' 1
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'racecarapenaapapayapineappale' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'foxamet,' $'fxoxamet,' 0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'apppp' $'appp' 1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'basit' $'apppp' 0
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'oxaet,' $'foxaet,' 0
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' $'abc' 0
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'racepcaAAAAAAAranpenapapayapineapplee' $'racepcaAAAAAAArapenapapayapinThazy dog.eapplee' 0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'e' $'conse' 0
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'AAAAAAAA' $'quicik' 0
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'ana' 0
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'sbasit' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' 1
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'AAAAAAAA' $'AAAAAAAA' 1
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'fooff' $'foof' 1
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'basit' $'basit' 1
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'aaaaabbbbafofofofofofofofaaa' $'Thazy dog.' 0
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'na' $'anaana' 0
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'sit' $'na' 0
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'racecarapenaapapayapineappapfooxale' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'Aelit.AAAAAA' $'racecaracecarrapenapapayapineapplerrapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'racecarapenaapapayapineappapfooxale' $'ana' 0
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr' $'aaa' 0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'The' $'ddog.' 0
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'foxamconsecteturetp,' $'foxaomconsecteturet,p' 0
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'anaba' $'anaba' 1
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'over' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'bc' 0
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'aThazynaap' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'The' $'TAAAAaaaaaaaabaaaaaaaAAAhe' 0
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'e' $'laazy' 0
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'coonsecteturr' $'consecteturr' 0
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'conse ctedturThsit over the lazy dog.' $'aThazynaap' 0
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'thhe' $'the' 0
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'basit' $'bassit' 0
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'foLoremxamet,' $'quicik' 0
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'anaba' $'abcdefghijklmnopqrappppstguvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'annnaaba' $'anaba' 0
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'sit' $'bassit' 0
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'racecaracecarrapenapapayapineapplerrapenapapayapineapple' $'racecaracecarrapenapapayapineapplerrapenapapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'fofofofofofofof' $'Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' 0
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'racepcaAAAAAAArapenapapayapineapplee' $'racecaAAAAAAArapenapapayapifoxaet,neapple' 0
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'sbasist' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'sitfox' $'bassit' 0
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'bAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAa' $'ba' 1
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' $'oxaet,' 0
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'fofofofofofofof' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr' $'jracecarapenanpapayapineappleumps' 0
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'sit' $'ncaca' 0
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'jumpsba' $'consectedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'abcdefghijklmnopqrstuvwxyzaaAAAAAAAnaabcipsum' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'AAAAAAA' $'cac' 0
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'laazy' $'aapfoox' 0
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'racecarapenracecaAAAAAAArapenapapayapineapple' $'racecarapenaapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'jumpsba' $'AA' 0
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'consectedturThe' $'conse' 1
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAaaaaaaaabaaaaaaaAAA' 0
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' $'dolor' 0
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'jracecarapenanpapayapineappleumps' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.' $'aThazynddog.aap' 0
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'racepcaAAAAAAArapenapapayapinThazy' $'racecarapenaapapayapineappapfooxale' 0
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'tbassithe' $'the' 1
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' $'Lorem ipsum dolor sit amet, consectetur adipiscing elit.' 0
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'racecarapenanpapayapineapeple' $'an' 1
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'Lor' $'ipsum' 0
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' 1
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'foxamconsectetret,' $'Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'Lconse ctedturThsit over the lazy dog.orem ipsum dolor sit amet, consectetur adipiscing elit.' $'sit' 2
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'foxamconsecteturet,' $'foxamconsecteturetp,' 0
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'aaaaaaaabaaaaaaa' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.' $'dconsectedturThe quick brown foxamet, jumps over the lazy dog.og.' 0
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'aAAAAAAAnaracecarapenaapapayapineappale' $'foxfaect,consecteturr' 0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'jraaaaaaaabaaaaaaaaanaaceacarapenanpapayapineappleumps' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'foxaomconseet,' $'foxamconsecteturet,' 0
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps' $'jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps' 1
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'Th' $'doTg.' 0
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'foxamconsecteturet,' $'foxamconsecteturet,' 1
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'doTg.' $'oof' 0
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.' $'foxaomconsecteturet,p' 0
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'babcdefghianaaajklmnopqrstuvwxyzabcsit' $'babcdefghijklmnopqrstuvwxyzabcsit' 0
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'aaaaabbbbaaaa' $'racecaAAAAAAArapenapapayapifoxaet,neapplee' 0
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'racecarapenanpapayapineapple' $'racecarapenanpapayapineapple' 1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'aAAAAAAAna' $'racecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'aapfoox' $'laazy' 0
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'abasitna' $'racecarapenanpapayapineapeple' 0
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'aaaaabbbracecarapenaapapayapineappapfooxalebaaaa' $'consectedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'thlaazyeana' $'the' 0
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'oxt,' $'oxaet,' 0
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'an' $'an' 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'AAAAAAA' $'apfoo' 0
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'racepcaAAAAAAArapenapapayapineapplee' $'racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee' 0
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'foLoremxamet,' $'qk' 0
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'conse' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' 0
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'rpapayeapineapple' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'ajumpsaaa' $'racecaracecarrapenapapayanpineapapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'appppconsAelit.AAAAAAectetur' $'bc' 0
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A' $'AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A' 1
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'baa' $'Aelit.AAAAAA' 0
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'quAAAAAAAAA' $'Aelit.AAAAAAAaaa' 0
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'aana' $'ana' 1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'racecarrapenapapayapineapple' $'aaa' 0
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'abcdefghijklmnopqrappppstguvwxyzabc' $'racecarapenaapapayapineappapfooxale' 0
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.' $'racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'racecfoxfaect,consecteturrarapenaapapayapineappapfooxale' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'foxfaect,consecteturr' $'anaaa' 0
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'aac' $'abcappppbc' 0
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'anaaaLorem' $'abcdefghijklmnopqrappppstguvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'Th e quAAAAAAAAA AAAAaazy dog.' $'dconsectedturThe' 0
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'coonsecteturr' $'consencteturr' 0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'aaaa' $'aaaa' 1
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'qobrownffuick' $'abcdefghijklmnopqrstuvwxbc' 0
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'aapfoox' $'aapfoox' 1
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'racecarapenanpapayapineappl' $'racecarapenanpapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'abcdefghijklmnopqrstuvwxyzabc' $'racecarapenaapapayapineappale' 0
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'AAAsitAAAA' $'apfoo' 0
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'na' $'aanaana' 0
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'anracecarapenapapayapineapplea' $'nan' 0
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'consectedturThe quick brown foxamet, jumps over the lazy dog.consecrteturr' $'consecrteturr' 1
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'racecaAAAAAAArapenapapayapifoxaet,neapple' $'jfoxumpsba' 0
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'ffoxamconsecteturet,' $'ffoxamconsecteturet,' 1
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'racecarapenapapayapineapple' $'The quick brown foxamet,racecarapenanpapayapineapple jumconsecteturps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'conse ctedturThedotheg. quick brown foxamet, juAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABmps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'racecarapenanpapayapineapepl' $'racecarapenanpapayapineapeple' 0
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'oof' $'babcdefghianaaajklmnopqrstuvwxyzabcsit' 0
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'consectetur' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'racecarapenaapapayapineappapfooxale' $'of' 0
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'TAAAAaaaaaaaadog.AbaaaaaaaAAAhe' $'TAAAAaaaaaaaabaaaaaaaAAAhe' 0
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'aanaap' $'aaaaconsecteturaaaabaaaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'confoLoremxamet,e' $'conse' 0
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'AAAdotheg.AAA' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'The' $'aap' 0
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'racecarapenapineppale' $'racecarapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'aanaap' $'rpapayeapineapple' 0
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'ee' 0
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'anabba' $'anaba' 0
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'conscectetur' 0
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'AAAAAAAA' $'abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum' 0
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'AAAAAAAanaba' $'aaaaabbbbafofofofofofofofaaa' 0
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'consectedturThe' $'dog.eapplee' 0
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'racecarapenaapapThe quick brown foLoremxamet, jumps over the lazy dog.ayapineapple' $'racecarapenaapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa' $'aaaa' 0
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr' $'aThazynddog.aapquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr' 0
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'deTg.' $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'laaaaabbbbaaaaazy' $'The quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'fofofofofofofof' $'.dog.' 0
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'dog.eapplee' $'oof' 0
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'caccccacac' $'cacccccac' 0
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'pappp' $'appp' 1
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'Lorem' $'Lorappem' 0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'dog.A' $'aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa' 0
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'dog.eapplee' $'quAAAAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'racecaAAAAAAArapenapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'app' $'app' 1
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'dog.eappleerT' $'TAAAAaaaaaaaabaaaaaaaAAAhe' 0
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'iracecarapenracecaAAAAAAArapenapapayapineapplesum' $'ipsum' 0
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'oof' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB' 0
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'aaaaabbba' $'AAAdotheg.AAA' 0
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'Lor' $'anaba' 0
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'jus' $'aaaaaaaabaaaaaaaana' 0
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'TAAAAaaaaaaaabaaaaaaaAAAhe' $'The' 0
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'consectedturThe quick brown foxamet, jumps over the lazThazy dog.y dog.' $'consectedturThe quick brown foxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'racepcaAAAAAAArapenapapayapineapplee' $'racecaAAAAAAArapenapapAelit.AAAAAAayapifoxaet,neapple' 0
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.' $'conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'babcdefghijklmnopqrstuvwxyzabcsit' $'babcdefghijklmnopqrstuvwxyzabcsit' 1
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'oof' $'ofracepcaAAAAAAArapenapaadipiscingpayapineapplee' 0
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'Tjfoxumpsbahe' $'TAAAAaaaaaaaabaaaaaaaAAAhe' 0
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'nana' $'ana' 1
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'aanaanasit' $'na' 2
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'apgciRKR' $'dPgciRKR' 0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'an' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' 0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'sitoof' $'na' 0
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'aaaaabbbbafofofofofofofofaaa' $'aaaaabbbbafofofofofofaa' 0
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'aAAAAAAAnaconsecteturracecarapenaapapayapineappale' $'foxfaect,consecteturr' 0
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'an' $'AAAdotheg.AAA' 0
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'ajumpsaaa' $'ajumpsaaa' 1
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'laaznay' $'laazy' 0
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAB' 1
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'Lorem' $'racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee' 0
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'na' $'na' 1
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'foxamconsecteracecarapenanpapayapineapplre,' $'foxamconsecteracecarapenanpapayapineapplret,' 0
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'laazy' $'alaazy' 0
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'abcdefghijklmnopqrstuvwxyzabc' $'c' 2
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'o' $'of' 0
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'p' $'p' 1
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'conaaaaracecarapenanpapayapineapepleasectetur' $'AAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'ssit' $'ncaca' 0
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'coonsecteturr' $'aana' 0
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'foxamconsecteturet,' $'racecfoxfaect,consecteturrarapenaapapayapineappapfooxale' 0
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'anaaaLelit.or' $'anaaaLelit.or' 1
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'daog.aa' $'daog.aa' 1
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'foxamconsectetuAAAdotheg.AAAret,' $'foxamconsecteturet,' 0
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'racecarapenapineppale' $'racecarapenapineppale' 1
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'foxaomconsecteturet,p' $'foxaomconsecteturet,p' 1
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'brown' $'e' 0
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'anabanana' $'anabanana' 1
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'TAAAAaaaaaaaadog.AbaaaaaaaAAAhe' $'TAAAAaaaaaaaadog.AbaaaaaaaAAAhe' 1
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'jumpsba' $'jumpsba' 1
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'aaaaaa' $'aaaaa' 2
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'abcdefghijklmnopqrstuvconsectedturThe quick brown foxamet, jumps over the lazy dog.wxyzabc' $'abcdefghijklmnopqrstuvwxyzabc' 0
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'consectedtAelit.AAAAAAick brown foxamr theconse ctedturThe quick brown foxamet, jumps over the lazy dog.g.' $'consectedtAelit.AAAAAAick brown foxamr the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'cc' $'cc' 1
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB' $'racecarapenaaanabapapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'apppp' $'apppp' 1
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'nana' $'racecarapenanpapayapineapple' 0
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB' $'quAAAAAAAAA' 0
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'racecarapenapapayapineapple' $'The quick brown foxamet,racecarapenanpapayapineapple jumconsecrps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'dog.y' $'dconsectedturThe quick brown foxamet, jumps over the lazy dog.og.' 0
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' $'conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.' 1
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'iupsum' $'the' 0
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'ansbasit' $'Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.' 0
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'ccac' $'cac' 1
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'sitoof' $'consectetur' 0
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'aana' $'anaap' 0
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'aAAAAAAAAAAAAAAAAAAAAAAAAAAAABna' $'ana' 0
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'foxaet,' $'cquick' 0
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'racecarapenaapapayapbAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAapple' $'The quick brown foLoremxamet, jumps over the lazy dog.' 0
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'anaaaLorem' $'anaaaLorem' 1
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'anabanana' $'anansbasitabanana' 0
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'oxaet,' $'foxaeet,' 0
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'conse ctedturacepcaAcAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.' $'aThazynddog.aap' 0
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'abcdefghijklmnopqrappppstguvwxyzabc' $'abcdefghijklmnopqrappppstguvwxyzabc' 1
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'anabanana' $'annabanana' 0
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'TAAAAaaaaaaaaaaaaaadog.AbaaaaaaaAAAhe' $'TAAAAaaaaaaaadog.AbaaaaaaaAAAhe' 0
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'broown' $'e' 0
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'Th' $'Th' 1
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'aadipiscing' $'aadipiscing' 1
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna' $'aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna' 1
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'foxaet,' $'quickanansbasitabanana' 0
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'appppconsAelit.AAAAAAectretur' $'bc' 0
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB' $'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB' 1
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'consecrteturr' $'consecrteturr' 1
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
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
