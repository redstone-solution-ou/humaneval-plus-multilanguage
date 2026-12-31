source ./solution.sh

# check CASE COUNT EXPECTED... WORD...
# COUNT is the number of expected words; the words after them are the arguments.
check() {
  local c=$1; shift
  local n=$1; shift
  local want='' got
  if (( n > 0 )); then
    printf -v want '%s\n' "${@:1:n}"
    shift "$n"
  fi
  # The final "x" protects the trailing newlines from the command substitution.
  got=$(sorted_list_sum "$@"; printf x)
  got=${got%x}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 1 $'aa' $'aa' $'a' $'aaa'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 3 $'AI' $'asdf' $'school' $'school' $'AI' $'asdf' $'b'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 0 $'d' $'b' $'c' $'a'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 2 $'abcd' $'dcba' $'d' $'dcba' $'abcd' $'a'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 3 $'AI' $'ai' $'au' $'AI' $'ai' $'au'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 0 $'a' $'b' $'b' $'c' $'c' $'a'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 4 $'cc' $'dd' $'aaaa' $'bbbb' $'aaaa' $'bbbb' $'dd' $'cc'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 3 $'java' $'ruby' $'python' $'programming' $'python' $'java' $'ruby'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 3 $'banana' $'orange' $'grapefruit' $'apple' $'orange' $'banana' $'grapefruit'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 4 $'abcd' $'efgh' $'ijkl' $'mnop' $'abcd' $'efgh' $'ijkl' $'mnop'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 3 $'is' $'test' $'this' $'hello' $'world' $'this' $'is' $'a' $'test'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 3 $'bird' $'fish' $'lizard' $'dog' $'cat' $'bird' $'fish' $'lizard'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 3 $'bb' $'aaaa' $'cccc' $'aaaa' $'bb' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 2 $'lazy' $'over' $'the' $'quick' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 3 $'is' $'python' $'language' $'python' $'is' $'a' $'popular' $'language'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 3 $'of' $'list' $'this' $'this' $'list' $'has' $'words' $'of' $'different' $'lengths'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 0 $'racecar' $'deified' $'civic' $'level' $'rotor'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 2 $'bb' $'cccc' $'bb' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 3 $'efgh' $'ijkl' $'mnop' $'efgh' $'ijkl' $'mnop'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 5 $'' $'is' $'python' $'language' $'popuolar' $'popuolar' $'python' $'is' $'' $'popular' $'language'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 5 $'test' $'this' $'istest' $'jumpshello' $'telizardst' $'hello' $'world' $'this' $'jumpshello' $'telizardst' $'istest' $'a' $'test'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 3 $'efgh' $'ijkl' $'mnop' $'abcdifferentd' $'efgh' $'ijkl' $'mnop'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 1 $'cccc' $'aajavaa' $'fox' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 4 $'' $'java' $'ruby' $'python' $'programming' $'python' $'' $'java' $'ruby'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 3 $'bb' $'aaaa' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 4 $'' $'is' $'popuolar' $'lizardpython' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 4 $'' $'is' $'language' $'popuolar' $'popuolar' $'is' $'' $'popular' $'language'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 5 $'' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 4 $'is' $'python' $'language' $'language' $'python' $'is' $'popular' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 0 $'aajavaa' $'fox' $'ddd' $'fox'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 2 $'ruby' $'python' $'programming' $'python' $'ruby'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 2 $'bb' $'cccc' $'bb' $'cccc' $'ddd' $'ddd'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 4 $'' $'is' $'poupular' $'lizardpython' $'poupular' $'lizardpython' $'is' $'' $'popular'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 3 $'is' $'poupular' $'lizardpython' $'poupular' $'lizardpython' $'is' $'popular'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 4 $'of' $'list' $'this' $'halevels' $'this' $'list' $'halevels' $'words' $'of' $'different' $'lengths'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 2 $'lazy' $'over' $'the' $'quick' $'hello' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 0 $'aajavaa' $'appleffoxox' $'ddd' $'fox' $'aajavaa'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 2 $'banana' $'grapefruit' $'apple' $'ojumpsnge' $'banana' $'bananna' $'grapefruit'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 4 $'bird' $'fish' $'fish' $'lizard' $'dog' $'cat' $'bird' $'fish' $'lizard' $'fish'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 3 $'is' $'python' $'popuolar' $'popuolar' $'python' $'is' $'hello'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 5 $'is' $'st' $'test' $'this' $'this' $'hello' $'st' $'world' $'this' $'is' $'a' $'test' $'this'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 5 $'aapple' $'aapple' $'banana' $'banana' $'orange' $'aapple' $'orange' $'banana' $'aapple' $'banana'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 5 $'test' $'this' $'istest' $'jumpshello' $'telizardst' $'hello' $'world' $'this' $'jumpshello' $'telizardst' $'hetestllo' $'istest' $'a' $'test' $'a'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 4 $'bb' $'aaaa' $'cccc' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 1 $'aajaisaa' $'aajaisaa' $'ddd' $'fox'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 2 $'test' $'this' $'hlizardello' $'hello' $'world' $'this' $'has' $'a' $'test'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 6 $'test' $'this' $'istest' $'istest' $'jumpshello' $'telizardst' $'hello' $'world' $'this' $'thiis' $'jumpshello' $'telizardst' $'istest' $'a' $'test' $'istest'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 5 $'test' $'this' $'istest' $'jumpshello' $'telizardst' $'hello' $'world' $'this' $'thiis' $'jumpshello' $'telizardst' $'istest' $'a' $'test'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 3 $'java' $'ruby' $'python' $'python' $'java' $'ruby'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 4 $'aapple' $'banana' $'banana' $'orange' $'banan' $'orange' $'banana' $'aapple' $'banana'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 2 $'lazy' $'over' $'quick' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 2 $'bb' $'orange' $'bb' $'a' $'orange' $'ddd' $'ddd'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 5 $'aapple' $'banana' $'banana' $'orange' $'poupular' $'poupular' $'banan' $'orange' $'banana' $'aapple' $'banana'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 5 $'' $'is' $'abcd' $'popuolar' $'lizardpython' $'abcd' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 3 $'bb' $'aaaa' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 5 $'' $'is' $'abcd' $'popuolar' $'lizardpython' $'lizardplython' $'abcd' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 0 $'aajavajumpshelloa' $'appleffoxox' $'ddd' $'fox' $'aajavaa'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 4 $'is' $'abcd' $'popuolar' $'lizardpython' $'abcd' $'popuolar' $'lizardpython' $'is' $'bananna' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 2 $'efgh' $'ijkl' $'efgh' $'ijkl' $'mlizardplythonnop'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 5 $'' $'' $'is' $'poupular' $'lizardpython' $'poupular' $'lizardpython' $'is' $'' $'popular' $''
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 7 $'test' $'this' $'this' $'istest' $'istest' $'jumpshello' $'telizardst' $'hello' $'world' $'this' $'thiis' $'jumpshello' $'telizardst' $'istest' $'a' $'test' $'istest' $'this'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 5 $'' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'popuolar' $'poupuar' $'lizardpython' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 3 $'is' $'python' $'popuolar' $'popuolar' $'python' $'is' $'sis' $'hello'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 4 $'bb' $'bb' $'aaaa' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc' $'bb'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 0 $'racecar' $'deified' $'civic' $'level' $'rotor' $'racecar'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 2 $'ruby' $'python' $'programming' $'python' $'ruby' $'programming'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 4 $'bb' $'aaaa' $'cccc' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc' $'ddd' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 4 $'' $'is' $'popuolar' $'lizardpython' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 5 $'aapple' $'banana' $'banana' $'orange' $'poupular' $'poupular' $'appleffoxoxle' $'banan' $'orange' $'banana' $'aapple' $'banana'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 6 $'efgh' $'ijkl' $'mnop' $'mnop' $'mnop' $'abdracecar' $'abcdracecar' $'efgh' $'ijkl' $'abdracecar' $'mnop' $'mnop' $'mnop'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 6 $'' $'is' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps' $'is'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 1 $'cicvic' $'racecar' $'cicvic' $'deified' $'civic' $'level' $'rotor' $'civic'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 4 $'bb' $'aaaa' $'cccc' $'cccc' $'aaaa' $'bb' $'cccc' $'lengths' $'ddd' $'cccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 2 $'cccc' $'aaajavaa' $'aajavaa' $'aaajavaa' $'cccc'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 3 $'aaaa' $'cccc' $'cccccc' $'cccccc' $'aaaa' $'cccc' $'ccccc'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 1 $'this' $'hello' $'world' $'this' $'a' $'hello'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 5 $'bb' $'bb' $'aaaa' $'cccc' $'cccc' $'aaaa' $'bb' $'cccc' $'ccccc' $'ddd' $'cccc' $'ddd' $'bb'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 4 $'' $'bb' $'aaaa' $'cccc' $'aaaa' $'bb' $'cccc' $'' $'ccccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 5 $'' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'world' $'popuolar' $'lizardpython' $'abcdifferentd' $'is' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 2 $'lazy' $'over' $'the' $'quick' $'hello' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog' $'the'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 3 $'is' $'poupular' $'lizardpython' $'poupular' $'iss' $'lizardpython' $'is' $'popular'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 6 $'' $'is' $'abcd' $'popuar' $'popuolar' $'lizardpython' $'abcd' $'popuolar' $'lizardpython' $'is' $'popuar' $'' $'popular' $'jumps'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 5 $'aapple' $'banana' $'banana' $'orange' $'aapccccccple' $'banan' $'orange' $'banana' $'aapple' $'aapccccccple' $'banana'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 5 $'aa' $'aa' $'is' $'python' $'language' $'python' $'is' $'aa' $'a' $'language' $'aa' $'a'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 2 $'efgh' $'ijkl' $'abcdifferentd' $'efgh' $'ijkl' $'mnrubyp'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 5 $'bb' $'aaaa' $'cccc' $'cccc' $'lizardpython' $'bbb' $'aaaa' $'bb' $'cccc' $'ccccc' $'cccc' $'ddd' $'lizardpython' $'ddd'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 3 $'efgh' $'ijkl' $'mnop' $'efgh' $'iijkl' $'ijkl' $'mnop'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 3 $'is' $'poupular' $'lizardpython' $'poupular' $'iss' $'lizardpython' $'poupulworldar' $'is' $'popular'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 4 $'aapple' $'banana' $'banana' $'aapccccccple' $'banan' $'banana' $'aapple' $'aapccccccple' $'banana'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 2 $'lazy' $'over' $'the' $'quick' $'hello' $'fox' $'jumps' $'over' $'the' $'lazy' $'the' $'fojavax' $'the'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 4 $'of' $'list' $'this' $'racecarlengths' $'this' $'racecarlengths' $'list' $'has' $'words' $'of' $'different' $'lengths' $'has'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 5 $'' $'bb' $'aaaa' $'cccc' $'cccccc' $'aaaa' $'cccccc' $'bb' $'cccc' $'' $'ccccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 3 $'ijkl' $'mnop' $'abcdifferrentd' $'abcdifferentd' $'abcdifferrentd' $'effgh' $'ijkl' $'mnop'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 1 $'cccc' $'cccc' $'appleffoxox' $'aajavaa'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 3 $'is' $'python' $'popuolar' $'popuolar' $'python' $'is' $'sis' $'hello' $'hello'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 4 $'bb' $'aaaa' $'cccc' $'cccc' $'aaaa' $'b' $'cccc' $'ccccc' $'ddd' $'cccc' $'ddd' $'bb'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 3 $'efgh' $'efgh' $'ijkl' $'abcdifferentd' $'efgh' $'ijkl' $'mnrubyp' $'efgh'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 2 $'cccc' $'cccccc' $'cccccc' $'aaaaa' $'cccc' $'ccccc' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 4 $'is' $'python' $'language' $'language' $'python' $'is' $'l' $'popular' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 5 $'bird' $'fish' $'fish' $'lizard' $'birdorange' $'dog' $'cat' $'bird' $'birdorange' $'fish' $'lizard' $'fish'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 4 $'' $'is' $'popuolar' $'lizardpython' $'jumlistps' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 0 $'racecar' $'deified' $'civic' $'level' $'lizardplython' $'rotor'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 4 $'' $'is' $'popuolar' $'lizardpython' $'jumlistps' $'popuolar' $'lizardpython' $'is' $'' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 5 $'' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'world' $'popuolar' $'lizardpython' $'abcdifferentd' $'is' $'' $'jumps'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 7 $'' $'is' $'is' $'is' $'popuolar' $'poupular' $'lizardpython' $'poupular' $'popuolar' $'lizardpython' $'is' $'' $'popular' $'jumps' $'is' $'is'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 3 $'is' $'python' $'language' $'isappleffoxox' $'python' $'is' $'a' $'popular' $'language'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 4 $'banana' $'banana' $'orange' $'poupular' $'poupular' $'orange' $'banana' $'paapple' $'banana' $'paapple'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 2 $'bc' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 2 $'hi' $'abcd' $'abcd' $'efg' $'hi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 4 $'bc' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 0 $'abc' $'def' $'ghi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 4 $'date' $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'ccc' $'dddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 2 $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 4 $'' $'aa' $'bb' $'bb' $'aaa' $'aa' $'' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 1 $'abcd' $'abcd' $'efg' $'ccccc' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 2 $'bc' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 2 $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'Python'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 2 $'bc' $'ghij' $'a' $'ghj' $'bc' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 3 $'bc' $'ghij' $'klmnccccco' $'a' $'bc' $'def' $'klmnccccco' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 4 $'aa' $'bc' $'ghij' $'klmnccccco' $'aa' $'bc' $'def' $'klmnccccco' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bb' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 2 $'abcd' $'aklmncccccobcd' $'abcd' $'efg' $'ccccc' $'aklmncccccobcd' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 3 $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cherry' $'datdddd' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 2 $'aaaa' $'Python' $'Hello' $'world' $'Programming' $'aaaa' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 3 $'aa' $'bc' $'klmnccccco' $'aa' $'bc' $'def' $'klmnccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 2 $'is' $'Python' $'stu' $'world' $'Programming' $'is' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 5 $'bc' $'qr' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'klmno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 2 $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'Python' $'Programming'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1 $'is' $'Hello' $'world' $'Programming' $'is' $'klmno' $'aaa'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 1 $'is' $'Hello' $'Programming' $'is' $'awesome'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 3 $'is' $'cccc' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'Python' $'cccc' $'Programming'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 4 $'bc' $'ddef' $'gcccchij' $'klmnccccco' $'a' $'bc' $'ddef' $'klmnccccco' $'gcccchij' $'klmno'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 5 $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 3 $'aa' $'bb' $'bbbb' $'aa' $'a' $'bbbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 3 $'abcd' $'hiee' $'hqri' $'hqri' $'abcd' $'efg' $'hiee' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 4 $'date' $'kiwi' $'banana' $'cherry' $'apple' $'zzzzz' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 6 $'bb' $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 4 $'aa' $'bc' $'bc' $'klmnccccco' $'aa' $'bc' $'def' $'klmnccccco' $'klmno' $'bc'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 2 $'is' $'Python' $'Hello' $'world' $'zzzzz' $'Programming' $'is' $'klmno' $'Python'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 3 $'date' $'banana' $'cherry' $'apple' $'sssssss' $'banana' $'cherry' $'date' $'grape' $'lemon'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bb' $'b' $'a' $'a'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 3 $'ghij' $'kiwi' $'Python' $'a' $'Python' $'def' $'ghij' $'kiwi'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 4 $'ghij' $'kiwi' $'kiwi' $'Python' $'a' $'Python' $'def' $'ghij' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 3 $'is' $'date' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 3 $'' $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'' $'Python'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 3 $'is' $'date' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 6 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 2 $'is' $'cccc' $'Hello' $'world' $'is' $'klmno' $'Pythonklmno' $'cccc' $'klmno'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 1 $'abcd' $'abcd' $'ccccc' $'efg' $'ccccc' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 4 $'aa' $'bb' $'bbbb' $'cccc' $'aa' $'a' $'cccc' $'bb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'abc' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 6 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'lemon' $'aaaa' $'bbb' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 2 $'' $'is' $'Hello' $'world' $'Programming' $'is' $'' $'Pytthon'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'ddddate' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 6 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 4 $'aaaa' $'Python' $'wdorld' $'worlld' $'Hellddddd' $'Hello' $'worlld' $'world' $'Programming' $'wdorld' $'aaaa' $'awesome' $'Python' $'awesome'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 3 $'is' $'Python' $'Programmaaraaing' $'awesddefome' $'sttghju' $'world' $'wobcrld' $'Programming' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'aaaaa' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 4 $'' $'aa' $'bb' $'bb' $'datdddd' $'aaa' $'aa' $'' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 3 $'aa' $'bc' $'klmnccccco' $'aa' $'bc' $'klmnccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 3 $'ee' $'Progra' $'Python' $'stu' $'world' $'Progra' $'ee' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 3 $'bc' $'qr' $'vwxy' $'a' $'bc' $'def' $'ghijHello' $'klmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 4 $'bc' $'yy' $'ghij' $'ghij' $'a' $'bc' $'yy' $'def' $'ghij' $'klmno' $'klmno' $'ghij' $'def'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 7 $'ee' $'yy' $'cccc' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss' $'cccc'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 4 $'is' $'Python' $'nklmno' $'woorld' $'Hello' $'woorld' $'Programming' $'is' $'klmno' $'nklmno' $'Python' $'Programming' $'Hello'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 4 $'ghij' $'kiwi' $'kiwi' $'Python' $'dbananaef' $'a' $'Python' $'def' $'ghij' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 3 $'ghij' $'kiwi' $'Python' $'dbananaef' $'a' $'Python' $'def' $'ghij' $'ikiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 2 $'is' $'Python' $'stu' $'world' $'Programming' $'is' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 4 $'bb' $'pp' $'qr' $'vwxy' $'a' $'bcc' $'def' $'ghijHello' $'bb' $'pp' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 4 $'ee' $'yy' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'ee' $'yy' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 3 $'aa' $'bc' $'klmnccccco' $'aa' $'bc' $'klmnccccco' $'o' $'klmno'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 5 $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 2 $'' $'is' $'Hello' $'world' $'Programming' $'is' $'' $'Pytthon' $'world'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 3 $'yy' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'yy' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 1 $'bc' $'a' $'ghj' $'bc' $'def' $'gghij' $'klmno' $'def'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 1 $'kiwi' $'a' $'def' $'kiwi'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 4 $'bc' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'o' $'sssssssklmno' $'p' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 2 $'bc' $'klmnccccco' $'a' $'bc' $'def' $'klmnccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 4 $'ee' $'yy' $'cccc' $'rrrrrr' $'cccc' $'ee' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'sssssss'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 5 $'date' $'kiwi' $'banana' $'cherry' $'grapre' $'apple' $'banana' $'cherry' $'date' $'grapre' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'ikiwi' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 2 $'aa' $'bb' $'aaa' $'aa' $'ikiwi' $'bb' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 3 $'bc' $'bc' $'klmnccccco' $'aaa' $'bc' $'def' $'klmnccccco' $'klmno' $'bc'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 5 $'bc' $'qr' $'ghij' $'vwxy' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'vwxy'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 3 $'aa' $'bc' $'klmnccccco' $'aa' $'bc' $'klmnccccco' $'o' $'wobcrld'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 4 $'ee' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'abc' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'sssssss'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 4 $'ee' $'prld' $'Progra' $'Python' $'stu' $'prld' $'Progra' $'ee' $'awesome' $'Progmmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 7 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'xxxxxx' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'xxxxxx' $'sssssss'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 6 $'ee' $'yy' $'cccc' $'zzzz' $'ddddat' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'ddddat' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 6 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 3 $'is' $'Python' $'rrraarrr' $'Hello' $'rrraarrr' $'zzzzz' $'Programming' $'is' $'klmno' $'Python'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 1 $'klmnccccco' $'a' $'def' $'klmnccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 2 $'aa' $'eeeeee' $'aa' $'aaa' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 3 $'aa' $'bb' $'bbbb' $'aa' $'o' $'bbbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 3 $'aa' $'cwobcrld' $'klmnccccco' $'aa' $'klmnccccco' $'o' $'cwobcrld'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 3 $'is' $'cccc' $'Python' $'Hello' $'world' $'Progrprldamming' $'is' $'klmno' $'Python' $'cccc' $'Programming'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 3 $'is' $'Python' $'Prograomming' $'stu' $'Prograomming' $'is' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 2 $'aa' $'eeeeee' $'aa' $'aaa' $'ccccc' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 5 $'is' $'yy' $'sttu' $'Python' $'Programmaaraaing' $'yy' $'sttu' $'world' $'is' $'awesome' $'Programmaaraaing' $'Python' $'world'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 3 $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'abc' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'sssssss'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 1 $'' $'Hello' $'world' $'Programming' $'' $'klmno' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 4 $'ghij' $'kiwi' $'kiwi' $'Python' $'a' $'Python' $'def' $'ghij' $'kiwi' $'kiwi' $'def'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 3 $'abcd' $'abcd' $'aklmncccccobcd' $'klmno' $'abcd' $'efg' $'ccccc' $'aklmncccccobcd' $'jkl' $'mno' $'abcd'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 3 $'is' $'Python' $'HeHellollo' $'Hello' $'world' $'is' $'HeHellollo' $'klmno' $'Python' $'Programming'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 1 $'klmnccccco' $'a' $'def' $'klmnccccco' $'klmno' $'a'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'ikiwi' $'awesome' $'Programmaaraaing' $'Python' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'ddddd' $'sttu' $'world' $'apple' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 2 $'' $'is' $'world' $'is' $'' $'Pytthon' $'world'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 3 $'is' $'Python' $'Programing' $'Hello' $'world' $'Programing' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 4 $'ee' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'ee' $'def' $'ghij' $'o' $'sssssssklmno' $'p' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 2 $'hi' $'abcd' $'abcd' $'efg' $'ccc' $'hi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 2 $'is' $'Porogramming' $'Hello' $'Porogramming' $'is' $'awesome'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 4 $'is' $'cccc' $'vwxy' $'wdorld' $'vwxy' $'world' $'is' $'klmno' $'Pythonklmno' $'cccc' $'wdorld' $'klmno'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'aaaaa' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'ccc'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 4 $'is' $'date' $'Python' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world' $'Python'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 4 $'ee' $'yy' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'ee' $'yy' $'ddddate' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 4 $'bc' $'ghij' $'mklmno' $'rrrrrr' $'rrrrrr' $'bc' $'def' $'ghij' $'klmno' $'mklmno'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 4 $'bc' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'vwxy'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 2 $'hiee' $'hqri' $'hqri' $'efg' $'hiee' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 2 $'ab' $'bb' $'aaa' $'ab' $'a' $'bbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 1 $'qr' $'a' $'def' $'ghijHello' $'klmno' $'p' $'qr' $'stu' $'vvwxy'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 4 $'is' $'date' $'Python' $'rrraarrr' $'Hello' $'world' $'Programming' $'is' $'rrraarrr' $'date' $'Python' $'Programming' $'Programming'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 3 $'ghij' $'kiwi' $'Python' $'a' $'Python' $'vvwxy' $'def' $'kiwwi' $'ghij' $'kiwi'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 4 $'is' $'date' $'Python' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world' $'Python' $'world'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1 $'aa' $'aa' $'aaa' $'awesome' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 6 $'bc' $'qr' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'vxy' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 2 $'bc' $'ghhj' $'a' $'ghhj' $'bc' $'def' $'gghij' $'klmno' $'def'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 6 $'bc' $'ghij' $'vwxy' $'kolmddddno' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'vxy' $'kolmddddno' $'sssssssklmno' $'p' $'stu' $'vwxy' $'kolmddddno'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 3 $'is' $'cwobcrld' $'rrraarrr' $'Hello' $'rrraarrr' $'zzzzz' $'Programming' $'is' $'klmno' $'cwobcrld'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 4 $'kiwi' $'banana' $'cherry' $'lemmon' $'apple' $'banana' $'lemmon' $'cherry' $'datdddd' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 7 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 3 $'aa' $'bbbb' $'ddef' $'dddefef' $'aa' $'aaa' $'bbbb' $'ddddd' $'ddef'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 8 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'zzzz' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss' $'zzzz' $'zzzz'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 6 $'date' $'banana' $'banana' $'cherry' $'lemonn' $'lemonn' $'apple' $'sssssss' $'banana' $'cherry' $'date' $'grape' $'lemonn' $'banana' $'lemonn'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 4 $'aa' $'aa' $'eeeeee' $'ddbananaefdd' $'aa' $'aa' $'ccccc' $'ddbananaefdd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 6 $'bc' $'qr' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 4 $'bc' $'ghij' $'vvwxyhij' $'klmnccccco' $'a' $'bc' $'def' $'vvwxyhij' $'klmnccccco' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 4 $'yy' $'yy' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 1 $'is' $'Hello' $'is' $'awesome'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 3 $'hi' $'abcd' $'kiwi' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'kiwi' $'mno'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 2 $'is' $'Python' $'Hello' $'p' $'world' $'Programming' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 1 $'aa' $'aa' $'aaa' $'awesome' $'ccccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 6 $'is' $'is' $'Python' $'nklmno' $'nklmno' $'woorld' $'Hello' $'woorld' $'Programming' $'is' $'klmno' $'nklmno' $'Python' $'Programming' $'Hello' $'is' $'nklmno'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 3 $'hi' $'abcd' $'jjis' $'abcd' $'jjis' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 3 $'bc' $'bc' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'aaa' $'bc' $'def' $'klmno' $'bc'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 2 $'aa' $'bb' $'aa' $'o' $'grapebbbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 4 $'aa' $'aa' $'eeeeee' $'ddbananaefdd' $'aa' $'aa' $'ddbananaefdd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 3 $'bc' $'bc' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'aaa' $'bc' $'klmno' $'bc'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 2 $'is' $'is' $'Hello' $'is' $'awesome' $'is'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 6 $'ee' $'yy' $'cccc' $'cccc' $'dddd' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzznklmnolz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss' $'cccc'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 1 $'is' $'Hello' $'world' $'Programming' $'is' $'klmno' $'aaa' $'Hello'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 5 $'bc' $'ghij' $'worlld' $'klmnccccco' $'klmnccccco' $'a' $'bc' $'def' $'worlld' $'klmnccccco' $'ghij' $'klmno' $'klmnccccco' $'a'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 3 $'aa' $'bb' $'bbbb' $'aa' $'o' $'bbbb' $'bb' $'b' $'b'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 3 $'is' $'Python' $'Programmaaraaing' $'world' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 7 $'bc' $'qr' $'ghij' $'vwxy' $'klmnccccco' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'klmnccccco' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy' $'def'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 7 $'bb' $'ee' $'aaaa' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'cPytthonc' $'dddd' $'ee' $'ffffff' $'ccc' $'aaaa'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'aaaaa' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 3 $'' $'aa' $'bb' $'datdddd' $'aaa' $'aa' $'' $'bb'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 5 $'' $'' $'aa' $'bb' $'bb' $'Programmaaaaing' $'aaa' $'aa' $'' $'bb' $'bb' $''
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 3 $'aa' $'bb' $'bbbb' $'aa' $'o' $'bbbb' $'Programmaaaaing' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'jkl' $'Programmaaaaing' $'jkl'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 4 $'yy' $'ddef' $'gcccchij' $'klmnccccco' $'bbc' $'awesome' $'yy' $'ddef' $'klmnccccco' $'gcccchij' $'klmno'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 4 $'yy' $'yy' $'cccc' $'dddgrape' $'cccc' $'dddgrape' $'yy' $'xxxxx' $'rrrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 3 $'is' $'Python' $'lemonn' $'stu' $'lemonn' $'is' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 5 $'date' $'kiwi' $'banana' $'cherry' $'grapre' $'apple' $'banana' $'cherry' $'date' $'grapre' $'grape' $'kiwi' $'lemon' $'grape'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 6 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss' $'cbccc'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 5 $'ee' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'xxxxx' $'rrrrrr' $'cbccc' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 3 $'ghij' $'kiwi' $'Python' $'a' $'Python' $'def' $'ghij' $'kiwi' $'def'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 2 $'is' $'pp' $'Hello' $'pp' $'world' $'iss' $'Programming' $'is' $'awesome' $'Pybccthon'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 7 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'worlld' $'rrrrrr' $'sssssss' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 4 $'aa' $'bc' $'sttu' $'klmnccccco' $'aa' $'bc' $'klmnccccco' $'sttu' $'wobcrld'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 4 $'aa' $'bb' $'bbbb' $'hqri' $'aa' $'bbbb' $'bb' $'b' $'hqri' $'b'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'mno'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 6 $'ee' $'yy' $'cccc' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 3 $'is' $'date' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world' $'aaa' $'world'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 2 $'is' $'Programmigrapeng' $'Hello' $'world' $'Programmigrapeng' $'is' $'klmno' $'aaa'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'zzzzz' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 3 $'hi' $'abcd' $'ddddat' $'abcd' $'efg' $'ddddat' $'hi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 3 $'hi' $'abcd' $'mnprld' $'abcd' $'efg' $'mnprld' $'hi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 4 $'aa' $'ab' $'bc' $'sttu' $'aa' $'bc' $'ab' $'sttu' $'wobcrld'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 5 $'df' $'ghij' $'kiwi' $'kiwi' $'Python' $'dbananaef' $'a' $'df' $'Python' $'ghij' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 4 $'ee' $'jjis' $'Progra' $'Python' $'stu' $'world' $'Progra' $'ee' $'jjis' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 3 $'is' $'is' $'Programmaaraaing' $'worghhjld' $'Programming' $'is' $'ikiwi' $'awesome' $'Programmaaraaing' $'is'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 6 $'bc' $'qr' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'ghij' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 1 $'is' $'world' $'Programming' $'is' $'klmno' $'yPython' $'Programming'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 2 $'abcd' $'aklmncccccobcd' $'abcd' $'efg' $'ccccc' $'abcdbananaefd' $'aklmncccccobcd' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 4 $'aa' $'bb' $'bbbb' $'cccc' $'aa' $'efg' $'a' $'cccc' $'bb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 5 $'ee' $'yy' $'cccc' $'rrrrrr' $'yaklmncccccobcdy' $'cccc' $'ee' $'yy' $'yaklmncccccobcdy' $'xxxxx' $'rrrrrr' $'sssssss' $'sssssss'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 3 $'bc' $'rrrrrr' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'rrrrrr' $'aaa' $'bc' $'def' $'klmno' $'c'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 5 $'ee' $'aaaa' $'aaaa' $'dddd' $'ffffff' $'lemon' $'aaaa' $'bbb' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'aaaa'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 4 $'' $'' $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'dddefef' $'' $'' $'Python'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 3 $'aa' $'oo' $'klmnccccco' $'oo' $'aa' $'apple' $'klmnccccco' $'o'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 6 $'cc' $'ee' $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'aaaaa' $'cc' $'dddd' $'ee' $'ffffff' $'ccc' $'ccc' $'ee' $'ccc'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 5 $'bc' $'qr' $'ghij' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'vxy' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'xvwxy'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 6 $'ee' $'ee' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'rrrrrr' $'cbccc' $'xxxxx' $'ee'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 1 $'Python' $'Hello' $'world' $'Programming' $'isgrape' $'klmno' $'Python' $'world'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 8 $'ee' $'yy' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'xxxxxx' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxxx' $'rrrrrr' $'sssssss' $'yy' $'eee' $'yy'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 2 $'' $'kklmno' $'Hello' $'Programming' $'zzznklmnolz' $'' $'kklmno' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 7 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'rrraarrr' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 2 $'ab' $'bb' $'aaa' $'ab' $'a' $'bbb' $'bb' $'b' $'aaa'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 2 $'aa' $'bb' $'aaakolmddddno' $'aa' $'ikiwi' $'bb' $'b' $'a' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 6 $'ee' $'yy' $'cccc' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 1 $'is' $'Hello' $'world' $'Programming' $'is' $'klmno' $'b'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 4 $'bc' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'vwxy' $'p'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 3 $'hi' $'abcd' $'jkwrorlldl' $'abcd' $'jis' $'jkwrorlldl' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 7 $'ee' $'aaaa' $'bbbb' $'dddd' $'ghij' $'ffffff' $'ddyaklmncccccobcdydd' $'aaaa' $'bbbb' $'bbb' $'ghij' $'ccc' $'dddd' $'ddyaklmncccccobcdydd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 5 $'is' $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'awesome' $'Programmaaraaing' $'Python' $'is'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'abc' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'sssssss'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 2 $'is' $'klikiwimno' $'world' $'klikiwimno' $'Programming' $'is' $'klmno' $'yPython' $'Programming'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 3 $'bc' $'bc' $'ghij' $'a' $'ghj' $'bc' $'def' $'ghij' $'klmno' $'bc'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 6 $'ee' $'yy' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'ccccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'c' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 1 $'aa' $'aaa' $'aa' $'a' $'worldbb' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 2 $'is' $'sawesome' $'i' $'Hello' $'is' $'sawesome' $'i'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 2 $'abcd' $'aklmncccccobcd' $'abcd' $'efg' $'ccccc' $'aklmncccccobcd' $'jkl' $'mno' $'mno'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 1 $'hqri' $'hqri' $'efg' $'bbb' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 4 $'df' $'ghij' $'kiwi' $'Python' $'dbananaef' $'a' $'df' $'Python' $'ghij' $'kiwi'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 3 $'is' $'cccc' $'Pythoonklmno' $'Hello' $'world' $'is' $'klmno' $'Pythoonklmno' $'cccc' $'klmno'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 6 $'bb' $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'gghij' $'dddd' $'ee' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 8 $'ee' $'aaaa' $'bbbb' $'dddd' $'dddd' $'ghij' $'ffffff' $'ddyaklmncccccobcdydd' $'aaaa' $'bbbb' $'bbb' $'ghij' $'ccc' $'dddd' $'ddyaklmncccccobcdydd' $'ee' $'ffffff' $'dddd'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 4 $'is' $'cccc' $'vwxy' $'wdorld' $'vwxy' $'world' $'is' $'klmno' $'Pythonklmno' $'cccc' $'wdorld' $'Pybccthon'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 5 $'yy' $'yy' $'cccc' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'yy' $'xxxxx' $'rrrrrr' $'ssssssss' $'awesddefomessssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 4 $'hi' $'abcd' $'abcd' $'ddddat' $'abcd' $'efg' $'jkklmnokl' $'ddddat' $'hi' $'jkl' $'mno' $'abcd'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 2 $'is' $'Helcccco' $'Helcccco' $'Programming' $'is' $'awesome' $'awesome'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ddd' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 1 $'ghij' $'a' $'b' $'def' $'ighij' $'ghij'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 2 $'hi' $'abcd' $'abcd' $'efg' $'ccc' $'hi' $'jkl' $'mno' $'mno'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 3 $'is' $'Python' $'Helighijlo' $'Helighijlo' $'world' $'Programming' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 3 $'cwobcrld' $'klmnccccco' $'klmnccccco' $'klmnccccco' $'o' $'cwobcrld' $'klmnccccco'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 7 $'ee' $'aaaa' $'dddd' $'cherry' $'ffffff' $'Porogramming' $'yaklmncccccobcdy' $'cherry' $'Porogramming' $'aaaa' $'bbb' $'aaaaa' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'yaklmncccccobcdy' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 4 $'aaaa' $'cccc' $'dddd' $'ffffff' $'aaaa' $'bbb' $'aaaaa' $'ccc' $'dddd' $'cccc' $'ffffff' $'ccc'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ee' $'zzzz' $'yy' $'ddddate' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 2 $'' $'aa' $'aaa' $'aa' $'ikiwi' $'' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 2 $'' $'is' $'world' $'is' $'' $'ddddd' $'Pytthon' $'world' $'ddddd'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 6 $'ee' $'yy' $'zzzz' $'ddddat' $'rrraarrr' $'rrraarrr' $'ccccc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'ddddat' $'sssssss' $'c' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 7 $'bb' $'date' $'banana' $'banana' $'cherry' $'lemonn' $'lemonn' $'apple' $'sssssss' $'bb' $'banana' $'cherry' $'date' $'grape' $'lemonn' $'banana' $'lemonn'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 4 $'bc' $'ghij' $'mklmno' $'rrrrrr' $'rrrrrr' $'bc' $'def' $'ghij' $'klmno' $'mklmno' $'def'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 5 $'aaaa' $'dddd' $'aaaaba' $'aaaaba' $'ffffff' $'aaaa' $'bbb' $'aaaaa' $'ccc' $'aaaaba' $'dddd' $'bcc' $'ffffff' $'ccc' $'ccc' $'abc' $'aaaaba'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'ddddd' $'sttu' $'world' $'apple' $'is' $'awesome' $'Programmaaraaing' $'Python' $'apple'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 4 $'oo' $'abcd' $'aklmncccccobcd' $'aklmncccccobcd' $'abcd' $'oo' $'efg' $'ccccc' $'abcdbananaefd' $'aklmncccccobcd' $'jkl' $'mno' $'aklmncccccobcd'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 3 $'cwobcrld' $'klmnccccco' $'klmnccccco' $'grapebbbb' $'klmnccccco' $'o' $'cwobcrld' $'klmnccccco'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 8 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'jklxxxxx' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'ghj' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'jklxxxxx' $'rrraarrr' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 5 $'bc' $'qr' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ssssssskslmno' $'ghij' $'klmno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 3 $'aaaa' $'Python' $'wolrld' $'Hello' $'wolrld' $'world' $'Programming' $'aaaa' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 2 $'aaaa' $'awoorlda' $'awoorlda' $'aaa' $'aaaa' $'awesome' $'ccccc' $'ddd'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 6 $'' $'bc' $'qr' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'klmno' $'' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 2 $'aa' $'kiwi' $'a' $'aa' $'def' $'kiwi'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 6 $'is' $'cccc' $'vwxy' $'klmmno' $'nklmno' $'wdorld' $'klmmno' $'vwxy' $'nklmno' $'is' $'klmno' $'Pythonklmno' $'cccc' $'wdorld' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 3 $'' $'aa' $'bb' $'datdddd' $'aa' $'' $'bb'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 4 $'aa' $'hi' $'abcd' $'mnprld' $'abcd' $'efg' $'mnprld' $'hi' $'jkl' $'aa' $'mno'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 6 $'ee' $'yy' $'cccc' $'zzzz' $'ddddat' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'ddddat' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 3 $'aa' $'oo' $'klmnccccco' $'oo' $'aa' $'apple' $'a' $'klmnccccco' $'aaa' $'o'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 3 $'aa' $'aa' $'bb' $'aaa' $'aa' $'a' $'bb' $'b' $'aa'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 5 $'' $'is' $'date' $'Python' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'' $'date' $'Python' $'Programming' $'world' $'Python' $'klmno'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 7 $'ee' $'yy' $'cccc' $'cccc' $'zzzz' $'ddddat' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'ddddat' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'cccc'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 2 $'hi' $'abcd' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'mno' $'jkl' $'jkl'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 5 $'bc' $'qr' $'ghij' $'vwxy' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'cPytthonc' $'p' $'qr' $'stu' $'vwxy' $'vwxy'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 2 $'is' $'is' $'world' $'Programming' $'is' $'klmno' $'yPython' $'Programming' $'is'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 1 $'aa' $'aaa' $'aa' $'a' $'worldbb' $'b' $'a' $'a'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 3 $'aa' $'bc' $'ghij' $'a' $'bc' $'def' $'aa' $'ghij' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 4 $'bc' $'ghij' $'worlld' $'klmnccccco' $'a' $'bc' $'def' $'worlld' $'klmnccccco' $'ddd' $'ghij' $'klmno' $'world' $'a'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 5 $'bc' $'qr' $'ghij' $'vwxy' $'Programing' $'a' $'bc' $'def' $'ghgij' $'Programing' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 7 $'bb' $'ee' $'aaaa' $'date' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'date'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 2 $'effg' $'hqri' $'hqri' $'effg' $'efg' $'jkl' $'mno' $'mno'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 7 $'ee' $'yy' $'cccc' $'zzzz' $'zzzz' $'rrrrrr' $'sProgrprldammingss' $'cccc' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'sProgrprldammingss' $'zzzz'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 3 $'bb' $'pp' $'vwxy' $'a' $'bcc' $'def' $'ghijHello' $'bb' $'pp' $'vwxyy' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 4 $'bc' $'qr' $'vwxy' $'vwxy' $'a' $'bc' $'def' $'klmno' $'cPytthonc' $'p' $'qr' $'stu' $'vwxy' $'vwxy'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 7 $'ee' $'yy' $'cccc' $'cccc' $'zzzz' $'ddddat' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'ddddat' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'cccc' $'sssssss'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 2 $'aa' $'bb' $'aa' $'o' $'grapebbbb' $'bb' $'b' $'o'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 3 $'is' $'is' $'abcd' $'world' $'Programming' $'is' $'klmno' $'abcd' $'Programming' $'is'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 2 $'' $'is' $'world' $'is' $'' $'ddddd' $'Pytthon' $'world'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 3 $'is' $'Python' $'worghhjldawesome' $'stu' $'Hello' $'world' $'worghhjldawesome' $'is' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 4 $'aa' $'yy' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'yy' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 2 $'' $'aa' $'aaa' $'aa' $'ikiwi' $'' $'b' $'a' $'b'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 5 $'yy' $'yy' $'cccc' $'lemonn' $'dddgrape' $'cccc' $'dddgrape' $'yy' $'xxxxx' $'rrrrrrr' $'sssssss' $'lemonn' $'yy'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'ddddd' $'sttu' $'world' $'apple' $'is' $'awesome' $'Programmaaraaing' $'Python' $'apple' $'apple'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 2 $'aa' $'bc' $'a' $'b' $'bc' $'def' $'jjisklmno' $'bbc' $'aa' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 1 $'aa' $'aaa' $'aa' $'b' $'a' $'a'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 3 $'date' $'ghhj' $'Python' $'Hello' $'world' $'Programming' $'ghhj' $'klmno' $'date' $'Python' $'Programming' $'world' $'aaa' $'world'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 5 $'ee' $'aaaa' $'aaaa' $'ghij' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'world' $'ee' $'ffffff' $'ccc' $'aaaa'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 6 $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'ccc' $'ffffff'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 2 $'is' $'Python' $'world' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 2 $'is' $'Helcccco' $'Helcccco' $'Programming' $'is' $'awesome' $'awesome' $'Programming'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 8 $'bb' $'ee' $'ee' $'aaaa' $'dddd' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'ee' $'dddd'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 3 $'ghij' $'mklmno' $'rrrrrr' $'rrrrrr' $'Programmaaaaing' $'def' $'ghij' $'klmno' $'zzzzz' $'mklmno' $'def'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 1 $'kiwi' $'a' $'def' $'kiwi' $'def'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 3 $'aa' $'oo' $'klmnccccco' $'oo' $'aa' $'a' $'klmnccccco' $'aaa' $'avxya' $'o'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 3 $'is' $'Programmaaraaing' $'Programmaaraaing' $'worHeHellollold' $'is' $'awesome' $'Programmaaraaing' $'Programmaaraaing'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 3 $'is' $'yPythnon' $'klikiwimno' $'world' $'klikiwimno' $'Programming' $'is' $'klmno' $'yPythnon' $'Programming'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'jiyys' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 4 $'is' $'klmnoo' $'yPythnon' $'klikiwimno' $'world' $'klikiwimno' $'Programming' $'is' $'klmno' $'yPythnon' $'klmnoo' $'Programming'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 3 $'aa' $'date' $'eeeeee' $'aa' $'aaa' $'ccccc' $'ddd' $'date' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 4 $'is' $'is' $'date' $'Python' $'Hello' $'world' $'Programming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world' $'aaa' $'world' $'is'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 2 $'is' $'Python' $'world' $'Programming' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 3 $'bc' $'qr' $'vwxy' $'a' $'bc' $'def' $'ghijHello' $'klmno' $'qr' $'stu' $'vwxy'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 5 $'oo' $'abcd' $'efeg' $'aklmncccccobcd' $'aklmncccccobcd' $'abcd' $'oo' $'efeg' $'ccccc' $'abcdbananaefd' $'aklmncccccobcd' $'jkl' $'mno' $'aklmncccccobcd'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 6 $'qr' $'date' $'kiwi' $'banana' $'banana' $'cherry' $'qr' $'zzzzz' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'banana'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 2 $'is' $'Helcccco' $'Helcccco' $'Programming' $'is' $'awesome' $'awesome' $'awesome'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 5 $'aa' $'aa' $'aaaa' $'eeeeee' $'ddbananaefdd' $'aa' $'aa' $'ddbananaefdd' $'ddddd' $'eeeeee' $'aaaa'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 2 $'' $'is' $'Hello' $'world' $'Programming' $'is' $'' $'world'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 6 $'ee' $'ee' $'ee' $'cccc' $'zzzz' $'rrraarrr' $'cccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'cbccc' $'xxxxx' $'ee' $'ee'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 1 $'aaaa' $'aaa' $'aaaa' $'awesome' $'ccccc' $'ddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 1 $'abcd' $'abcd' $'jis' $'efg' $'jlldl' $'jkl' $'Programmaaaaing' $'jkl'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 3 $'is' $'Programmaaraaing' $'Programmaaraaing' $'worHeHellollold' $'is' $'awesome' $'Programmaaraaing' $'Programmaaraaing' $'awesome'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 3 $'abcd' $'abcd' $'aklmncccccobcd' $'klmno' $'abcd' $'efg' $'aklmncccccobcd' $'jkl' $'mno' $'abcd'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 4 $'bc' $'ghij' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'ghij' $'vxy' $'kolmddddno' $'sssssssklmno' $'p' $'stu' $'xvwxy' $'stu'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 3 $'is' $'is' $'yPgrapebbbbython' $'world' $'yPgrapebbbbython' $'Programming' $'is' $'yPython' $'Programming' $'is'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 2 $'abcd' $'Programing' $'abcd' $'ccccc' $'Programing' $'ccccc' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 6 $'yy' $'zzzz' $'zzzz' $'ddddat' $'rrraarrr' $'rrraarrr' $'ccccc' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'ddddat' $'sssssss' $'c' $'xxxxx' $'rrraarrr' $'zzzz'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 6 $'bb' $'pp' $'qr' $'vwxy' $'debbcf' $'aaakolmddddnoa' $'aaakolmddddnoa' $'bcc' $'def' $'eee' $'ghijHello' $'bb' $'pp' $'qr' $'stu' $'debbcf' $'vwxy'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 1 $'hqri' $'hqri' $'efg' $'bbb' $'mno'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 3 $'aa' $'bb' $'effg' $'aaakolmddddno' $'aa' $'ikiwi' $'effg' $'bb' $'b' $'a' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 3 $'aa' $'bb' $'dddgrape' $'datdddd' $'aaa' $'aa' $'dddgrape' $'bb'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 5 $'' $'aa' $'bb' $'bb' $'aaaddd' $'datdddd' $'aaaddd' $'aaa' $'aa' $'' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 7 $'is' $'is' $'Helllo' $'Python' $'nklmno' $'nklmno' $'woorld' $'Hello' $'woorld' $'Programming' $'is' $'klmno' $'nklmno' $'Python' $'Programming' $'Helllo' $'is' $'nklmno'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 3 $'date' $'ghhj' $'PythworHeHellolloldn' $'Hello' $'world' $'Programming' $'ghhj' $'klmno' $'date' $'PythworHeHellolloldn' $'Programming' $'world' $'aaa' $'world'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 1 $'kiwi' $'a' $'aaa' $'def' $'kiwi'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'datdddd' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 5 $'ee' $'aaaa' $'ghij' $'ffffff' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'ee' $'ffffff' $'ccc' $'ccc' $'ffffff'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 5 $'yy' $'yy' $'cccc' $'klmnoo' $'rrrrrr' $'klmnoo' $'cccc' $'ddd' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 6 $'bc' $'qr' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy' $'p'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 5 $'' $'aa' $'bb' $'bb' $'aaadddyPgrapebbbbython' $'aaadddyPgrapebbbbython' $'aaa' $'aa' $'' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 4 $'is' $'Python' $'Prograomming' $'Prolemongrammaaaaing' $'stu' $'Prograomming' $'is' $'awesome' $'Prolemongrammaaaaing' $'Python' $'awesome'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 3 $'bc' $'ghij' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'klmno' $'ghij'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 4 $'bc' $'ghij' $'ghij' $'lklmno' $'lklmno' $'a' $'bc' $'def' $'ghij' $'klmno' $'klmno' $'ghij'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 6 $'' $'date' $'sttu' $'Python' $'Python' $'isProgra' $'Hello' $'world' $'Programming' $'isProgra' $'klmno' $'sttu' $'' $'date' $'Python' $'Programming' $'world' $'Python' $'klmno'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 4 $'aa' $'bbbb' $'hqri' $'hqri' $'aa' $'bbbb' $'rrrrrrr' $'b' $'hqri' $'b' $'hqri'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 2 $'aa' $'bc' $'a' $'b' $'bc' $'def' $'jjisklmno' $'bbc' $'aa' $'klmno' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 1 $'klmklikiwimnonccccco' $'a' $'def' $'klmklikiwimnonccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 4 $'ee' $'rrrrrr' $'rrrrrr' $'worlld' $'ccc' $'ddd' $'ee' $'y' $'worlld' $'lemon' $'rrrrrr' $'sssssss' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 4 $'' $'' $'is' $'Python' $'Hello' $'world' $'Programming' $'is' $'dddefef' $'' $'' $'Python' $'Hello'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 7 $'ee' $'yy' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'rrraarrr' $'ccccc' $'abc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'c' $'rrraarrr' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 4 $'ghij' $'kiwi' $'Python' $'ikiwwi' $'a' $'Python' $'vvwxy' $'def' $'ikiwwi' $'ghij' $'kiwi'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 5 $'bc' $'ghij' $'worlld' $'klmnccccco' $'kiwigcccchij' $'a' $'bc' $'def' $'worlld' $'klmnccccco' $'ghij' $'klmno' $'kiwigcccchij' $'a'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 1 $'is' $'stu' $'world' $'Programming' $'is' $'awesome' $'Programmaaaaing'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 5 $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bbb' $'PythworHeHellolloldnbbb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 4 $'aa' $'hi' $'abcd' $'jkkl' $'abcd' $'hi' $'jkkl' $'aa' $'mno'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 2 $'bc' $'klmnccccco' $'a' $'bc' $'avxya' $'klmnccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 4 $'is' $'Python' $'Python' $'lemonn' $'stu' $'lemonn' $'is' $'awesome' $'Python' $'Python'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 2 $'is' $'Helcccco' $'Helcccco' $'Programming' $'is' $'awesome' $'awesome' $'iis' $'Programming'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 3 $'aa' $'bb' $'bb' $'aaakolmddddno' $'aa' $'ikiwi' $'bb' $'b' $'a' $'bcc' $'ikiwi' $'bb'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 5 $'kiwi' $'banana' $'cherry' $'cherry' $'lemmon' $'apple' $'banana' $'lemmon' $'cherry' $'datdddd' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 4 $'aa' $'bb' $'bbbb' $'cccc' $'aa' $'efg' $'a' $'cccc' $'grape' $'bb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 6 $'bc' $'qr' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'kolmddddno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy' $'stu'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 3 $'aa' $'bc' $'ghij' $'a' $'bc' $'def' $'aa' $'ghij' $'klmno' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 3 $'eefg' $'effg' $'hqri' $'hqri' $'effg' $'eefg' $'jkl' $'mno' $'mno'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 5 $'is' $'Python' $'jkwrorlldl' $'Prograomming' $'Prolemongrammaaaaing' $'stu' $'Prograomming' $'is' $'awesome' $'Prolemongrammaaaaing' $'Python' $'jkwrorlldl' $'awesome'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 7 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'ghj' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'rrraarrr' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 6 $'' $'' $'aa' $'bb' $'bb' $'bb' $'Programmaaaaing' $'aaa' $'aa' $'' $'bb' $'bb' $'' $'Programmaaaaing' $'bb'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'ddddd' $'sttu' $'apple' $'is' $'awesome' $'Programmaaraaing' $'Python'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 3 $'is' $'Heello' $'Proxxxxxgramming' $'Heello' $'Proxxxxxgramming' $'Hello' $'world' $'Programming' $'is' $'klmno' $'aaa' $'Hello'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 7 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'worlld' $'rrrrrr' $'sssssss' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 3 $'bc' $'bc' $'klmnccccco' $'aaa' $'c' $'def' $'aHelccccoaa' $'klmnccccco' $'klmno' $'bc' $'bc'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 2 $'' $'is' $'world' $'is' $'' $'ddddd' $'Pytthon' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 5 $'' $'' $'is' $'Python' $'debbcf' $'Hello' $'world' $'Programming' $'is' $'debbcf' $'' $'' $'Python'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 1 $'klmklikiwimnonccccco' $'def' $'klmklikiwimnonccccco' $'klmno'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 4 $'' $'sttu' $'Python' $'Programmaaraaing' $'ddddd' $'sttu' $'apple' $'' $'awesome' $'Programmaaraaing' $'Python' $'apple'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 2 $'' $'is' $'Hello' $'HelyPgrapebbbbythonlo' $'world' $'Programming' $'is' $'' $'Pytthon'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 5 $'kiwi' $'banana' $'cherry' $'cherry' $'lemmon' $'apple' $'banana' $'lemmon' $'cherry' $'datefegdddd' $'datdddd' $'grape' $'kiwi' $'lemon' $'cherry' $'lemon' $'datdddd'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 7 $'yy' $'yy' $'yy' $'zzzz' $'rrrrrr' $'xxxxxx' $'sawesomeee' $'bcc' $'ddd' $'sawesomeee' $'zzzz' $'yy' $'yyy' $'xxxxxx' $'rrrrrr' $'sssssss' $'yy' $'eee' $'yy'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 4 $'aa' $'bc' $'ghij' $'Helllo' $'a' $'bc' $'def' $'aa' $'Helllo' $'ghij' $'klmno' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 3 $'bc' $'ghij' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'ddd' $'ghij'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 1 $'kiwi' $'def' $'kiwi' $'def'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 5 $'aaaa' $'dddd' $'ghij' $'ffffff' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'dddd' $'ffffff' $'ccc' $'ccc' $'ffffff'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 2 $'Python' $'wxxxxxorld' $'Hello' $'world' $'Programming' $'isgrape' $'klmno' $'Python' $'world' $'wxxxxxorld'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 2 $'bb' $'Helcccco' $'Helcccco' $'aaa' $'a' $'bbb' $'bb' $'b' $'bbb'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 8 $'ee' $'yy' $'cccc' $'zzzz' $'mnoddd' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'worlld' $'rrrrrr' $'sssssss' $'rrrrrr' $'mnoddd' $'sssssss'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 3 $'ab' $'bb' $'worlld' $'aaa' $'ab' $'a' $'bbb' $'bb' $'worlld' $'b'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 2 $'Python' $'wxxxxxorld' $'Hello' $'world' $'Programming' $'isgrape' $'Python' $'world' $'wxxxxxorld' $'Programming'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 4 $'is' $'cccc' $'Python' $'Prgogramming' $'Hello' $'Progrprldamming' $'is' $'klmno' $'Python' $'cccc' $'Prgogramming' $'Programming'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 3 $'abcd' $'mworldno' $'aklmncccccobcd' $'abcd' $'mworldno' $'efg' $'ccccc' $'aklmncccccobcd' $'jkl' $'mno' $'mno'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 5 $'is' $'sttu' $'Python' $'Programmig' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'awesome' $'Programmaaraaing' $'Programmig' $'Python'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 1 $'date' $'Hello' $'world' $'Programming' $'klmno' $'date' $'Programming' $'world' $'aaa' $'world'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 4 $'aa' $'bb' $'bbbb' $'cccc' $'aa' $'a' $'cccc' $'bb' $'ghi' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 4 $'aa' $'bc' $'ghij' $'klmnccccco' $'aa' $'bc' $'klmnccccco' $'ghij' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 6 $'bb' $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'cPytthonc' $'Pytthon' $'dddd' $'ee' $'ffffff' $'ccc' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 3 $'is' $'Python' $'awesme' $'ddddd' $'stsssssssklmnou' $'apple' $'awesme' $'is' $'awesomekiwi' $'Programmaaraaib' $'Python'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 5 $'is' $'is' $'date' $'Python' $'jkklmnoklProgramming' $'Hello' $'world' $'jkklmnoklProgramming' $'is' $'klmno' $'date' $'Python' $'Programming' $'world' $'aaa' $'world' $'is'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 0 $'Programming' $'awesome' $'awesome' $'Programming'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 4 $'aa' $'bbbb' $'eeeeee' $'prldyy' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'prldyy' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 4 $'ee' $'aaaa' $'ghij' $'ffffff' $'aaaa' $'bbb' $'ghij' $'ccc' $'ee' $'ccc' $'ccc' $'ffffff'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 4 $'hi' $'abcd' $'efgg' $'jkwrorlldl' $'abcd' $'jis' $'jkwrorlldl' $'efg' $'hi' $'jkworlldl' $'efgg' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 3 $'aa' $'aa' $'eeeeee' $'aa' $'aa' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 4 $'bb' $'bc' $'ghij' $'ghij' $'bb' $'bc' $'def' $'ghij' $'klmno' $'klmno' $'ghij'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 4 $'date' $'ghhj' $'Python' $'datelklmno' $'Hello' $'world' $'Programming' $'ghhj' $'klmno' $'date' $'Python' $'Programming' $'datelklmno' $'world' $'aaa' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 3 $'is' $'date' $'rrraarrr' $'Hello' $'world' $'Programming' $'is' $'rrraarrr' $'date' $'Programming' $'Programming'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 3 $'bc' $'qr' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 5 $'bc' $'bc' $'cherry' $'kklmno' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'aaa' $'bbc' $'bc' $'def' $'kklmno' $'ddbananaedd' $'cherry' $'bc'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 3 $'bc' $'sttu' $'klmnccccco' $'bc' $'klmnccccco' $'klmncccccco' $'sttu' $'wobcrld'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 6 $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'worlld' $'aaaa' $'bbb' $'ghij' $'ccc' $'dddd' $'ee' $'ffffff' $'worlld'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 2 $'' $'aa' $'aaa' $'aa' $'' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 6 $'ee' $'yy' $'cccc' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'yy' $'worlld' $'rrrrrr' $'sssssss' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 2 $'bc' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'aaa' $'bc' $'def' $'klmno' $'c' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 5 $'bc' $'qr' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ssssssskslmno' $'ghij' $'klmno' $'sssssssklmno' $'p' $'qr' $'stu' $'vwxy' $'klmno'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 3 $'hi' $'abcd' $'kiwi' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'kiwi'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 3 $'aa' $'bb' $'bb' $'aaa' $'aa' $'grape' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 5 $'aa' $'bb' $'bbbb' $'bbbb' $'Praogrammaaaaing' $'aa' $'o' $'bbbb' $'Praogrammaaaaing' $'bb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 3 $'bb' $'bbbb' $'cccc' $'efg' $'a' $'cccc' $'grape' $'bb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 4 $'aaaa' $'bbbb' $'dddddd' $'eeeeee' $'aaa' $'bbbb' $'ccccc' $'jiyys' $'aaaa' $'ddd' $'dddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 4 $'bc' $'ccbc' $'rrrrrr' $'ddbananaefdd' $'ddbananaefdd' $'cbc' $'ccbc' $'rrrrrr' $'aaa' $'bc' $'def' $'klmno' $'c'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 3 $'' $'aa' $'rrraarrr' $'aaa' $'aa' $'ikiwi' $'rrraarrr' $'' $'b' $'a' $'b'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 5 $'ee' $'yy' $'cccc' $'ssss' $'rrrrrr' $'cccc' $'ee' $'yy' $'xxxxx' $'rrrrrr' $'ssss' $'sssssss'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 2 $'' $'is' $'Hello' $'world' $'Programming' $'is' $'' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 1 $'hi' $'jis' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 3 $'aa' $'bc' $'Programmigaa' $'a' $'b' $'bc' $'def' $'jjisklmno' $'bbc' $'Programmigaa' $'aa' $'klmno' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 4 $'aa' $'bc' $'bc' $'klmnccccco' $'aa' $'bc' $'def' $'klmnccccco' $'klmno' $'bc' $'klmno'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 3 $'bc' $'qr' $'vwxy' $'a' $'bc' $'def' $'ghijHello' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'p'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 3 $'aa' $'aaaa' $'awoorlda' $'awoorlda' $'aa' $'aaa' $'aaaa' $'awesome' $'ccccc' $'ddd' $'ccccc'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 7 $'ee' $'yy' $'cccc' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'dddd' $'awesddefome' $'xxxxx' $'rrrrrr' $'sssssss' $'cccc'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 1 $'hqri' $'hqri' $'efg' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 1 $'Helcccco' $'Helcccco' $'Programming' $'isikiwi' $'awesome' $'awesome' $'Programming'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 3 $'is' $'Python' $'worghhjldawesome' $'stu' $'Hello' $'world' $'worghhjldawesome' $'is' $'awesome' $'Programmaaaaing' $'Python' $'awesome'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 7 $'ee' $'yy' $'cccc' $'mnoddd' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'yy' $'worlld' $'rrrrrr' $'sssssss' $'rrrrrr' $'mnoddd' $'sssssss'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 2 $'bb' $'Helcccco' $'Helcccco' $'aaa' $'a' $'bbb' $'bb' $'b' $'bikiwwibb' $'bbb'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 3 $'ee' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'ee' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 5 $'bc' $'qr' $'vwxy' $'vwxy' $'worlda' $'worlda' $'bc' $'def' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'vwxy'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 5 $'cc' $'ee' $'ee' $'aaaa' $'dddd' $'aaaa' $'bbb' $'aaaaa' $'cc' $'dddd' $'ee' $'fffffff' $'ccc' $'ccc' $'ee' $'ccc'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 2 $'abcd' $'Programing' $'abcd' $'Programing' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 2 $'is' $'Heello' $'Heello' $'Programming' $'is' $'awesome'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 3 $'Python' $'ffffff' $'Progrefgamming' $'Hello' $'ffffff' $'world' $'Progrefgamming' $'isgrape' $'klmno' $'Python' $'world'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 7 $'ee' $'aaaa' $'bbbb' $'dddd' $'ghij' $'ffffff' $'ddyaklmncccccobcdydd' $'aaaa' $'bbbb' $'bbb' $'ghij' $'dddd' $'ddyaklmncccccobcdydd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 1 $'hi' $'jis' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl' $'jis'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 5 $'is' $'Python' $'Python' $'lemonn' $'lemonn' $'stu' $'lemonn' $'is' $'awesome' $'Python' $'Python' $'lemonn'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 5 $'bc' $'ghij' $'mklmno' $'mklmno' $'rrrrrr' $'rrrrrr' $'bc' $'def' $'ghij' $'klmno' $'mklmno' $'mklmno'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 3 $'is' $'is' $'Programmaaraaing' $'Programming' $'is' $'ikiwi' $'awesome' $'Programmaaraaing' $'is' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 4 $'hi' $'abcd' $'abcd' $'ddddat' $'abcd' $'efg' $'jkklmnokl' $'ddddat' $'hi' $'jkl' $'mno' $'abcd' $'jkl'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 7 $'ee' $'yy' $'yy' $'zzzz' $'ddddat' $'rrraarrr' $'rrraarrr' $'ccccc' $'ee' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'ddddat' $'sssssss' $'c' $'xxxxx' $'rrraarrr' $'yy'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 6 $'bc' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'kolmddddno' $'sssssssklmno' $'p' $'qqr' $'stu' $'vwxyy' $'bcc' $'vwxy' $'sssssssklmno'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 3 $'is' $'is' $'Programmaaraaing' $'Programming' $'is' $'ikiwi' $'Programmaaraainrg' $'awesome' $'Programmaaraaing' $'is' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 5 $'ee' $'cccc' $'rrrrrr' $'rrrrrr' $'worlld' $'cccc' $'ddd' $'ee' $'worlld' $'rrrrrrr' $'rghirrrrr' $'rrrrrr' $'sssssss' $'rrrrrr'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 2 $'hi' $'prldyyabcd' $'prldyyabcd' $'jis' $'mneeo' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 4 $'aa' $'hi' $'abcd' $'jkkl' $'cabcd' $'abcd' $'hi' $'jkkl' $'aa' $'mno'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 1 $'aaaa' $'aaa' $'aaaa' $'awesome' $'ccccc' $'ddd' $'aaa' $'awesome'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'ccc' $'dddd' $'ddddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 9 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'xxxxxx' $'dddProgramming' $'sssssssssssskslmnoss' $'cccc' $'ddd' $'sssssssssssskslmnoss' $'ee' $'zzzz' $'yy' $'dddd' $'xxxxx' $'rrrrrr' $'xxxxxx' $'sssssss' $'dddProgramming'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 2 $'bc' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 4 $'bc' $'ghij' $'kolmddddno' $'sssssssklmno' $'a' $'bc' $'ghij' $'vxy' $'kolmddddno' $'sssssssklmno' $'p' $'stu' $'xvwxy'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 2 $'ghij' $'Python' $'a' $'Python' $'vvwxy' $'def' $'kiwwi' $'ghij' $'kii'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 4 $'aa' $'oo' $'oo' $'klmnccccco' $'oo' $'aa' $'apple' $'a' $'klmnccccco' $'aaa' $'o' $'oo'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 2 $'is' $'Porogramming' $'Hello' $'Porogramming' $'is'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 4 $'bc' $'bc' $'kklmno' $'ddbananaefdd' $'ddbananaefdd' $'apple' $'cbc' $'aaa' $'bbc' $'bc' $'def' $'kklmno' $'ddbananaedd' $'bc'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 4 $'bc' $'yy' $'ghij' $'ghij' $'klmjklxxxxxno' $'a' $'bc' $'yy' $'def' $'ghij' $'klmno' $'klmno' $'ghij' $'def'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 8 $'ee' $'yy' $'zzzz' $'ddddat' $'rrraarrr' $'rrraarrr' $'Pythoonklmno' $'rrraardaterr' $'ccccc' $'ee' $'rrraardaterr' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'ddddat' $'Pythoonklmno' $'sssssss' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 1 $'aa' $'aa' $'aaa' $'aweskolmddddnoome' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 3 $'aa' $'bb' $'bb' $'aaa' $'worHeHellollold' $'aa' $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 7 $'' $'ghij' $'vwxy' $'kolmddddno' $'sssssssklmno' $'sssssssklmno' $'sssssssvvwxyhijklmno' $'' $'bcc' $'def' $'ghij' $'kolmddddno' $'sssssssvvwxyhijklmno' $'sssssssklmno' $'p' $'qqr' $'stu' $'vwxyy' $'bcc' $'vwxy' $'sssssssklmno'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 4 $'aa' $'bb' $'abcd' $'effg' $'aaakolmddddno' $'aa' $'ikiwi' $'effg' $'abcd' $'bb' $'bikiwwibb' $'a' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 8 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'ssssssss' $'cccc' $'abc' $'ee' $'ghj' $'zzzzz' $'rrraarrr' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'ssssssss' $'rrraarrr' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 4 $'is' $'sttu' $'Python' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'ikiwi' $'awesome' $'ython' $'stu' $'Programmaaraaing' $'Python' $'ikiwi'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 2 $'abcd' $'efgg' $'abcd' $'jis' $'efg' $'jkworlldl' $'efgg' $'jkl' $'jkl' $'jkworlldl'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 5 $'ee' $'yy' $'cccc' $'rrrrrr' $'rrraarrr' $'cccc' $'abc' $'ee' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx' $'rrraarrr'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 2 $'aa' $'oo' $'oo' $'aa' $'apple' $'a' $'klmncccco' $'aaa' $'o'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 4 $'is' $'sttu' $'Programmig' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'awesome' $'Programmaaraaing' $'Programmig' $'Pytkiihon'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 1 $'hi' $'efg' $'hi' $'jkworlldl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 2 $'cccc' $'Python' $'Hello' $'world' $'Programming' $'hieeiis' $'klmno' $'Python' $'cccc' $'Programming'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 2 $'hi' $'abcd' $'hhi' $'abcd' $'jis' $'efg' $'hi' $'jkworlldl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 7 $'ee' $'aaaa' $'bbbb' $'dddd' $'ghij' $'ffffff' $'ddyaklmncccccobcdydd' $'aaaa' $'bbbb' $'bbb' $'ghij' $'dddd' $'ddyaklmncccccobcdydd' $'ee' $'bbbbb' $'ffffff'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 7 $'bb' $'ee' $'aaaa' $'bbbb' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'cPytthonc' $'Pytthon' $'dddd' $'ee' $'ffffff' $'ccc' $'bbbb' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 5 $'yy' $'cccc' $'zzzz' $'ddddat' $'rrrrrr' $'cccc' $'ddd' $'e' $'zzzz' $'yy' $'ddddat' $'xxxxx' $'rrrrrr' $'sssssss' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 3 $'date' $'ghhj' $'Python' $'world' $'Programming' $'ghhj' $'klmno' $'date' $'Python' $'Programming' $'world' $'aProgrammigrapengaa' $'world'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 5 $'bc' $'qr' $'ghij' $'vwxy' $'sssssssklmno' $'a' $'bc' $'def' $'ghij' $'klmno' $'sssssssklmno' $'p' $'qr' $'vwxy'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 4 $'' $'' $'aa' $'bb' $'datdddd' $'' $'aa' $'' $'bb'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 5 $'' $'aa' $'hi' $'abcd' $'mnprld' $'abcd' $'efg' $'mnprld' $'hi' $'jkl' $'aa' $'' $'mno'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 4 $'bc' $'ghij' $'klmnccccco' $'klmnccccco' $'a' $'bc' $'def' $'klmnccccco' $'ghij' $'klmno' $'klmnccccco'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 7 $'date' $'banana' $'banana' $'cherry' $'lemonn' $'lemonn' $'ssssssss' $'apple' $'sssssss' $'banana' $'cherry' $'date' $'grape' $'ssssssss' $'lemonn' $'banana' $'lemonn'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 3 $'aa' $'bb' $'cccc' $'aa' $'a' $'cccc' $'bb' $'ghi' $'b' $'bbbbb'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 5 $'is' $'yy' $'sttu' $'Python' $'Programmaaraaing' $'yy' $'sttu' $'is' $'awesome' $'Programmaaraaing' $'Python' $'world'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 3 $'aa' $'bb' $'bb' $'aaa' $'aa' $'a' $'bb' $'b' $'a' $'a' $'bb' $'a'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 6 $'yy' $'yy' $'cccc' $'klmnoo' $'rrrrrr' $'ssssssss' $'klmnoo' $'cccc' $'ddd' $'yy' $'xxxxx' $'rrrrrr' $'ssssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 2 $'aaaa' $'wxxxxxorld' $'aaa' $'aaaa' $'awesome' $'ccccc' $'ddd' $'wxxxxxorld' $'aaa'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 7 $'ee' $'yy' $'cccc' $'ssss' $'rrrrrr' $'rrraarrr' $'rrraarrr' $'cccc' $'ssss' $'abc' $'ee' $'rrraarrr' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'rrraarrr' $'xxxxx'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 4 $'df' $'ghij' $'kiwi' $'kiwi' $'dbananaef' $'a' $'df' $'zzznklmnolz' $'ghij' $'kiwi' $'kiwi'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 5 $'bc' $'qr' $'ghij' $'vwxy' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'vwxy' $'vwxy'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 3 $'is' $'Programmaaraaing' $'Programmaaraaing' $'rghirrrrr' $'worHeHellollold' $'is' $'awesome' $'Programmaaraaing' $'Programmaaraaing'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 2 $'hi' $'abcd' $'abcd' $'hi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 2 $'' $'is' $'Hello' $'world' $'Programming' $'is' $'' $'Pytthon' $'Pytthon'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 3 $'aa' $'bc' $'ghij' $'aa' $'bc' $'def' $'klmnnccccco' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 3 $'bb' $'pp' $'vwxy' $'a' $'bcc' $'def' $'ghijHello' $'bb' $'pp' $'vwxyy' $'stu' $'vwxy' $'ghijHello'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 2 $'aa' $'bb' $'aa' $'o' $'grapebbbb' $'bb'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 3 $'bc' $'ghij' $'ghij' $'a' $'bc' $'def' $'ghij' $'klmno' $'ddd' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 2 $'hiee' $'mmno' $'abc' $'mmno' $'abklmklikiwimnoncccccoc' $'def' $'ghi' $'hiee' $'mno'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 4 $'ee' $'aaaa' $'dddd' $'ffffff' $'lemon' $'bbb' $'ccc' $'dddd' $'ee' $'ffffff' $'ccc' $'aaaa'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 3 $'' $'is' $'wodrld' $'wodrld' $'Hello' $'world' $'Programming' $'is' $'' $'world'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 5 $'ee' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'efg' $'dddd' $'xxxxx' $'rrrrrr' $'sssssss' $'cbccc'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 3 $'bc' $'rrrrrr' $'ddbananaefdd' $'ddbananaefdd' $'rrrrrr' $'aaa' $'bc' $'def' $'klmno' $'c'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 4 $'aaaa' $'bbbb' $'dddddd' $'eeeeee' $'aaa' $'bbbb' $'ccccc' $'jiyys' $'aaaa' $'ddd' $'dddddd' $'eeeeee' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 4 $'hi' $'hi' $'abcd' $'jkwrorlldl' $'abcd' $'jis' $'jkwrorlldl' $'efg' $'hi' $'jkworlldl' $'jkl' $'mno' $'jkl' $'hi'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 2 $'qr' $'edef' $'a' $'edef' $'ghijHello' $'klmno' $'p' $'qr' $'stu' $'vvwxy'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 2 $'aa' $'aklmncccccobcd' $'aaa' $'aa' $'aklmncccccobcd' $'b' $'a'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 3 $'aa' $'aa' $'aklmnccccProgrammaaraaibcd' $'aaa' $'aa' $'aklmnccccProgrammaaraaibcd' $'b' $'aa'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 3 $'aa' $'bb' $'bb' $'aaa' $'worHeHellollold' $'aa' $'bb' $'bbython' $'bb' $'aaa'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 2 $'bc' $'ghij' $'a' $'bc' $'def' $'aaa' $'ghij' $'klmno' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 4 $'kiwi' $'banana' $'cherry' $'cherry' $'apple' $'banana' $'cherry' $'datdddd' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 1 $'bbbb' $'efg' $'a' $'grape' $'bbb' $'b' $'bbbb'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 3 $'ee' $'Progra' $'Python' $'world' $'Progra' $'ee' $'awesome' $'Programmaaaaing' $'Python'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 6 $'bb' $'ee' $'aaaa' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bb' $'ghij' $'cPytthonc' $'dddd' $'ee' $'ffffff' $'ccc' $'aaa'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 3 $'is' $'Helcccco' $'Helcccco' $'Helcccco' $'Programming' $'is' $'awesome' $'awesome' $'iis' $'Programming' $'Helcccco'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 3 $'' $'is' $'worlld' $'worlld' $'is' $'' $'ddddd' $'Pytthon' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 6 $'ee' $'aaaa' $'bbbb' $'dddd' $'ghij' $'ffffff' $'aaaa' $'bbbb' $'bbb' $'ghij' $'ccc' $'dddd' $'ddyaklmncccavxyaccobcdydd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 5 $'is' $'sttu' $'Python' $'Programmaaraaing' $'Programmaaraaing' $'sttu' $'world' $'Programming' $'is' $'ikiwi' $'Programmaaraaing' $'Python' $'Programmaaraaing'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 7 $'date' $'banana' $'banana' $'cherry' $'lemonn' $'lemonn' $'ssssssss' $'apple' $'sssssss' $'banana' $'cherry' $'date' $'grape' $'ssssssss' $'lemonn' $'ssprldsssss' $'banana' $'lemonn' $'ssprldsssss'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 1 $'defg' $'abc' $'defg' $'hij' $'klmno'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 0
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 0 $'abcdefg'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 0 $'abc'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 0 $'a'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 1 $'aa' $'aa'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 0 $'abc' $'def' $'g' $'hij'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 3 $'cc' $'cc' $'dddd' $'a' $'cc' $'dddd' $'b' $'a' $'cc'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 4 $'ab' $'cc' $'cc' $'de' $'ab' $'de' $'a' $'cc' $'d' $'b' $'a' $'cc' $'aaa'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 2 $'12' $'1234' $'1234' $'9' $'0' $'12'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 4 $'ap' $'date' $'kiwi' $'banana' $'ap' $'banana' $'date' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 2 $'ghij' $'knlmno' $'a' $'ghij' $'knlmno'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 1 $'mnno' $'abc' $'mnno' $'def' $'ghi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 3 $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cherry' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 6 $'ap' $'date' $'kiwi' $'adatep' $'banana' $'datedddd' $'adatep' $'ap' $'banana' $'date' $'grape' $'kiwi' $'datedddd' $'lemon'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 4 $'aa' $'bbbb' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 3 $'bbbb' $'eeee' $'eeeeee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 4 $'aa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'b' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 2 $'kiwi' $'banana' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 2 $'aa' $'bb' $'b' $'aaa' $'aa' $'a' $'bbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 2 $'kiwi' $'cherry' $'apple' $'cherry' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 0 $'abc' $'def' $'ghi' $'jkl' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 0 $'abc' $'def' $'isi' $'jkl' $'mno' $'abc'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 3 $'kiwi' $'banana' $'datedddd' $'apple' $'banana' $'datedddd' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 2 $'bc' $'ghij' $'bc' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 2 $'ghij' $'knlmno' $'isi' $'a' $'ghij' $'knlmno' $'jkl' $'a'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 4 $'ee' $'yy' $'cccc' $'rrrrrr' $'cccc' $'ddd' $'ee' $'b' $'xxxxcherryx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 2 $'is' $'Python' $'Hello' $'world' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 3 $'bc' $'ghij' $'kklmno' $'a' $'bc' $'kklmno' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 4 $'aa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 1 $'gh' $'world' $'abc' $'def' $'ghi' $'jkl' $'gh' $'mno'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'sssssss' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 2 $'knlmno' $'dateddddknlmno' $'ghijj' $'knlmno' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 2 $'knlmno' $'dateddddknlmno' $'knlmno' $'dateddddknlmno' $'ghijj'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'xxxxx' $'ddd' $'ee' $'zzzz' $'b' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 3 $'aaaa' $'dddd' $'ffffff' $'aaaa' $'bbb' $'ccc' $'dddd' $'ffffff'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 4 $'kiwi' $'banana' $'cherry' $'cherry' $'cherry' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 5 $'bc' $'qr' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'qr'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 2 $'ghij' $'knlmno' $'a' $'ghij' $'knlmno' $'a'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 3 $'hghijj' $'knlmno' $'dateddddknlmno' $'hghijj' $'knlmno' $'dateddddknlmno' $'ghijj'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 7 $'ee' $'yy' $'yy' $'cccc' $'date' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'date' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 1 $'abcd' $'abcd' $'efg' $'jkl'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 0 $'abc' $'isi' $'jkl' $'mno' $'jkl' $'abc'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 2 $'abcd' $'abcd' $'abcd' $'efg' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 2 $'abcd' $'abcd' $'jklbc' $'abcd' $'efg' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 3 $'ghij' $'kklmno' $'kklmno' $'a' $'kklmno' $'def' $'ghij' $'klmno' $'kklmno' $'def'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 4 $'ee' $'yy' $'zzzz' $'rrrrrr' $'ccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 4 $'ee' $'ee' $'dddd' $'ffffff' $'ee' $'bbb' $'ccc' $'dddd' $'ddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 3 $'bc' $'ghij' $'klisimno' $'bc' $'def' $'ghij' $'klisimno'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 2 $'deef' $'cccmno' $'deef' $'abc' $'def' $'isi' $'jkl' $'mno' $'cccmno' $'abc'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 6 $'ee' $'yy' $'cccc' $'ydef' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'ydef' $'b' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 4 $'ghij' $'kklmno' $'kklmno' $'kklmno' $'a' $'kklmno' $'def' $'ghij' $'klmno' $'kklmno' $'def' $'kklmno'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 4 $'bc' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'cheyrryqr'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 4 $'ee' $'yy' $'zzzz' $'rrrrrr' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 5 $'bc' $'qr' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'vwxy' $'qr'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 1 $'Python' $'world' $'Programming' $'i' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'yystu' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 5 $'date' $'date' $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'date'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 6 $'bb' $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'bb' $'zzzz' $'b' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 3 $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'ddd'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 3 $'kiwi' $'banana' $'cherry' $'mno' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 7 $'ee' $'yy' $'zz' $'cccc' $'zzzz' $'zzzz' $'rrrrrr' $'cccc' $'zz' $'ddd' $'rrrrr' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'zzzz'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 5 $'aa' $'bbbb' $'eeee' $'eeeeee' $'hghijj' $'aa' $'bbbb' $'eeee' $'hghijj' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yjklbcy' $'rrrrr'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 3 $'aa' $'bbbb' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 6 $'date' $'date' $'kiwi' $'banana' $'cherry' $'dateddddknlmno' $'apple' $'dateddddknlmno' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'date'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 1 $'datedddd' $'datedddd' $'isi' $'jkl' $'mno' $'jkl' $'abc' $'jkl'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 5 $'aa' $'aaaa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'aaaa' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 5 $'aa' $'bbbb' $'eeee' $'eeeeee' $'dateddddknlmno' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 5 $'aa' $'gh' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'gh' $'eeeeee' $'aaa' $'ccccc' $'ccccc'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 3 $'bbbb' $'aaaaaa' $'eeddddee' $'eeddddee' $'aaaaaa' $'aaa' $'bbbb' $'ddd' $'yjklbcy' $'ddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 4 $'kiwi' $'banana' $'cherry' $'cherry' $'cherry' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'yystu' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 2 $'is' $'Python' $'Hello' $'world' $'is' $'awesome' $'Python' $'awesome'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 3 $'' $'vwxy' $'datedddd' $'datedddd' $'isi' $'jkl' $'mno' $'jkl' $'abc' $'vwxy' $'' $'jkl'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 2 $'kiwi' $'cherry' $'apple' $'cherry' $'grape' $'kiwi' $'lemon' $'lemon'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 3 $'abcd' $'abcd' $'efyystug' $'abcd' $'efyystug' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 5 $'aa' $'aa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aa'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 7 $'ap' $'date' $'kiwi' $'adatep' $'banana' $'banana' $'datedddd' $'adatep' $'ap' $'banana' $'date' $'grape' $'kiwi' $'datedddd' $'lemon' $'banana'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 1 $'abcc' $'abc' $'def' $'isi' $'jkl' $'mno' $'abcc'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 5 $'ee' $'yy' $'cccc' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'ee' $'b' $'xxxxcherryx' $'rrrrrr' $'ssssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 0 $'def' $'sssssss'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 5 $'aa' $'bbbb' $'eeee' $'Python' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'Python' $'aaa'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 5 $'aa' $'abcd' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'yystu' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'abcd' $'aaa'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 5 $'aa' $'bc' $'qr' $'ghij' $'vwxy' $'xvwxy' $'aa' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'cheyrryqr'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 6 $'aa' $'bc' $'qr' $'qr' $'ghij' $'vwxy' $'aa' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'vwxy' $'qr' $'def' $'def'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 2 $'ghij' $'datedddd' $'a' $'ghij' $'datedddd' $'a'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 7 $'date' $'date' $'kiwi' $'banana' $'cherry' $'loemon' $'dateddddknlmno' $'apple' $'dateddddknlmno' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'loemon' $'lemon' $'date'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 5 $'ee' $'yy' $'cccc' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'ee' $'b' $'xxxxcherryx' $'rrrrrr' $'eee' $'ssssssss' $'yy' $'eee'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 2 $'ghij' $'knlmno' $'a' $'ghij' $'knlmno' $'jkl' $'a'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 1 $'abcd' $'abcd' $'jkl' $'jkl'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 3 $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 3 $'aa' $'bbbb' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 4 $'bbbb' $'eeee' $'eeee' $'eeddddee' $'eeddddee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeee'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 8 $'ee' $'yy' $'yy' $'yy' $'cccc' $'date' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'date' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd' $'yy'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 5 $'aa' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'eeeeee' $'bbbb'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 5 $'aa' $'bbbb' $'cccccc' $'eeeeee' $'ccceeecc' $'aa' $'bbbb' $'cccccc' $'ccceeecc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 4 $'aa' $'bbbb' $'eeabccee' $'eeddddee' $'eeddddee' $'aa' $'zzz' $'e' $'aaa' $'eeabccee' $'bbbb' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 0 $'abc' $'isi' $'jkl' $'mno' $'jkl' $'abc' $'mno'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 6 $'bb' $'ee' $'yy' $'zz' $'cccc' $'cheyrrya' $'cccc' $'ddd' $'ee' $'bb' $'cheryrr' $'cheyrrya' $'xxxxx' $'zz' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 3 $'is' $'is' $'Python' $'world' $'is' $'awesome' $'Python' $'awesome' $'is'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 1 $'datedddd' $'datedddd' $'isi' $'jkl' $'jkl' $'abc' $'jkl'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 6 $'date' $'date' $'kiwi' $'banana' $'cherry' $'dateddddknlm' $'apple' $'dateddddknlm' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'date'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 2 $'knlmno' $'dateddddknlmno' $'ghijj' $'knlmno' $'b' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 1 $'datedddd' $'datedddd' $'isi' $'jkl' $'jkl' $'abc' $'jkl' $'isi'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 6 $'' $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 5 $'aa' $'aa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aa' $'aaa'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bbb' $'bb' $'zzz'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 7 $'ee' $'yy' $'cccc' $'date' $'yyyy' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'date' $'yyyy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 6 $'ap' $'date' $'kiwi' $'adatep' $'banana' $'datedddd' $'adatep' $'ap' $'banana' $'date' $'grape' $'kiwi' $'datedddd' $'lemon' $'banan'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 2 $'kiwi' $'banana' $'apple' $'banana' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 3 $'aa' $'eeee' $'eeeeee' $'aa' $'aaa' $'bbbbbbb' $'eeee' $'ccccc' $'ddd' $'jkl' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 5 $'date' $'date' $'kiwi' $'banana' $'cherry' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'date'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 1 $'ghij' $'a' $'ghij' $'a'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 1 $'bc' $'bc' $'def' $'klmno'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 4 $'date' $'date' $'kiwi' $'banana' $'apple' $'banana' $'date' $'grape' $'date' $'lemon' $'kiwi'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 3 $'date' $'date' $'banana' $'apple' $'banana' $'date' $'grape' $'date' $'lemon'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 5 $'bbbb' $'dddd' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'dddd' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 6 $'ap' $'ap' $'date' $'adatep' $'banana' $'banacheyrryn' $'adatep' $'ap' $'banana' $'date' $'grape' $'dateddded' $'lemon' $'banacheyrryn' $'ap'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 7 $'aa' $'bc' $'qr' $'qr' $'qr' $'ghij' $'vwxy' $'aa' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'vwxy' $'qr' $'def' $'def' $'qr'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 2 $'bc' $'ghij' $'a' $'bc' $'klemonklmno' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 2 $'hi' $'abcd' $'abcd' $'efg' $'hi' $'jkl' $'mno' $'efg'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 4 $'aa' $'eeee' $'cccccc' $'eeeeee' $'aa' $'aaa' $'eeee' $'cccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'sssssss' $'rrrr' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 2 $'aa' $'bb' $'b' $'aaa' $'aa' $'a' $'bbb' $'bb' $'b' $'aaa'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 4 $'' $'' $'vwxy' $'datedddd' $'datedddd' $'isi' $'jkl' $'mno' $'vwxy' $'' $'jkl' $''
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 4 $'kiwi' $'kiwi' $'banana' $'cherry' $'apple' $'banana' $'cheyrry' $'grape' $'kiwi' $'lemon' $'cherry' $'kiwi'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 2 $'abcd' $'jklbPython' $'xvwxy' $'jklbPython' $'efg' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 6 $'ap' $'ap' $'date' $'adatep' $'banana' $'banacheyrryn' $'adatep' $'ap' $'banana' $'date' $'grape' $'dateddded' $'lemon' $'banacheyrryn' $'ap' $'lemon'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 5 $'aa' $'bbbb' $'eeee' $'cccccc' $'eeeeee' $'aa' $'aaa' $'bbbb' $'eeee' $'cccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 1 $'Python' $'world' $'Programming' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 5 $'aa' $'bbbb' $'cccccc' $'ccceeecc' $'eeeccceeecceee' $'aa' $'bbbb' $'cccccc' $'ccceeecc' $'ddd' $'ddddd' $'eeeccceeecceee' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 5 $'aa' $'bbbb' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'bbbb'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 7 $'' $'aa' $'bbbb' $'eeee' $'Python' $'cccccc' $'eeeeee' $'aa' $'bbbb' $'eeee' $'' $'cccccc' $'ddddd' $'eeeeee' $'Python' $'aaa'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 3 $'date' $'kiwi' $'banana' $'banacheyrryqrna' $'apple' $'banana' $'date' $'grape' $'edate' $'lemon' $'kiwi'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 2 $'hi' $'abcd' $'abcd' $'ghi' $'efg' $'hi' $'jkl'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 2 $'abcd' $'abcd' $'abcd' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 4 $'date' $'date' $'kiwi' $'banana' $'apple' $'banana' $'date' $'gre' $'date' $'lemon' $'kiwi'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 0 $'abc' $'abccccccc' $'def' $'ghi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1 $'knlmno' $'a' $'knlmno'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 3 $'aa' $'eeee' $'eeeeee' $'aa' $'aaa' $'bbbbbbb' $'eeee' $'ccccc' $'jkl' $'eeeeee' $'ajklbPython'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 2 $'mnno' $'mnno' $'abc' $'mnno' $'def' $'ghi' $'monno' $'jkl' $'mno' $'mnno'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 2 $'knlmno' $'dateddddknlmno' $'knlmno' $'dateddddknlmno' $'ghijj' $'ghijj'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 7 $'bb' $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'ssssss' $'cccc' $'ddd' $'ee' $'bb' $'zzzz' $'b' $'xxxxx' $'rrrrrr' $'ssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 3 $'aa' $'bb' $'mnnoaa' $'b' $'aaa' $'aa' $'a' $'bbb' $'bb' $'mnnoaa' $'b' $'aaa'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 5 $'aa' $'bbbb' $'eeee' $'cccccc' $'eeeeee' $'aa' $'aaa' $'bbbb' $'eeee' $'cccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'ddd'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 2 $'cherry' $'cherry' $'mno' $'apple' $'cheyrry' $'grape' $'lemon' $'cherry' $'cherry'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 7 $'bb' $'ee' $'ee' $'yy' $'zz' $'cccc' $'cheyrrya' $'cccc' $'ddd' $'ee' $'bb' $'cheryrr' $'cheyrrya' $'xxxxx' $'zz' $'sssssss' $'yy' $'ee'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 6 $'ap' $'date' $'kiwi' $'adatep' $'banana' $'datedddd' $'adatep' $'ap' $'banana' $'date' $'kiwi' $'datedddd' $'lemon' $'banan'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 2 $'ghij' $'knlmno' $'ghij' $'knlmnno' $'knlmno'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 4 $'aa' $'bc' $'qr' $'ghij' $'aa' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'def' $'def'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 2 $'gh' $'abcc' $'abc' $'isi' $'mno' $'jkl' $'gh' $'abc' $'abcc' $'mno'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 3 $'eeee' $'vwxy' $'cccmno' $'aaa' $'eeee' $'ccccc' $'ddd' $'vwxy' $'ddddd' $'cccmno'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 5 $'aa' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'aaa' $'eeeeee' $'bbbb'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 3 $'aa' $'eeeeee' $'bbmnnoaabb' $'aa' $'aaa' $'bbmnnoaabb' $'ddd' $'ddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 4 $'abcd' $'abcd' $'efyystug' $'ahghijjbcd' $'ahghijjbcd' $'abcd' $'efyystug' $'jkl' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 4 $'aa' $'bbbb' $'dddddd' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'dddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 2 $'abcd' $'cheyrrya' $'cheyrrya' $'jkl' $'ghijj' $'abcd'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 6 $'bb' $'ee' $'yy' $'cccc' $'zzzz' $'ssssss' $'cccc' $'ddd' $'ee' $'bb' $'zzzz' $'b' $'xxxxx' $'ssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 4 $'' $'' $'vwxy' $'datedddd' $'datedddd' $'jkl' $'mno' $'vwxy' $'' $'jkl' $''
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 4 $'ef' $'hi' $'abcd' $'eeee' $'eeee' $'abcd' $'ghi' $'ef' $'hi' $'jkl'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 1 $'zz' $'a' $'zz' $'a'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 4 $'aa' $'bbbb' $'ydef' $'eeeeee' $'aa' $'bbbb' $'ydef' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 5 $'ee' $'cccc' $'rrrrrr' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'ee' $'xxxxcherryx' $'rrrrrr' $'rrrrrr' $'ssssssss' $'banan'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 1 $'abcc' $'b' $'isi' $'jkl' $'mno' $'abcc'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 5 $'aa' $'bbbb' $'bbbb' $'ydef' $'eeeeee' $'aa' $'bbbb' $'ydef' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'bbbb'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 2 $'Python' $'klisimno' $'Hello' $'world' $'Programming' $'klisimno' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1 $'cherry' $'mno' $'apple' $'cheyrry' $'grape' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 4 $'qr' $'qr' $'ghij' $'vwxy' $'a' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'qr'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 6 $'ee' $'cccc' $'rrrrrr' $'rrrrrr' $'ssssssss' $'sssssssklmno' $'sssssssklmno' $'cccc' $'ddd' $'ee' $'xxxxcherryx' $'rrrrrr' $'rrrrrr' $'ssssssss' $'banan'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 5 $'aa' $'bbbb' $'eeee' $'cccccc' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'cccccc' $'aaa'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 5 $'aa' $'bc' $'qr' $'ghij' $'vwxy' $'aa' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'vwxy' $'def' $'def'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 3 $'kiwi' $'applae' $'cherry' $'applae' $'apple' $'cheyrry' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 2 $'aa' $'bb' $'b' $'aa' $'a' $'bbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 6 $'date' $'date' $'kiwi' $'banana' $'cherry' $'cherry' $'apple' $'banana' $'cherry' $'date' $'grape' $'kiwi' $'lemon' $'date' $'cherry'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 8 $'aa' $'dd' $'bbbb' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'dd' $'bbbb' $'ddddd' $'eeeeee' $'bbbb' $'bbbb' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 4 $'aa' $'aa' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 4 $'bb' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'bb' $'aaa'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 4 $'aaaa' $'dddd' $'ffffff' $'ffbbbbffff' $'aaaa' $'ffbbbbffff' $'bbb' $'ccc' $'dddd' $'ffffff'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 6 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'ssssssss' $'yjklbcy' $'rrrrr'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 1 $'zz' $'a' $'abc' $'zz' $'a'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 4 $'aaaa' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'aaaa' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 2 $'hi' $'abcd' $'abcd' $'efg' $'hi' $'jkl' $'efg'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 6 $'aa' $'bbbb' $'bbbb' $'ydef' $'ydef' $'eeeeee' $'aa' $'bbbb' $'ydef' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'bbbb' $'ydef'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 7 $'aa' $'bbbb' $'eeee' $'cccccc' $'eeeeee' $'cheyrrya' $'dcherryd' $'aa' $'aaa' $'cheyrrya' $'bbbb' $'eeee' $'cccccc' $'dcherryd' $'ddddd' $'eeeeee' $'aaa'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 4 $'ghij' $'kklmno' $'kklmno' $'kklmno' $'a' $'kklmno' $'def' $'ghij' $'klmno' $'kklmno' $'kklmno'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 1 $'ghij' $'a' $'klemonklmno' $'def' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 6 $'ee' $'yy' $'cccc' $'ydef' $'zzzz' $'zzzz' $'cccc' $'ddd' $'ee' $'zzzz' $'ydef' $'b' $'xxxxx' $'sssssss' $'yy' $'zzzz'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 2 $'aa' $'datedddd' $'aa' $'datedddd' $'a'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 5 $'' $'' $'vwxy' $'datedddd' $'datedddd' $'datedddd' $'jkl' $'mno' $'vwxy' $'' $'jkl' $'' $'datedddd'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 3 $'ghij' $'kklmno' $'kklmno' $'a' $'kklmno' $'def' $'ghij' $'klmno' $'kklmno' $'def' $'a'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 4 $'ee' $'yy' $'cccc' $'zzzz' $'cccc' $'xxxxx' $'d' $'ee' $'zzzz' $'b' $'xxxxx' $'rrrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 7 $'aa' $'bc' $'qr' $'qr' $'qr' $'ghij' $'vwxy' $'aa' $'a' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'vwxy' $'qr' $'def' $'def' $'ddddd' $'qr'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 2 $'aa' $'datedddd' $'aa' $'datedddd' $'a' $'a'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 3 $'aa' $'bbbb' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 6 $'aa' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'eeeeee' $'bbbb' $'eeeeee' $'ddddd'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 1 $'bc' $'a' $'bc' $'def' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 6 $'aa' $'aa' $'zz' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'zz' $'aa' $'aaa' $'bbbb' $'eeee' $'yjklbcy' $'ddd' $'ddddd' $'aa' $'aaa'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 5 $'date' $'kiwi' $'cherry' $'loemon' $'dateddddknlmno' $'apple' $'dateddddknlmno' $'banaaaa' $'cherry' $'date' $'grape' $'kiwi' $'loemon' $'lemon' $'lemon'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 4 $'abcd' $'abcd' $'efyystug' $'ahghijjbcd' $'ahghijjbcd' $'jabcdkl' $'abcd' $'efyystug' $'yystu' $'jkl' $'abcd'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 1 $'knlmno' $'a' $'nknlmno' $'knlmno'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 5 $'ee' $'qr' $'yy' $'zzzz' $'rrrrrr' $'ddd' $'ee' $'zzzz' $'yy' $'qr' $'xxxxx' $'rrrrrr' $'sssssss' $'ddd'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 3 $'knlmno' $'dateddddknlmno' $'dateddddknlmno' $'knlmno' $'dateddddknlmno' $'ghijj' $'ghijj' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 3 $'ee' $'dddd' $'ffffff' $'bbb' $'ccc' $'dddd' $'ddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 6 $'ee' $'yy' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'b' $'xxxxx' $'dddd' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 6 $'ap' $'date' $'kiwi' $'adatep' $'banana' $'datedddd' $'adatep' $'ap' $'banana' $'date' $'kiwi' $'datedddd' $'datdedddd' $'lemon'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 5 $'aa' $'bbbb' $'dddddd' $'eeeeee' $'cheyrrya' $'aa' $'cheyrrya' $'aaa' $'bbbb' $'ccccc' $'ddd' $'dddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 1 $'abcd' $'abcd' $'jkl'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 8 $'ee' $'yy' $'cccc' $'cccc' $'cccc' $'dddd' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'b' $'xxxxx' $'dddd' $'rrrrrr' $'sssssss' $'yy' $'cccc' $'cccc'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 1 $'ee' $'ee' $'abc' $'def' $'ghi' $'jkl' $'dcherrydghi' $'d' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 0 $'jkl' $'ccc'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 0 $'abc' $'def' $'ghi' $'jkl' $'d' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 4 $'aa' $'bbbb' $'dddddd' $'eeeeddddddee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'dddddd' $'eeeeddddddee'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 2 $'ab' $'ee' $'ee' $'ab' $'def' $'ghi' $'jkl' $'dcherrydghi' $'d' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 4 $'ee' $'dddd' $'dddd' $'ffffff' $'ddefgdd' $'bbb' $'ccc' $'dddd' $'dddd' $'ddd' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'zzzjabcdklz' $'ee' $'zzzz' $'yy' $'xxxxx' $'cheyrry' $'yystu' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 3 $'ghij' $'knlmno' $'knlmno' $'ghij' $'knlmno' $'a' $'knlmno'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 1 $'datedddd' $'datedddd' $'isi' $'jkl' $'jkl' $'abc' $'jkl' $'isi' $'jkl'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 3 $'aa' $'bb' $'bb' $'b' $'aa' $'bbb' $'bb' $'b' $'bb'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 2 $'ac' $'datedddd' $'datedddd' $'isi' $'jkl' $'abc' $'jkl' $'ac' $'isi' $'jkl'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 5 $'ap' $'ap' $'date' $'banana' $'banacheyrryn' $'ap' $'banana' $'date' $'grape' $'dateddded' $'lemon' $'banacheyrryn' $'ap' $'lemon'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 5 $'aa' $'cccccc' $'cccccc' $'ccceeecc' $'eeeccceeecceee' $'aa' $'cccccc' $'ccceeecc' $'ddd' $'ddddd' $'eeeccceeecceee' $'aaa' $'ccccc' $'cccccc'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 4 $'ee' $'ee' $'dddddd' $'ffffff' $'ee' $'bbb' $'ccc' $'dddddd' $'ddd' $'ee' $'ffffff' $'bbb'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 5 $'abcd' $'abcd' $'abcd' $'efyystug' $'ahghijjbcd' $'ahghijjbcd' $'jabcdkl' $'abcd' $'efyystug' $'yystu' $'jkl' $'abcd' $'abcd'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 5 $'qr' $'qr' $'ghij' $'vwxy' $'vwxy' $'a' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'v' $'qr' $'vwxy'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 5 $'bc' $'qr' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'bffffff' $'stu' $'vwxy' $'qr'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 0 $'abc' $'abccccccc' $'awesome' $'ghi' $'jkl' $'mno' $'jkl'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 3 $'ee' $'knlmno' $'dateddddknlmno' $'knlmno' $'dateddddknlmno' $'ghijj' $'ee'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 1 $'abcd' $'abcd' $'efg' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 3 $'aa' $'bc' $'ghij' $'a' $'bc' $'klemonklmno' $'def' $'aa' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 5 $'aa' $'aaaa' $'eeee' $'cccccc' $'eeeeee' $'aa' $'aaaa' $'eeee' $'cccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 3 $'bbbb' $'eeee' $'eeeeee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'eeeeee' $'aaa' $'ccccc' $'ccccc'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 4 $'ee' $'ee' $'dddd' $'ffffff' $'bbb' $'ccc' $'dddd' $'ddd' $'ee' $'ffffff' $'ee'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 3 $'kiwi' $'banana' $'datedddd' $'apple' $'banana' $'datedddd' $'grape' $'kiwi' $'lemon' $'apple'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 3 $'kklmno' $'rrrrrr' $'klisimno' $'klisimno' $'rrrrrr' $'kklmno' $'def' $'klmno'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 5 $'bb' $'bbbb' $'eeee' $'eeee' $'eeeeee' $'bb' $'bbbb' $'eeee' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'ddd' $'eeee'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 4 $'kiwi' $'banana' $'cherry' $'rgrape' $'apple' $'banana' $'cherry' $'rgrape' $'kiwi'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 5 $'ee' $'cccc' $'rrrrrr' $'rrrrrr' $'ssssssss' $'cccc' $'ddd' $'ee' $'e' $'xxxxcherryx' $'rrrrrr' $'rrrrrr' $'ssssssss' $'banan'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 5 $'aa' $'bbbb' $'eeee' $'eeeeee' $'dateddddknlmno' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 5 $'bc' $'qr' $'ghij' $'vwxy' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'cheyrryqr' $'vwxy'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 5 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'dateddddrrrr' $'aaa' $'rrrrrr' $'bbbb' $'dateddddrrrr' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'sssssss' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 2 $'aa' $'bb' $'aaa' $'aa' $'a' $'bbb' $'bb' $'zzz' $'bbb'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 4 $'ap' $'date' $'kiwi' $'banana' $'ap' $'banana' $'date' $'grape' $'kiwi' $'lemon' $'lemon'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 7 $'ee' $'yy' $'yy' $'cccc' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'cccc'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 2 $'aa' $'bb' $'v' $'aa' $'a' $'bbb' $'bb' $'zzz'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 4 $'bbbb' $'aaaaaa' $'eeddddee' $'eeddddeapplaee' $'eeddddee' $'aaaaaa' $'eeddddeapplaee' $'aaa' $'bbbb' $'ddd' $'yjklbcy' $'ddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 2 $'aa' $'bb' $'v' $'aa' $'a' $'aadcherrydghi' $'bffffff' $'bb' $'zzz'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 1 $'bc' $'bc' $'def' $'klmno' $'klmno'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 2 $'hi' $'abcd' $'abcd' $'ghi' $'efg' $'hi' $'jkl' $'jkl' $'ghi'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 0 $'jkl' $'c'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 2 $'abcd' $'efgdef' $'abcd' $'efgdef' $'jkrgrapel'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 2 $'knlmno' $'dateddddknlmno' $'dateddddnlmno' $'ghijj' $'knlmno' $'dateddddknlmno'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 3 $'ghij' $'ghij' $'knlmno' $'ghij' $'knlmnno' $'knlmno' $'ghij' $'knlmnno'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 3 $'' $'aa' $'bb' $'b' $'' $'aaa' $'aa' $'a' $'bbb' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'cdateddddcccc' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'bffffff' $'ddd'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 3 $'knlmno' $'knlmno' $'dateddddknlmno' $'knlmno' $'dateddddknlmno' $'ghijj' $'knlmno'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 2 $'is' $'ieeeccceeecceees' $'Hello' $'ieeeccceeecceees' $'world' $'is' $'awesome' $'PythoPn' $'awesome'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 4 $'aa' $'aa' $'bbbb' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'aaa' $'aa'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 1 $'knlmno' $'acccccc' $'a' $'knlmno'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 3 $'ee' $'zzzz' $'rrrrrr' $'ccc' $'ddd' $'ee' $'zzzz' $'jabcdkl' $'xxxxx' $'rrrrrr' $'sssssss'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 3 $'ef' $'hi' $'eeee' $'eeee' $'ghi' $'ef' $'hi' $'jkl'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 5 $'' $'aa' $'bc' $'qr' $'ghij' $'aa' $'a' $'' $'bc' $'def' $'ghij' $'klmno' $'qr' $'stu' $'def' $'def'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 4 $'ghij' $'kklmno' $'kklmno' $'kklmno' $'a' $'kklmno' $'def' $'ghij' $'klmno' $'kklmno' $'def' $'kklmno' $'def'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 5 $'aa' $'bbbb' $'eeee' $'eeeeee' $'applaegh' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'applaegh' $'eeeeee' $'aaa' $'ccccc' $'ccccc'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 0 $'abccccccc' $'def' $'ghi' $'mno'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 0 $'abccccccc' $'ghi' $'mno'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 4 $'abcd' $'rgrape' $'efyystug' $'ahghijjbcd' $'ahghijjbcd' $'jabcdkl' $'abcd' $'efyystug' $'rgrape' $'yystu' $'jkl'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 5 $'qr' $'ghij' $'vwxy' $'vwxy' $'vwxy' $'a' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'cheyrryqr' $'vwxy' $'p' $'vwxy'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 1 $'ghij' $'a' $'def' $'ghij'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 5 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'dateddddrrrr' $'rrrrrr' $'bbbb' $'dateddddrrrr' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'sssssss' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'a'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 6 $'yy' $'yy' $'cccc' $'date' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'zzzz' $'date' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 6 $'bb' $'aaaa' $'bbbb' $'eeee' $'cccaaa' $'eeddddee' $'eeddddee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'bb' $'cccaaa' $'aaaa'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 3 $'aa' $'bbbb' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'gre' $'ccccc' $'ddd' $'ddddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 5 $'aa' $'bbbb' $'cccccc' $'eeeeee' $'ccceeecc' $'aa' $'bbbb' $'cccccc' $'ccceeecc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'PythoPn'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 3 $'bbbb' $'eeee' $'eeeeee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'bbb' $'aaa'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 2 $'ee' $'ghgi' $'ee' $'abc' $'def' $'ghi' $'jkl' $'ghgi' $'dcherrydghi' $'d' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 1 $'ddef' $'abc' $'def' $'ddef' $'ghi' $'jkl' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 2 $'gh' $'hi' $'world' $'abc' $'ghi' $'hi' $'gh' $'mno'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 2 $'bbbb' $'eeee' $'aaa' $'bbbb' $'eeee' $'gre' $'ccccc' $'ddd' $'ddddd' $'aaa'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 2 $'ab' $'Python' $'world' $'Programming' $'ab' $'i' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 4 $'kiwi' $'banana' $'datedddd' $'grapeawesome' $'apple' $'banana' $'datedddd' $'grapeawesome' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 5 $'aa' $'bbbb' $'cccccc' $'eeeeee' $'ccceeecc' $'aa' $'bbb' $'bbbb' $'cccccc' $'ccceeecc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 7 $'' $'ee' $'yy' $'abcd' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'abcd' $'rrrrr' $'' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 6 $'aa' $'bbbb' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'eeeeee' $'bbbb' $'bbbb'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 5 $'aa' $'bc' $'qr' $'ghij' $'vwxy' $'a' $'bc' $'def' $'ghij' $'klmno' $'p' $'qr' $'stu' $'vwxy' $'aa' $'rqr'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 3 $'abcd' $'rgrape' $'ahghijjbcd' $'ahghijjbcd' $'jabcdkl' $'abcd' $'rgrape' $'yystu' $'bffffff' $'jkl'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'crrrrrrcc' $'yy'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 4 $'bb' $'bbbb' $'eeee' $'eeddddee' $'eeddddee' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddd' $'abccccccc' $'bb' $'aaa'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 2 $'aa' $'eeeeee' $'klemonklmno' $'aa' $'aaa' $'bbbbbbb' $'e' $'ccccc' $'jkl' $'eeeeee' $'ajklbPython'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 6 $'aa' $'bbbb' $'eeee' $'eeeeee' $'eeeeee' $'dateddddknlmno' $'aa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'dateddddknlmno' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 4 $'aa' $'bbbb' $'dddddd' $'eeeeee' $'aa' $'aaa' $'dcherrydghi' $'bbbb' $'ccccc' $'ddd' $'dddddd' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 4 $'kiwi' $'banana' $'cherry' $'cherry' $'cherry' $'apple' $'banana' $'kiiwi' $'cheyrry' $'grape' $'kiwi' $'yystu' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 5 $'' $'aa' $'bc' $'qr' $'ghij' $'aa' $'a' $'' $'bc' $'def' $'ghij' $'gjhij' $'klmno' $'qr' $'def' $'def'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 4 $'ee' $'yy' $'zzzz' $'rrrrrr' $'ccc' $'ddd' $'ee' $'zzzz' $'ddebananf' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'ddd'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 6 $'aa' $'aaaa' $'eeee' $'cccccc' $'eeeeee' $'eeeapplaee' $'aa' $'aaaa' $'eeeapplaee' $'eeee' $'cccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 4 $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'aaa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'aaa' $'eeeeee' $'bbbb'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 2 $'hi' $'abcd' $'abcd' $'ghi' $'efg' $'hi' $'jkl' $'jkl' $'ghi' $'ghi'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 3 $'is' $'is' $'Python' $'world' $'is' $'awesome' $'Python' $'zzz' $'is' $'world'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 0 $'deefyystugf' $'abc' $'def' $'ghi' $'jkl' $'mno'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 4 $'aa' $'bbbb' $'eeee' $'eeee' $'aa' $'aaa' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeee'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ghijj' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'aaa'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 7 $'ee' $'yy' $'cccc' $'ydef' $'ydef' $'zzzz' $'zzzz' $'cccc' $'ddd' $'ee' $'zzzz' $'ydef' $'b' $'xxxxx' $'sssssss' $'yy' $'zzzz' $'ydef'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 2 $'bc' $'klisimno' $'bc' $'def' $'klisimno'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 2 $'Python' $'Proggreramming' $'world' $'Proggreramming' $'Programming' $'i' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 2 $'abbc' $'vwxy' $'vwxy' $'isi' $'abbc' $'jkl' $'mno' $'jkl' $'abc' $'jkl'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'aef' $'bbbb' $'eeee' $'ccccc' $'ddddd' $'eeeeee' $'abffffffa' $'aaa'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 6 $'' $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'jklbc' $'ddd' $'rrssssssrrr' $'' $'ee' $'zzzz' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 4 $'bbbb' $'kiwi' $'banana' $'rgrape' $'bbbb' $'apple' $'banana' $'rgrape' $'kiwi'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 5 $'bbbb' $'dddd' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'dddd' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'aaa' $'r' $'ddd'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 1 $'sssssssklmno' $'abc' $'sssssssklmno' $'deHello' $'ghi' $'jkl' $'mno' $'ghi'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 1 $'abcc' $'b' $'isi' $'jkl' $'mno' $'abcc' $'b'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 3 $'kiwi' $'banana' $'cherry' $'mno' $'apple' $'banana' $'bannana' $'cheyrry' $'datdedddd' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 4 $'bbbb' $'eeeeee' $'eeeeee' $'deHelloe' $'aaa' $'bbbb' $'deHelloe' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'bbb' $'aaa' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 1 $'abcd' $'jkl' $'ghijj' $'abcd'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 6 $'bb' $'ee' $'ee' $'yy' $'cccc' $'dcherryd' $'cccc' $'ddd' $'ee' $'bb' $'cheryrr' $'dcherryd' $'xxxxx' $'sssssss' $'yy' $'ee'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 4 $'abcd' $'abcd' $'jjkl' $'cheyrrya' $'ghi' $'cheyrrya' $'jjkl' $'ghijj' $'abcd' $'abcd'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 8 $'ee' $'yy' $'cccc' $'date' $'yyyy' $'zzzz' $'rrrrrr' $'sssssyystu' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'date' $'yyyy' $'sssssyystu' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 4 $'ap' $'deef' $'cccmno' $'jkklmnol' $'deef' $'abc' $'jkklmnol' $'def' $'isi' $'jkl' $'mno' $'ap' $'cccmno' $'abc'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'xxxxx' $'ddd' $'ee' $'zzzz' $'xxxxx' $'rrrrrr' $'sssssss' $'yy'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 1 $'ghij' $'a' $'ghij'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 3 $'dd' $'kiwi' $'banana' $'apple' $'banana' $'dateghidddd' $'grape' $'kiwi' $'dd' $'lemon'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 2 $'ac' $'datedddd' $'datedddd' $'isi' $'jkl' $'abc' $'jkl' $'ac' $'isi'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 3 $'bc' $'ghij' $'kklmno' $'a' $'bc' $'kklmno' $'defssssss' $'ghij' $'klmno'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 5 $'bbbb' $'dddd' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'dddd' $'ddd' $'ddddd' $'eeeeee' $'rrrr' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 1 $'ghij' $'ghij' $'acccccc' $'a'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 4 $'bbbb' $'rrrr' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ddd' $'eeeeee' $'sssssss' $'rrrr' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 0 $'abccccccc' $'ghi'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 3 $'is' $'is' $'Python' $'world' $'is' $'awesome' $'Python' $'zzz' $'is'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 3 $'bbbb' $'eeee' $'dcherryd' $'aaa' $'bbbb' $'eeee' $'gre' $'ccccc' $'ddd' $'ddddd' $'dcherryd'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 4 $'ee' $'qr' $'dddd' $'ffffff' $'bbb' $'ccc' $'dddd' $'ddd' $'qr' $'ee' $'ffffff'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 9 $'ee' $'yy' $'cccc' $'date' $'yyyy' $'zzzz' $'rrrrrr' $'rddddrrrrr' $'sssssyystu' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'date' $'yyyy' $'sssssyystu' $'rddddrrrrr' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'ddd' $'ddd'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 8 $'aa' $'bbbb' $'eeee' $'cccccc' $'eeeeee' $'cheyrrya' $'cheyrrya' $'dcherryd' $'aa' $'aaa' $'cheyrrya' $'bbbb' $'eeee' $'cccccc' $'dcherryd' $'ddddd' $'eeeeee' $'aaa' $'cheyrrya'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 4 $'' $'' $'vwxy' $'datedddd' $'datedddd' $'jkl' $'mno' $'vwxy' $'' $'jkl' $'dateadddd' $''
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 0 $'a' $'nknlmno'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 5 $'abcd' $'abcd' $'efyystug' $'ahghijjbcd' $'absssssyystucd' $'ahghijjbcd' $'abcd' $'absssssyystucd' $'efyystug' $'abcd'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 4 $'kiwi' $'banana' $'cherry' $'ggrape' $'mno' $'apple' $'banana' $'cheyrry' $'ggrape' $'grape' $'kiwi' $'lemon' $'cherry'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 3 $'is' $'Python' $'ieeeccceeecceees' $'Hello' $'ieeeccceeecceees' $'Programming' $'is' $'awesome' $'Python'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 4 $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'aaa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'aaa' $'eeeeee' $'bbbb'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 5 $'bbbb' $'eeee' $'kiwi' $'banana' $'rgrape' $'bbbb' $'apple' $'banana' $'eeee' $'rgrape' $'kiwi'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 3 $'bbbb' $'eeeeee' $'rrrrrr' $'aaa' $'rrrrrr' $'bbbb' $'ccccc' $'ddd' $'eeeeee' $'sssssss' $'aaa' $'ccccc'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 3 $'ghij' $'knlmno' $'knlmno' $'ghij' $'knlmno' $'a' $'klmno' $'knlmno'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 5 $'bbap' $'eeee' $'kiwi' $'banana' $'rgrape' $'bbap' $'apple' $'banana' $'eeee' $'rgrape' $'kiwi'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 4 $'aa' $'bbbb' $'eeee' $'eeeeee' $'aa' $'aaa' $'ccyystu' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 2 $'abcd' $'abcd' $'abcd' $'efg' $'jkl' $'jkl' $'abcd' $'efg'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 4 $'aa' $'bbbb' $'ydef' $'eeeeee' $'aa' $'ydef' $'ccccc' $'ddd' $'eeeeee' $'eeeee' $'aaa' $'bbbb'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 2 $'aa' $'bb' $'b' $'aa' $'a' $'bb' $'b'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 5 $'ee' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'rrrrr' $'ee' $'zzzz' $'yy' $'xabcdxxxx' $'rrrrrr' $'sssssss' $'yjklbcy' $'rrrrr' $'rrrrr'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 7 $'bb' $'ee' $'ee' $'yy' $'zz' $'cccc' $'cheyrrya' $'rrrrr' $'cccc' $'ddd' $'ee' $'bb' $'cheryrr' $'cheyrrya' $'xxxxx' $'zz' $'sssssss' $'yy' $'ee' $'cheryrr'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 6 $'ee' $'yy' $'yy' $'cccc' $'zzzz' $'rrrrrr' $'cccc' $'ddd' $'ee' $'zzzz' $'yy' $'xxxxx' $'rrrrrr' $'sssssss' $'yy' $'sssssss'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 3 $'aa' $'zz' $'eeeeee' $'zz' $'aa' $'aaa' $'bbbbbbb' $'e' $'ccccc' $'jkl' $'eeeeee'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 1 $'abcc' $'b' $'isi' $'jkl' $'abcc' $'b'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 4 $'kklmno' $'kklmno' $'rrrrrr' $'klisimno' $'klisimno' $'rrrrrr' $'kklmno' $'def' $'klmno' $'kklmno'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 3 $'aa' $'bbbb' $'cccccc' $'aa' $'aaa' $'bbbb' $'cccccc' $'bffffff' $'ccccc' $'ddd' $'ddddd'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 5 $'aa' $'aa' $'aaai' $'bbbb' $'eeeeee' $'aa' $'aaai' $'bbbb' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aa' $'ccccc' $'ddddd'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 6 $'aa' $'bbbb' $'bbbb' $'bbbb' $'eeeeee' $'eeeeghijee' $'aa' $'aaa' $'bbbb' $'ccccc' $'ddd' $'bbbb' $'ddddd' $'eeeeghijee' $'eeeeee' $'bbbb'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 3 $'kiwi' $'banana' $'deefdate' $'apple' $'banana' $'deefdate' $'grape' $'kiwi' $'lemon'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 4 $'bbbb' $'eeee' $'jjkl' $'eeeeee' $'jjkl' $'bbbb' $'eeee' $'ccccc' $'ddd' $'ddddd' $'eeeeee' $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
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
