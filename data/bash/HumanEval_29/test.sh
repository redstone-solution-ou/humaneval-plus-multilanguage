source ./solution.sh

# check CASE PREFIX COUNT STRING... EXPECTED...
# COUNT is the number of STRING words; the words after them are the expected result.
check() {
  local c=$1; shift
  local prefix=$1 n=$2; shift 2
  local -a strings=("${@:1:n}")
  shift "$n"
  local expected='' actual
  if (( $# > 0 )); then
    printf -v expected '%s\n' "$@"
  fi
  # The trailing "x" keeps the final newlines of the output.
  actual=$(filter_by_prefix "$prefix" "${strings[@]}"; printf x)
  actual=${actual%x}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'john' 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'xxx' 6 $'xxx' $'asd' $'xxy' $'john doe' $'xxxAAA' $'xxx' $'xxx' $'xxxAAA' $'xxx'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'' 0
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'abc' 3 $'abc' $'abcd' $'abcde' $'abc' $'abcd' $'abcde'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'a' 3 $'xyz' $'efg' $'hij'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'elephant' 3 $'cat' $'dog' $'bat'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'ap' 5 $'apple' $'banana' $'orange' $'apricot' $'kiwi' $'apple' $'apricot'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'a' 6 $'a' $'ab' $'abc' $'ba' $'bb' $'bc' $'a' $'ab' $'abc'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'z' 3 $'zzz' $'zzz' $'zzz' $'zzz' $'zzz' $'zzz'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'h' 3 $'hello' $'world' $'house' $'hello' $'house'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'b' 3 $'apple' $'orange' $'banana' $'banana'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'java' 4 $'python' $'java' $'javascript' $'c++' $'java' $'javascript'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'h' 4 $'hello' $'world' $'heworldlo' $'house' $'hello' $'heworldlo' $'house'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'apricot' 2 $'cat' $'dog'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'hh' 4 $'hello' $'world' $'heworldlo' $'house'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 16 $'h' 3 $'world' $'heworldlo' $'house' $'heworldlo' $'house'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'a' 5 $'apple' $'banana' $'orange' $'apricot' $'kiwi' $'apple' $'apricot'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 22 $'' 3 $'hello' $'world' $'house' $'hello' $'world' $'house'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 24 $'' 2 $'hello' $'world' $'hello' $'world'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 27 $'hh' 3 $'hello' $'world' $'house'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'bananab' 3 $'apple' $'orange' $'hello'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 32 $'aaaajavascript' 4 $'xyz' $'efg' $'hij' $'hij'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'heworldlo' 3 $'apple' $'orange' $'banana'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 37 $'banana' 6 $'a' $'ab' $'abc' $'ba' $'bb' $'bc'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 43 $'z' 3 $'apple' $'orange' $'baanana'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 47 $'' 4 $'world' $'hello' $'world' $'house' $'world' $'hello' $'world' $'house'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 49 $'' 3 $'world' $'hello' $'world' $'world' $'hello' $'world'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
  check 50 $'banana' 7 $'a' $'ab' $'abc' $'ba' $'bb' $'aa' $'bc'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'h' 3 $'hello' $'heworldlo' $'house' $'hello' $'heworldlo' $'house'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 53 $'javakiwwi' 4 $'python' $'java' $'javascript' $'c++'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'h' 2 $'world' $'house' $'house'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 58 $'orange' 4 $'hello' $'worlwd' $'worldwd' $'world'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 63 $'banana' 8 $'boaprictotbb' $'a' $'ab' $'abc' $'ba' $'bb' $'aa' $'bc'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 65 $'apriccot' 2 $'hello' $'world'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'' 3 $'hello' $'bc' $'world' $'hello' $'bc' $'world'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 68 $'apriccot' 2 $'hello' $'aworlwdbcdworld'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 70 $'' 4 $'apple' $'orange' $'aboapricot' $'banana' $'apple' $'orange' $'aboapricot' $'banana'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 76 $'' 3 $'hello' $'wdorld' $'house' $'hello' $'wdorld' $'house'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 92 $'h' 3 $'hello' $'world' $'heworldlo' $'hello' $'heworldlo'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 100 $'a' 6 $'amy' $'apple' $'pams' $'alligator' $'maple' $'mops' $'amy' $'apple' $'alligator'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'superman' 1 $'batman'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'\xe7\x94\xb5' 4 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'qwe' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'bu' 26 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'fi' 25 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'filter' $'fiduciary' $'fidelity' $'film'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'a' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'' 8 $'' $' ' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde' $'' $' ' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'e' 11 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'grape' $'honeydew' $'jujube' $'kiwi' $'lemon' $'elderberry'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'c' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa' $'coffee' $'cocoa'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 112 $'buu' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'bulldog'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 113 $'' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa' $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'a' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'alphabet' $'abc1' $'1abc' $'abc' $'ab1c' $'alphabet' $'abc1'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'' 7 $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde' $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 117 $'e' 11 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'applpe' $'honeydew' $'jujube' $'kiwi' $'lemon' $'elderberry'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'a' 8 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'\xe7\x94\xb5' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'\xe7\x94\xb5' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe7\x94\xb5\xe5\xbd\xb1'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 121 $'cfidelity' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'a' 9 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc_' $'abc' $'ab1c' $'abc_' $'abc1' $'abc_'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 124 $'' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'burdock' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'burdock' $'\xe7\x94\xb5\xe5\xbd\xb1'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'a' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'e' 11 $'apple' $'banana' $'durian' $'elderberry' $'fig' $'applpe' $'honeydew' $'jujube' $'kiwi' $'lemon' $'durian' $'elderberry'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 128 $'bu' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 130 $'ASDFGH' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'ASDFGH'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'bu' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampABCersand' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'ampABCersand' 7 $'' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'bu' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'fiburgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'butter' $'budget' $'buds' $'bureaucracy' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 136 $'apple' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'faceless' 10 $'A SD FGH' $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'ASDFGH'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 140 $'aa' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'' 8 $'' $' ' $'\nelderberry' $'\t\t' $'a' $'ab' $'abc' $'abcde' $'' $' ' $'\nelderberry' $'\t\t' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 144 $'buu' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'qwe' 7 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'as fgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'ABC' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 150 $'cfacetious' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 153 $'aa' 10 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5' $'abc_'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'aa' 10 $'123' $'abc' $'ABC' $'application123' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'cfidelity' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'fiburgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'a' 7 $'amy' $'apple' $'pams' $'applQWERTYUIOPe' $'alligator' $'maple' $'mops' $'amy' $'apple' $'applQWERTYUIOPe' $'alligator'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'a' 8 $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc_' $'abc' $'ab1c' $'abc_' $'abc1' $'abc_'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'' 8 $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde' $' ' $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde' $' '
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 160 $'' 9 $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde' $' ' $'\t' $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde' $' ' $'\t'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 168 $'facade' 11 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5' $'budget' $'abc_'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'AASDFGH' 7 $'qwerty' $'QwertY' $'qwertyuiop' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'buds' 7 $'' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'QWERTYUIOP' 10 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc' $'ab1c'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 173 $'a' 9 $'123' $'aabc1' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'aabc1' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 175 $'a' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'teea' $'\xe7\x94\xb5' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 179 $'aa' 8 $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'QWERTYUIOflabbergastedP' 10 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1cabc' $'abc' $'ab1c'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 182 $'ASDFGH' 7 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASDFGH'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'a\xe7\x94\xb5\xe7\x94\xb5\xe8\xaf\x9dmpABCersand' 8 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 185 $'f' 25 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'fgh' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 191 $'f' 25 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forgive' $'foliage' $'foothills' $'fgh' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forgive' $'foliage' $'foothills'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'' 7 $'amy' $'apple' $'pams' $'applQWERTYUIOPe' $'alligator' $'maple' $'mops' $'amy' $'apple' $'pams' $'applQWERTYUIOPe' $'alligator' $'maple' $'mops'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'amy' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 201 $'a\xe7\x94\xb5\xe7\x94\xb5\xe8\xaf\x9dmpABCersand' 9 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'abc' $'abcde' $'abbatman'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 203 $'qwefacetious' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'aa' 11 $'123' $'abc' $'ABC' $'application123' $'amaze' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 208 $'film' 8 $'water' $'wine' $'coffee' $'tea' $'beer' $'wwine' $'cocoa' $'cocoa'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 211 $'QWERTYUIOflabberrgastedP' 10 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1cabc' $'abc' $'ab1c'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 214 $'s fgh' 7 $'' $' ' $'\nelderberry' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 221 $'amazoamputeen' 9 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'ABC'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 225 $'b' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 227 $'aabuu' 10 $'123' $'abc' $'ABC' $'application123' $'amaze' $'ab1c' $'_amaple_bc' $'filmabc_' $'abc1' $'tea'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 231 $'AASDFGH' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 236 $'ampoule' 7 $'' $' ' $'\n' $'\t' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 239 $'aa' 9 $'abc' $'ABC' $'ab1c' $'_abc' $'1cabc' $'abc_' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 242 $'superman' 2 $'Joyride' $'batman'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 246 $'fillm' 8 $'water' $'wine' $'coffee' $'tea' $'beer' $'wwine' $'cocoa' $'cocoa'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'qwe' 7 $'qwerty' $'QwertY' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 249 $'aa' 10 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'ABC' $'ABC'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 258 $'aaa' 10 $'123' $'abc' $'ABC' $'application123' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 261 $'qwe' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'as fgh' $'asdforwardfgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'a' 7 $'123' $'abc' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'\xe7\x94\xb5' $'abc' $'ab1c' $'abc_' $'abc1'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'a' 6 $'amy' $'apple' $'pams' $'alligator' $'foot\t\thiills' $'mops' $'amy' $'apple' $'alligator'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'jinx' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'' 26 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'faceless' $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'faceless'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 274 $'burgcherryher' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 278 $'fillm' 7 $'water' $'tea' $'beer' $'wwine' $'cocoa' $'cocoa' $'wwine'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 280 $'a\xe7\x94\xb5\xe7\x94\xb5\xe8\xaf\x9dmprABCersand' 9 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'foolish' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'fillm' 8 $'water' $'wine' $'coffee' $'tea' $'ebeer' $'wwine' $'cocoa' $'cocoa'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'bfootf\t\thiills' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'build'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 286 $'foothills' 8 $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 292 $'qwefacetious' 9 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'\n' $'ASD FGH' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 294 $'superman' 2 $'batman' $'batman'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 297 $'aa' 10 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'fgh' $'tea' $'\xe7\x94\xb5' $'abc_'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'buforgive' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampABCersand' $'ampersand' $'amputee' $'ambulance' $'amiable' $'buttter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 300 $'aa' 10 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'fgh' $'tea' $'\xe7\x94\xb5' $'1cabc'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 302 $'qwwe' 6 $'qwerty' $'QwertY' $'QWERTYUIOP' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 304 $'' 6 $'amy' $'apple' $'pams' $'alligator' $'1bcabc' $'mops' $'amy' $'apple' $'pams' $'alligator' $'1bcabc' $'mops'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 306 $'bu' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'businsess' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'businsess' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 325 $'cfidelity' 7 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa' $'coffee'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 329 $'QWERTYUIOflabbergastedP' 9 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'1cabc' $'abc' $'ab1c'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'b' 9 $'qwerty' $'QwertY' $'qwertyuiop' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 334 $'qwqe' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'as fgh' $'asdforwardfgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 340 $'bu' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'businsess' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'ffaceless' $'bulge' $'bulb' $'bulldog' $'burdock' $'butter' $'budget' $'businsess' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 346 $'ccocoa' 5 $'amy' $'apple' $'pams' $'1bcabc' $'mops'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 349 $'faceleamazess' 10 $'A SD FGH' $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'ASDFGH'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 352 $'a\xe7\x94\xb5\xe7\x94\xb5\xe8\xaf\x9dmpABCersand' 11 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'abc' $'bur' $'_a_bca' $'abcde' $'a'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 355 $'s fgh' 8 $'' $' ' $'\nelderberry' $'a' $'ab' $'abc' $'abcde' $'a'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 357 $'amazoamputeen' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'bulldog'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 364 $'fabric' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'burdock' $'\xe7\x94\xb5\xe5\xbd\xb1'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'ASDFGebeerH' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 368 $'qwe' 7 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'facadee' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 372 $'ampABCersand' 8 $'' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde' $'\t'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'a\xe7\x94\xb5\xe7\x94\xb5\xe8\xaf\x9dmpABCersand' 9 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'abc' $'abcde' $''
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 380 $'ampABCersafaand' 8 $'' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde' $'\n'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 392 $'bubu' 9 $'qwerty' $'QwertY' $'qwertyuiop' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 398 $'bfootf\t\thiills' 26 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock' $'build'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 408 $'a' 9 $'amy' $'apple' $'pams' $'applQWERTYUIOPe' $'alligator' $'maple' $'applQWERTUYUIOPe' $'mops' $'maple' $'amy' $'apple' $'applQWERTYUIOPe' $'alligator' $'applQWERTUYUIOPe'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 411 $'fgrKilofmkwieterh' 8 $'' $' ' $'\n' $'\t' $'a' $'ab' $'abc' $'abcde'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 415 $'aa' 10 $'abc' $'ABC' $'ab1c' $'_abc' $'1cabc' $'abc_' $'A' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 420 $'qwwqe' 8 $'water' $'wine' $'coffee' $'tea' $'ebeer' $'wwine' $'cocoa' $'cocoa'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 426 $'' 26 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'cfacetiousfavicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'faceless' $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'cfacetiousfavicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forward' $'forgive' $'foliage' $'faceless'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 442 $'coffee' 7 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa' $'cocoa' $'coffee'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 453 $'' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5' $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 455 $'fiduciary' 8 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'as fgh' $'asdforwardfgh' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 457 $'aa' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'abc'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'aa' 10 $'123' $'abc' $'ABC' $'application123' $'ab1c' $'_a_bc' $'abcab' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 463 $'akiwi' 10 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'fgh' $'m' $'\xe7\x94\xb5' $'abc_'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 468 $'abcfidelityc1' 7 $'water' $'wine' $'coffee' $'tea' $'beer' $'cocoa' $'coffee'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 483 $'fantajinxsy' 12 $'apple' $'banana' $'durian' $'elderberry' $'fig' $'applpe' $'honeydew' $'jujube' $'ABC' $'kiwi' $'lemon' $'durian'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'ff' 25 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forgive' $'foliage' $'foothills'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 487 $'QWERTYUIOflabbergastedP' 11 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc__' $'1cabc' $'abc' $'ab1c' $'abc' $'ABC'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 491 $'aa' 10 $'qforwardwwe' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'bbullby' $'1abc' $'abc_' $'abc_'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 497 $'ampAaBCersand' 9 $'123' $'abc' $'ABC' $'ab1c' $'_a_bc' $'abc_' $'abc1' $'tea' $'\xe7\x94\xb5'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 508 $'qwe' 7 $'qwerty' $'QwertY' $'qwertyuiop' $'asdfgh' $'as fgh' $'asdforwardfgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'a' 8 $'amy' $'pams' $'applQWERTYUIOPe' $'alligator' $'maple' $'applQWERTUYUIOPe' $'mops' $'maple' $'amy' $'applQWERTYUIOPe' $'alligator' $'applQWERTUYUIOPe'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 523 $'qeaabcab' 9 $'123' $'aabc1' $'abc' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'aabc1'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 527 $'ffacelessb' 27 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'e' 12 $'apple' $'buforgivecherry' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'grape' $'honeydew' $'jujube' $'kiwi' $'lemon' $'elderberry'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 532 $'ABC' 25 $'fgh' $'Kilometer' $'Gigabyte' $'Kiwi' $'jinx' $'jujitsu' $'Joyride' $'foothills' $'filter' $'fiduciary' $'fidelity' $'film' $'fault' $'fantasy' $'fanfare' $'favicon' $'fabric' $'facetious' $'facade' $'faceless' $'flabbergasted' $'foolish' $'forgive' $'foliage' $'foothills'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 536 $'ebeer' 11 $'' $'\n' $'\t' $'a' $'abbatman' $'ab' $'abc' $'bur' $'_a_bca' $'abcde' $'a'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 547 $'b\nelderberry' 28 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'businsess' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'faceless' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 550 $'abuuu' 9 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 552 $'facadee' 5 $'water' $'wine' $'coffee' $'tea' $'beer'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 567 $'cfidelity' 6 $'water' $'wine' $'ccoffee' $'tea' $'beer' $'cocoa'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 586 $'facadee' 6 $'water' $'wine' $'coffee' $'tea' $'beer' $'tea'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 593 $'fmazes' 11 $'A SD FGH' $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'ASDFGH' $'ASDFGH'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 599 $'s fgh' 8 $'' $' ' $'\nelderberry' $'a' $'ab' $'abc' $'abcde' $''
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 603 $'a' 1 $''
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'xyz' 0
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'' 3 $'a' $'ab' $'abc' $'a' $'ab' $'abc'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'' 3 $'' $'' $'' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'-' 5 $'asdf' $'b' $'04' $'as df' $'as-df'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $' ' 6 $'' $'21' $'abc' $'' $'' $'asdf'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'a' 0
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'a' 5 $'a' $'aa' $'ab' $'abc' $'aba' $'a' $'aa' $'ab' $'abc' $'aba'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'a' 3 $'bcdef' $'efgh' $'hijk'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 613 $'e' 10 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'honeydew' $'jujube' $'kiwi' $'lemon' $'elderberry'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 616 $'\xe7\x94\xb5superman' 3 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 621 $'a' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'ab1' $'1abc' $'abc' $'ab1c' $'abc_' $'ab1'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 634 $'' 10 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'honeydew' $'jujube' $'kiwi' $'lemon' $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'honeydew' $'jujube' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 636 $'a' 7 $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'ab1' $'1abc' $'abc' $'ab1c' $'abc_' $'ab1'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 641 $'forward' 4 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 649 $'fanfare' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 651 $'forward' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe9\x82\xaekiwi\xe4\xbb\xb6' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 654 $'' 9 $'fii' $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc' $'fii' $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 655 $'aa' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'ab1' $'1abc'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 657 $'\xe7\x94\xb5' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe7\x94\xb5\xe7\x94\xb5\xe5\xad\x90' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe7\x94\xb5\xe7\x94\xb5\xe5\xad\x90'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'\xe7\x94\xb5\xe8\xaf\x9da' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 666 $'\xe7\x94\xb5superman' 2 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 668 $'qwwe' 9 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'QwertY'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 677 $'qwwe\xe7\x94\xb5' 9 $'fii' $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'aqwecherry' 7 $'123' $'abc' $'ab1c' $'_abc' $'abc_' $'ab1' $'1abc'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 683 $'e' 12 $'apple' $'banana' $'cherry' $'durian' $'honeydewburgher' $'elderberry' $'fig' $'grape' $'honeydew' $'jujube' $'kiwi' $'lemon' $'elderberry'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 689 $'honeydewburgher' 10 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'honeydew' $'jujube' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 704 $'amorous' 8 $'123' $'abc' $'ABC' $'ab1c' $'_abc' $'durian' $'abc_' $'1abc'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 712 $'hqwertyuioponeydew' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xad\x90'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 722 $'superman' 1 $'\n'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 728 $'a' 7 $'amy' $'apple' $'pams' $'amputee' $'maple' $'mops' $'apple' $'amy' $'apple' $'amputee' $'apple'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 742 $'fanfare' 7 $'123' $'abc' $'ABC' $'ab1c' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 758 $'\xe7\x94\xb5supesrman' 2 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'forward' 4 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe9\x82\xaekiwi\xe4\xbb\xb6' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 763 $'\xe7\x94\xb5' 3 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 773 $'qwe' 9 $'qwerty' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'ASDFGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 780 $'superman' 1 $'bman'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 782 $'bbu' 26 $'apple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'suhowneydewpefhghrman' 1 $'bman'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 790 $'ambulance' 12 $'apple' $'banana' $'cherry' $'durian' $'honeydewburgher' $'elderberry' $'fig' $'grape' $'honeydew' $'jujube' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 798 $'honeydewburgher' 11 $'apple' $'banana' $'cherry' $'durian' $'elderberry' $'fig' $'kiapplicationwi' $'honeydew' $'jujube' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 816 $'amperabeldberrberryand' 5 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6' $'\xe7\x94\xb5\xe5\xad\x90'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 824 $'qwe' 9 $'qwerty' $'asdfgh' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'as fgh' $'ASD FGH' $'qwerty' $'qwertyuiop'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 828 $'lemon' 9 $'123' $'ab' $'abc' $'ABC' $'ab1c' $'abc_' $'abc1' $'1abc' $'abc_'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 833 $'qbatmanwne' 9 $'qwerty' $'asdfgh' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'favicon' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 842 $'\xe7\x94\xb5\xe7\x94\xb5' 4 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe7\x94\xb5\xe8\xaf\x9d' $'\xe9\x82\xae\xe4\xbb\xb6'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 844 $'bbu' 26 $'appple' $'application' $'airport' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 846 $'qwwe\xe7\x94\xb5' 9 $'fii' $'123' $'abc' $'ABC' $'ab1c' $'bbulb' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 876 $'\xe7\x94\xb5supesrman' 2 $'\xe7\x94\xb5coffee\xe5\xbd\xb1' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 913 $'qwwe\xe7\x94\xb5' 9 $'fii' $'123' $'aabc' $'ABC' $'ab1c' $'_abc' $'abc_' $'abc1' $'1abc'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 917 $'forwardburGigabytedocodkfgh' 4 $'\xe7\x94\xb5\xe5\xbd\xb1' $'\xe7\x94\xb5\xe5\xad\x90' $'\xe9\x82\xaekiwi\xe4\xbb\xb6' $'\xe7\x94\xb5\xe8\xaf\x9d'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 921 $'bbu' 25 $'appple' $'application' $'alligator' $'alphabet' $'ampoule' $'amazon' $'amorous' $'amaze' $'ampersand' $'amputee' $'ambulance' $'amiable' $'butter' $'budget' $'buds' $'bureaucracy' $'burgher' $'business' $'burrow' $'build' $'bully' $'bulge' $'bulb' $'bulldog' $'burdock'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'suhowneydewpefhghrman' 1 $'maplp'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 977 $'ambulance' 13 $'apple' $'banana' $'cherry' $'durian' $'honeydewburgher' $'elderberry' $'fig' $'grape' $'honeydew' $'jujube' $'kiwi' $'cocofghh' $'lemon'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 987 $'qbatmanwne' 10 $'qwerty' $'asdfgh' $'\xe7\x94\xb5a\xe8\xaf\x9da' $'QwertY' $'qwertyuiop' $'QWERTYUIOP' $'asdfgh' $'ASDFGH' $'favicon' $'ASD FGH'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 997 $'aqwecherry' 7 $'123' $'fabric' $'ab1c' $'_abc' $'abc_' $'ab1' $'1abc'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
echo OK
