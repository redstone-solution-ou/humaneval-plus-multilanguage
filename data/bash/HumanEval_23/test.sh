source ./solution.sh

# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local string=$1 expected=$2 result
  result=$(strlen "$string")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: strlen %q: got %q, expected %q\n' "$c" "$string" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'' 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'x' 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'asdasnakj' 9
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'Hello, World!' 13
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'12345' 5
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $' ' 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'This is a long string that has many characters in it' 52
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'abcdefghijklmnopqrstuvwxyz' 26
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'Testing testing 123' 19
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'The quick brown fox jumps over the lazy dog' 43
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'one\ntwo\nthree\nfour\nfive' 23
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'1234567890' 10
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'This string has a \n newline character' 37
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'one\ntwo\nthree\nf\nfoive' 21
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'The quick brown fox jumps overq the lazy dog' 44
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'abcdefgjklmnopqrstuvwxyz' 24
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'three\nfour\nfive' 15
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $' This striThis is a long string that has many characters in itng has a \n newline character' 90
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'The quick brown fox jumps over the lazy This striThis is a long string that has many characters in itng has a \n newline character dog' 133
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'1234 This striThis is a long string that has many characters in itng has a \n newline character5' 95
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'The quick brown fox jumps over the lazy This striThis is aaracter dog' 69
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'one\ntwot\nthree\nfour\nfive' 24
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'11234567890' 11
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive' 76
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'The quick brown f ox jumps over the lazy dog' 44
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'122345' 6
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'Testing testingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123' 95
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'one\ntwot\nthrThis is a long string thtat has many characters in itee\nfour\nfive' 77
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'123345' 6
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog' 69
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'GNDKQyadEb' 10
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'Hello, Woorld!' 14
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'of\nfoive' 8
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'The quick brown fox jumps overq theHello, World! lazy dog' 57
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'M' 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'NEvG' 4
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'Hello, Woorlod!' 15
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'thrieeThe quick brown fox jumps overq the lazy dog\nfour\nfive' 60
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'one\ntwot\nthree\nfour\nfiv' 23
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'abcdefghijklmnopq1234 This striThis is a long string that has many characters in itng has a \n newline character5rstuvwxyz' 121
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'Hello, Woo12345rld!' 19
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'one\ntwot This striThis is a long streing that has many characters in itng has a \n newline character\nthree\nfour\nfive' 115
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $' This striThis is a long string that has many characters in itng has a \n neawline character' 91
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'1223545' 7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'one\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive' 77
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'The quick brzown fox jumps over the leazy Thisis is aaracter dog' 64
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'1234 This sitriThis is a long string that has many characters in itng has a \n newline character5' 96
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'TestiTng testing 123' 20
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'GNDThis string has a \n newline characterdEb' 43
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'The quick brzown fox sjumps over the leazy Thisis is aaracter dog' 65
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKQyadEb' 106
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'The quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog' 113
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogQyadEb' 219
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'oef\nffoive' 10
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'one\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive' 77
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'of\nfoivfe' 9
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'Testing te stingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123' 96
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!' 235
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'Hello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld!' 88
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!' 197
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'off\nfoiivfe' 11
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'912345667890' 12
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'abcdefgjklmnopqrstuvwxyzive' 27
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'The quick brown fox jumps over the lazy This striThis is aaracter dogM' 70
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'Hello, WoG1234 This sitriThis is a long string that has many characters in itng h as a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!' 236
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'The quick brown f ox jumps over the lazyg' 41
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'one\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfive' 77
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'one\n\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive' 78
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive' 104
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'G1The quick brown f ox jumps over the lazy dog234  has a \n newline character5NDKQyadEb' 86
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over the lazy Thisthree\nfour\nfiveracter dog' 195
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'off\nfoivife' 11
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'three\nefour\noff\nfoiivfe' 23
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'Test1iTng testing 123' 21
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'one\ntwota\nthrThis is a long string that has many chone\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfivearacters in itee\nfour\nfive' 154
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over theone\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive dog' 241
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive ' 105
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'oene' 4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'off\nabcdefgjklmnopqrstuvwxyzfoivife' 35
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'The quick brown f ox jumps over the lazy' 40
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'abcdefghijklTest1iTng testing 123mnopq1234 This striThis is a long string that has many characters in itnghas a \n newline character5rstuvwxyz' 141
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'abcdeflghijklmnopqrstuvwxyz' 27
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'1o, Woorld!890' 14
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'12333345' 8
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'1122345' 7
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'one\ntwota\nthrThis is a long string that has many characters ien itee\nfour\nfive' 78
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'Hello, W123345orld!' 19
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'one\ntwo\nthrfoive' 16
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'one\ntwot\nthrThis is a long string that has  many characterns in itee\nfour\nfive' 78
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'one\ntwotaa\nthrThis is a long string that has many characters ien itee\n1234 This sitriThis is a long string that has many characters in itng has a \n newline character5four\nfive' 175
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'The quick brzown fox sjumps over the leazy Thisis is aaThe quick brown fox jumps overq theHello, World! lazy dogracter dog' 122
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'MThe quick brown fox jumps over the lazy This striThis is aaracter dogM' 71
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'The quick brzown fox jumps over the leazy Thisis is aaracter Hello, Woorld!dog' 78
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'1234 This sitriThis is a long string that has many character12345s in itng has a \n newline character5' 101
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'1234 This sitriThis is a long string that has many characters in itng has a \n neThe quick brown f ox jumps over the lazygwline character5' 137
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'912345667890The quick brown fox jumps over the lazy This striThis is aaracter dogM' 82
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'Hellone\ntwot\nthree\nfour\nfivo, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quirck brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!' 221
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'The quick brown fox11234567890 jumps over the lazy This striThis is aaracter dog' 80
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'one\ntwota\nthrThis is a long string that has many characters iThe quick bis striThis is aaracter dogMen itee\nfour\nfive' 117
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'The quick brown fox jumps over theThe quick brown fox jxumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog' 114
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfiveabcdefghijklmnopqrstuvwxyz' 102
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'Testing te stingone\ntwot\nthrThis is a long strinThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogg that has many characters in itee\nfour\nfive 123' 209
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'  ' 2
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'\t' 1
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'\n' 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'\r' 1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 26
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'This is a sample string to test the function' 44
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'The Quick Brown Fox Jumps Over The Lazy Dog' 43
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t' 35
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'          ' 10
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'   \n\n   ' 8
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'Quick' 5
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'   ' 3
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'           ' 11
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 37
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'      ' 6
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'w1th' 4
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Th!' 3
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'   \n\n 1s  ' 10
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'Jumps' 5
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'Fox' 3
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'1t' 2
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'    This is a sample string to test the function          ' 58
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'Th!s 1s 4 str1ng wtest5ymb0ls !n 1t' 35
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'    This is a sampleto string to test the function          ' 60
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'Qukick' 6
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'    \t ' 6
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'            ' 12
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'   \n\n  string' 13
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'Tish!' 5
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n' 36
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'ps' 2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'a' 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'Dog' 3
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'Tish!           ' 16
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'4' 1
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'is' 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'Jummtops' 8
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'!n' 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'Tish!           4' 17
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'yLazy' 5
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $' \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 38
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'LqNCZA' 6
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'Over' 4
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'hyNcJH' 6
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'QFoxukick' 9
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'Fo    This is a sampleto string to test the function  n        x' 64
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'!nn' 3
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'\t\t' 2
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'whyNcJH1th' 10
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'TheTe' 5
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'    This is a sampl           eto string to test the func tion          ' 72
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'     \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  ' 44
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'QFoQxukick' 10
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'tn' 2
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n' 44
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'iw1th' 5
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'x      ' 7
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'D\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb94\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7gog' 31
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'    This is a sample    \n\n 1s  string to test the functoion          ' 69
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'isJumps' 7
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'function' 8
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'func' 4
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'D\xc3\xab\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb94\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xbf\xc3\xa7gog' 30
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'sampl' 5
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'funcc' 5
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'Lazy' 4
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'Th!s 1s 4 str1ng wtest5ymb40ls !n 1t\n' 37
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'n' 1
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'Doo' 3
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'aOver' 5
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'Th!s 1s 4 str1ng wtest5ymb0lse !n 1t\n' 37
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'D\xc3\xab\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xbf\xc3\xa7gog' 16
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'str1ng' 6
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'    This is a sampl            eto string to test the func Theon          ' 74
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'Tish!           4!n' 19
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'Th!s40ls !n 1t\n' 15
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'cQukick' 7
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'   \n\n     ' 10
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'QuaOverick' 10
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'Te' 2
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'QFoxuk' 6
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'Jum5ymb0lsmtops' 15
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'Th!s40ls' 8
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'   \n\n  1s  ' 11
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'funnc' 5
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'eto' 3
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'    This is a sample string to test the function  i        ' 59
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'sample' 6
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'        functoion   ' 20
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'     \xc3\xa3         \xc3\xb4 \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  ' 45
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Tetn' 4
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'mThfGqorZJum5ymb0lsmtops' 24
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'   \n\nwtest5ymb40ls    ' 22
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'    This is a sample strinisg to test the function          ' 60
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'   \nhyNcJH\n  string' 19
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'str1ngsampl' 11
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'       ' 7
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'   \n\nwwtest5ymb40ls    ' 23
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'iwTish!1th' 10
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'test' 4
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'TTetn' 5
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'    ' 4
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'   \n\nwwtes            ls    ' 28
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyicky' 40
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'ver' 3
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'    4\n\n  1s  ' 13
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'    This is a sample TTetnstrinisg to test the function           ' 66
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'This is a sample string    This is a sampl            eto string to test the func Theon           to test the function' 118
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'tn \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 40
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'Tish!          4' 16
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'strin' 5
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xa8\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 27
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string' 80
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'funthec' 7
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'  Tish!           4!n \n\n  1s  ' 30
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'funtThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionhec' 125
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'        ' 8
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'Th!s1s 1s 4 str1ng w1th 5ymb0ls !n 1t' 37
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'   \n\nBrown' 10
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'   \n\n wwtest5ymb40ls    ' 24
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'iis' 3
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'                \xc3\xa3           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7   ' 41
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'astr1ngsampl' 12
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'QQFoxuk' 7
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'functoion' 9
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'   \nTetn\nBrown' 14
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'Th!s40ls !n 1t   \n\n wwtest5ymb40ls    \n' 39
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'nFo' 3
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'The QuiisJumpsck Brown Fox Jg' 29
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'Th!s 1s 4 stTheTer1ng wtest5ymb0lse !n 1t\n' 42
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'Jum5ymb0lsmfunction' 19
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'iiis' 4
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'        funthec    ' 19
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'hyNcJ' 5
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n' 45
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'    This is a sample string to tea  ' 36
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'fufncc' 6
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'p1ss' 4
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'wiw1th' 6
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'44' 2
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'eeTe' 4
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 47
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'Lazyy' 5
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'This is a sample string    This is a sampl            eto string to test the func Theon       to test the function' 114
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'RLkion' 6
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'stricQukickn' 12
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'funtht' 6
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'TheyLazyTe' 10
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4' 81
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'i        s' 10
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'etoo' 4
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'Th!s 1s 4 str1ng wtest5ymb40ls s!n 1t\n' 38
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'FoFxuk' 6
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'The Quick Brown Fox Jumpe Lazy Dog' 34
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'4!n' 3
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'QuiisJumpsck' 12
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the function' 124
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'         ' 9
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'!' 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'TT' 2
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'mThftGqorZJum5ymb0lsmtops' 25
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'wwtes' 5
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'Tis          ' 13
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'wtest5ymb40ls' 13
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'    This is a sample strintg to test the function          ' 59
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $' \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  \n\nwtest5ymb40ls    ' 58
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'QFoxukcick' 10
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'Tis' 3
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'fux      ncc' 12
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'fux' 3
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'YJvcL' 5
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'Qck' 3
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'TTh!s40lsh!s 1s 4 str1nb0lse !n 1t\n' 35
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $' Th!s  \n\n 1s  ' 14
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'    This is a sampl          tothe func tion          ' 54
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'nn' 2
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'sTh!s4strinisg05ymb0lsls' 24
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'  Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n' 46
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'whyNcJH1thfunnc' 15
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'why1NcJH1th' 11
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'iisTe' 5
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'Th!s40ls !n 1This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the functi           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7nt\n' 175
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'stcricQukDogickn' 16
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'why1N    This is a sampleto string to test the function          cJH1th' 71
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'ssps' 4
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'Th    This is a sample TTetnstrinisg to test the function           !s40ls !n 1t\n' 81
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'    This irs a sample string to tea  ' 37
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'fuwhy1N    This is a sampleto string to test the function          cJH1th' 73
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'   \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ' 64
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'hy' 2
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'strinisg' 8
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'           fux' 14
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'ii\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xa8\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 29
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  strin' 79
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'why1N' 5
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyicky' 52
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'   \nhy    This is a sample strinisg to test othe fuunction          NcJH\n  string4' 82
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'!s40ls' 6
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'This is a sample string    This is a sampl            eto string to test thLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickythe function' 139
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'Theon' 5
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'t1t' 3
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $' cJH1th1s 4         funthec    ls !nsampleto 1t\n' 48
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'Th!s 1s 4 stsr1ng wtest5ymb0ls !n 1t\n' 37
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 16
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'       This is a sample string to test the function          1s  ' 65
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'whyLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothe  \t H1th' 68
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'wwwtes' 6
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickythe' 28
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'   \n\nBro   \n\n 1s  n' 19
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'    This is a sample TTetnstrinisg tiiiso test the function           ' 70
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'\n\n' 2
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'Tishstrintg4' 12
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'why1N    This is a sampleto string to test e function          cJH1th' 69
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'sThe Quick Brown Fox Jumps Over The Lazy DogtcricQukDogickn' 59
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'    This is a sample sttotherintg to test the function          ' 64
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'to' 2
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'tt1t' 4
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'RL   \n\n  1s  kion' 17
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'LqNCZAtest' 10
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'ps1ss' 5
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'nF' 2
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'wwhyNcJH1thfunnchy1N' 20
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 10
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'sJummtops' 9
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'   \n\nwwtens            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ' 65
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'   \xc3\xa3 \t ' 7
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'fuunction' 9
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'\n\nfunc' 6
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'wtest5ymb0lse' 13
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'QQFoTTxuk' 9
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'sQuiisJsumpsck' 14
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'Brown' 5
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'FMc' 3
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'p1sBrown' 8
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'TlTh!s40lsh!s' 13
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'This is a sample string    This is a sampl            eto string to test thLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  Bro1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickythe function' 142
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'i        s   ' 13
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'    This is a sample sttotherintg to test the funcstricQukickntion          ' 76
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'  LqNCZAtest' 12
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'hyisJumpsJ' 10
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'   \nhyN cJH\n  string' 20
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'OvhyNcJer' 9
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'othe' 4
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9QFoxukcky' 18
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xadiisTe\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 21
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'fuuni        sction' 19
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'fuon' 4
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'stgrsr1ng' 9
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'Ove    This is a sample    \n\n 1s  string to test the functoion          r' 73
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $' Tsh!s   \n\n 1s  ' 16
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'Jum5ymbops' 10
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'The' 3
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'whyLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothe  \t H1th' 67
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'tiiiiso' 7
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'pFomThfGqorZJum5ymb0lsmtopss' 28
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'LqqNCZA' 7
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'ncc' 3
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'Tishstrintgi        s4' 22
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'!ncnncc' 7
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'string' 6
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'   \n   \n\nBrownrown' 18
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'4n' 2
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'B        functoion   rown' 25
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'vemThfGqorZJum5ymb0lsmtopsr' 27
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'Th!s40ls !n 1This is a sample string    This is a samplt1t            eto string to LqNCZAtest the func Theon           to test the functi           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7nt\n' 178
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 36
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'Th    This is a sample TTetnstrinisg Jumpeto test the function           !s40ls !n 1t\n' 86
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'Ove' 3
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'FoF1Thisxuk' 11
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'   \n\nwwtes            ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ' 65
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'B' 1
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'\n\nfnunc' 7
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'sns' 3
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'wiw1thstricQukickn' 18
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'  ring to tea  ' 15
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'DogtcricQukDogickn' 18
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'D\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb94\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbdp1ss\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4cJH1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7gog' 41
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $' Th!s   \n\n 1s  ' 15
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'  Th!s 1s 4 str1ng wtest5nymb0ls !nsampleto 1t\n' 47
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'Do' 2
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'   \n\n  striing' 14
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'Th!s 1s 4 stsr1ng wtest5ymb0TTh!s40lsh!sls !n 1t\n' 49
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'striing' 7
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'wteb40ls' 8
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'fJumpeuon' 9
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'hyNycJ' 6
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'mThfGeeTeqorZJum5ymb0lsmtops' 28
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'cJH1th' 6
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'TTh!s40lsh!s' 12
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'nfuntThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionheccc' 128
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'fnunnc' 6
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'                \xc3\xa3           ' 28
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'whyLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 19
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'\xc3\xb4' 1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'LaazLyy' 7
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'psx       ' 10
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'stgrsr1ngLqNCZAtest' 19
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'This is a sample string    This is a sampl            eto string to test thLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1h\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  Bro1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxwtest5ymb0lseukyickythe function' 156
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'This is a sample string    This is a sampl            eto string to LqNCZAtmThfGeeTeqorZJum5ymb0lsmtopsest the func Theon           to test the function' 152
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'Foxx' 4
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyicky' 25
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'The Quick Br owsttotherintgn Fox Jumpe Lazy og' 46
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'og' 2
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'str1ngsampaOverl' 16
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'Fo stgrsr1ng   This is aTh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n sampleto string to test the function  n        x' 110
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $' \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xbc\xc3\xbf\xc3\xa7' 64
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'This' 4
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'    This is a sampl           eto string to test thes func tion          ' 73
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'funthstr1ng' 11
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'tet' 3
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'whyNcJH1c' 9
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'    This is a sample strinisg to test the functiostgrsr1ngLqNCZAtestn          ' 79
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'    This is a sample    \n\n 1s  string to te   ' 46
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'x  cJH1th1s 4         funthec    ls !nsampleto 1t\n     ' 55
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'hTheTe' 6
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'funaTh!s' 8
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth' 88
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'BB' 2
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'why1N  p  This is a sampleto string to test the function          cJH1th' 72
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'mThftGqorZJum5ymb0lsmtstricQukicknops' 37
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $' \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  \n\nwtest5ymb40ls    ' 59
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'   \n\nRL 1s  ' 12
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'Th!s 1s RL4 str1ng wtest5ymb0l !n 1t\n' 37
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'str1nb0lse' 10
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'   \nhy    This  is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth' 89
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'nfuntThis' 9
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'samplt1t' 8
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'wiw1s1th' 8
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'  Th!s 1s 4 st1r1ng wtest5nymb0ls !nsampleto 1t\n' 48
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'nfuntThis        ' 17
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'Tish!  TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n         ' 61
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'Tish!          This is a sample string    This is a sampl   unction4' 68
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'p' 1
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'Th!s 1s str1ng wtest5ymb0ls !n 1t\n' 34
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'FMcc' 4
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'BBo' 3
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'f\n\nfnunc' 8
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoyQxukyickythe' 29
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'functionheccc' 13
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'Th!s40ls !n 1This is a sample string    This is a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7nt\n' 179
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'Bro' 3
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'JTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunction' 63
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn' 60
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'sTh!s4strinisg05ymb0lslTs' 25
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'puobAuk' 7
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'Juom5ymbops' 11
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9QFoxxukcky' 19
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'whyNcJH1funnc' 13
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'Th' 2
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'Jg' 2
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'thLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 18
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'fuwhy1N' 7
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'fuuni' 5
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'Bro1s' 5
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'\r\r' 2
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'why1N  p  This is a samplefunction          cJH1th' 50
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'QQFoTfuuniTxuk' 14
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'     o test the function1s  ' 28
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'QFoxucick' 9
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb1\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 37
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'fnuncc' 6
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunction' 62
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'Ths !n\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoyQxukyickythe 1t\n' 39
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'p1s4Bnrown' 10
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'   \n\n  ' 7
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'k' 1
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'etfuntThisoo' 12
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xbc\xc3\xbf\xc3\xa7' 52
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'La\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickThs !n\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoyQxukyickythe 1t\ny' 78
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'hy\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xbc\xc3\xbf\xc3\xa7' 54
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'Tish!whyNcJH1th          4' 26
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'Th    This iTh!s 1s RL4 str1ng wtest5ymb0l !n 1t\ns a sample TTetnstrinisg Jumpet   \n\nwtest5ymb40ls    t\n' 104
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'Tish!whyNcJH1whyLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothe  \t H1th  4' 83
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'wDohycJHt' 9
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'TtTetn' 6
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'isJuis' 6
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'Th!s1s' 6
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'   s is a sample    \n\n 1s  string to te   ' 42
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'wiiw1th' 7
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'OvOe' 4
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test the function      QuaOverick     s' 147
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'La\xc3\xa0a\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9!nn\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 20
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn      4!n \n\n  1s  ' 90
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'!nirs' 5
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QuaOverick     s' 165
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTstgrsr1ng\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 43
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'Tsh!s' 5
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1is\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xbc\xc3\xbf\xc3\xa7' 54
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'i       s   ' 12
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukickn      4!n \n\n  1s  ' 87
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'RL4' 3
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'st1r1ng' 7
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'sTtTheTer1stgrsr1ngLqNCZAtestng' 31
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'zPyWTI' 6
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'aTh!s' 5
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'Fow1thF1Thisxuk' 15
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'saTh!s40lsmplt1t' 16
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'     nFo   ' 11
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'t1' 2
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'    This is a sample sttotherintg t\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7o test the funcstricQukickntion          ' 86
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'   \n\nwwtes        t    ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ' 66
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'string4cJH1Jth' 14
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'     This is a sampl          tothe func tion          ' 55
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'BBro' 4
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'nnnp1ss' 7
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'BBBo' 4
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'The QuiisJumpsck Brown Fox JgLa\xc3\xa0a\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9!nn\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa' 49
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'wtest5ymb0lscQukiwhyLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothe  \t H1thkn' 87
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'TBrownrown' 10
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'vemThfGqorZJum5ymb0lsmtstgrsr1ngLqNCZAtestpsr' 45
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'   \nhy    This is a sample strinisg to ttest the fuunction          NcJH\n  string' 81
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'wtest5nymb0ls' 13
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'whyNcJH1thFox' 13
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'1This' 5
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'x  cJH1th1s 4         funtthec    ls !nsampleto 1t\n     ' 56
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'eo' 2
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'  Th!s 1s 4 st1   \n\nwwtest5ymb40ls    r1ng wtest5nymb0ls !nsampleto 1t\n' 71
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'     \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xac\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4stgrsr1ng\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  ' 54
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'wtest5ymb0T\xc3\xae\xc3\xb4\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothesh!sls' 46
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'This is a sample string    This is a sampl            eto string to test thLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1h\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  Bro1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxwtest5ymb0lseukyickythe ction' 153
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'striing     This is a sampl          tothe func tion          ' 62
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'QQFoTkTxu' 9
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'thes' 4
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'Th!s40ls !n 1This is a sample string    This D\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb94\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7gogis a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xaeQck\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7nt\n' 213
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $' \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xb2\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xbc\xc3\xbf\xc3\xa7' 65
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'rBrown' 6
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'hy         functoio' 19
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'nnshthes' 8
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'wtest5ymb0l' 11
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $' \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!!1th1\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  \n\nwtest5ymb40ls    ' 60
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'This is a sample string Theonto test the function' 49
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'     \xc3\xa3          \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1DogttcricQukDogickn\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xac\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4stwhy1Ngrsr1ng\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  ' 78
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'sQuiisJsmpsck' 13
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4iwTish!!1th\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7tnwtest5ymb0lscQukiwhyLLa\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xb9\xc3\xbd\xc3\xa2\xc3\xaa   \n\n  1s  \xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxukyickytothe  \t H1thkn\nBrown' 133
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'   Jum5ymbops \xc3\xa3 i\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7  ' 25
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'o' 1
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'why1N  p  This is a sampleto string to test the function          cJH1t1sh' 74
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'ywwtensLazy    This is a samQuaOverickple TTetnstrinisg to test the function           ' 87
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'OZn' 3
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'cJH1t1s' 7
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'stgrsr1ngLqNtCZAtest' 20
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'    This  is a sample TTetnstrinisg to test the function           ' 67
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'yyy' 3
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'Th!s 1s 4 str1n0g wtest5ymb0lse !n 1t\n' 38
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'kRLkion' 7
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'Juom5This is a sample string    This is a sampl            eto string to test the func Theon       to test the functionymbops' 125
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'   \n\nRL 1Ls  ' 13
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunct ion' 63
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'        funthec  tothet ' 24
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttTcricQukickn      4!n \n\n  1s  ' 88
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'    This is a sample strinitsg to test  the functiostgrsr1ngLqNCZAtestn          ' 81
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'hyNJcJ' 6
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'    This is a sample TTetnstrinisg tiiiso test the function       n    ' 71
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'iwTish!1Fo' 10
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'Tish!          This is a sample string    This is a sampl   unction!n4' 70
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'whyNcJH11th\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7QFoQxwtest5ymb0lseukyickythefunnc' 57
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'strinifunctitsg' 15
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'44n' 3
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $' cJH1th1s 4         funthec    lwiiw1ths !nsampleto 1t\n' 55
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'    This is a           ' 24
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'    \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ' 65
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'st1r1n' 6
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'fuwiw1thstricQukicknnc' 22
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'cJH1t1sh' 8
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'mThfGeeTebqorZJum5ymb0lsmtops' 29
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'wtestm5nTheymb0ls' 17
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'iTh!s' 5
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'This is a sample string    Thits is a sampl            eto string to test the func Theon       to test the function' 115
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'tion' 4
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'funtThis is a sample string    This is a sampl            eto string to test the func Theon               \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7       to test the functionhec' 162
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'Th!st\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7o40ls !n 1t\n' 27
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'D\xc3\xab\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9hyNJcJ\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xbf\xc3\xa7g' 20
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $' zPyWTI        functoion   ' 27
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'aOwtest5nymb0lsver' 18
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'QQFoTfuuniTxusample' 19
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'rstn1r1n' 8
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $' \xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2h  ' 8
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'     ' 5
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789' 99
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'MNhqmCdV' 8
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'      The    ' 13
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'    1t  The    ' 15
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'MNhqmCV' 7
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCV' 55
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'1s' 2
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'sampLazyle' 10
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'ttest' 5
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'Lazy  ' 6
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'ThTis' 5
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'MN!nhqmCCdV' 11
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'MNhqThe' 7
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'  \r \n   ' 8
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'MNhqThe CQuick Brown Fox Jumps Over The BrownLazy DogmCV' 56
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'  \r \n  ' 7
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'BrownLazy' 9
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'samplse' 7
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'Lazy z ' 7
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'  \r \n\r  ' 8
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'TTBrownis' 9
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb5\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 27
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV' 57
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'ThTi' 4
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'MNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCV' 57
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\n' 58
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'MNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCV' 59
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'BBrownLazyLazy  ' 16
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'BrownsampBrownleLazy' 20
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhqmCV' 65
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'This is a sample strOvering to test the function' 48
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'MNhqThe CQuicJumpsk Brown Fox Jumps Over The BrownLazy DogmCV' 61
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCV' 105
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'   \n\n   z' 9
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'  \r \n    ' 9
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'CQuick' 6
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'This is a sample strintog to test the function' 46
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'TTBrownis   ' 12
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'    1t 1 The    ' 16
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'testt' 5
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'    \n\n   ' 9
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'aa' 2
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'   This is a sample string to test the function\n\n   z' 53
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'BrownLazys' 10
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'ThT    1t 1 The    i' 20
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'BBrownLazyLazy' 14
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'GThT    1t 1 The    ic' 22
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1t' 41
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'RGTk' 4
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'MNhqTMNMNhqThehe' 16
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'CQuicJumpsk\r' 12
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'DogmVCVBBrownLazyLazy  ' 23
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'MNhqThe Quick Brown FoxJumps Over The BrownLazy DogmCV' 54
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb5\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7\xc3\xa7' 28
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'BBrownLaazyLazy  ' 17
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'This is a sample strintog ton test the function' 47
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy' 79
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'Lazy zThTi ' 11
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'MNhqThe CQuick Brown Fox oJutesttmps Over The BrownLazy DogmCV' 62
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'w1This is a sample sstrintog ton test the functiont' 51
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'    \n\n function  ' 17
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'   \r\n \n   ' 10
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV' 76
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t' 42
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'OverThisBBrownLaazyLazy  ' 25
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'  \r  \n   ' 9
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy' 87
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'CQuicJstrOveringumpsk' 21
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'thCV' 4
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'Jumpes' 6
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'      1t  The    ' 17
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $' MNhqm CdV ' 11
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'MNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCV' 77
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'ThhT    1t 1 The    i' 21
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'ThTTi' 5
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'Foxa' 4
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV' 58
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'     str1ng 1t  The    This is a sampleOvering to test the function' 67
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys' 51
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'BrownL  \r  \n   azys' 19
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb5\n\xc3\xa7' 7
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'BBrownLaazyLazy' 15
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'MNhqmCdCQuicJumpsk\r' 19
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'      The      ' 15
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'BBrownLMNhqThe CQuick BrMNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCVown Fox Jumpes Over The BrownLazy DogmCVaazyLazy  ' 129
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'BrLownL  \r  \n   azys' 20
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'OverThis' 8
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'     str1ng 1t  The    This is a samp leOvering to test the function' 68
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'   This is a sample string to test th e function\n\n   z' 54
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'This nction' 11
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'zThTi ' 6
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'BBrownLMNhqThehTTi' 18
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrow' 45
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DogmCV' 57
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'oJutesttmps' 11
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'functont' 8
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'MNMNhqThe CQuick Brown Fox Jumpes OvewnLazy DogmCV\nhqmCV' 56
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'Fstrintogwox' 12
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'MNhqThe CQuicJumpsk BrowMNhqmn Fox Jumps OverThis  to test t' 60
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'ic' 2
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'MNhqThe CQuick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV' 63
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'This sample string to      The     test the function' 52
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'DogmCVown  GThT ' 16
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'Th!s 1s 4 str1str1ngnsg w1th 5ymb0ls !n 1t' 42
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'Do      The    g' 16
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'\t\t\t' 3
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'    \n\n func!ntion  ' 19
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'te      1t  The    stt' 22
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'ThT     testt1t 1 The    i' 26
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'bUmvrK' 6
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'Tihis sample string to      The     test the function' 53
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'Th!s 1s 4 str1ng w1thTTBrownis    5ymb0ls !n 1t' 47
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'ThT' 3
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'r1ng' 4
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'leOvering' 9
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'te      1t  sThe    s tt' 24
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'ttV' 3
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'   This is a sample stringunction\n\n   z' 39
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'The The Lazy Dog' 16
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV' 76
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'TThTi' 5
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'MNhq1TMNMNhqThehe' 17
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'      T he    ' 14
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'MNhqmC      The      ' 21
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'aaa' 3
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts' 118
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'TTBrownisgmCV' 13
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'MNhqThe CQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV' 88
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'leOvMNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCVering' 66
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'ThT OverThisBBrownLaazyLazy   t1t 1 The    i' 44
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV' 85
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'BzyLazy' 7
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'MNhqThe CQuicJumpsk Brown Fox Jumpsw1This is a sample sstrintog ton test the functiont OverThis is a sample string to test the function The BrownLazy DogmCV' 156
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'ThT     testt1t 1 The    iMNhq1TMNMNhqThehe' 43
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'ThT    1sampLazylet 1 The    i' 30
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'s' 1
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'ThT     i' 9
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'  CdV  ' 7
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'\t\t\t\t' 4
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xadBrMNhqThe\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 35
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'    \n\n !func!ntion  ' 20
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'    1t 1   ' 11
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'    1tBrownsampBrownleLazy 1   ' 31
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'tVhCV' 5
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'BBrownLaayLazy  ' 16
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmCV' 58
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'BrownL' 6
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'BwBrownLazyLazy  ' 17
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'BwownLazyLazy  ' 15
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'TTBris   ' 9
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'      1t   The    ' 18
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'MNhqThe CQuick Brown Fox Jumps Over The BrownLaz   \n\n   zy DomgmCV' 66
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'Th!s 1sr 4 str1str1ngnsg w1th 5ymb0ls !n 1t' 43
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'ttV\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 29
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'MNhqThe CQuticJumpsk Brown Fox Jumps OverThis is a sample string to test thCV' 77
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'MNhqmCdCQuicJumpsk\rhqmCV' 24
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'DogmCVering' 11
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'OverThisBBrownLaazyLazy  \t\t\t' 28
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'MNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCV' 91
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'   This is a sample strg to test t function\n\n   z' 49
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'MNe CQuick Brown Fox oJumps Over The BrownLazy DogmCV' 53
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'DogmCVerinDog' 13
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'JumbUmvrKpes' 12
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazy' 66
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'    1t 1 Thestring    ' 22
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'rstr1ng' 7
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'to   This is a sample string to test the function\n\n   z' 55
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCV' 109
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'BwownisLazyLazy  ' 17
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'ThT Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t   1t 1 The    i' 62
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'CQuicJumpskg\r' 13
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'s    \n\n !func!ntion  e' 22
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'aLLa zy z aa' 12
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'ThTMNei' 7
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'g' 1
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'MNhqThe CQuicJumpsk Browno Fox Jumps Over The BrownLazy DogmCV' 62
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'BrownsampBrownlMNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCVeLazy' 111
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'thCVeLBrownLazazy' 17
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'JuTTBrownismbUmvrKpes' 21
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'CQuDogmCVnsampBrownleLazyick' 28
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'Th1tBrownsampBrownleLazy!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys' 73
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'samp' 4
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'rrstr1ng' 8
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TrownisgmCV' 56
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCV' 73
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'Brow' 4
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb5\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf' 26
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'MNhqThe CQuick Brown hFox Jumps OveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV' 153
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'bUmv' 4
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'  \rLazy \n\r  ' 12
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'stri     ntog' 13
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'Th!s 1s 4 str1ng w1thTTBrownis    55ymb0ls !n 1t' 48
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'teestt' 6
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to test t' 114
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'tetest' 6
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'  t     ' 8
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'OverThisBBrownLaazLazy  ' 24
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'DogmCLazyk' 10
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'Thi' 3
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV' 128
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'aaaaa' 5
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $' Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV' 59
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng' 80
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'    1tBrownsampBrownleLazy 1   \t' 32
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'Tntoghis' 8
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'functontMNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV' 136
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'1CQuicJstrOveringumpskt' 23
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'JumJp' 5
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'  \rLazy \n\r Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng 1s' 94
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'BBroownLazyLazy' 15
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'s    \n\n !fu55ymb0lsnc!ntion  e' 30
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'tVtV' 4
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'MNhqmCdCV' 9
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'oMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV' 77
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'MNhqThe CuQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV' 89
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'RDogmCLazyGGTk' 14
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCV' 130
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'MNhqThe CQu\t\t\tick Brown func!ntionFox oJutesttmps Over The BrownLazy DogmCV' 75
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'This is ao sample starintog ton test the function' 49
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'MNhqThe\t\t' 9
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'to   Thihs is a sa\nmple string to test the function\n\n   z' 57
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'FstrintoBrLownLgwox' 19
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'ttV\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xac\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7' 30
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'BwownLazyLazy' 13
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'BrowwnL' 7
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'Th!s' 4
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintog to test the function\rgmCV' 107
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhCV' 63
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to tehst t' 115
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'MNMNhqThe CQuick Brown Fox JumpBrownL  \r  \n   azyses Over The BrownLazy DogmCV\nhCV' 82
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmBrownCV' 63
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'r1g' 3
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'UcBwownisLazyLazy  ' 19
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'UcBwDomgmCVownisLazyLazy  ' 26
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'MNhqThe C Quick Brown Fox Jumps Over The BrownLazy DogmCV' 57
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'BrownL  tt\r  \n   azys' 21
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'stCQuicJstrOveringumpskt' 24
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'LaOverThisBBrownLaazyLazy  \t\t\tzy  ' 34
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'TTBr ownis   ' 13
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'aLLa zy z a' 11
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'This is ao sample starintog ton test the n' 42
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'      1t  T' 11
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'     str1ng 1t  The    This is a samThT    1sampLazylet 1 The    ipleOvering to test the function' 97
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'TTBrownnnis   ' 14
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'    1tBrownsampBrownleLazy B1   \t' 33
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'functBwownisLazyLazy  ion' 25
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'MNhqThe C Quick Brown Fox zy DogmCV' 35
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'ickk' 4
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'BrozwnLazys' 11
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'This i s a sample strintog to test the hfuncti on' 49
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'1tBrownLazys' 12
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'z' 1
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'Lazyy z ' 8
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'BBrownLLazyLazy  ' 17
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'stCQuicMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVstrOveringumpskt' 80
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'i' 1
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'CQuDogmCVnsampBrownfunctBwownisLazyLazy' 39
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'aLLaa zz aa' 11
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'UcBwDomgmCVownisLazyLazy' 24
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'DogmCLazy' 9
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCVys' 119
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'1testt1tt' 9
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'sThe' 4
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'MNhqThe C Quic   k Brown FTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVox Jumps Over TheC BrownLazy DogmCV' 191
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'Jumpsw1This' 11
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'QGLWea' 6
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'1testt1t' 8
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'CCQuicJumpsk' 12
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'MNhqmThTis  ' 12
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'This is a sample strintog to tesMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCVt the function' 151
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'   This is a sampleT stringunction\n\n   z' 40
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'aLLa zyz z a' 12
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'nction' 6
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'TBrowMNhqmnrownisgmCV' 21
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'DogmC    \n\n func!ntion  Lazyk' 29
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'BryownLazys' 11
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'ThTiTi' 6
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'TMNhqmCVhis is ao sample starintog ton test the n' 49
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'     str1ng 1t  The    This is a samThT    1sampLazylet 1 The  MNhqThe CuQuicJumpsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function' 175
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'ntog' 4
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'hCV' 3
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'Th!s 1s 4Cr1ngng w1th 5ymb0ls !n 1t' 35
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'ThT OverThisBBrownLaazyLazy   t1DomgmCV  i' 42
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'  \r  \n   \xc3\xa0\xc3\xa8\xc3\xac t   1t  The    \xc3\xb2\xc3\xb5\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xad\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf' 51
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'samplsme' 8
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'on' 2
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'ThT     ttestt1t 1 TBrownLazyhe    i' 36
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'sasmplsme' 9
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'\n\n\n' 3
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'CQuticJumpsk' 12
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'OqvveThT' 8
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'functontMNhqThLe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy D\xc3\xa0\xc3\xa8\xc3\xac\xc3\xb2\xc3\xb9\xc3\xa1\xc3\xa9\xc3\xadBrMNhqThe\xc3\xb3\xc3\xba\xc3\xbd\xc3\xa2\xc3\xaa\xc3\xae\xc3\xb4\xc3\xbb\xc3\xa3\xc3\xb1\xc3\xb5\xc3\xa4\xc3\xab\xc3\xaf\xc3\xb6\xc3\xbc\xc3\xbf\xc3\xa7ogmCV' 172
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'C' 1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'sTe' 3
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'w1thTTBrownis' 13
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'    samThT ' 11
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'CQuicJumpskg' 12
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'CQuicJumpskg\r\r' 14
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'!func!ontion' 12
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thhe function The BrownLazy DogmCV' 106
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'Jumpsw1Tntoghiss' 16
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'BBrownLaayLazy' 14
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'saasmplsme' 10
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCrV' 56
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'1seampLazyleat' 14
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'ThhT' 4
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'    1t 1 The    aaaaa' 21
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sastr1str1ngnsgmple string to test th e functionCdV The BrownLazy DogmCVys' 132
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintoTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVg to test the function\rgmCV' 237
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'GThT    1t 1 The CuQuicJumpsk   ic' 34
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'      The     ' 14
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'BBrownLaayLazystringunction' 27
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'UcBwDnomgmCVownisLazyLazy' 25
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'BBrownLaayLazystrizngunction' 28
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts' 125
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'zz' 2
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'w  CdV  1This is a sample sstrintogt ton test the functiont' 59
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'qygh' 4
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazuey DogmCVnsampBrownleLazy' 88
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'TheC' 4
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'    1t 1  The    ' 17
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'  te      1t  sThe    s tt\r \n\r Foxstr1str1ngng' 46
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'DogmCV' 6
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'OverTh' 6
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'   ThiBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z' 120
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'     str1ng 1t  The    This is a samThT    1sampLazylet i1 The  MNhqThe CuQuicJumpBsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function' 177
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'Th!s 1s 4 str1str1 1t' 21
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'nctoion' 7
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'TTBrown' 7
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'BBroownLaaLLa zy z aazyLazy' 27
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'str1g' 5
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to ytehst t' 116
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over zy' 52
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'    1t  Theion    ' 18
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'TTBrownis    ' 13
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'MNhqm' 5
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'   ThiBrowMNhqThe CQuick FoxJumpsBrown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z' 128
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'Th!s 1s 4 str1ng w1th 5ymb0ls !nw 1testt1tt Over The TBrowMNhqmnrownisgmCV' 74
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'JumbstringunctionUmvrKpes' 25
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'Lazy ' 5
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'BwownLazyaLa zy  ' 17
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'CCQuicJumt1DomgmCVpsk' 21
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'Jumpsw1TntoghiTTBrisss' 22
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'BrownL  tt\r  \n   aCQuDogmCVnsampBrownleLazyickzys' 49
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'UrK' 3
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'BBrownLaayLazystringunctionn' 28
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'VhCV' 4
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'CQuicJstrOveJringumpsk' 22
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'MNhqThe CQuick Brown hFox Jumps OcveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV' 154
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1tsrrstr1ng' 133
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'OverThisBBrownLaazyLazy' 23
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'aCQuDogmCVnsampBrownleLazyickzys' 32
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'UcBwownisLazzyz ' 16
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'iii' 3
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'s    \n\n !func!ntio    \n\n func!ntion  n  e' 41
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'Th!s 1s 4 str1sMNhqmtr1 1t' 26
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'testVhCVtt' 10
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'DogmCVBrownsampBrownlMNhqThensampBrownleLazy' 44
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'  te      1t  sThe    s tt\r \n1\r Foxstr1str1ngng' 47
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'MNhqThe Quick BrowTBrowMNhqmnrownisgmCVgn FoxJumpws Over The BrownLazy DogmCV' 77
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'Th!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow' 68
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'Ju   This is a sampleT stringunction\n\n   zTTBrownismbUmvrKpes' 61
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'\xc3\xa7' 1
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'TBrowMNhqmnrownisgmCVstrC1ng' 28
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'   This is a sample strinazysgunction\n\n   z' 43
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'aLLa' 4
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'Th!s 1s 4s str1str1ngng w1th 5ymb0ls !n 1tBrow' 46
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'BrownLazuey' 11
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'MNhqThe CQugicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV' 89
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'\nzTTBrownismbUmvrKpesBrMNhqThe\nTh!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow\n' 100
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'LaOverThissBBrownLaazyLazy  \t\t\tzy  ' 35
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'stCQuicJstrOveringumpsktoJutesttmps' 35
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'tstr1g' 6
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'Th!s 1s !4 str1str1ngnsg w1th 5ymb0ls !n 1t' 43
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'leOvMNhqThe CQuick Brown Fox oJumps Ovepr The BrownLazy DogmCVering' 67
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'CQuck' 5
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'aLaLBrowTBrowMNhqmnrownisgmCVgna' 32
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'thThT OaverThisBBrownLaazyLazye   t1t 1 The    iCVeLBrownLazazy' 63
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'BBrownLLazyLazy' 15
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'Th!s 1s w1This is a sample sstrintog ton test the functiont4 str1str1ngng w1th 5ymb0ls !n 1t' 92
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $' Th!s 1s 4 str1ng w1thn 5ymb0ls !n 1t Over The TTBrownisgmCV' 60
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'testtt' 6
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'aLLaa zz aaick' 14
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'DogmCrV' 7
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'hThT     testt1t 1 The    iMNhq1TMNMNhqThehe' 44
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'         The     ' 17
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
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
echo OK
