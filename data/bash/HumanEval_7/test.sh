source ./solution.sh

# check CASE SUBSTRING COUNT STRING... EXPECTED...
# COUNT is the number of STRING words; the words after them are the expected lines.
check() {
  local c=$1; shift
  local substring=$1 count=$2; shift 2
  local -a strings=("${@:1:count}")
  shift "$count"
  local want='' got
  if (( $# > 0 )); then
    printf -v want '%s\n' "$@"
  fi
  # The trailing "x" keeps the final newlines of the output.
  got=$(filter_by_substring "$substring" "${strings[@]}"; printf 'x')
  got=${got%x}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'john' 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'xxx' 6 $'xxx' $'asd' $'xxy' $'john doe' $'xxxAAA' $'xxx' $'xxx' $'xxxAAA' $'xxx'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'xx' 6 $'xxx' $'asd' $'aaaxxy' $'john doe' $'xxxAAA' $'xxx' $'xxx' $'aaaxxy' $'xxxAAA' $'xxx'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'run' 4 $'grunt' $'trumpet' $'prune' $'gruesome' $'grunt' $'prune'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'a' 4 $'banana' $'apple' $'kiwi' $'peach' $'banana' $'apple' $'peach'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'py' 5 $'hello' $'world' $'python' $'numpy' $'pandas' $'python' $'numpy'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'' 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'bc' 5 $'abc' $'bcd' $'cbd' $'dbc' $'cda' $'abc' $'bcd' $'dbc'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'cd' 7 $'a' $'ab' $'abc' $'abcd' $'abcde' $'bcde' $'cde' $'abcd' $'abcde' $'bcde' $'cde'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'12' 4 $'123' $'456' $'789' $'101112' $'123' $'101112'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'e' 5 $'cat' $'dog' $'elephant' $'rhinoceros' $'seagull' $'elephant' $'rhinoceros' $'seagull'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'ili' 3 $'supercalifragilisticexpialidocious' $'antidisestablishmentarianism' $'floccinaucinihilipilification' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'s' 4 $'moon' $'stars' $'sun' $'planets' $'stars' $'sun' $'planets'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'s' 5 $'earth' $'mars' $'jupiter' $'saturn' $'uranus' $'mars' $'saturn' $'uranus'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'py' 6 $'hello' $'world' $'python' $'numpy' $'pandas' $'numpy' $'python' $'numpy' $'numpy'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'ili' 4 $'supercalifragilisticexpialidocious' $'antidisestablishmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'antidisestablishmentarianismpy' 5 $'hello' $'world' $'python' $'numpy' $'pandas'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'ili12' 4 $'supercalifragilisticexpialidocious' $'antidisestablishmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'ili' 5 $'supercalifragilisticexpialidocious' $'antidisesshmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'ili' 3 $'supercalifragilisticexpialidocious' $'sun' $'floccinaucinihilipilificatioearthn' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilificatioearthn'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'122' 4 $'123' $'456' $'789' $'101112'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'ili' 3 $'supercalifragilisticexpialidocious' $'antidisestablishementarianism' $'floccinaucinihilipilification' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'bc' 6 $'abc' $'bcd' $'cbd' $'dbc' $'cda' $'cfloccinaucinihilipilificatilinionda' $'abc' $'bcd' $'dbc'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'numpuranusys' 5 $'earth' $'mars' $'jupiter' $'saturn' $'uranus'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'ili' 4 $'supercalifragilisticexpialidocious' $'antidisestablishementarianism' $'floccinaucinihilipilification' $'supercalifragilisticexpialidocious' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification' $'supercalifragilisticexpialidocious'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'antidisestablishmentariasaturnnismpy' 5 $'hello' $'world' $'python' $'numpy' $'pandas'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'ili' 6 $'supercalifragilisticexpialidocious' $'antidisesshmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion' $'floccinaucinihilipilifi101112cation' $'supercalifragilisticexpialidocious' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion' $'floccinaucinihilipilifi101112cation'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'floccinaucinihilipilificatioearthn' 4 $'supercalifragilisticexpialidocious' $'antidisestablishmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'antidisestablishmentariasaturnnismpy' 5 $'hello' $'world' $'python' $'numpy' $'s'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'antidisestablishmentarianismpy' 4 $'hello' $'world' $'python' $'numpy'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'ili' 4 $'antidisesshmentarianism' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion' $'floccinaucinihilipilification' $'floccinaucinihilipilificatnion' $'floccinaucinihilipilificatilinion'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'antidisestablishmentarianismpy' 6 $'hello' $'world' $'python' $'numpy' $'pandas' $'numpy'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'bbc' 7 $'abc' $'bcd' $'cbd' $'dbc' $'cda' $'cfloccinaucinihilipilificatilinionda' $'dcbd'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'bbc' 8 $'abc' $'bcd' $'cbd' $'dbc' $'cda' $'cfloccinaucinihilipilificatilinionda' $'dcbd' $'cfloaccinaucinihilipilificatilinionda'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'12' 5 $'123' $'456' $'789' $'101112' $'456' $'123' $'101112'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'an' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'San Francisco'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'ox' 4 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'fish' 4 $'The cat in the hat' $'Green eggs and ham' $'One fish two fish' $'Red fish blue fish' $'One fish two fish' $'Red fish blue fish'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'he' 7 $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'Star Wars' $'Inception' $'Forrest Gump' $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'equal.' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'' 1 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'(d)' 5 $'abc(d)e' $'ba%cd' $'cde' $'array' $'12345' $'abc(d)e'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'tr' 4 $'wsrefgtrh' $'zxyvtru' $'asxwaqzx' $'kjbncxz' $'wsrefgtrh' $'zxyvtru'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $' ' 7 $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump' $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $' ' 8 $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump' $' Inception     ' $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump' $' Inception     '
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'an' 8 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington' $'San Francisco'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'York' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'oConstitutionx' 4 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'created' 3 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'creeated' 2 $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'universally' 1 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'creataed' 3 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'equal.' 6 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'ordain' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'universally' 2 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'nan' 7 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'nan' 6 $'Washington' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'nation,' 8 $'Washington' $'The cat in the hat' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'nabc(d)e' 7 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'universally' 1 $'abcdeits'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'equ' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'upromoteniversally' 2 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'ffis' 4 $'The cat in the hat' $'Green eggs and ham' $'One fish two fish' $'Red fish blue fish'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'nabc(d)e' 6 $'Washington' $'New York City' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'universally' 3 $'abcdefg' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'oConstituti' 4 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'nation,' 8 $'Washington' $'New York Ciity' $'The cat in the hat' $'New York City' $'Boston' $'Los Angeles' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'created' 5 $'Pack my box with five dozen liqugor jugs' $'The quick brown fox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'want' 7 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'ox' 5 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Pack my box with five dozen lisevenquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Pack my box with five dozen lisevenquor jugs'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'oConstitutionx' 4 $'The q uick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'oConstitutionx' 5 $'The quick brown fox jumps over the lazy dog' $'San Francisco' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' 0
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'ox' 5 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Pack my box with five dozen lisevenquor jugs' $'forth' $'Jackdaws love my big sphinx of quartz' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Pack my box with five dozen lisevenquor jugs'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'nabc(d)e' 6 $'Washington' $'New York City' $'Los Angeles' $'San Francisco' $'zebras' $'Washington'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'eaqual.' 6 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'universally' 0
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'want' 8 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington' $'Miami'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'New York Citywant' 7 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'Star' 0
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'he' 7 $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'Star Wars' $'Inception' $'universally' $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'nation,' 8 $'Washington' $'cRedemptionread' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'universally' 6 $'abcgdefg' $'aasxwaqzxbcdefg' $'want' $'abcdefg' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'New York Citywan' 7 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'nabc(d)e' 7 $'Washington' $'New York City' $'nWashington' $'Los Angeles' $'San Francisco' $'zebras' $'Washington'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'fortune,' 1 $'abcdeits'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'York' 8 $'B"Weoston' $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'box' 6 $'abcgdefg' $'aasxwaqzxbcdefg' $'want' $'abcdefg' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'universally' 3 $'peoplbige' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'for' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'createdd' 6 $'Pack my box with five dozen liqugor jugs' $'The quick brown fkjbncxzox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'Citywan' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'nation' 7 $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'York' 8 $'Washington' $'DC' $'New York City' $'ton' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'tthese' 3 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'oConstitStar Warsutionx' 5 $'The quick brown fox jumps over the lazy dog' $'San Francisco' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'nab(((The Dark Knightdthese)cc(d)e' 6 $'Washington' $'New York City' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'nabc(d)e' 7 $'Washington' $'New York City' $'San Francisco' $'Miami' $'New York Cicreateddty' $'Washington' $'New York Cicreateddty'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'nabc(d)e' 8 $'Washington' $'MMiami' $'New York City' $'San Francisco' $'Miami' $'New York Cicreateddty' $'Washington' $'New York Cicreateddty'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'universally' 2 $'an' $'abcdeits'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $' l.' 7 $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'City' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States oef America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'(((The Dark Knightdtmeaninghese)' 1 $'th'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'univerhavely' 3 $'abcdefg' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'Star Wars' 6 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'RRed fish blue fish' 5 $'daft' $'UEZ' $'(((The Dark Knightdthese)' $'of' $'New York Ciitypcerfefct'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'The quick b over the lazy dog' 5 $'Pack my box with five dozen liqugor jugs' $'The quick brown fkjbncxzox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'oxx' 5 $'The quick brown fox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz' $'The quick brown fox jumps ove  zy dog'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'ordain' 6 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.' $'To be or not to be, that is the question.' $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'daft' 8 $'Washington' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington' $'Miami'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'created' 5 $'Pack my box with five dozen liqugor jugs' $'The quick brown fox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Redemption'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'nann' 6 $'Washington' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'Washington'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'createt' 4 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz' $'Pack my box with five dozen liquor jugs'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'nabc)e' 8 $'Washington' $'MMiami' $'New York City' $'San Francisco' $'Miami' $'New York Cicreateddty' $'Washington' $'New York Cicreateddty'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'he' 6 $'The Shawshank Redemption' $'The Godfather' $'The Lord of the Rings' $'Star Wars' $'Inception' $'Forrest Gump' $'The Shawshank Redemption' $'The Godfather' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'quiickox' 5 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Pack my box with five dozen lisevenquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'propmtr' 3 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'oConstittutionx' 5 $'The quick brown fox jumps over tPacFour score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are crzyeated equal.he lazy dog' $'San Francisco' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'oxxNew York Citywan' 5 $'Thee quick brown fox jumps ove  zy dog' $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'Jackdaws love my big sphinx of quartz' $'The quick brown fox jumps ove  zy dog'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'abc' 0
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'substring' 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'substring' 3 $'' $'' $''
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'substring' 3 $'substring' $'substring' $'substring' $'substring' $'substring' $'substring'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'substring' 4 $'string' $'bingo' $'frost' $'parka'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'' 3 $'' $'' $'' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'' 4 $'' $'a' $'' $'b' $'' $'a' $'' $'b'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'' 1 $'' $''
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'a' 4 $'abc' $'bcd' $'cde' $'def' $'abc'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'he' 6 $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'Star Wars' $'posterity,' $'Forrest Gump' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'form' 1 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'Green' 0
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'tranquility,ox' 4 $'The quick brown fox jumps over the lazy dog' $'Pack my box with five dozen liquor jugs' $'How vexingly quick daft zebras jump' $'Jackdaws love my big sphinx of quartz'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'fom' 1 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'liberty' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'h' 7 $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'union,' $'posterity,' $'Forrest Gump' $'union,' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'m' 2 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'fom' 2 $'fom' $'abcdefg' $'fom'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'eqal.' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'form' 1 $'abcdbefg'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'fom' 3 $'abbcdefg' $'fom' $'abcdefg' $'fom'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'he' 6 $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'Star Wars' $'Inception' $'Forrest Gump' $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'libertequal.y' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'Angeles' 7 $'The Shawshank Redemption' $' The Godfather ' $'The Dark Knight' $'  The Lord of the Rings   ' $'   Star Wars' $' Inception     ' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'an' 8 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City' $'San Francisco'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'h' 6 $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'Star Wars' $'posterity,' $'Forrest Gump' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'libertequal.y' 6 $'Washington' $'DC' $'New York City' $'Boston' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'fofm' 1 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'aan' 8 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'hhe' 6 $'The Shawshank Redemption' $'The Godfather' $'The Dark Knight' $'Star Wars' $'Inception' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'fom' 4 $'abbcdefg' $'fom' $'abcdefg' $'abbcdefg' $'fom'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'To be or not to be, that is the question.' 2 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'h' 8 $'The Godfatosacknowlledged,phinxxher' $'The Dark Knight' $'The Lord of the Rings' $'union,' $'tranquility,oxunion,' $'posterity,' $'Forrest Gump' $'union,' $'The Godfatosacknowlledged,phinxxher' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'fom' 3 $'osafortune,cknowlledged,p' $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'he' 7 $'The Shawshank Redemption' $'The Godfather' $'justice,The Dark Knight' $'The Lord of the Rings' $'and' $'Inception' $'Forrest Gump' $'The Shawshank Redemption' $'The Godfather' $'justice,The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'dozen' 5 $'abc(d)e' $'ba%cd' $'cde' $'array' $'12345'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'h' 8 $'The Godfather' $'The Dark Knight' $'DCt' $'The Lord of the Rings' $'union,' $'posterity,' $'Forrest Gump' $'union,' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'fom' 2 $'osafortune,cknowlledged,p' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'tr' 5 $'wsrefgtrh' $'zxyvtru' $'asxwaqzx' $'zxyvtConstitutionru' $'kjbncxz' $'wsrefgtrh' $'zxyvtru'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'Green' 7 $'kQEHdzw' $'for' $'asxwaqzx' $'  The Lord of the Rings   ' $'Mi' $'its' $'kZWuN'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'Saabc(d)en' 6 $'abc(d)e' $'ba%cd' $'cde' $'array' $'12345' $'12345'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'doquartuzzen' 5 $'abc(d)e' $'ba%cd' $'cde' $'array' $'dog'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'hhate' 7 $'The Shawshank Redemption' $'The Godfather' $'justice,The Dark Knight' $'The Lord of the Rings' $'and' $'Inception' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'an' 8 $'Washinestablishon' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City' $'San Francisco'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'rtr' 1 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'h' 6 $'The Dark Knight' $'The Lord of the Rings' $'union,' $'posterity,' $'Forrest Gump' $'union,' $'The Dark Knight' $'The Lord of the Rings'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'ourselvesh' 8 $'The Godfatosacknowlledged,phinxxher' $'The Dark Knight' $'The Lord of the Rings' $'union,' $'tranquility,oxunion,' $'posterity,' $'Forrest Gump' $'union,'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'aan' 8 $'Washinestablishon' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'New York City'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'eqal.osacknsowlledged,phinxx' 5 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'an' 9 $'Washinestablishon' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'DCC' $'New York City' $'San Francisco'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'fom' 2 $'fI have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."om' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'eqal.' 4 $'We the people of the United States of America, in order to form a more perfect union, establish justice, insure domestic tranquility, provide for the common defense, promote the general welfare, and secure the blessings of liberty to ourselves and our posterity, do ordain and establish this Constitution for the United States of America.' $'To be or not to be, that is the question.' $'I have a dream that one day this nation will rise up and live out the true meaning of its creed: "We hold these truths to be self-evident, that all men are created equal."' $'Four score and seven years ago our fathers brought forth on this continent, a new nation, conceived in Liberty, and dedicated to the proposition that all men are created equal.'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'nan' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'Guoxxplibertequal.yan' 9 $'Washinestablishon' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami' $'DCC' $'New York City'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'form' 0
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'tranquility,oxunion,doquartuzzen' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'liberty' 7 $'Washington' $'DC' $'New York CitYy' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'To be or not to be,  that is the question.' 2 $'abcdefg' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'h' 7 $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'union,' $'pyeathesersrity,' $'Forrest Gump' $'union,' $'The Godfather' $'The Dark Knight' $'The Lord of the Rings' $'pyeathesersrity,'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'hhatethThe' 7 $'The Shawshank Redemption' $'The Godfather' $'justice,The Dark Knight' $'The Lord of the Rings' $'and' $'Inception' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'hhatetmyhThe' 8 $'The Shawshank Redemption' $'To be or not to be, that is the quesetion. Godfather' $'The Godfather' $'justice,The Dark Knight' $'The Lord of the Rings' $'and' $'Inception' $'Forrest Gump'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'fom' 4 $'osafortune,cknowlledged,p' $'abcdefg' $'orm' $'abcdefg'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'tranquility,oxunion,doquartuzLoszen' 7 $'Washington' $'DC' $'New York City' $'Boston' $'Los Angeles' $'San Francisco' $'Miami'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
