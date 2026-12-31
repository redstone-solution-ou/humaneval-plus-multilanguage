source ./solution.sh

# check CASE EXPECTED WORD...
check() {
  local c=$1; shift
  local want=$1; shift
  local got
  # The sentinel keeps trailing newlines; only the final one is removed.
  got=$(find_max "$@"; printf x)
  got=${got%x}
  got=${got%$'\n'}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'string' $'name' $'of' $'string'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'enam' $'name' $'enam' $'game'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'aaaaaaa' $'aaaaaaa' $'bb' $'cc'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'abc' $'abc' $'cba'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'footbott' $'play' $'this' $'game' $'of' $'footbott'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'gonna' $'we' $'are' $'gonna' $'rock'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'nation' $'we' $'are' $'a' $'mad' $'nation'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'this' $'this' $'is' $'a' $'prrk'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'b' $'b'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'play' $'play' $'play' $'play'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'qrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'abacbdce' $'abacbdce' $'edcbacba' $'dbcaebda'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'aabbcc' $'aabbcc' $'dddeee' $'fff'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'abc' $'abc' $'bcd' $'def' $'efg'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'abcd' $'abcd' $'bcde' $'cdef' $'defg'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'aaaa' $'aaaa' $'bbbb' $'cccc'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'hello' $'hello'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'pqr' $'xyz' $'pqr'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'defg' $'abc' $'defg'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'aaa' $'aaa' $'bbb' $'ccc' $'aaa'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'hellfffo' $'hellfffo'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'aabbdbabcdcaebdacc' $'aabbcc' $'aabbdbabcdcaebdacc' $'dddeee' $'fff'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'aabbdbabcdcaebdacc' $'aabbdbabcdcaebdacc' $'dddeee' $'fff'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'helloxyz' $'helloyxyz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'pqr' $'pqr' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'qrstuvwxyz' $'abcdefg' $'qrstuvwxyz' $'qrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'pqr' $'xyyyz' $'xyyz' $'pqr'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'pqr' $'rpqr' $'xyz' $'pqr'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'hello' $'hello' $'hello'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'defg' $'abc' $'aabbcc' $'defg'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'helloxyz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'helloxyz' $'helloxyz' $'aaaa' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'helloxyz' $'helloyxyz' $'aaaa' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'hellffbbbfo' $'hellfff' $'hellfffo' $'hellffbbbfo'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'llo' $'llo'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'abc' $'abc' $'aaaaa' $'aaaa'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'helloxyabcdefgz' $'helloxyabcdefgz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'abc' $'abc' $'bcd' $'def' $'bbcd' $'efg'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'pqr' $'rpqr' $'xyz' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'abc' $'abc' $'bcd' $'bbcd' $'efg'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'helloxyz' $'helloyxyz' $'haaaaaello' $'helloxyz' $'helloyxyz'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'xyyyzbcd' $'abc' $'aabbcc' $'bcd' $'def' $'xyyyzbcd' $'bbcd' $'efg'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'qrstuedcbacbavwxyz' $'abcdefg' $'qrstuvwxyz' $'qrstuedcbacbavwxyz'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'baabbcccd' $'abc' $'baabbcccd' $'def' $'efg'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'haaaaaello' $'aaa' $'haaaaaello' $'bbb' $'ccc' $'aaa'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'qrstuvwxbbbyz' $'abcdefg' $'qrstuvwxbbbyz' $'qrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'qrstuvwxyz' $'xyyyz' $'abcdefg' $'qrstuyz' $'qrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'efqrstuvwxbbbyzg' $'xyyyzbchelloyxyzd' $'abc' $'aabbcc' $'bcd' $'def' $'xyyyzbcd' $'bbcd' $'efqrstuvwxbbbyzg'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'abacdbdce' $'abacdbdce' $'edcbacba' $'dbcaebda'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'helaabbccloxyabcdefgz' $'helloxyabcdefgz' $'helaabbccloxyabcdefgz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'efgxyyz' $'xyyyz' $'xyyz' $'efgxyyz' $'pqr'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'pqr' $'zxyz' $'xyz' $'pqr'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'aabbdbabcdcaebdacc' $'aabbcc' $'aabbdbabcdcaebdacc' $'dddeee' $'fff' $'fff' $'dddeee' $'aabbdbabcdcaebdacc'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'abcrpqrdefg' $'abcrpqrdefg' $'qrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'hellffbbbfohelloxyz' $'helloyxyz' $'hellffbbbfohelloxyz' $'aaaa' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'pqr' $'xyz' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'pqr' $'qpqr' $'pqr' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'abc' $'abc' $'bcd' $'bbcd' $''
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'aabbdbabcdcaebdacc' $'aabbdbabcdcaebdacc' $'abc' $'fff'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'pqr' $'pqr' $'pqr' $'qr' $'pqr'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'helloxyz' $'helloyxyz' $'haaaaaello' $'helloxyz' $'helloyxyz' $'haaaaaello'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'aaaa' $'aaaa' $'bbbb' $'cc'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'haaaaaello' $'aaa' $'haaaaaello' $'bbb' $'aa' $'aaa'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'aabbdbabcdcaebdaccabcdefg' $'aabbcc' $'aabbdbabcdcaebdacc' $'dddeee' $'fff' $'fff' $'dddeee' $'aabbdbabcdcaebdaccabcdefg' $'dddeee'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'helloxyabcdefgz' $'helloxyabcdefgz' $'abacdbdce' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'aabbdbabcdcaebdacc' $'aabbdbabcdcaebdacc' $'abc' $'ff' $'fff'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'bbbb' $'bbbb' $'cc'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'aaaa' $'aaaa' $'bbbb' $'cc' $'bbbb'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'aaaa' $'aaaa' $'ccccc' $'cccc'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'abacdbdce' $'abacdbdce' $'edcbeacba'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'aabbdbabcdcaebdaccabcdefg' $'aabbcc' $'aabbdbabcdcaebdacc' $'dddeee' $'aabbdbabcdcaebdaccdabcdefg' $'fff' $'fff' $'dddeee' $'aabbdbabcdcaebdaccabcdefg' $'dddeee'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'helaabbccloxyabcdefgz' $'zhelloxyz' $'helloxyabcdefgz' $'helaabbccloxyabcdefgz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'abc' $'abcc' $'abc' $'fff'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'pqr' $'xyxz' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'abcd' $'abcd' $'bcde' $'cdef' $'defg' $'abcd'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'dbcaebda' $'abc' $'bcd' $'dbcaebda' $'bbcd' $'efg' $'bbcd'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'aaaa' $'aaaa' $'cccc' $'cccc'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'bcde' $'bcde' $'cdef' $'defg'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'helloxyz' $'zhelloxyz' $'helloxyz' $'aaaa' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'helloxyz' $'zhelloxyz' $'helloxyz' $'aaaa' $'helloxyz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'helloxyz' $'helloyxyz' $'haaaaaello' $'aa' $'helloxyz' $'helloyxyz'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'baabbcccd' $'abc' $'baabbcccd' $'def'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'pqqr' $'qpqr' $'pqr' $'pqqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'aacdcaebdacc' $'dddeee' $'aacdcaebdacc' $'fff'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'qrstuvwxyz' $'abcdefg' $'qrstuvwxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'pqr' $'pqr' $'qr' $'pqr'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'defg' $'defg'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'pqr' $'zxyz' $'xyz' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'qrstuedcbacbavwxyz' $'abcc' $'qrstuedcbacbavwxyz' $'abc' $'fff'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'qrstuvwxyz' $'hijklmnop' $'qrstuvwxyz' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'aabbdbabcdcaebdacc' $'aabbdbabcdcaebdacc' $'ff' $'fff'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'baabbcccd' $'ef' $'abc' $'abc' $'baabbcccd' $'def' $'efg'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'helaabbccloxyabcdefgz' $'aaa' $'helaabbccloxyabcdefgz' $'bbbb' $'ccc' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'helloxyz' $'helloyxyz' $'haaaaaello' $'helloxyz' $'helloyxyz' $'bbcd' $'bbcd'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'abbbcdc' $'abbbcdc' $'aabbcbbbbc' $'defdg'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'abcd' $'abcd' $'cdef'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'defdg' $'aabbcbbbbc' $'defdg'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'aabbdbabcdcaeb' $'aabbdbabcdcaeb' $'dddeee' $'fff'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'helloxydbcaebdaz' $'helloxyz' $'aaaa' $'helloxydbcaebdaz' $'helloxyz' $'helloxyz'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'abbbcdc' $'abc' $'abbbcdc' $'ff' $'fff'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'aacdcaebdac' $'dddeee' $'aacdcaebdac' $'fff'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'abc' $'abc' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'pqr' $'zxyz' $'xyz' $'pqr' $'pqr' $'pqr'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'pqr' $'qr' $'pqr'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'abc' $'ac' $'abc' $'bcd' $'def' $'efg' $'abc'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'efghip' $'aaddzz' $'qrstuv' $'ijklmn' $'efghip' $'cba'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'wyx' $'xy' $'yx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'a' $'a' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'orange' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'act' $'cat' $'tac' $'act'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'iHaTethis' $'Eagle' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'elderberry' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'wyx' $'xy' $'xyx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'elderberry' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig' $'grape' $'date'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'wwyx' $'wwyx' $'xy' $'yx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'wwyx' $'wwyx' $'xy' $'yx' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'iHaTethis' $'o' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'wyx' $'xky' $'xyx' $'wyx' $'xky'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'abckiwidefg' $'abcdefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'iHaTethis' $'Eagle' $'iHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'zyx' $'xy' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'wwyx' $'wwyx' $'m' $'yx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'abcdefg' $'abcdefg' $'grape' $'hwmnop' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'orange' $'apple' $'orange' $'abanana' $'grape' $'ana' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'act' $'r' $'tac' $'act'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'wyx' $'xyx' $'wyx' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'j' $'v'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'wyx' $'xy' $'xyx' $'wyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'wwyx' $'wwyx' $'m' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'wyx' $'xky' $'xyx' $'wyx' $'xky' $'xky'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'grape' $'xy' $'grape' $'xyx'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'wwyx' $'wwyx' $'m' $'wyx'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'supersonic' $'supersonic' $'apple' $'orange' $'banana' $'kiwi' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'hijklmnop' $'abcdefg' $'yx' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'wyx' $'xy' $'xyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'act' $'r' $'tac' $'act' $'r' $'tac'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'hxy' $'hxy' $'xyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'hxy' $'xnyx' $'hxy' $'xyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrsturv' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'lsupersonic' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'lsupersonic' $'b' $'cabcdefg' $'iHaTethis' $'aaappleddzz' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'mhwmnop' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'gg' $'h' $'i' $'j' $'zyxk' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'haaappleddzz' $'a' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'haaappleddzz' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'u' $'z'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'orange' $'orange' $'grape' $'banana' $'' $'pear'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'aaappleddzz' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'Eagle' $'Eagle' $'eAgLe' $'tit'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'zyx' $'xy' $'xyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'wwyx' $'wwyx' $'yx' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'iHaTethis' $'Eagle' $'j' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'abckiwidefg' $'abcdefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'orange' $'apple' $'orange' $'abanana' $'grape' $'ana' $'banana' $'riwi' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'hxfigy' $'xnyx' $'hxfigy' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'hiijklmnop' $'hiijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'hiijklmnop' $'hiijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'wyx' $'yx' $'xy' $'yx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'iHaTethis' $'Eaglce' $'eAgLe' $'iHaTethis' $'Eagle'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'cabcdefg' $'b' $'cabcdefg' $'' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'hxfigy' $'xnyx' $'hxfigy' $'xyx' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'iHaTethis' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'elderberry' $'apple' $'banana' $'cherry' $'elderberry' $'fig' $'o' $'date'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'banana' $'riwi' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'' $'m' $'n' $'o' $'p' $'q' $'r' $'aaappleddzz' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'ana' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'banana' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'actyx' $'xy' $'yx' $'actyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'iHaTethis' $'wxyz' $'iHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'zyx' $'xy' $'yx' $'zyx'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'cabcdeapefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'' $'m' $'n' $'o' $'p' $'q' $'r' $'aaappleddzz' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'ana' $'cabcdeapefg'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'lsupersonic' $'b' $'cabcdefg' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'iHaTethis' $'Eagle' $'j' $'eAgLe' $'iHaTethis' $'Eagle'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'xiHaTethisyx' $'xy' $'xiHaTethisyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'iHaTethiss' $'Eagle' $'iHaTethiss' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'wyx' $'xyx' $'xy' $'xyx' $'wyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'iHaTethi' $'Eagle' $'iHaTethi' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'tac' $'wwyx' $'tac' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'wwyx' $'wwyx' $'xy' $'yx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'iHaTethis' $'Eagle' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'banana' $'date' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'abckiwidefg' $'abcdefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'abcxkydefg' $'wxyz' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'cabcdefg' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'tac' $'tac' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'wyx' $'xyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'orange' $'apple' $'orange' $'abanabna' $'grape' $'ana' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'elderberry' $'apple' $'banana' $'' $'cherry' $'elderberry' $'fig' $'o' $'date'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'cabcdHXs9s1Qg' $'b' $'cabcdHXs9s1Qg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg' $'i'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'qcabcdHXs9s1Qg' $'a' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'qcabcdHXs9s1Qg' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'zyx' $'xy' $'xyx' $'zyx' $'xy' $'xy'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'yxiHaTethisyxx' $'ta' $'wyx' $'yzyx' $'yxiHaTethisyxx'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'grape' $'xy' $'grape' $'xyxx'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'elderberry' $'apple' $'banana' $'cherry' $'date' $'datze' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'wyx' $'xy' $'xyx' $'wyx' $'zyx' $'xy'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'hijklmnop' $'abcdefg' $'yx' $'hijklmnop' $'qrstuv' $'abcgdefg' $'wxyz'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'orange' $'apple' $'orange' $'abanabna' $'grape' $'ana' $'banana' $'bb' $'pear'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'iHaTethis' $'eAgLe' $'iHaTethis' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'titd' $'titd' $'yx' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'abckiwidefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'iHaTethi' $'Eagle' $'iHaTethi' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'wxy75XPBFq19' $'d' $'wxy75XPBFq19' $'iHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'orange' $'apple' $'orange' $'abanabna' $'grape' $'aana' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'act' $'cat' $'act'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'iHaTethis' $'Eadategle' $'iHaTethis' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'abcgdefg' $'wxyz'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'abcgdefg' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'banana' $'pear'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'supersonic' $'xy' $'supersonic' $'xyx'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'yxhwmnop' $'yx' $'yxhwmnop' $'xy' $'yx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'supersonic' $'Eadategle' $'xy' $'supersonic' $'xyx'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrsturv' $'quv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'iHaTethis' $'Eadategle' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'apeAgLee' $'xylophone'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'abcgdefg' $'wxxyz'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'cabcdefg' $'pear' $'ape' $'xylophone' $'ape'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'haaappleddzz' $'ha' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'haaappleddzz' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'u' $'z'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'iHaTethis' $'Eadategle' $'wxxyz' $'iHaTethis' $'iHaTethis' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'hijklmnop' $'mhwmnop' $'hijklmnop' $'qrsturv' $'quv' $'wxyz' $'b'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'cat' $'cat'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'ha'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'wy75XPBFq19' $'wwyx' $'wy75XPBFq19' $'txy' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'banana' $'riwi' $'pear' $'ana' $'orange'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'iHaTethis' $'eAgLe' $'iHaTethis' $'pear' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'gefghip' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'xx' $'q' $'r' $'aaappleddzz' $'s' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'hijklmnop' $'mhwmnop' $'hijklmnop' $'qrsturv' $'quv' $'wxyz' $'b' $'wxyz'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'actyxv' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'iHaTethiselderberry' $'Eadategle' $'iHaTethiselderberry' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'hxfigy' $'xnyx' $'hxfigy' $'zyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'hxfigy' $'xnyx' $'hxfigy' $'xyx' $'zyx' $'xnyx' $'xnyx'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'xyx' $'o' $'xyx'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'orange' $'orange' $'grape' $'banana' $'' $'pear' $'pear' $'pear'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'orange' $'' $'apple' $'orange' $'abanana' $'grape' $'ana' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'hijklmnop' $'hijklmnop' $'qrsturv' $'wxyz' $'b'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'wu' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'Eagle' $'Eagle' $'eAgLe' $'tit' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'lsupersonic' $'b' $'cabcdefg' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'x'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'yxhwmnop' $'yx' $'yxhwmnop' $'xy' $'yx' $'wyx' $'yx' $'yx'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'wy75XPBFq19' $'wwyx' $'s' $'wy75XPBFq19' $'txy' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'arbcdefg' $'arbcdefg' $'qrstuv' $'wxyz' $'wxyz' $'arbcdefg'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'cba' $'cba'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'act' $'kiwi' $'tac' $'act' $'r' $'tac'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'b'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'wyx' $'xy' $'wyx' $'zyx' $'xyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'abcxkydefg' $'Eadategle' $'xy' $'abcxkydefg' $'xyx'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'qcabcdHXs9s1Qg' $'a' $'b' $'c' $'d' $'e' $'f' $'gg' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'qcabcdHXs9s1Qg' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'iHaTethis' $'o' $'eAgLe' $'iHaTethis' $'o'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'iHaTethis' $'apple' $'Eadategle' $'iHaTethis' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'a' $'a' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'z'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'eAgLcbadee' $'Eagle' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'act' $'r' $'tac' $'act' $'tac'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'sutpersonic' $'eAgLe' $'xy' $'sutpersonic' $'xyx'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'lsupersonic' $'b' $'cabcdefg' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'x' $'z'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'cabcdefg' $'b' $'cabcdefg' $'d' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'wu' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'abcdefg' $'abcdefg' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'hiijklmnop' $'hiijklmnop' $'supersonic' $'apple' $'orange' $'grape' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'iHaTeth' $'Eagle' $'Egle' $'iHaTeth' $'eAgLe' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'abcdef' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'lsupersonic' $'b' $'cabcdefg' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'' $'v' $'w' $'x' $'y' $'z' $'x' $'z'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'xky' $'xky' $'xyx' $'xky'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'abcdefg' $'lmcnop' $'abcdefg' $'lmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'hxy' $'hxy' $'xyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'lsupersonic' $'b' $'cabcdefg' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'zyxkz' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'k' $'k'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'cabcdeapefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'' $'m' $'n' $'o' $'p' $'q' $'r' $'aaappleddzz' $'s' $'t' $'u' $'ee' $'v' $'w' $'x' $'y' $'ana' $'cabcdeapefg'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'abcxkydefg' $'a' $'b' $'c' $'abcxkydefg' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'o' $'p' $'q' $'r' $'s' $'t' $'tit' $'v' $'w' $'x' $'z'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'supersonic' $'Eadategle' $'xy' $'xy' $'supersonic' $'xyx'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'orange' $'apple' $'orange' $'grape' $'bbanana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'supersonic' $'supersonic' $'appe' $'orange' $'banana' $'kiwi' $'pear' $'ape' $'xylophone' $'banana'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'iqHaTethis' $'eAgLe' $'iHaTethis' $'eAgLe' $'iqHaTethis'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'iHaTethiss' $'Eaglexyx' $'iHaTethiss' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'orange' $'apple' $'orange' $'abanana' $'grape' $'banana' $'riwi' $'pear' $'ana' $'riwi'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'wyx' $'xyx' $'xy' $'xyx' $'wyx' $'xyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'iHaTethis' $'o' $'eAgLe' $'iHaTethis' $'y' $'o'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'qcabcdHXs9s1Qg' $'abcdefg' $'grape' $'hwmnop' $'qcabcdHXs9s1Qg' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'osupersonic' $'osupersonic' $'o' $'yzyxo' $'eAgLe' $'iHaTethis' $'y' $'o'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'haaappleddzz' $'a' $'b' $'c' $'titd' $'d' $'e' $'f' $'g' $'h' $'haaappleddzz' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'u' $'z'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'ape' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'wyx' $'xy' $'xyx' $'x' $'wyx' $'zyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'Eagle' $'Eagle' $'eAgLe' $'Eagle'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'xcbaky' $'xky' $'xcbaky' $'xyx' $'wyx' $'xky' $'xky'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'abcxkydefg' $'Eadategle' $'actyxv' $'xy' $'abcxkydefg' $'xyx'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'abcdefg' $'abcdefg' $'qrstuv' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'supersonic' $'supersonic' $'appe' $'orange' $'banana' $'iHaTeth' $'kiwi' $'pear' $'ape' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'supersonic' $'supersonic' $'apple' $'orange' $'xyx' $'grape' $'banana' $'kiwi' $'rpear' $'xylophone' $'datze' $'supersonic'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'lsupersonic' $'b' $'cbad' $'e' $'f' $'g' $'h' $'titd' $'i' $'j' $'k' $'lsupersonic' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'xylophoneiHaTethi' $'supersonic' $'appe' $'orange' $'banana' $'xylophoneiHaTethi' $'iHaTeth' $'kiwi' $'pear' $'ape' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'wy75XPBFq19' $'xky' $'wy75XPBFq19' $'xky'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'supersonic' $'supersonic' $'appe' $'orange' $'banana' $'iHaTeth' $'kiwi' $'pear' $'ape' $'xylophone' $'supersoniec' $'kiwi'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'qcabcdHXs9s1Qg' $'a' $'b' $'c' $'d' $'e' $'actyxf' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'qcabcdHXs9s1Qg' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'supersonic' $'apple' $'orange' $'ee' $'banana' $'kiwi' $'pear' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'xy' $'xy' $'yx' $'e'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'qrstuactyxfv' $'abcdefg' $'wxyz' $'abckiwidefg' $'hijklmnop' $'qrstuactyxfv' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'abcgdefg' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'banana' $'pear' $'abcgdefg'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'supersonic' $'supersonic'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'qcabcdHXs9s1Qg' $'a' $'b' $'c' $'d' $'e' $'actyxf' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'qcabcdHXs9s1Qg' $'r' $'s' $'t' $'u' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'xcbaky' $'xky' $'xcbaky' $'xyx' $'xky' $'xky'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'orange' $'orange' $'grape' $'banana' $'date' $'pear'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'wyx' $'yx' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'iHaTaethis' $'o' $'iHaTaethis' $'eAgLe' $'o' $'o'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'grape' $'grape' $'xyxx'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'gg' $'h' $'i' $'j' $'zyxk' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg' $'w'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'orange' $'apple' $'orange' $'abanana' $'grape' $'banana' $'it' $'riwi' $'pear' $'ana' $'riwi'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'xylophone' $'appe' $'orange' $'banana' $'kiwi' $'pear' $'ape' $'xylophone' $'banana' $'appe'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'osupersonic' $'osupersonic' $'o' $'quv' $'eAgLe' $'iHaTethis' $'y' $'o'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'Eaglce' $'Eaglce' $'eAgLe' $'abanana' $'Eagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'abcdefg' $'abcdefg' $'date' $'qrstuv' $'abcgdefg' $'wxxyz' $'date'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'xiHaTethisyx' $'supersonic' $'appe' $'orange' $'banana' $'xiHaTethisyx' $'kiwi' $'pear' $'ape' $'xylophone' $'banana' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'iHaTethis' $'eAgLLe' $'iHaTethis' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'orange' $'apple' $'orange' $'abanabna' $'grape' $'ana' $'banana' $'bb' $'pear' $'bb' $'banana'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'hxfigy' $'xnyx' $'hxfigy' $'zyx' $'xyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'yxhwmnop' $'yx' $'yxhwmnop' $'xy' $'yx' $'wyfwyxx' $'yx'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'qrstuactyxfv' $'abcdefg' $'wxyz' $'wxyyz' $'abckiwigdefg' $'hijklmnop' $'qrstuactyxfv' $'wxz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'iHaTethiss' $'iHaTethiss' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'cabcdefg' $'b' $'cabcdefg' $'d' $'f' $'g' $'h' $'i' $'ana' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'wu' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'abckiwidefg' $'babckiwidefg' $'abckiwidefg' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'abcdefg' $'abcdefg' $'grape'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'qcabcdHXs9s1Qg' $'a' $'b' $'c' $'d' $'e' $'actyxf' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'qcabcdHXs9s1Qg' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'i'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'rr' $'k' $'l' $'m' $'actyxv' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'v'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'cbadana' $'xky' $'cbadana' $'xyx' $'xky' $'ana' $'xky'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'h' $'banana' $'riwi' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'iHaTethiss' $'Eaglexyx' $'hwmnop' $'iHaTethiss' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'peiHaTethissar' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'cabcdefg' $'peiHaTethissar' $'ape'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'iHaTethis' $'o' $'eAgLe' $'iHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'hijklmnop' $'mhwmnop' $'hijklmnop' $'quv' $'wxyz' $'b'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'abcgdefg' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'Eagle' $'banana' $'pear' $'abcgdefg' $'Eagle'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'supersonic'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'hxy' $'hxy' $'xyx' $'xyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'iHaTethis' $'Eadategle' $'iHaTethis' $'Eaadategle' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'qrstuactyxfv' $'wxyz' $'wxyyz' $'abckiwigdefg' $'hijklmnop' $'qrstuactyxfv' $'wxz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'TiHaTethis' $'eAgLe' $'TiHaTethis'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'wy75XPBFq19' $'wy75XPBFq19' $'abckiwidefg' $'qrstuv' $'abcgdefg' $'qrstuuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'a' $'a' $'b' $'c' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'z' $'b'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'abcdefg' $'abcdefg' $'grape' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'iHaTethiselderberry' $'Eadategle' $'iHaiTethis' $'iHaTethiselderberry' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'abcgdefg' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'sutpersonicyxgrape' $'eAgLe' $'xy' $'sutpersonicyxgrape' $'xyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'supersonic' $'supersonic' $'ale' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'xylophone'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'eAgLcbadee' $'Eagle' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'wyx' $'yx' $'wyx' $'zyx' $'yzyx' $'yx'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'abckiwidefg' $'abcdefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'abcxkydefg' $'wxyz' $'abcdefg' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'o'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'iHaTethiss' $'iHaTethiss' $'eAgLe' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'orange' $'apple' $'zyx' $'z' $'orange' $'grape' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'cabcdHXs9s1Qg' $'b' $'cabcdHXs9s1Qg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'efghip' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg' $'i'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'orange' $'apple' $'orange' $'abanana' $'grape' $'banana' $'pear' $'ana' $'riwi'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'wyx' $'yx' $'wyx' $'zyx' $'yzyx'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'abcxkydefg' $'dabcxkydefg' $'Eadategle' $'actyxv' $'abcxkydefg' $'xyx' $'dabcxkydefg'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'Eacabcdefggle' $'Eacabcdefggle' $'Eagle' $'eAgLe' $'tit' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'Eagle' $'Eagle' $'grape' $'banana' $'' $'pear' $'pear' $'pear'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'supersonic' $'supersonic' $'appe' $'orange' $'banana' $'ale' $'iHaTeth' $'kiwi' $'pear' $'apee' $'xylophone' $'supersoniec' $'kiwi'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'supersonic' $'supersonic' $'apple' $'grape' $'banana' $'cabcdefg' $'pear' $'ape' $'xylophone' $'ape'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'wyx' $'xy' $'xyx' $'wyx' $'zyx' $'xyx' $'xy'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'arbcdefg' $'arbcdefg' $'qrstuv' $'iHaiTethis' $'wxyz' $'wyfwyxx' $'arbcdefg'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'xcbaky' $'datze' $'xky' $'xcbaky' $'xyx' $'xky' $'xky'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'Eaglce' $'Eaglce' $'eAgLe' $'Eagle'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'hxfigy' $'xnyx' $'hxfigy' $'xyx' $'zyx' $'zyx' $'xnyx'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'abcdefg' $'abcdefg' $'qqrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'eAgLcbadee' $'Eaagle' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'cabcdefg' $'b' $'yx' $'cabcdefg' $'d' $'e' $'f' $'gefghip' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'xx' $'q' $'r' $'aaappleddzz' $'s' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'ziHaTethis' $'b' $'cabcdefg' $'d' $'e' $'f' $'gg' $'h' $'i' $'j' $'zyxk' $'l' $'m' $'n' $'ziHaTethis' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'hijklmnactyxvp' $'hijklmnactyxvp' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'abcxkydefg' $'Eadategle' $'x' $'actyxv' $'xy' $'abcxkydefg' $'xyx'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'eAgLcbadee' $'Eaagle' $'ixteAgLee' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'peaac' $'banana' $'riwi' $'pear' $'ana' $'orange'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'hxEacabcdefggley' $'hxEacabcdefggley' $'xyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'iHaTethis' $'apple' $'Eadategle' $'iHaTethis' $'iHaTethis' $'apple'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'supersconic' $'supersonic' $'apple' $'orange' $'xyx' $'grape' $'banana' $'kiwi' $'rpear' $'supersconic' $'xylophone' $'datze' $'supersonic'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'supersonic' $'supersonic' $'apple' $'orange' $'banana' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'abckiwidefg' $'abckiwidefg' $'hijklmnop' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'bhijklmnop' $'mhwmnop' $'hijklmnop' $'qrsturv' $'quv' $'wxyz' $'bhijklmnop' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'applEaglexyxe' $'applEaglexyxe' $'banana' $'cherry' $'ee' $'datze' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'supersonic' $'supersonic' $'abanabna' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'apeAgLee' $'xylophone'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'Eagle' $'Eagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'yxwy75XPBFq19' $'wwyx' $'x' $'wyx' $'yxwy75XPBFq19' $'zyx' $'yx' $'x'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'abcdefg' $'abcdefg' $'grape' $'hwmnop' $'qrstuv' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'abckiwidefg' $'abcdefg' $'abcdefgcba' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'peiHaTethissariHaTethi' $'Eagle' $'peiHaTethissariHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'sutpersonic' $'e' $'yx' $'xy' $'sutpersonic' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'act' $'r' $'tac' $'act' $'tac' $'tac'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'eAgLcbadee' $'Eaagle' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'iHaTethis' $'eAgLLe' $'iHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'superbanana' $'superbanana' $'ale' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'xylophone'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'xyx' $'f' $'xyx' $'zx' $'xyx'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'supersonic' $'supersonic' $'apple' $'grape' $'banana' $'cabcdefg' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'abckiwidefg' $'abckiwidefg' $'hijklmno' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'wy75XPBFq19' $'wwyx' $'s' $'wy75XPBFq19' $'txy' $'yabcdef' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'wwyx' $'wwyx' $'xy' $'yxx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'HhRQ35' $'apple' $'orange' $'abanabna' $'HhRQ35' $'ana' $'banana' $'pear' $'ana' $'ana' $'orange'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'eAgLcbadee' $'eAgLcbadee' $'Eagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'abcdefg' $'abcdefg' $'grape' $'iHaTeth' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'wyx' $'yx' $'wyx' $'zyx' $'yx' $'wyx'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'peiHaTethissariHaTethi' $'Eagle' $'peiHaTethissariHaTethi' $'eAgLcbadee' $'geAggrapeLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'wwyx' $'wwyx' $'yx' $'wyx' $'zyx' $'yx' $'yxx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'b'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'wxyz' $'cat'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'supersonic' $'supersonic' $'ale' $'orange' $'h' $'banana' $'kiwi' $'pear' $'xylophone' $'xylophone'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'gg' $'h' $'i' $'zyxk' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'cabcdefg'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'wyx' $'yx' $'wyx' $'zyx' $'yx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'Eagle' $'Eagle' $'Eagl' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'abcgdefg' $'wxyz' $'wxyz' $'abcgdefg'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'iHaTethiselderberry' $'q' $'iHaTethiselderberry' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'dabcxkydefg' $'dabcxkydefg' $'Eadagle' $'actyxv' $'xyx' $'dabcxkydefg'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'cabcdefg' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'hxEacabcdefggleyzx' $'hxEacabcdefggleyzx' $'f' $'zx' $'xyx'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'ixteAgLee' $'ixteAgLee' $'fig' $'hxfigy' $'xyx' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'eAgLeqrstuuv' $'iHasTethiss' $'eAgLeqrstuuv' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'orange' $'apple' $'orange' $'grape' $'a' $'ana' $'banana' $'kiwi' $'pear' $'ana'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'yxhwmnop' $'yx' $'yxhwmnop' $'xy' $'yx' $'wyx'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'iHaiTethis' $'rr' $'tac' $'act' $'r' $'iHaiTethis'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'grape' $'apple' $'grape' $'bbanana' $'kiwi' $'pear' $'bbanana'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'wxy75XPBFq19' $'d' $'wxy75XPBFq19' $'iHaTethis' $'iHaTethiis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'wy75XPBFq19' $'xky' $'wy75XPBFq19' $'xEaglexyx' $'wy75XPBFq19'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'wyx' $'wyx' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'xylophoneiHaTethi' $'supersonic' $'appe' $'orange' $'banana' $'xylophoneiHaTethi' $'iHaTeth' $'kiwi' $'pear' $'ape' $'xylophone' $'p' $'kiwi'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'Eagle' $'Eeagle' $'Eagle' $'Eagl' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'Eagle' $'Eagle' $'eAgLe' $'titv' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'yxwy75XPBFq19' $'wwyx' $'hxy' $'wyx' $'yxwy75XPBFq19' $'zyx' $'yx' $'x' $'x'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'eAgLLe' $'eAgLLe' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'act' $'tac' $'act'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'cabcdefg' $'xy' $'cabcdefg' $'zyx'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'wxy75XPBFq19' $'d' $'wxy75XPBFq19' $'iHaTethis' $'iHaTethiis' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'hxfigy' $'xnyx' $'hxfigy' $'xyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'abcxkydefg' $'titv' $'actyxv' $'xy' $'abcxkydefg' $'xyx' $'titv'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'iqHaTethis' $'eAgLe' $'iHaTethis' $'eAgLe' $'iqHaTethis' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'orange' $'apple' $'orange' $'abanana' $'grape' $'ana' $'banana' $'riwi' $'pear' $'ana' $'pear'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'iHaTethi' $'Eagle' $'iHaTethi' $'eAgLee' $'iHaTethi'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'wyx' $'xyx' $'xy' $'xyx' $'wyx' $'xyx' $'wyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'oarbcdefg' $'oarbcdefg' $'o' $'eAgLe' $'iHaTethis' $'o' $'eAgLe' $'o'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'abckiwidefg' $'abckiwidefg' $'hijklmnop' $'qrstuv' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'hijklmnactyxvp' $'hijklmnactyxvp' $'abcdefg' $'hijklEaaglemnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'xylophone' $'appe' $'orange' $'nana' $'kiwi' $'pear' $'ape' $'xylophone' $'banana' $'appe'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'cat' $'aana' $'cat'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'wyx' $'yx' $'xy' $'ywyx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'applEaglexyxe' $'applEaglexyxe' $'banana' $'fig' $'cherry' $'ee' $'datze' $'elderberry' $'t' $'grape'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'wyx' $'yx' $'wyx' $'xzyx' $'yzyx' $'yzyx'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'wwyx' $'wwyx' $'xy' $'yxx' $'wyx' $'yx' $'wyx'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'supersonic' $'supersonic' $'appe' $'orange' $'banana' $'iHaTeth' $'kiwi' $'pear' $'appe' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'wxy75XPBFq19' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'wxy75XPBFq19' $'banana' $'pear'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'applEaglexyxe' $'applEaglexyxe' $'ac' $'banana' $'fig' $'a' $'cherry' $'ee' $'datze' $'elderberry' $'t' $'grape'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'abcgdefg' $'hxy' $'xyx' $'xyx' $'abcgdefg' $'xyx'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'mEagle' $'' $'mEagle' $'apple' $'orange' $'abanana' $'grape' $'ana' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'abcdef' $'wxyz'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'iHaTethis' $'apple' $'orange' $'abanabna' $'grape' $'ana' $'banana' $'bb' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'Eeagle' $'xy' $'xyx' $'x' $'Eeagle' $'wyx' $'zyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'TiHaTethis' $'eLAgLe' $'TiHaTethis'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'acefghipt' $'r' $'tac' $'acefghipt' $'tac' $'tac'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'xylophone' $'rsonic' $'abanabna' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'apeAgLee' $'xylophone'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'elderberry' $'apple' $'cherry' $'elderberry' $'fig' $'o' $'date'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'i' $'j' $'k' $'l' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'b'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'hxfigytt' $'apple' $'gdrape' $'bbanana' $'kiwi' $'pear' $'hxfigytt' $'bbanana'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'hxfigy' $'hxfigy' $'zyx' $'xyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'qrstuactyxfv' $'abcdefg' $'wxyz' $'wxyyz' $'abckiwigdefg' $'hijklmnop' $'qrstuactyxfv' $'wxz' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'abcdefg' $'abcdefg' $'qrstuv' $'abcgdefg' $'wxyz'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'supersonic' $'Eadategle' $'ta' $'supersonic' $'xyx'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'hijklmnop' $'mhwmnop' $'hijklmnop' $'qrsturv' $'quv' $'wxyz' $'qrsturv'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'titd' $'titd' $'yx' $'wyx' $'zyx' $'yx' $'yx'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'wxyz' $'abcdefg' $'cat'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'abcdefg' $'abcdefg' $'hxy' $'xyx' $'xyx' $'abcgdefg' $'xyx' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'grapeapplEaglexyxe' $'supersonic' $'apple' $'grapeapplEaglexyxe' $'apear' $'banana' $'cabcdefg' $'pear' $'ape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'grapeapplEaglexyxe' $'supersonic' $'apple' $'grapeapplEaglexyxe' $'apear' $'banana' $'cabcdefg' $'per' $'ape' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'wyx' $'yx' $'wyx' $'yzyx'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'cabcdefg' $'b' $'cabcdefg' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'l' $'m' $'n' $'e' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'o'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'abmEaecdefg' $'abmEaecdefg' $'hijklmnop' $'abcgdefg' $'wxxyz'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'wy75XPBFq19' $'wy75XPBFq19' $'xEaglexyx' $'wy75XPBFq19'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'osupersonic' $'osupersonic' $'o' $'yzyxo' $'eAgLe' $'iHaTethis' $'y' $'o' $'o'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'bqrstuvb' $'bqrstuvb' $'xyx' $'wyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'supersonic' $'apple' $'orange' $'ee' $'banana' $'kiwi' $'pear' $'xylophone' $'supersonic' $'ear'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'wyefghipx' $'titd' $'yx' $'wyx' $'zyx' $'yx' $'ititd' $'wyefghipx' $'zyx'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'hxyyxhwmnop' $'xy' $'yx' $'hxyyxhwmnop' $'actyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'epeiHaTethissariHaTethi' $'Eagle' $'epeiHaTethissariHaTethi' $'eAgLcbadee' $'geAggrapeLee' $'eAgLee' $'eAgLee' $'eAgLee'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'xiHaTethisyx' $'supersonic' $'appe' $'orange' $'banana' $'xiHaTethisyx' $'kiwi' $'pear' $'ape' $'xylophone' $'haaaappleddzzeaappleddezz' $'banana' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'abEadaglecdefg' $'abcdefg' $'abEadaglecdefg' $'grape'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'abcgdefg' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'banana' $'pear' $'abanabna'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'yxiHaTethisyx' $'yxiHaTethisyx' $'wyx' $'zyx' $'yx' $'wyx'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'hxy' $'xnyx' $'hxy' $'xyx' $'zyx' $'xpxyx' $'xpyx'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'xeefghiitnyx' $'xnyx' $'zyxx' $'hxy' $'xyx' $'zyx' $'xyx' $'xeefghiitnyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'supersonic' $'grape'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'orange' $'apple' $'orange' $'abanana' $'grape' $'it' $'riwi' $'pear' $'ana' $'riwi'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'xcbakyxyx' $'xy' $'xcbakyxyx' $'xyx' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'iHaTethis' $'Eagle' $'eAgLe' $'iHaTethis' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'abckiwigdefg' $'abcdefg' $'wxyz' $'wxyyz' $'abckiwigdefg' $'hijklmnop' $'wxz' $'abcdefg' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'elderberry' $'apple' $'banana' $'' $'cherry' $'elderberry' $'fig' $'wxxyz' $'date'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'abcdefg' $'abcdefg' $'cat' $'qrstuv' $'wxyz' $'gdrape' $'cat'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'grawxyzpe' $'apple' $'orange' $'grawxyzpe' $'bbanana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'sutpersonicyxgrape' $'eAgLe' $'xy' $'sutpersonicyxgrape' $'xyx' $'xyx' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'orange' $'bbanaa' $'apple' $'orange' $'grpape' $'bbanana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'abcdefg' $'abcdefg' $'qrstuv' $'wxyz' $'abcdefg' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'yEaaglex' $'yEaaglex' $'wwyx' $'xy' $'yxx' $'wyx' $'yx'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'supersonic' $'Eadategle' $'xy' $'supersonic' $'xyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'iHaTethiss' $'Eaglexyx' $'iHaTethiss' $'eAgLe' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'wyx' $'yx' $'wyx' $'zyx' $'yzyx' $'yx' $'zyx'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'tac' $'wwyx' $'tac' $'aana' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'hxfigy' $'xnyx' $'hxfigy' $'zyx' $'xyx' $'xyx' $'yxyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'act' $'tacc' $'r' $'o' $'act' $'tac' $'tac' $'tac'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'appe' $'xy' $'xyx' $'appe' $'zyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'wyefghipx' $'yxyzyx' $'tialetd' $'yx' $'wyx' $'zyx' $'yx' $'hxyyxhwmnop' $'ititd' $'wyefghipx' $'zyx'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'ha' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'eAgLcbadee' $'Eagle' $'iHaTethi' $'eAgLcbadee' $'geAgLee' $'eAgLee' $'Eagle'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'xylophone' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'abmEaecdefg' $'abmEaecdefg' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'wxyz'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'abcdefg' $'lmcnop' $'abcdefg' $'bbanaa' $'wxyz'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'acat' $'cat' $'acat'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'hijklmnop' $'qvuv' $'mhwmnop' $'hijklmnop' $'qrsturv' $'quv' $'wxyz' $'qrsturv'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'wxz' $'yx' $'wxz' $'wyx' $'zyx' $'yzyx' $'yx'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'ccat' $'aana' $'ccat' $'aana' $'aana'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'cabcdefg' $'b' $'cabcdefg' $'d' $'cacdefg' $'e' $'f' $'g' $'h' $'i' $'j' $'l' $'m' $'n' $'e' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'x' $'y' $'z' $'o'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'iqHaTethis' $'eAgLe' $'iqHaititTethis' $'iHaTethis' $'eAgLe' $'iqHaTethis'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'ppear' $'ppear' $'wwyx' $'xy' $'yx' $'wyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'Eeagle' $'xy' $'xyx' $'x' $'Eeagle' $'wyx' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'xxxyxiHaTethisyx' $'xy' $'xxxyxiHaTethisyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'abcxkydefg' $'titv' $'actyxv' $'xy' $'abcxkydefg' $'xyx' $'titv' $'titv'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'kiqHaititTethisiwi' $'supersonic' $'abanabna' $'orange' $'kiqHaititTethisiwi' $'grape' $'banana' $'kiwi' $'pear' $'apeAgLee' $'xylophone'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'cbabana' $'xky' $'cbabana' $'xyx' $'xky' $'ana' $'xky'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'yxiHaTethisyx' $'yxiHaTethisyx' $'wyx' $'yx' $'wyx'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'wxy75XPBFq19' $'apple' $'orange' $'abanabna' $'abcgdefg' $'ana' $'wxy75XPBFq19' $'baxyxnana' $'pear'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'wwyx' $'wwyx' $'xwyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'cabcdefg' $'xy' $'cabcdefg' $'zyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'oarange' $'apple' $'oarange' $'abanabna' $'ana' $'banana' $'bb' $'pear'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'wyx' $'xyx' $'xy' $'xyx' $'wyx' $'xyx' $'wyx' $'wyx'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'abcdef' $'a' $'b' $'c' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'abcdef' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z' $'z' $'b'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'yzyx' $'yx' $'zyx' $'yzyx' $'yx'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'xnyx' $'xnyx' $'xyx' $'xyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'wyx' $'xy' $'xyx' $'wyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'xiHaTethisyx' $'supersonic' $'appe' $'orange' $'banana' $'xiHaTethisyx' $'kiwi' $'pear' $'rr' $'ape' $'xylophone' $'haaaappleddzzeaappleddezz' $'banana' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'eAgLee' $'ppear' $'wwyx' $'xy' $'yx' $'eAgLee' $'wjyx' $'zyx'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'xylophone' $'hiijklm' $'apee' $'apple' $'orange' $'grape' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'qrmeAgLLeuv' $'lmcnpop' $'abcdefg' $'qrmeAgLLeuv' $'lmnop' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'abcdef' $'abcdef' $'ghijkl' $'mnopqr' $'stuvwx'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'aaa' $'aaa' $'bbb' $'ccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'a' $'a' $'b' $'c' $'d'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'aaaa' $'aaaa' $'aaaaaa' $'aaaaaaaa' $'aaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'cherry' $'apple' $'banana' $'cherry' $'dates'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'abcdefghijklmnopqrstuvwxyz' $'abcdefghijklmnopqrstuvwxyz' $'a'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'word' $'word' $'word' $'word'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'cat' $'cat' $'dog' $'pig'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'a' $'a' $'b' $'c'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'kiwi' $'pear' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'efghip' $'aaddzz' $'f' $'ijklmn' $'efghip' $'cba'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'ijklmn' $'f' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'elderberry' $'apple' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'' $''
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'saaddzzupersonic' $'saaddzzupersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'efghip' $'aaddzz' $'f' $'d' $'efghip' $'cba'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'efghwxyzip' $'ijklmn' $'efghwxyzip' $'cbca'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig' $'grape' $'dwate' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'75X1PBFq19' $'HhRQ35' $'gBFWztts67' $'75X1PBFq19' $'75XPBFq19' $'HXs9s1Q' $'HSSbsh' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'elderberry' $'applle' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'f' $'f' $'ff' $''
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'efghip' $'aaddzz' $'qrstuv' $'ijklmn' $'cb' $'efghip' $'cba'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'saaaddzzupersonic' $'saaaddzzupersonic' $'xylophonee' $'apple' $'xylopthone' $'m' $'pear' $'xylophone' $'saaaddzzupersonic'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'banaapplena' $'applle' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'efghip' $'aaddzz' $'qrstuv' $'ijklmn' $'efghip' $'cba' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'a' $'a' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'supersonic' $'supersonic' $'kiw' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HSSbzyxsh' $'HXs9s1Q'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HSSbzyxsh' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'banaapplena' $'applle' $'banana' $'cherry' $'l' $'banaapplena' $'yelderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HSSbzyxsh' $'HXs9s1Q' $'gBFWztts67' $'HXs9s1Q'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'elderberry' $'applle' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape' $'cherry'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'ijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'iHaTethis' $'EEaglcbe' $'EE' $'EEagle' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'banaapplena' $'applle' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'iHaTethis' $'Eagle' $'eAgLe' $'iHaTethis' $'Eagle'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'ff' $'ff' $''
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'supersonic' $'supersonic' $'ae' $'orange' $'grape' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'iHaTethis' $'Eagle' $'eAgLe' $'u' $'iHaTethis' $'Eagle'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'appHSSbzyxshle' $'appHSSbzyxshle' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'xylopthone' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'HXs9s1Q' $'aaddzz' $'' $'HXs9s1Q' $'efghip' $'cba' $'aaddzz'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'act' $'cat' $'act' $'tac' $'cat'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'efghwxyzip' $'ijklmn' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'efghwxyezip' $'ijklmn' $'efghwxyezip' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'hijklmnop' $'hijklmnop' $'wcbcaxyz' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'act' $'cat' $'act' $'tac' $'cat' $'cat'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'f' $'f'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'hijklmnop' $'v' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'orange' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'banana'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'elderberry' $'banana' $'l' $'elderberry' $'fig' $'grape' $'cherry'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'efghwxyzip' $'ijklnmn' $'efghwxyzip' $'cbca'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'hijklmnop' $'kiw' $'abcdefg' $'wcbcawxyz' $'hijklmnop' $'qrstuv' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'kiw' $'kiw'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'75XPBFq19' $'HXs9s1' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'xylopthone' $'m' $'kiwi' $'perar' $'ae'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'elderberry' $'applle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrstuv' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'efghip' $'aaddzz' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'icbajklmn' $'icbajklmn' $'efghwzip'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'b' $'b' $'c' $'d' $'e' $'f' $'g' $'h' $'i' $'j' $'k' $'l' $'m' $'n' $'o' $'p' $'q' $'r' $'s' $'t' $'u' $'v' $'w' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'EwEaglcbe' $'EwEaglcbe' $'EE' $'EEagle' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'efghwxyzip' $'' $'ijklmn' $'ikjklmn' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'iHaTethis' $'EEaglcbe' $'EE' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'wcbcaxyz' $'wcbcaxyz' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'fg' $'grape'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'abcdefg' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'elderberry' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'z' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'iHaTethis' $'Eagle' $'eAgLe' $'iHaTethis' $'Eagle' $'Eagle'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'efghwxyezip' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'chery' $'efghwxyezip' $'grape' $'apple'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'banaapplena' $'applle' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'efghwxyzip' $'xy' $'ijklmn' $'ikjklmn' $'efghwxyzip' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'supersonic' $'supersonic' $'kiw' $'apple' $'orange' $'grape' $'banana' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'supersonic' $'supersonic' $'apple' $'grape' $'banana' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'tac' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67' $'HXs9s1Q'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'c' $'c' $''
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'xylophoone' $'pear' $'xylophone' $'grape' $'z' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'hijklmnop' $'abcdgefg' $'x' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'elderberry' $'apple' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape' $'cherry'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'wyx' $'xy' $'yx' $'wyx' $'zyx' $'yx'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'m' $'kiwi' $'t' $'xylophone'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'efgphip' $'aaddzz' $'qrstuv' $'ijklmn' $'cb' $'efgphip' $'cba'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'elderberry' $'banana' $'elderberry' $'fig' $'grape' $'chehrry'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'dwate' $'pear' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'saaddzzupersonic' $'saaddzzupersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'ijklmn' $'ijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'efghip' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'efghip' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv' $'ijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'banaapplena' $'applle' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape' $'cherry' $'banana'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'hijklmnop' $'hijklmnop' $'qrstuv' $'wxyzs' $'wxyz'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'elderberry' $'banana' $'l' $'elderberry' $'fig' $'grape' $'cherry' $'cherry' $'banana'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'hijklmnop' $'abcdefg' $'hijklmnop' $'abcdefg' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'EEaglcbe' $'EEaglcbe' $'EE' $'eAgLe' $'EEaglcbe'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'ijklmn' $'aaddzz' $'ijklmn' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'kiwi' $'supersonic'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'hijklmnop' $'datev' $'v' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'orange' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'banana' $'banana'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'ijklmn' $'jijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'efghwxyzip' $'ijklnmn' $'efghwxyzip' $'cbbcca' $'cbcca'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'EEaglcbe' $'EEaglcbe' $'EE' $'EEagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'iHaaTethis' $'Eagle' $'eAgL' $'iHaaTethis'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'c' $'cc' $'c' $''
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'efghip' $'qrsutuv' $'aaddzz' $'qrstuv' $'ijklmn' $'efghip' $'cba' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'elderberry' $'applle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape' $'elderberry'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'75XPBFq19' $'HhRQ35' $'75XPBFq19' $'HXs9s1Q' $'HSSbzyxsh' $'HXs9s1Q' $'gBFWztts67' $'HhRQ35'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'pear'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'75X1PBFq19' $'HhRQ35' $'gBFWztts67' $'75X1PBFq19' $'75XPBFq19' $'HXs9s1Q' $'gBFWzFtts67' $'HSSbsh' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'zyx' $'xy' $'yx' $'zyx' $'xy'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'hijklmnop' $'abcdefg' $'hijklmnop' $'qrtuv'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'HXs9s1Q' $'aaddzz' $'' $'HXs9s1Q' $'efghip' $'f' $'cba' $'aaddzz'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'jijlklmn' $'jijlklmn'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'hijklmnop' $'abcdefg' $'hijklmnop' $'wcbz' $'qrstuv' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'hijklmnop' $'hijklmnop' $'a' $'wcbcaxyz' $'wcbcaxyz' $'wcbcaxyz' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'supersonic' $'supersonic' $'orange' $'grape' $'banana' $'kiwi' $'apear'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'epear' $'grape' $'dwate' $'m' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'hijklkmnop' $'wxyzz' $'qrstuvwxyz' $'wxyz' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'banaapplena' $'applle' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'fig' $'rgrape'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'peqrstuvar' $'supersonic' $'kiw' $'apple' $'orange' $'grape' $'banana' $'peqrstuvar' $'xylophone'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'efghwxyezip' $'ijklmmn' $'efghwxyezip' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'supersonic' $'supersonic' $'kiw' $'apple' $'orange' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'Eagle' $'xylophone'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'efghwezip' $'efghwezip'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'applle' $'applle'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'gcbbccaBFWztts67' $'HXs9s1' $'HhRQ35' $'HhRQ35h' $'gcbbccaBFWztts67' $'75XPBFq19' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'gxylophoneerape' $'supersonic' $'apple' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'pear' $'gxylophoneerape'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'catcb' $'cat' $'act' $'tac' $'catcb' $'cat'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'efghwxyzip' $'chery' $'efghwxyzip' $'cbca'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'efghwxyzip' $'ijklnmn' $'efghwxyzip' $'cbca' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'elderberry' $'l' $'elderberry' $'fig' $'grape' $'cherry' $'cherry' $'banana'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'efghwxyzip' $'xy' $'ikjklmn' $'efghwxyzip' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'jimjlklmn' $'jimjlk' $'jimjlklmn'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'efghwxyzip' $'fg' $'ikjklmn' $'efghwxyzip' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'elderberry' $'banana' $'l' $'elderberry' $'fig' $'grape' $'cherry' $'elderberry'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'gcbbccaBFWztts67' $'HXs9s1' $'HhRQ35' $'gcbbccaBFWztts67' $'75XPBFq19' $'HSSbsh'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'banaapplena' $'applle' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'pgrape'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'supefgphipersonic' $'supefgphipersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'elderberryEEaglcbe' $'elderberryEEaglcbe' $'Echehrry' $'EEagle' $'eAgLe' $'elderberryEEaglcbe'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'z' $'xylophone' $'ccff'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'peear' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'orangchehrrye' $'supersonic' $'ae' $'orange' $'grape' $'kiwi' $'orangchehrrye' $'pear'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'cherry' $'apple' $'banana' $'cherry' $'l' $'fig' $'grape' $'cherry'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'hijklmnop' $'hijklmnop' $'wcbca' $'wcbcaxyz' $'wcbcaxyz' $'wcbca'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'elderberry' $'apple' $'banana' $'cherry' $'l' $'elderberry' $'fifg' $'grape' $'l'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'ff' $'ff' $'' $''
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'mm' $'kiwi' $'t' $'xylophone'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'peHXs9s1ear' $'supersonic' $'apple' $'xylopthone' $'grape' $'peHXs9s1ear' $'kiwi' $'pear' $'xylophone' $'grape' $'xylopthone' $'xylophone' $'qrsutuv'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'elderberry' $'applle' $'banana' $'cherry' $'l' $'elderberry' $'l' $'grape' $'cherry'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone' $'apple' $'xylophone'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'supersonic' $'supersonic' $'apple' $'orange' $'qrsutuv' $'ap' $'banana' $'kiwi' $'pear' $'orange'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'wyx' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'elderberry' $'appllle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'elderberry'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'elderberry' $'fig' $'grape' $'dwate' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'hijklmnop' $'datev' $'v' $'hijklmnop' $'qrstuv' $'wxyz' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'kiwi' $'supersonic' $'kiwi'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'hijklmnop' $'abcdgefg' $'x' $'' $'hijklmnop' $'qrstuv' $'wxyz'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'elderberry' $'l' $'elderberry' $'fig' $'grape' $'nbanana' $'cherry' $'cherry' $'banana'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'abcdefg' $'abcdefg' $'banaapplena' $'qrstuv' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'elderberryfigEEaglcbe' $'elderberryfigEEaglcbe' $'Echehrry' $'EEagle' $'eAgLe' $'elderberryEEaglcbe'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'EEaglcbe' $'EEaglcbe' $'ueAgL' $'EE' $'EEagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'hijklmjnop' $'hijklmnop' $'a' $'wcbcaxyz' $'wcbcaxyz' $'hijklmjnop' $'wcbcaxyz' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'elderberry' $'appllle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'elderberry' $'banana'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'EEaglcbe' $'EEaglcbe' $'EE' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'banaapplena' $'appll' $'banana' $'cherry' $'l' $'banaapplena' $'yelderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'grape' $'rgrape' $'kiwi' $'grape'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'iHaTethis' $'EEaglcbe' $'EE' $'eAgLe' $'iHaTethis' $'EEaglcbe'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'cherry' $'HSSbsh' $'cherry'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'elderberry' $'applle' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grrape' $'cherry' $'b'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'efghip' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv' $'ijklmn' $'HXs9s1' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'gBFWztts67wxyz' $'datev' $'v' $'hijklmnop' $'qrstuv' $'gBFWztts67wxyz'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'mm' $'kiwi' $'t' $'h'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'iHaTethis' $'Eagle' $'eAgLe' $'Eagele' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'hijklmnnop' $'v' $'hijklmnop' $'qrstuv' $'hijklmnnop' $'wxyz'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'xylopthone' $'m' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'iHaTethis' $'EEaglcbe' $'EE' $'grape' $'iHaTethis' $'EEaglcbe'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'f' $'f' $'ff'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'abcdefg' $'abcdefg' $'wcbcaxyz' $'qrtuv'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'chehrry' $'chehrry'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'hijklmnop' $'qrstuv' $'hijklmnop' $'qrstuv' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'q' $'q'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'injklmn' $'aaddzz' $'injklmn' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'c' $'cc' $'c' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'date' $'ae' $'fig' $'grape' $'dwate' $'iHaTethis' $'grape'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'elderberry' $'applle' $'y' $'banana' $'chey' $'l' $'elderberry' $'fig' $'grape' $'elderberry'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'hijklmnop' $'abcdefg' $'hijklmnop' $'ijklmn' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'cherry' $'l' $'grape' $'cherry' $'cherry' $'banana'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'elderberryEEaglcbe' $'elderberryEEaglcbe' $'Echehrry' $'EEagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'EEaglcbe' $'EE' $'eAgLee' $'EEaglcbe'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'banaapplena' $'applle' $'' $'banana' $'cherry' $'l' $'banaapplena' $'fig' $'grape' $'banaapplena' $'grape'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'qrstuvwxyz' $'qrstuvwxyz' $''
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'dwate' $'dwate' $'cc' $'c' $''
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'supersonic' $'supersonic' $'apple' $'kiwefghipi' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone' $'kiwi' $'supersonic' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'a' $'banana' $'kiwi' $'dwate' $'ange' $'pear' $'xylophone' $'kiwi'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'ijklmn' $'ijklmn' $'ijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'xylopthone' $'m' $'pear'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'hijklmnop' $'hijklmnop' $'wcbca' $'i' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'banana' $'kiwi' $'r' $'xylophone' $'kiwi' $'supersonic' $'supersonic'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'gcbbccaBFWztts67' $'gcbbccaBFWztts67' $'act' $'tac' $'catcb' $'cat' $'act' $'tac'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'q' $'q' $'q'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'gBFWztts67' $'apple' $'xylopthone' $'m' $'gBFWztts67' $'xylophone'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HSSbzyxsh' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'gBFWztts67wxyz' $'gBFWztts67wxyz' $'saaddzzupersonic' $'xylopthone' $'m' $'pear'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'abcdefg' $'jimjllklmn'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'xylophoone' $'pear' $'xylophone' $'grape' $'zz' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'banaapplena' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'supersonic' $'supersonic' $'ae' $'orange' $'grape' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'hijklmjnop' $'hijklmnop' $'wcbcaxyz' $'hijklmjnop' $'wcbcaxyz' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'elderberry' $'appllle' $'banana' $'cherry' $'l' $'elderberry' $'elderberry' $'banana'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'efghip' $'qrstuv' $'ijkl' $'efghip' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'hijklmjnop' $'hijklmnop' $'a' $'wcbcaxyz' $'wcbcaxyz' $'hijklmjnop' $'wcbcaxyz' $'hijklmnop' $'hijklmjnop'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'mmjijlklmn' $'kiwi' $'t' $'h'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'jijlklmln' $'jijlklmln' $'jijlklmn'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'catcb' $'cat' $'act' $'tac' $'catcb' $'cat' $'cat'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'tac' $'HXs9s1Q' $'qrtuv' $'HXs9s1Q' $'gBFWztts67' $'HXs9s1Q'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'supersonic' $'supersonic' $'EEaglcbee' $'xylopthone' $'grape' $'m' $'kiwi' $'xylophoone' $'pear' $'xylophone' $'grape' $'z' $'xylophone' $'supersonic'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'EEaglcherrycbe' $'EEaglcbe' $'hijklkmnop' $'grape' $'iHaTethis' $'EEaglcherrycbe'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'HhRQ35fg' $'wcbcaxyz' $'banana' $'HhRQ35fg' $'cherry' $'l' $'elderberry' $'kiwefghipifig' $'fg' $'grape'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'dasaaddzzupersonictev' $'dasaaddzzupersonictev' $'v' $'hijklmnop' $'qrstuv' $'HSSbzyxsh' $'wxyz'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'elderberryEEaglcbe' $'jimjlk' $'elderberryEEaglcbe'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'elderberry' $'appllle' $'y' $'banana' $'rry' $'l' $'elderberry' $'fig' $'elderberry' $'banana'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'ff' $'ff' $'y' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'efghwxyezip' $'ijklmmn' $'efghwxyezip' $'immn' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'elderberry' $'applle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grape' $'elderberry' $'elderberry'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'iHaTethis' $'EEaglcbe' $'EE' $'EEagl' $'eAgLe' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'icbajklmn' $'xy' $'icbajklmn' $'yx' $'zyx' $'xy'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'qrstuvl' $'applle' $'y' $'qrstuvl' $'banana' $'cherry' $'l' $'banaapplena' $'fig' $'rgrape'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'supersonic' $'supersonic' $'apple' $'kiwefghipi' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'kiwi' $'supersonic' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'efghwxyzip' $'chery' $'efghwxyzip' $'cherhy' $'cbca'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'elderberry' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig' $'grape' $'elderberry'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'xylopthone' $'grrape' $'xylopthone' $'m' $'pear' $'xylophone' $'m'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'grhijklmjnope' $'supersonic' $'apple' $'grhijklmjnope' $'orange' $'grape' $'kiwi' $'pear' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'ijklnmn' $'ijklnmn' $'cbca'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'hchehr' $'hchehr'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'EEaglcbe' $'EEaglcbe' $'EErgrape' $'EE' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'hiEEagljklmnop' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'nbanana' $'hiEEagljklmnop' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'hijklmnop' $'lijklmn' $'abcdefg' $'hijklmnop' $'ijklmn' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'appllgcbbccaBFWztts67e' $'appllgcbbccaBFWztts67e' $'y' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'gcbbccaBFWztts67' $'gcbbccaBFWztts67' $'tac' $'catcb' $'cat' $'act' $'tac'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'xylopthone' $'grrape' $'xylopthone' $'m' $'pear' $'xylophone' $'m' $'m'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'hiEEagljklmnop' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'ywxyz' $'nbanana' $'hiEEagljklmnop' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'grape' $'rgrape' $'kiwi' $'mm' $'grape'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone' $'m'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'saaddzzupersonic' $'dwate' $'saaddzzupersonic' $'xylopthone' $'pea' $'m' $'pear' $'m'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'epear' $'m' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'banana' $'ff' $'y' $'' $'banana' $''
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'dwate' $'dwate' $'ccc' $'c' $''
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'supersonic' $'supersonic' $'apple' $'gerape' $'xylopthone' $'grape' $'rgrape' $'kiwi' $'grape' $'grape' $'supersonic'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'iHaTethiis' $'iHaTethis' $'iHaTethiis' $'apple' $'banana' $'cherry' $'date' $'elderberry' $'fig' $'grape' $'dwate' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'efghwxyezip' $'ijklmmn' $'efghwxyezip' $'immn' $'efghwxyzip' $'ijklmmn'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'dwaxylophoneete' $'dwaxylophoneete' $'saaddzzupersonic' $'xylopthone' $'m' $'pear' $'xylophone' $'xylopthone'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'efghip' $'qrsutuv' $'aaddzz' $'qrstuv' $'ijklmn' $'efghip' $'cba' $'qrstuv' $'cba'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'hijklmnop' $'abcdgefg' $'eAgLe' $'hijklmnop' $'qrstuv' $'wxyz' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'grhijklmjnope' $'supersonic' $'apple' $'grhijklmjnope' $'orange' $'grape' $'pear' $'xylophone' $'grape'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'hchehr' $'hchehr' $'hchehr'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'efghip' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv' $'HXs9s1' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'wcbcaxyz' $'wcbcaxyz' $'banana' $'cherry' $'grappe' $'l' $'fig' $'fg' $'grape' $'grappe'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'abcdefg' $'abcdefg' $'ijklmn' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'efghip' $'aaddzz' $'qrstuv' $'ijklmn' $'cb' $'efghip' $'cba' $'cb'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'dwaefghwxyezipte' $'dwaefghwxyezipte' $'dwate' $'datev' $'c' $''
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'elderberry' $'apple' $'n' $'cherry' $'date' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'akiwibcdefg' $'abcdefg' $'hijklmnop' $'qrstuv' $'akiwibcdefg' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone' $'m' $'kiwi'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'iHaTethefghwxyezipis' $'iHaTethis' $'apple' $'banana' $'cherry' $'date' $'ae' $'fig' $'grape' $'dwate' $'iHaTethefghwxyezipis' $'grape'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'hijklmnop' $'abcdefg' $'hijklmnop' $'abcdem' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'a' $'banana' $'kiwi' $'dwate' $'ange' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'hiEEagljklmnop' $'hijklmnop' $'qrstuvwxyz' $'wxyz' $'nbanana' $'hiEEagljklmnop' $'hijklmnop' $'wxyz'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'75XPBFq19' $'HhRQ35' $'75XPBFq19' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'wcbcawxyz' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'mhijklmnop' $'mhijklmnop' $'wcbbcaxyz' $'jijlklmn' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'dasaaddzzupersonictev' $'dasaaddzzupersonictev' $'v' $'hijklmnop' $'qrstuv' $'HSSbzyxsh'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'Eagle' $'dwate' $'c' $'Eagle'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'elderberry' $'applle' $'y' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grapse' $'elderberry' $'elderberry'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'gBFgcbbccaBFWztts67Wztts67' $'apple' $'xylopthone' $'m' $'gBFgcbbccaBFWztts67Wztts67' $'xylophone'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'75XPBFq19' $'cc' $'c' $'75XPBFq19' $''
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'injklmn' $'injklmn' $'qrstuv' $'injklmn'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'peHXs9s1ear' $'supersonic' $'apple' $'xylopthone' $'grape' $'peHXs9s1ear' $'kiwi' $'pear' $'bananaar' $'xylophone' $'grape' $'xylopthone' $'xylophone' $'qrsutuv'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'supersonic' $'supersonic' $'iHaTethiis' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'elderberry' $'applle' $'y' $'chey' $'l' $'elderberry' $'fig' $'grape' $'elderberry'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'elderberry' $'applle' $'y' $'nbanana' $'cherry' $'l' $'elderberry' $'fig' $'grape' $'elderberry' $'elderberry'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'75X1PBFq19' $'HhRQ35' $'gBFWztts67' $'7P5XPBFq19' $'75X1PBFq19' $'75XPBFq19' $'HXs9s1Q' $'HSSbsh' $'HSSbsh' $'75X1PBFq19'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'supersonic' $'supersonic' $'iHaTethiis' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xlylophone'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'supersonic' $'supersonic' $'apple' $'orange' $'qrsutuv' $'ap' $'banana' $'kiwi' $'pear' $'orange' $'qrsutuv'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'act' $'' $'act' $'tac' $'cat' $'cat'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'elderberry' $'fig' $'grape' $'dwate' $'bananaar'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'supersonic' $'supersonic' $'apple' $'gerape' $'HhRQ35' $'iHaTethis' $'m' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'cbakiwibcdefg' $'aaddzz' $'hijklkmnop' $'qrstuv' $'ijklmn' $'cb' $'efghip' $'cba' $'cbakiwibcdefg'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'hijklmnop' $'abcdgefg' $'eAgLe' $'hijklmnop' $'qrstuv' $'wcbcaxyzyz' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'elderberry' $'fig' $'grape' $'dbwate' $'dwate' $'bananaar'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'75XPBFq19' $'HhRQ35' $'zz' $'gBFWztts67' $'75XPBFq19' $'wcbcawxyz' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'ijklmn' $'aaddzz' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'grjHIjpape' $'y' $'banana' $'cherry' $'rry' $'yelderberry' $'banaapplena' $'elderberry' $'fig' $'grjHIjpape' $'banaapplena'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'hijklmnop' $'abcdefg' $'d' $'hijklmnop' $'abcdem' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'supersonic' $'catcb' $'supersonic' $'apple' $'aaddzz' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone' $'apple' $'xylophone'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'grape' $'m' $'kiwi' $'xylophoone' $'pear' $'xylophone' $'grape' $'z' $'xylophone'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'hijklmnop' $'abcdefg' $'d' $'hijklmnop' $'abcdem' $'wxyz' $'qrstuv' $'abcdem'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'mhijklmnop' $'mhijklmnop' $'wcbbcaxyz' $'jijlklmn' $'wcbcaxyz' $'jijlklmn'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'supersonic' $'supersonic' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'supersonic' $'catcb' $'supersonic' $'apple' $'aaddzz' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'appapearle' $'grape' $'xylophone' $'appple' $'xylophone' $'appple'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'aaddzz' $'aaddzz' $'f' $'d'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'75XPBFq19' $'apear' $'c' $'75XPBFq19' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'banaapplena' $'ikjklmn' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'orcheyange' $'apple' $'kiwefghipi' $'orange' $'grape' $'banana' $'kiwi' $'kiwefghipi' $'pear' $'orcheyange' $'kiwi' $'supersonic' $'kiwi' $'pear'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'c' $'c'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'qrstuvwxyz' $'abcdefg' $'hijklmnop' $'hijklkmnop' $'qrstuvwxyz' $'wxyz' $'abcdefg' $'wxyz'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'elderberryEEaglcbe' $'elderberryEEaglcbe' $'Echehrry' $'EEagle' $'eAgLe' $'elderberryEEaglcbe' $'elderberryEEaglcbe'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'banaapplena' $'applle' $'banana' $'cherry' $'l' $'banaapplena' $'elderberry' $'fig' $'grape' $'l'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'saaaddzzupersonic' $'saaaddzzupersonic' $'xylophonee' $'apple' $'xylopthone' $'m' $'pear' $'saaaddzzupersonic'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'peqrstuvar' $'supersonic' $'kiw' $'apple' $'orange' $'grape' $'peqrstuvar' $'banana' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'hijklmjnop' $'hijklmnop' $'HhRQ35h' $'hijklmjnop' $'wcbcaxyz' $'hijklmnop' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'xylopthone' $'apple' $'gerape' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'actm' $'pear' $'grape' $'pear'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'pgrhijklmjnopeear' $'supersonic' $'apple' $'gerape' $'xylopthone' $'peacheyrr' $'pearr' $'grape' $'m' $'pgrhijklmjnopeear' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'75XPBFq19' $'HhRQ35' $'gBFWztts67' $'75XPBFq19' $'tac' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'Eagle' $'dwate' $'c' $'Egagle' $'Eagle'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'banaapplena' $'applle' $'' $'banana' $'cherry' $'l' $'banaapplena' $'fiig' $'grape' $'banaapplena' $'grape' $'banana'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'iHaTethis' $'iHaTethis' $'apple' $'banana' $'cherry' $'elderberry' $'fig' $'grape' $'w' $'iHaTethis'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'gcbbccaBFWztts67' $'gcbbccaBFWztts67' $'act' $'tac' $'catcb' $'cat' $'act' $'tac' $'gcbbccaBFWztts67'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'75XPBFq19' $'HhRQ35' $'75XPBFq19' $'HXs9s1Q' $'HXs9s1Q' $'gBFWztts67' $'HXs9ss1Q' $'HXs9s1Q' $'gBFWztts67'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'saaddzzupersonic' $'saaddzzupersonic' $'oxylopthone' $'m' $'kwi' $'p' $'xylophone'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'elderberry' $'applle' $'y' $'banana' $'cherry' $'l' $'dwate' $'elderberry' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'saaddzzupersonic' $'saaddzzupersonic' $'apple' $'x' $'xylopthone' $'m' $'kiwi' $'pear' $'xylophone' $'xylophone'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'gBFWztts67' $'apple' $'xylopthone' $'m' $'xe' $'gBFWztts67' $'xylophone' $'xe' $'m' $'m'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'supersonic' $'supersonic' $'apple' $'kiwefghipi' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'kiwi' $'supersonic' $'kiwi' $'pear' $'grape'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'orangchehrrye' $'supersonic' $'ae' $'orange' $'grape' $'kiwi' $'orangchehrrye' $'c'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'elderberry' $'applle' $'y' $'chey' $'l' $'elderberry' $'fig' $'grape' $'elderberry' $'l'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'cherry' $'applle' $'banana' $'cherry' $'ll' $'fig' $'grape'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'efghwxyzip' $'ijklnmn' $'efghwxyzip' $'cbbcca' $'cbccca'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'gBFkiwtts67' $'gBFkiwtts67' $'apple' $'m' $'gBFWztts67' $'appple'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'xylophonechehrry' $'supersonic' $'apple' $'xylophonechehrry' $'xylopthone' $'grape' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'dwatwe' $'dwatwe' $'ccc' $'c' $'' $'ccc'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'applleEEagl' $'applleEEagl' $'banana' $'cherry' $'l' $'elderberry' $'fig' $'grrape' $'cherry' $'b'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'efghwxyzip' $'ijklnmn' $'efghwxyzip' $'ijklnmn'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'wcbcaxyzyz' $'wcbcaxyzyz' $'applle' $'chey' $'l' $'elderberry' $'fig' $'grape' $'elderberry' $'l'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'jijlklmlneAgLe' $'Eagle' $'jijlklmlneAgLe' $'eAgLe' $'u' $'iHaTethis' $'Eagle'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'supersonic' $'supersonic' $'apple' $'xylopthone' $'epear' $'grape' $'m' $'kiwi' $'wyx' $'pear' $'grape' $'pear' $'supersonic'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'ijklmmn' $'ijklmmn' $'ijklmn' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'ijklmn' $'' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'grhijklmjnope' $'v' $'hijklmnop' $'qrstuv' $'grhijklmjnope'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'saaddzzupersonic' $'dwatell' $'saaddzzupersonic' $'mm' $'b' $'t' $'h'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'xylophone' $'qrtuv' $'orange' $'grape' $'banana' $'kiwi' $'pear' $'xylophone'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'mhijklmnop' $'wcbcaxyz' $'banana' $'mhijklmnop' $'cherry' $'l' $'elderberry' $'kiwefghipifig' $'fg' $'grape' $'cherry' $'fg'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'supersonic' $'catcb' $'supersonic' $'apple' $'xylopthone' $'y' $'m' $'kiwi' $'pear' $'xylophone' $'grape' $'xylophone' $'apple' $'xylophone'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'efghip' $'qrstuv' $'ijklmn' $'efghip' $'qrstuv' $'ijklmn' $'eghip' $'HXs9s1' $'ijklmn'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'hijklmnop' $'abcdefg' $'abcdem' $'hijklmnop' $'qrstuv' $'wcbcaxyz'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'wcbcaxyz' $'wcbcaxyz' $'banana' $'cherry' $'l' $'elderberry' $'fg' $'grape'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'hijklmnop' $'abcdefg' $'hijklmnop' $'abcdefg' $'wxangez' $'qrstuv' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'supersonic' $'supersonic' $'apple' $'orange' $'grape' $'kiwi' $'r' $'kiwi' $'supersonic' $'supersonic' $'supersonic' $'supersonic' $'apple'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'EEaglcbe' $'EE' $'eAgLEageleee' $'eAgLee' $'EEaglcbe'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'EEaglcbe' $'EEaglcbe' $'ueAgL' $'EEagle' $'eAgLe'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'hijklmnop' $'hijklmnop' $'a' $'wcbcaxyz' $'wcbcaxyz' $'wcbcaxyz' $'hijklmnop' $'hijklmnop'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'hijklmnop' $'oxylopthone' $'hijklmnop' $'abcdem' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'gBFWztts67' $'apple' $'xylopthone' $'m' $'xe' $'gBFWztts67' $'xylophone' $'xe' $'m' $'m' $'xe'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'efghwxyezip' $'ijklmmn' $'efghwxyezip' $'efghwxzyezip' $'efghwxyzip'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'qrstuvwxyz' $'qrstuvwxyz' $'yx'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'peHXs9s1ear' $'supersonic' $'apple' $'xylopthone' $'grape' $'peHXs9s1ear' $'kiwi' $'pear' $'grape' $'xylopthone' $'xylophone' $'qrsutuv'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'hijklmnnop' $'hijklmnnop'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'hijklmnop' $'oxylopthone' $'hijklmnop' $'abcdem' $'hmijklmnop' $'wxyz' $'qrstuv'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'hijklmnnop' $'hijklmnnop' $'c' $'Egagle' $'Eagle'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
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
echo OK
