source ./solution.sh

check() {
  local c=$1; shift
  local sentence=$1 expected=$2 result
  result=$(words_in_sentence "$sentence")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: words_in_sentence %q: got %q, expected %q\n' "$c" "$sentence" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'This is a test' $'is'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'lets go for swimming' $'go for'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'there is no place available here' $'there is no place'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'Hi I am Hussein' $'Hi am Hussein'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'go for it' $'go for it'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'here' $''
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'here is' $'is'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'cats and dogs' $'and'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'I am a developer' $'am'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'elephants are huge' $'are'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'the quick brown fox jumps over the lazy dog' $'the quick brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'this code challenge is tricky' $'is'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'Python programming is fun' $'programming is fun'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'mathematics can be easy' $'mathematics can be'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'writing clean code is important' $'writing clean is'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'I love eating pizza' $'pizza'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'quick sort algorithm is efficient' $'quick is'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'I am a dquick sort algorithm is efficienteveloper' $'am is efficienteveloper'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'mathematics can be eacsy' $'mathematics can be eacsy'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'eleephants are huge' $'are'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'Python programmingg is fun' $'is fun'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'this code schallenge is tricky' $'is'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'this code mathematics can be eacsychalleI love eating pizzangge is tricky' $'mathematics can be is'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'I athe quick brown fox jumps over the lazy dogm a developer' $'quick brown fox jumps the'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'Io love eaI love eating pizzaquick sort algorithm is efficientting pizza' $'Io eaI is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'this acode mathematics can be eacsychalleI love eating pizzangge is tricky' $'acode mathematics can be is'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'Io love eaI love eating pizort algorithm is efficientting pizza' $'Io eaI is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'I athe qurown fox jumps over the lazy dogm a developer' $'fox jumps the'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'quick sort algoritI love eating pizzahm is efficient' $'quick pizzahm is'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'this code challenge is triycky' $'is triycky'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'I am a dquick sort algorithm isp efficientevelope r' $'am isp'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'eleepnhantselephanpts are huge are huge' $'are are'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'I am a deper' $'am deper'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'Pyththe quick brown fox jumps over the lazy dogon programming is fun' $'Pyththe quick brown fox jumps the dogon programming is fun'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'this code schayllenge is tricky' $'schayllenge is'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'thse quick brown fox jumps over the lazy dog' $'quick brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'I am a dquick sort algorithm is efficientthis code challenge is triyqckyeveloper' $'am is efficientthis is'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'quick soithm is efficient' $'quick is'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'eleepnhantselepmathematics can be easyhanpts are huge are huge' $'can be are are'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'quick sort algoritI love eaating pizzahm is efficient' $'quick eaating pizzahm is'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'elephants are hugeIo love eaI love eating pizort algorithm is efficientting pizza' $'are eaI is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'this code schayllI am a dquick sort algorithm is efficienteveloperenge is tricky' $'am is is'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'quick sort algorithm iselephants are hugeIo love eaI love eating pizort icient' $'quick iselephants are eaI'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'thse q the lazy dog' $'the dog'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'I am a deveoper' $'am'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'I athe qurown fox jumps over the lazy dogm a developethse q the lazy dog' $'fox jumps the the dog'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'this code e is tricky' $'is'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'mahthematics can be easy' $'can be'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'I athe quick brown fox jumpthis code e is trickys over the lazy dogm a ddeveloper' $'quick brown fox is trickys the'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'Io love eaI love eting pizort algorithm is efficientting pizza' $'Io eaI eting is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'I am a deveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer' $'am mathematics can be is'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'I am ad deveoper' $'am ad'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'mahthematics can be e asy' $'can be asy'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'Pythothis code mathematics can be eacsychalleI love eating pizzangge is trickyprogrammingg is fun' $'mathematics can be is is fun'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'quick soithmc ihs efficient' $'quick soithmc ihs'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'I Io love eaI love eating pizort aligorithm is effIicientting pizzaeloper' $'Io eaI is pizzaeloper'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'I am a dquick sort algorithm is efficienteveloperr' $'am is'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'I am a dquick sort algorithm is efficienttehis code challenge is triyqckyeveloper' $'am is is'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'quick sort algoritI love eating pizzahm ist' $'quick pizzahm ist'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'mahthematics can bI athe qurown fox jumps over the lazy dogm a developethse q the lazy dog asy' $'can bI fox jumps the the dog asy'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'Pyththe quick brown fox jumps over the lazy dogon proeleephants are hugegramming is fun' $'Pyththe quick brown fox jumps the dogon proeleephants are is fun'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'I am a develthis code schayllI am a dquick sort algorithm is efficienteveloperenge is trickyoper' $'am am is is'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'quick sort algoritI love this code schallenge is trickyeating pizzahm is efficient' $'quick is pizzahm is'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'writing clean code iis rimportant' $'writing clean iis'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'qu ick sort algoritI love eaating pizzahm is efficzient' $'qu ick eaating pizzahm is'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'qu ick sort algoritI love eaating pizzvahm is efficzient' $'qu ick eaating is'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'thisI am a dquick sort algorithm is efficienteveloperchayllenge is tricky' $'thisI am is is'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'quick sort algoritefficient' $'quick'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'I Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloper' $'Io eaI is pizzaeloper'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'eleepnhantselephanpts are hthis code e is trickyuge are huge' $'are hthis is are'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'Pyththe quick brown fox jumps over the lazy dogon programmi ng is fun' $'Pyththe quick brown fox jumps the dogon ng is fun'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'my' $'my'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'quick soithmc ihs efficientt' $'quick soithmc ihs'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'eleeeuge' $''
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'Python ogramming is fun' $'is fun'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'I am a deveopI Io love eaI love eating pizort aligorithm is efpfIicientting pizzaeloperer' $'am deveopI Io eaI is pizzaeloperer'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'mahthematics can bI athe qurown fox jumps over the lazy dogm a developeog asy' $'can bI fox jumps the asy'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'Io love eaI love eatingr pizort palgorithm is efficientting pizza' $'Io eaI eatingr is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'PythothisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyng is fun' $'am is is is fun'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'Pyththe quick brown fox jumps over the lazy dogonleephants are hugegramming ins fun' $'Pyththe quick brown fox jumps the are ins fun'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'this code schayllI am a dqk sort algorithm is efficienteveloperenge is tricky' $'am dqk is is'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'quick sort algoritI love eating phm is efficient' $'quick phm is'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'Pyththe quick brown fox jumps over the lazy dogonleephants I am a developerare hugegramming ins fun' $'Pyththe quick brown fox jumps the am ins fun'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'mahthematics can be easty' $'can be easty'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'qu ick sort algoritI love eaating pizzvahm is efficzeient' $'qu ick eaating is efficzeient'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'I am a dedveopthis code mathematics can be eacsychalleI love eating pizzangge is trickyer' $'am dedveopthis mathematics can be is'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'eleepnhantsethis code challenge is triyckyhuge are huge' $'is triyckyhuge are'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'mathematI love eating pizzaics can be eacsy' $'can be eacsy'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'thse quick brown fox jumps oover the lazy dog' $'quick brown fox jumps oover the dog'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'writing tclean code is importamathematI love eating pizzaics can be eacsynt' $'writing is can be eacsynt'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'quick soithmc ihs efI am a developerficient' $'quick soithmc ihs efI am'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'I am a depethisI am a dquick sort algorithm is efficienteveloperchayllenge is trickyr' $'am am is is trickyr'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'quick sI am ad deveopercient' $'quick sI am ad deveopercient'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'cquick sort algorithm is efficient' $'is'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'quick soitc ihs uefficient' $'quick soitc ihs'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'quick sort alsgoritI love this code sct' $'quick sct'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'I enge is trickyr' $'is trickyr'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'I am ad deveo per' $'am ad deveo per'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'quick sort algorithm is efficI am a dquick sort algorithm isp efficientevelope rient' $'quick is am isp rient'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'thse quick brown fox jumps oover the ladog' $'quick brown fox jumps oover the ladog'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'quick soithmc ihs effkicientt' $'quick soithmc ihs effkicientt'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'mat hematics can be eacsy' $'mat can be eacsy'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'tPython programming is fun' $'tPython programming is fun'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'I Io love eaI love eating pizort taligorithm is efpfIicientting pizzaeloper' $'Io eaI taligorithm is pizzaeloper'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'I' $''
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'Io love eaI love eatingr pizort palgor ithm is efficientting pizza' $'Io eaI eatingr is efficientting pizza'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'tPython programm ing is fun' $'tPython ing is fun'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'science some has branches of' $'science has of'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'one two three four five six seven eight nine' $'one two three six seven eight'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'abcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyz' $'abc defghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'aa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'this is a test for prime numbers in words within a sentence' $'is for prime numbers in words'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'The quick brown fox jumps over the lazy dog' $'The quick brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'The cat in the hat sat on the mat' $'The cat in the hat sat on the mat'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'Peter Piper picked a peck of pickled peppers' $'Peter Piper of pickled peppers'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'An apple a day keeps the doctor away' $'An apple day keeps the'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'The cat in tofhe ahat sat on the mat' $'The cat in tofhe sat on the mat'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'doctor' $''
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'test' $''
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'picaaaaaad' $''
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'eight' $'eight'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa aaa'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'abcdefghijklmnopqrstuvwxyz' $''
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'doctaaaaor' $''
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'Peter Piper picked a peck of pipers' $'Peter Piper of'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'The quicdoctorown fox jumps over the lazy dog' $'The quicdoctorown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'abcpipers' $''
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'six' $'six'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'aabcaaaaa' $''
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'zudeUmy' $'zudeUmy'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'fox' $'fox'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'clwFZYzs' $''
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'aaaaaa' $''
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'pcicaaaaaad' $'pcicaaaaaad'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'Peter Piper psomeicked a peck of pickled peppers' $'Peter Piper of pickled peppers'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'The cat in tofhe ahat asat on thte mat' $'The cat in tofhe on mat'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'P eter Piper picked a peck of pickled peppers' $'Piper of pickled peppers'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'clwZFZYzs' $''
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'aabcaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'tesst' $'tesst'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'ELBDOeWCp' $''
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'fodoctorx' $''
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'eighpeck' $''
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'dooctaaaaor' $'dooctaaaaor'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'Peter Piper picked a peck of picklled peppers' $'Peter Piper of peppers'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'wFZYzs' $''
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'The cat in tofhe aha t asat on thte mat' $'The cat in tofhe aha on mat'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'aa aaaa aaaaaa aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'wFZYs' $'wFZYs'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'doctaaaaorfoforr' $''
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'brown' $'brown'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'doctaaaaorfoftorr' $'doctaaaaorfoftorr'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'ffox' $''
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'nine' $''
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'Pk of pickled peppers' $'Pk of pickled peppers'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'a' $''
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'seven' $'seven'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'psomeicked' $''
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'aa aaa aaaaaaaa aaaaaaa' $'aa aaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'this is a test for prime numbers in words wit hin a sentence' $'is for prime numbers in words wit hin'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'doctthreefooftorr' $'doctthreefooftorr'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'abcyz' $'abcyz'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'browrn' $''
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'Peter Piper pipcked a peck of pickled peppers' $'Peter Piper pipcked of pickled peppers'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'picked' $''
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'tofhe' $'tofhe'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'wit' $'wit'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'aaa aaa aaaaaaaa aaaaaaa' $'aaa aaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'aaaaaaa' $'aaaaaaa'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'aabcnsatumbersaaaaa' $'aabcnsatumbersaaaaa'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'twnumboneers' $''
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'doctthrePeter Piper picked a peck of picklled peppersefooftorr' $'doctthrePeter Piper of'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'hat' $'hat'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'sciencedoctaaaaor' $'sciencedoctaaaaor'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'tbwnumboneers' $'tbwnumboneers'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'aa' $'aa'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa' $'aa aaa'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'three' $'three'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'lazy' $''
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'docctor' $'docctor'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'lazynumbers' $'lazynumbers'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'siis' $''
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'The quicdoctorown fox jumps over thed lazy dog' $'The quicdoctorown fox jumps dog'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'aha' $'aha'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'pipcked' $'pipcked'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'peppersefoofrtorr' $'peppersefoofrtorr'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'aaaaa' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'The cat in tofhe ahat sat onaabcnsatumbersaaaaa the mat' $'The cat in tofhe sat the mat'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'P' $''
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'Peter Piper pickepd a peck of picklled peppers' $'Peter Piper pickepd of peppers'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'browrnsix' $''
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'pickedwit' $''
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'science sofhas branches oaf' $'science oaf'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'aaaaaaaaaaaaaaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'aahin' $'aahin'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'one' $'one'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'aaaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'awordsbc' $''
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'browrisnsix' $'browrisnsix'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'science sofhas branches otwoaf' $'science'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaactor' $'aaatbwnumboneersa'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'Peter Piper psomeicked a peck of piP eter Piper picked a peck of pickled peppersckled peppers' $'Peter Piper of piP Piper of pickled peppers'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'abcppipeThears' $''
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'defghijklmnopqrstuvwxyzbrowrn' $'defghijklmnopqrstuvwxyzbrowrn'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'ahat' $''
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'fffopipersx' $'fffopipersx'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'asatdooctaaaaor' $''
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'cat' $'cat'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'thed' $''
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'abc' $'abc'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'si' $'si'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'ssi' $'ssi'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'piP' $'piP'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'doctaaaaoraahin' $''
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'has' $'has'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'Piper' $'Piper'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'psoed' $'psoed'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'jmumps' $''
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'caaaaaaaaaaaaaasixaaaaaaactor' $'caaaaaaaaaaaaaasixaaaaaaactor'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'aaaathteaaaaaaaaa' $'aaaathteaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'aa aaa aaaaaaaa aaaaabrowrnaa' $'aa aaa aaaaabrowrnaa'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'aa aaaa aaaaaa aaaapiPaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa aaaapiPaaaa'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'doctaaaaorrfoforor' $''
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'s' $''
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'fffox' $'fffox'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'oaf' $'oaf'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactoar' $''
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'The quicdoctorown fox jumps over thed layzy dog' $'The quicdoctorown fox jumps layzy dog'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'browrnjumps' $'browrnjumps'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'eter' $''
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'aaaAnaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'iss' $'iss'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor' $'aaaaaaa'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'bropickledn' $'bropickledn'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'PP' $'PP'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'oabcpipersttwoaf' $''
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'prime' $'prime'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'aa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'doctthrek of picklled peppersefooftorr' $'of'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'docttThehrek' $''
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'over' $''
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'ipicked' $'ipicked'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'brosiispickledn' $''
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'ccat' $''
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'quick' $'quick'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'Peter Piper psomeicked a epeck of piP eter Piper picked a peck of pickleld peppersckled peppers' $'Peter Piper epeck of piP Piper of peppers'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'fodoccto' $''
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'abcy' $''
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'pThe cat in the hat sat on the matrime' $'cat in the hat sat on the matrime'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'aassibcnsatumbersaaaaa' $''
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'uicdoctorown fox jumps over the lazy dog' $'fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'aa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaapicklledaaa' $'aa aaa'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'pickedquick' $'pickedquick'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'aahina' $''
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'abcppiapeTheaars' $''
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'pickeddquick' $''
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'aahinP eter Piper picked a peck of pickled peppersa' $'Piper of pickled'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'wiit' $''
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'doctthreefoolazynumbersftorr' $''
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'ahhat' $'ahhat'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'brosiispsickledn' $''
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'sentence' $''
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'P eter Piperkeepsrs' $''
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'pidckedwit' $''
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'doctoaaaaorfoforr' $'doctoaaaaorfoforr'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'atwohhat' $''
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'aahinP etpTheer Piper picked a peck of pickled peppersas' $'Piper of pickled'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'haas' $''
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'on' $'on'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'aaa aaa aaaaaaaa aaaaabrowrnaaaaaaaaaaaaaasixaaaaaaactora' $'aaa aaa'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'scxdLYL' $'scxdLYL'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'aahinP' $''
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'aaaaabrowrnaa' $'aaaaabrowrnaa'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'The cat min tofhe aha t asat on thte mat' $'The cat min tofhe aha on mat'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'witscience sofhas branchess oawf' $''
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'wsFZYzs' $'wsFZYzs'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'quuick' $''
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'aaaapiPaaaa' $'aaaapiPaaaa'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'abcyaabcaaaaaaz' $''
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'The quicdoctorown fox jumps over the ldog' $'The quicdoctorown fox jumps the'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'aaa aaa aaaaaaasixaaaaaaactora' $'aaa aaa'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'aaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaapiPaaaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'aaaaaaaaaaaaaaaaaaaactoar' $''
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'forx' $''
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'one two three four five six seven eight peppersnine' $'one two three six seven eight peppersnine'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'defghiabcpipersjklmnopqrstuvwxyzbrowrn' $''
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'eeter' $'eeter'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'aathedaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'aaaaaaaaaaapipersaaaaaaaaactoar' $'aaaaaaaaaaapipersaaaaaaaaactoar'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'doaa aaaa aaaaaa aaaaaaaa aaaaar' $''
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'one two three four five siThe quicdoctorown fox jumps over thed lazy dogx seven eight peppersnine' $'one two three siThe quicdoctorown fox jumps seven eight peppersnine'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'fffokeepsx' $''
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaeWCp' $'aaa'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'t' $''
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'fffopiprersx' $''
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'defghijklmnopqrstu' $''
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'eiPeter Piper picked a peck of picklled peppersghpeck' $'eiPeter Piper of peppersghpeck'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'quicdoctorown' $'quicdoctorown'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'acaaaaaaaaaaaaaasixaaaaaaactora' $'acaaaaaaaaaaaaaasixaaaaaaactora'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'abcppiapeaTheaars' $'abcppiapeaTheaars'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter' $'ewitscienaa aaappleaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'aaaaaaaaaaaaaaabrowrnaaaactor' $'aaaaaaaaaaaaaaabrowrnaaaactor'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'Peter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppers' $'Peter Piper apple day keeps the awayepd of peppers'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'bropickpleldn' $'bropickpleldn'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'pickediwit' $''
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'defghijkaaaalmnopqrstu' $''
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaatwnumboneersaaaaasixaaaaaaactor' $'aaatbwnumboneersa'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'quicka' $''
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'aawfoura' $''
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'qpThek' $''
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'doctthrePeter Piper picked a peck of pickllfed peppersefooftorr' $'doctthrePeter Piper of'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'aaaaaaaaaaaaaaaaaaaaaceeter' $''
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'pctwoicaaaaaad' $''
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'ffaaaaaaox' $''
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'spiP' $''
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'aaaapiThe cat in tofhe aha t asat on thte matPaaaa' $'cat in tofhe aha on'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'dtoctaaaaorrfoforor' $'dtoctaaaaorrfoforor'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'aaaaaaaaaaaaaaaaapicklledaaa' $''
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'ipipcked' $''
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'ly' $'ly'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'The quick broELBDOeWCp' $'The quick'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'Yzs' $'Yzs'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'apple' $'apple'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'aahihhna' $''
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'aa aaaa aaaaaaaa aaaaaaa' $'aa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'Tat on tmat' $'Tat on'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'aa aaa aaaaaabrowrnsixa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa' $'aa aaa aaaaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceeter' $'ewitscienaa aaappleaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'aaa aaaa aaaaaa aaaaaaaa aaaaahatapiPaaaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'quicdoctn' $''
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'aahinP etpTheer Pipaer picked a peck of picklersas' $'of'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'asatdooctor' $'asatdooctor'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'fthteffokeepsx' $''
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'twnumboeers' $'twnumboeers'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'ipickeed' $''
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'aaa aapeppersefooftorra aaaaaaasixaaaaaaactora' $'aaa aapeppersefooftorra'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'ahhateight' $''
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'brosiispicklledn' $''
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'aa aaa aaaaaaaa aaaaa aa' $'aa aaa aaaaa aa'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'ss' $'ss'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'docotthrek of picklled peppersefooftorr' $'of'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'aabcyaabcaaaaaaz' $''
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'The quicdoct fox jumps over the lazy dsog' $'The fox jumps the'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'ffaaaaahatapiPaaaaaaaaaaox' $''
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'quicdoct' $''
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'peck' $''
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'docotthrek' $''
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'aahinP eter Piper picked a peck of pickled peppersaeighpeck' $'Piper of pickled'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'one two three four five six seforxven eight nine' $'one two three six eight'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'bropickplpidckedwiteldn' $'bropickplpidckedwiteldn'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'tbwnumboneoers' $''
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'aahinP eter Piper piceppersa' $'Piper'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'doaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'sss' $'sss'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'etetpTheerest' $'etetpTheerest'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'aaatbwnumboneersadoctor' $'aaatbwnumboneersadoctor'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'ewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaapaaaaaaaaaaaaaaaaceePeterter' $'ewitscienaa aaappleaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'quickaaahinP' $''
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'aaa aaa aaaaaaaa aixaaaaaaactora' $'aaa aaa'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'aworddsbc' $''
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'eTtetpTheerest' $''
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'wordswsFZYdoctaaaaorrfofororzsaa aaaa aaaaaaaa aaaaaaa' $'aaaaaaa'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'matrime' $'matrime'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'faa aaaa aaaaaajmumps aaaaaaaa aaaathteaaaaaaaa aaaaaaaaaaaaaaaaaaaathteffokeepsx' $'faa'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'abcppipeTheminars' $'abcppipeTheminars'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'atwohsomehat' $''
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'wordds' $''
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'matsix' $''
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'lzazy' $'lzazy'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'caaaaaaaaaaaaaasixaor' $''
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'quuuick' $'quuuick'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'abcdefghaahinP eter Piper piceppersawxyz' $'Piper'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'hhin' $''
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'apbcppieminars' $''
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'aa aaa a' $'aa aaa'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'ipipckedapbcppieminars' $''
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'aaa aaa aaaaaaa a aaaaaaa' $'aaa aaa aaaaaaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'broELBDOeWCp' $''
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'ququicdoctorownn' $''
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'faa' $'faa'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'aaaaaaaaaaaaaaaaaaaaaeWCp' $''
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'scxdLYtwnumboeers' $'scxdLYtwnumboeers'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'fffopipersxeeter' $''
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'aThe ciat in tofhe aha t asat on thte mattwohhat' $'in tofhe aha on'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'pekck' $'pekck'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'doctthrek of picklrled peppersefooftorr' $'of'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'Anlazynumbers' $'Anlazynumbers'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'aabcyaabcaaaaaazjumps' $''
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'doctthrek of picklled peppersefooftorrccat' $'of'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'aathis is a test for prime numbers in words within a sentencebcaaaa' $'is for prime numbers in words'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa' $'aaa aaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'aabcaaa' $'aabcaaa'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'The ocat in tofhe ahat sat on the mat' $'The in tofhe sat on the mat'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'spiwiit' $'spiwiit'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'peppersghpecrk' $''
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'oone' $''
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'witscience sofhas branchessc oawf' $''
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'lazynumbrs' $''
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'abcdefghaahinP eter Pir piceppersawxyz' $'Pir'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'iPiper' $''
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaactorhers' $''
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'doaa aaatbwnumboneersa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaasixaaaaaaacator' $'aaatbwnumboneersa'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'aaatbwnumboneersa' $'aaatbwnumboneersa'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'browbn' $''
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'hin' $'hin'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'abcdefghijklmnopqrstuvwxabcppipeThearsyz' $''
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'dooctaaaaorbrowrnjumps' $''
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'aaa aaa aaaaaaa aa aaaaaaa' $'aaa aaa aaaaaaa aa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'aaaAnaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'dooctaaaor' $''
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'sefofrxven' $''
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'The onaabcnsatumbersaaaaaocat in tofhe ahat sat on the mat' $'The in tofhe sat on the mat'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'The cat in tofhe ahat saat onaabcnsatumbersaaaaa the mat' $'The cat in tofhe the mat'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'doctoaapsoedaaorfoforr' $''
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'Peter Piper pk of pipers' $'Peter Piper pk of'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'quicdoctorownaaa aaa aaaaaaaa aaaaaaa' $'aaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'az' $'az'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'ELquickaaahinPBDOeWCp' $''
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'one two three four five sieven eight peppersnine' $'one two three eight peppersnine'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'The quicdoct brosiispsickledn jumps over the lazy dsog' $'The jumps the'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'pickeduquick' $''
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'bfffopipersxeeterrown' $''
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'science sofhas branches oaffodoctorx' $'science'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'zudeU' $'zudeU'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'ff' $'ff'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'picklled' $''
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'picdoctaaaaorked' $''
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers' $''
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'sstofhe' $'sstofhe'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'bropipekckckpleldn' $''
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'aa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaainaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'sciencedoctaaaeaor' $''
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'Peter Piper pickAn apple a day keeps the doctor awayepd a peck of paicklled peppers' $'Peter Piper apple day keeps the awayepd of peppers'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'fodoceiPeter Piper picked a peck of picklled peppersghpeckcto' $'Piper of'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'aahidooctaaaaorbrowrnjumpsna' $''
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'aa aaa' $'aa aaa'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'Pk' $'Pk'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'peppersghpeck' $'peppersghpeck'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'cccat' $'cccat'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'iPithe quick brown fox jumps over the lazy dogper' $'quick brown fox jumps the'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'Paabcnsatumbersaaaaak' $''
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'aaaaaascience sofhas branches otwoaf' $'aaaaaascience'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'tthed' $'tthed'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'aaaAnaaaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'docttaaa aaa aaaaaaa a aaaaaaahrek of picklled peppersefooftorrccat' $'aaa aaaaaaa aaaaaaahrek of'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'lazyndooctaaaaorumbers' $''
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'aaaaaaaaaaaaa' $'aaaaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'aahidooctetpTheeraaaaorbrowrnjfodoceiPeter Piper picked a peck of picklled peppersghpeckctoumpsna' $'Piper of'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'aaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'seveen' $''
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'tbwnumrs' $''
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'pipP' $''
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'ascience some has branches ofaaapiPaaaa' $'has'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'docttaaa' $''
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'doctthrePetooftorr' $''
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'doctaaaaaor' $'doctaaaaaor'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'jmjps' $'jmjps'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'The cat in tofhe ahat saat onaabcnsatumberaaaaa the mat' $'The cat in tofhe the mat'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'science some has branchesone two three four five six seven eight peppersnine of' $'science has branchesone two three six seven eight peppersnine of'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'pepperseffoofrtorr' $''
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'picaaaad' $''
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'docotthrek of picklled peppersefThe quicdoctorown fox jumps over the ldogorr' $'of quicdoctorown fox jumps the ldogorr'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'the quick brown forx jumps over the lazy dog' $'the quick brown jumps the dog'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'peppersckled' $''
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'dooctor' $'dooctor'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'peppersas' $''
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'aaaaaaaaaaaaaaaaaaaeaaceeter' $''
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'peppersckleed' $'peppersckleed'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'within' $''
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'witscience sofhas branchess owawf' $'owawf'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'oaaf' $''
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'fffokeepshinx' $'fffokeepshinx'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'ahthat' $''
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'aaaaaaaaaaaaasixaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'abcdefghijklmnopqrsqtuvwxyz abc defghijklmnopqrstuvwxyz' $'abc defghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'pekkck' $''
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'awordsbcawf' $'awordsbcawf'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'apickeduquickaaAnaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'PkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat' $'PkPeter Piper apple day keeps the awayepd of peppersmattwohhat'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'pepperseffoofrtoorr' $'pepperseffoofrtoorr'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'aaa aaaa aapaicklleda aaaaaaaa aaaaahatapiPaaaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'quicdone two three four five six seforxven eight nineoctn' $'two three six eight'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'doaa aaaa aaaaaaa aaaaaaaa aaaaabcaaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor' $'aaaaaaa aaaaabcaaaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'twnusioeers' $'twnusioeers'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaAnaaaaaaaator' $'aaaaaaa aaaaa'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'The q brown fox jumps over the lazy dog' $'The brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'Peter Piper pipcked a peck of pickled ppeppersghpecrkeppers' $'Peter Piper pipcked of pickled'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'ayz' $'ayz'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'doumbersftorr' $'doumbersftorr'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'defghijkaaaalmnabcdefghaahinP eter Piper piceppersawxyzpqrstu' $'defghijkaaaalmnabcdefghaahinP Piper'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'fodtoctaaaaorrfofoaa aahina aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaarorx' $''
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'tofhhe' $''
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'abcppiaepeaTheaars' $''
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'jmjpps' $''
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'laozyndooctaaaaorumbers' $'laozyndooctaaaaorumbers'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'aa aaa aaaaaaseforxven aa aaaaaaa' $'aa aaa aa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'ELOeWCp' $'ELOeWCp'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'the quick breown forx jumps over the lazy dog' $'the quick jumps the dog'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'aa aaa aaaaaaaa aaaaabrdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaawrnaa' $'aa aaa aaaaabrdoaa'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'science seome has branches of' $'science seome has of'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa' $'aaa aaa'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'pickeduquickaaAnaaaaaaaaaator' $'pickeduquickaaAnaaaaaaaaaator'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'science sofhas bran ches otwoaf' $'science'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'twnipipckedumboneers' $''
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'piiP' $''
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'aasciencedoctaaaeaoraaaaaaaaaaa' $'aasciencedoctaaaeaoraaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'jmjpp' $'jmjpp'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'one two three four five six seven eight nineasatdooctaaaaor' $'one two three six seven eight nineasatdooctaaaaor'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'brownn' $''
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'quicdoneaaaAnaaaaaaaaaaaawrnaa' $''
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'aaaaaaaaaaaaaaaaaaaaaaceeter' $''
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'PaaaAnaaaaaaaatoriper' $''
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'YYzs' $''
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'Pk of pickledaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaa peppaers' $'Pk of aaa'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'defghiabcpipersjklmnopqrstuwn' $'defghiabcpipersjklmnopqrstuwn'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'ipipckpeppersghpeckctoumpsnaminars' $''
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'docrek' $''
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'ahaewitscienaa aahina aaaaaaaa aaappleaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaceeter' $'aaappleaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'brownnn' $'brownnn'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'aawfooura' $''
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'otwoaf' $''
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'oceiPeter' $''
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'doctoaaaaorfdoctthrePetooftorroforr' $''
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'woaaaaaaaaaaaaaaaaaaaardds' $''
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'Pet' $'Pet'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'quicdoctorownaaa aaa aaaaaaaaa aaaaaaa' $'aaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'caaaaaaaaaaaaaaaaaaaaaaceeteraaaaaaaaaaaaaasixaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'matrimecat' $''
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'ssentennce' $''
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'mkZrwvKDr' $''
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'ayabcy' $''
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'Peter Piper psomeicked a ppicklrledeck of pickled peppers' $'Peter Piper ppicklrledeck of pickled peppers'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'twnumboaaaaabrdoaaneers' $'twnumboaaaaabrdoaaneers'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'one two threne four five sieven eight peppersnine' $'one two eight peppersnine'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'Yzzfodoccotos' $'Yzzfodoccotos'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'aaa aaa aaaaaaaa aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabrowrnaa' $'aaa aaa'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'aahinP etpTheer Pipaer pickedeighpecka peck of picklersas' $'of'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'q' $''
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'The ceat in tofhe ahat sat on the mat' $'The in tofhe sat on the mat'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'The quicdoct fox jumps over the' $'The fox jumps the'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'doaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaAnaaapeppersckleedaaaaaaaaaaaaaactor' $'aaaaaaa'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'aaaapiatwohsomehatThe cadoctaaaaaort in tofhe aha t asat on thte matPaaaa' $'in tofhe aha on'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'pieckleld' $''
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'defghijklmnopqrstruvwxyz' $''
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'aa aaa aaaaaaseforxven aav aaaaaaa' $'aa aaa aav aaaaaaa'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'jjmummmps' $''
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'fodoctorox' $''
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'pThe cat in the hat saYzst on the matrime' $'cat in the hat on the matrime'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'clwZFZYz' $''
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'ZGmkXBsVH' $''
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'defghijkaaaalmnabcdefghaahinP' $'defghijkaaaalmnabcdefghaahinP'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'The cat in tofhe ahat sat at' $'The cat in tofhe sat at'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'ELBDkeepsOaa aaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaaeWCp' $'aaa'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'ofaaapiPaaaa' $''
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'onn' $'onn'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'e' $''
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'doctaaaaorlly' $'doctaaaaorlly'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'aabc' $''
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'aaaaabrdoaa' $'aaaaabrdoaa'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'quicdoc aaaaaaaaa aaaaaaa' $'quicdoc aaaaaaa'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'aa aahina aaaaaaaa aaaaaaaaaaaa aaaainaaaaaaaaaaaaaaa' $'aa'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'ipipckpepperckctoumpsnaminars' $'ipipckpepperckctoumpsnaminars'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'fodabcppiaepeaTheaarsoccto' $''
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'pepck' $'pepck'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'twnusioeeighters' $''
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'aav' $'aav'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'aaaaaaaaaaaaaaaaaaaatorhers' $''
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'piecklpeld' $''
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'The quiaaa aaa aaaaaaa a aaaaaaacdoctorown fox jumps over the lazy dog' $'The aaa aaaaaaa aaaaaaacdoctorown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'breown' $''
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'doaa aaaa aaaaaa aaaahhateightaaaaa aaaaaaaaaaaa aaaAnaaaaaaaaaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'aa aaa aThe cat in tofhe ahat sat ataaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaaaa' $'aa aaa cat in tofhe sat'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'olazynumbersn' $'olazynumbersn'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'doctthr picked a peck of picklled peppersefooftorr' $'doctthr of'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'docttaaa aaa aaaaaaa a aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of picklled peppersefooftorrccat' $'aaa aaaaaaa aaaaaaahreaaa aaa aaaaaaasixaaaaaaactorak of'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'twnumaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaatorhers' $'aaaaaaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'this is a test for prime numbers in words wit hhin a sentence' $'is for prime numbers in words wit'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'pk' $'pk'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'dogper' $''
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'quicdoctorownaaa aaa aaaffoxaaaaaa aaaaaaa' $'aaa aaaffoxaaaaaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'ofaaaaaaaaaaaaaaaaaaaaaaaaaapiPaaaapiPaaaa' $''
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'aaatbwnuoneersa' $''
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'aaAnaaaaa' $''
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'The q brown fox jumps over trhe lazy dog' $'The brown fox jumps dog'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'qpThekk' $'qpThekk'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'fodaapaicklledarox' $''
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'lyazy' $'lyazy'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'pThe cat in the hat sat on the maetrime' $'cat in the hat sat on the'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'prbreownime' $'prbreownime'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'doaa aaaa aaaaaaa aaaaaaaa aaaaa aaaaaator' $'aaaaaaa aaaaa'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'mecat' $'mecat'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'science some has branchesone two three four five six seven eightn peppersnine of' $'science has branchesone two three six seven peppersnine of'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'Peter Piper picked aa aaa aaaaaaaa aaaaa aaa peck of pickled peppers' $'Peter Piper aa aaa aaaaa aaa of pickled peppers'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'defghijkxlmnopqaaaarstruvwxyz' $'defghijkxlmnopqaaaarstruvwxyz'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'piawordsbciwit' $''
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'doctaaaaoorrfoforor' $'doctaaaaoorrfoforor'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'pseppersghpecrkree' $''
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'sieven' $''
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'aaaAnaaaaaaaaahinaaaaaaaaactor' $''
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'aasciencedocteaaaeaoraaaaaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'twnumaaaawapdoaa aaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aars' $''
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'tpipP' $'tpipP'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'dooctaaaaorbrowrcnjumps' $'dooctaaaaorbrowrcnjumps'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'dooctaaaaorbrwornjuwmps' $'dooctaaaaorbrwornjuwmps'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'aaaaaascience' $'aaaaaascience'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'aa aaaPkPeter Piper pickAn apple a day keeps the doctor awayepd a peck of picklled peppersmattwohhat' $'aa Piper apple day keeps the awayepd of peppersmattwohhat'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'witscience sofhas braninchess owawf' $'braninchess owawf'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'dehrek' $''
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'doctthrePetowitscience sofhas braoftorr' $''
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'x y z' $''
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'numbers' $'numbers'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'quicninek' $''
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'the quick brown fox jumps over the lazy twodog' $'the quick brown fox jumps the'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'this is a test for prime numbers foxin words within a sentence' $'is for prime numbers foxin words'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'quicniinek' $''
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'two' $'two'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'aone two three fou r five six seven eight nine' $'two three fou six seven eight'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'scPeterience some has branches of' $'has of'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'this is a test for prime numbers in wodaynce' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'twPetero' $''
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'numbeonrs' $''
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'wWFWJpaA' $''
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'science some has brsentencehes of' $'science has brsentencehes of'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'pceck' $'pceck'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'tesnumbeonrs' $''
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'some' $''
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'aonePiper two three fou r five six seven eight nine' $'two three fou six seven eight'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'twPro' $'twPro'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'aonepple' $''
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaA' $'wWFWJaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'aaaaaaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'The quick brown fox jumps over the lazy dogscPeterience some has branches of' $'The quick brown fox jumps the has of'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'twProo' $''
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'wWFWJaa' $'wWFWJaa'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'f' $''
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'quik' $''
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'the quick bazy dog' $'the quick dog'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'nusmbers' $''
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'o' $''
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'fThe cat in the hat sat on the mat' $'cat in the hat sat on the mat'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'quaoneppleek' $''
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'priime' $''
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'quicniscience some has inbrsentencehes ofinek' $'quicniscience has'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'aaaaaaaaaaaakeepsaaaaaaaapaAf' $'aaaaaaaaaaaakeepsaaaaaaaapaAf'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'this' $''
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaapaA' $'wWFWJaa aaaaaaa aaaaaaapsaaaaaonePiperaaaapaA'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'peppers' $'peppers'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'tesAnnumbeonrs' $''
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'apbcopqrstuvwxyz' $''
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'words' $'words'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'science some has brsentenncehes of' $'science has of'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'in' $'in'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'aaaaaaaaaaaakeepsatwPeteroapaA' $''
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'branches' $''
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'wordcats' $''
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'The q uick brown fox jumps brsentencehesterience some has branches of' $'The brown fox jumps has of'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'aaaaaaaaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'afThe cat in the hat sat on the mataa' $'afThe cat in the hat sat on the mataa'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'bazy' $''
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'r' $''
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'n' $''
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'ThAn apple a day keeps the doctor awaye cat in the hat sat on the mat' $'apple day keeps the awaye cat in the hat sat on the mat'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'Peter' $'Peter'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'wordcthe quick brown fox jumps over the lazy twodogats' $'quick brown fox jumps the'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'Ther quick brown fox jumps over the lazy dog' $'quick brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'science threesome has brsentencehes of' $'science has brsentencehes of'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'this is for prime numbers in wodaynce' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'science threesome has bcrsentencehes of' $'science has of'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'this is a tesninet for prime numbers in words within a sentence' $'is for prime numbers in words'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'aa aaaaa aaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaaaaaaaaaa' $'aa aaaaa'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'science threeshas brsentencehes of' $'science brsentencehes of'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'afThe Ther quick brown fox jumps over the lazy dogt on the mataa' $'afThe quick brown fox jumps the on the mataa'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'thhree' $''
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'this is for prime numbers ian wodaynce' $'is for prime numbers ian'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'quicnibazynek' $'quicnibazynek'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'mataa' $'mataa'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'twPettero' $''
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'aonepplee' $''
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'eZnNBxOH' $''
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'quicniscie some has inbrsentencehes ofinek' $'has'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'quicniscwodaynceience some has inbrsentencehes ofinek' $'has'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'ofinek' $''
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'overpceck' $''
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'nusmbscience some has brsentencehes ofers' $'has brsentencehes ofers'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'ofers' $'ofers'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'this is a test for prime numbers in woodaynce' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'wtwo' $''
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'nusmbscience' $''
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'aaaatwodogaa' $''
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'science threesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of' $'science threesquicniscience has has of'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'aone' $''
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'FwWFWJpaA' $''
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentence' $'thisscience has of is numbers in words'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'this is a atest for prime numbers in woodaynce' $'is atest for prime numbers in'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Ther quick brown fox jumps over the lazy do g' $'quick brown fox jumps the do'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'scPeterience some hacs branches of' $'of'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'priisiimofineke' $''
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'rtwPetero' $''
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'Peter Pkled peppers' $'Peter Pkled peppers'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'quipriisiimofinekek' $'quipriisiimofinekek'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'ni' $'ni'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'defghijklmnopqrstuvwxyz' $'defghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'the quk brown fox jumps over the lazy dog' $'the quk brown fox jumps the dog'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'peppeers' $''
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'thisscience threesome has bcrsentencehes of is a tesnappleime numbers in words within a sentenceaoe' $'thisscience has of is numbers in words sentenceaoe'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'priisiimofinTheke' $'priisiimofinTheke'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'twodogats' $''
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'threeshas' $''
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'eZnNBxOHAn' $''
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'threesome' $''
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'keeps' $'keeps'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'quicniscwodaynceience' $''
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'this is for prime numbers ian wodaynce o' $'is for prime numbers ian'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'niaonepplee' $'niaonepplee'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce' $'is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'The' $'The'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'ofinekome' $''
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'Peeter' $''
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'oveAn apple a day keeps the doctor awayr' $'oveAn apple day keeps the awayr'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'ninee' $'ninee'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaapsaaaaaonePiperaaaawtwopaA' $'wWFWJaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'lpZlaIbZZ' $''
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'pickled' $'pickled'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'uick' $''
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'eZnNBxOHH' $''
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'wordscience some has brseentenncehes ofs' $'wordscience has ofs'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'this is for prime numbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'this is a test for prime numbers in twodogatswords within a sentence' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'this is a test for prime numbers in inwordsentence' $'is for prime numbers in'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'ThAn apple a day kweeps the doctor awaye cat in the hat sat on the mat' $'apple day the awaye cat in the hat sat on the mat'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'quicnibaczynek' $''
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'ofoveAn apple a day keeps the doctor awayrek' $'ofoveAn apple day keeps the awayrek'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'ateest' $''
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'tuickesome' $''
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'An' $'An'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'An apple abcdefghijklmnopqrstuvwxyza day keeps thdoctor away' $'An apple day keeps'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'uithis is for prime numbersofers ian wodayncek' $'is for prime ian'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'eZnNaonepple' $''
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'apbcpoxyz' $''
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'rtwPro' $''
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'sentenceaoe' $'sentenceaoe'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'wodayncek' $''
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'peppeatesters' $'peppeatesters'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'aaaaaaaaaaaakeepsaaaaaaaaapaAf' $''
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'ThAn' $''
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'kekeps' $''
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'word' $''
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'aaaaaaaaaaaakeepsaaaaaaaapaA' $''
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'science' $'science'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA' $'wWwodayabcdefghijklmnopqrstuvwxyzFWJaaaaaaaapaA'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'kweeps' $''
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'bcrsentencehes' $''
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'nTThAn' $''
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'niaonepplquicniscwoodaynceienceee' $''
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'bcrsentebrseentenncehesnceheafThes' $''
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'thhreescience some has branches of' $'thhreescience has of'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'ThAn apple a day kweeps the doctor awaye cat in the ehat sat on the mat' $'apple day the awaye cat in the sat on the mat'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'scPeterienscience some has branches ofce' $'scPeterienscience has'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'owodayabcdefghijklmnopqrstuvwxyz' $''
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'quicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinek' $'hasthis is for prirs in'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'threesha' $''
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'ovrlazy' $'ovrlazy'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'quicniscience some has inbrsentencehesek' $'quicniscience has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'branchers' $''
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'ovekweeps awayr' $'awayr'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'wordrs' $''
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'tesnumbeonrrs' $'tesnumbeonrrs'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'tukickesome' $'tukickesome'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'The quick brown fox jumps over the lazyo dog' $'The quick brown fox jumps the lazyo dog'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'inwordsentence' $''
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'numbersofers' $''
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'nusmbscience some has brsentwProtencehess ofers' $'has brsentwProtencehess ofers'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'doctorover' $''
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'sat' $'sat'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'aaaaapeppeatestersaaaaaaaakeepsatwPeteroapaquipriisiimofinekekA' $''
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'quicniscienthe quick brown fox jumps over the lazy dogce some has inbrsentencehesek' $'quick brown fox jumps the dogce has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'the quicik bazy dog' $'the dog'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'quicniscienthe quick brown fox jutmps over the lazy doegce some has inbrsentencehesek' $'quick brown fox the has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'abcdefghijklmnopqrstuvwxyza' $''
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'ofce' $''
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'bnusmbers' $''
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'zYwjhBCYS' $''
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'dog' $'dog'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'oveorpceck' $''
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'woodaynce' $''
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'bazyover' $''
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'pkweeps' $'pkweeps'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abdefghijklmnopqrstuvwxyznce' $'is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'quicniscience' $'quicniscience'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'oveAn apple a day keeplpZlaIbZZs the doctor awayr' $'oveAn apple day the awayr'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'aaaaaaaaaaaakeepsatwPaeteroapaA' $'aaaaaaaaaaaakeepsatwPaeteroapaA'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'ttukickesomeowodog' $''
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'Ther quick brown fox jumps over the lazydog' $'quick brown fox jumps the lazydog'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'qnuicniscience' $''
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'the quick bazdy dog' $'the quick bazdy dog'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA' $'wWFWJaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'aonePiper' $''
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'thia tesnappleime numbers in words within a sentenceaoe' $'numbers in words sentenceaoe'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'niaonepplquicniscwoodaynceiencawayreee' $''
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'oveAn' $'oveAn'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'eZnNaonepplThe quick brown fox jumps over the lazy dogscPeterience some has branches ofe' $'quick brown fox jumps the has ofe'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'scPeterience' $''
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'ofoveAn apple a day keepsrek' $'ofoveAn apple day'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'numbeonwithins' $''
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'ofcfe' $'ofcfe'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'wodayabcdefghijpklmnopqrstuvwxfivec' $''
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'this is a atoverest for priquikme numbers in woodaynce' $'is for numbers in'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'Th' $'Th'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'owodayabcdefghijklmnopqrstuyz' $'owodayabcdefghijklmnopqrstuyz'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'threThe quick brown fobranchesx jumps over the lazy doge' $'threThe quick brown fobranchesx jumps the'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'doge' $''
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'tesAnnumbe' $''
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'twPaaaaaaaaaaaakeepsaaaaaaaaapaAfero' $''
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'TTh' $'TTh'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'awayr' $'awayr'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'away' $''
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'twodogatswords' $''
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'i' $''
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'oe' $'oe'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'one two ht nine' $'one two ht'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'wWFWJaa aaaa aaaaaaaa aA' $'wWFWJaa aA'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'quicniscienthe quick brown fox jutmps over the lazy doegcem some has inbrsentencehesek' $'quick brown fox the doegcem has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'twPrroo' $'twPrroo'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'this is for primeu numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvwxyznce' $'is for numbers in wodayabcdefghijklmnopqrstuvwxyz abc'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'nusmbeaonePiperrs' $'nusmbeaonePiperrs'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'aonple' $''
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'twPPtettero' $'twPPtettero'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'Pkled' $'Pkled'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'quicnik' $'quicnik'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'thpriquikmee quick brown fox jumps over the lazy twodog' $'quick brown fox jumps the'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'wWFpeppeatestersWJpaA' $''
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'quicnibathis is a tesninet for prime numbers in words within a sentencezynwordscienceek' $'is for prime numbers in words'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'abcdefghijklmnopqrstuvwxyz abc defghquicniinekijklmnopqrstuvyz' $'abc defghquicniinekijklmnopqrstuvyz'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'twPPtetteroaaa' $''
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'ofe' $'ofe'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'this is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc defghijklmnopqrstuvzwxyznce' $'is for prime numbers in wodayabcdefghijklmnopqrstuvwxyz abc'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'day' $'day'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'wodayatbcdefghijpklmnopqrstuvwxfivec' $''
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'pr' $'pr'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'brseentenncehesPiper' $''
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'lpZltwProaIlbbZZZ' $'lpZltwProaIlbbZZZ'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'inwoovekwnusmbscienceeepbrsentencehesteriencerrdseintence' $''
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'foxin' $'foxin'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'numbbeonrs' $''
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'pecck' $'pecck'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'thdoctor' $''
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'thinuquaoneppleekin wooinbrsentencehesekdaynce' $'thinuquaoneppleekin'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'awaye' $'awaye'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'this is for prime rnumbers in wodayabcdefghijklmnopqrstuvwxfivec defghijklmnopqrstuvwxyznce' $'is for prime in'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'The cat in the hat squicniscience some has inbrsentencehes ofinekat on the mat' $'The cat in the hat has on the mat'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'nin' $'nin'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'oveAn appTher quick brown fox jumps over the lazy dogle a day keeplpZlaIbZZs the tor awayr' $'oveAn appTher quick brown fox jumps the dogle day the tor awayr'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'uithis is for prime numbersofers ian wodayncekthdoctor' $'is for prime ian wodayncekthdoctor'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'keeThekps' $''
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'overThAn apple a dator awaye cat in the ehat sat on the mat' $'apple dator awaye cat in the sat on the mat'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'thhtree' $'thhtree'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'numbeonbcrsentencehess' $''
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'Ther quick brown fox jumps opriimever the lazy do g' $'quick brown fox jumps the do'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'eZnNadefghquicniinekijklmnopqrstuvyzple' $''
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'tpeppeersuickesome' $''
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'tukicokesome' $''
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'ovrlazuicky' $'ovrlazuicky'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'Peter Piper pickernumbersd a peck of pickled peppers' $'Peter Piper of pickled peppers'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf' $'aaaaaaaaaaaakeepsaaaaainbrsentencehesekaaaapaAf'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'twto' $''
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'wodaynek' $''
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'fobranchesx' $'fobranchesx'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'numbeonfoxbcrsentencehess' $''
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'wodayne' $'wodayne'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'quipriistestiimofinekek' $'quipriistestiimofinekek'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'oveeorpceck' $'oveeorpceck'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'owhatordsce' $'owhatordsce'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'Ther quieightx jumps over the lazydog' $'jumps the lazydog'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'oifinek' $'oifinek'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'this is aa atest for prime numbers in woodaynce' $'is aa atest for prime numbers in'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'quicinbrsentencehesekniinek' $''
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'quicniscienthe' $''
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'eiginbrsentencehesht' $''
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'tneesnumbeonrrs' $''
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'ovrlazcuicky' $''
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'ovrpceck' $''
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'quiicniscwodaynceience' $''
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'sciequipriisiimofinekeknce' $''
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'brseentenncehesPipwWFWJaa aaaa aaaaaaaa aAer' $''
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'ffaaaaaaa' $''
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'peecc' $'peecc'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaaaaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA' $'wWFWJaa aaaaaaa aaaaaaaaaaaakeepsaaaaaaaapaaA'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'ofinekat' $''
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'quicniscienthee has inbrsentencehesek' $'has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'twwo' $''
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'primme' $''
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'thia tes nappleime numbers in words within a sentenceaoe' $'tes numbers in words sentenceaoe'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'An apple abcdefghijklmnopqrstuvwmxyza day keeps thdoctor away' $'An apple day keeps'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'nusmnbscience' $'nusmnbscience'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'Peter Pkled nusmbsciencepeppers' $'Peter Pkled nusmbsciencepeppers'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'numbeonfoxbcrsseentencehess' $''
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'owodayabcdefghijklthe quick bazdy dogz' $'quick bazdy'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'ofnineece' $''
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'thi test for prime numbers in twodogatswords within a sentence' $'thi for prime numbers in'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'awthpriquikqmeeayrek' $''
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'thpriquikmee quick brown fox jumhe lazy twodog' $'quick brown fox jumhe'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'aoneoverpplee' $'aoneoverpplee'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'aaaaapeppeatestersaaaaaaaaPeteroapaquipriisiimofinekekA' $''
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'The qence some has branches of' $'The qence has of'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'wtowo' $'wtowo'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'thhreescience' $'thhreescience'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'Ther quick brown fox jumps mover the lazydog' $'quick brown fox jumps mover the lazydog'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'qquik' $'qquik'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'brseentenncwWFWJaaehesPipwWFWJaa' $''
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'wodayncekthdoctor' $'wodayncekthdoctor'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'owodayabcdefghiijklmnopqrstuyz' $''
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'aaaa' $''
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'nummrbbeonrs' $''
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'pcpeck' $''
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'foxina' $''
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'wordthinuquaoneppleekincats' $''
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'thpriquikmee' $''
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'this is a test for prime numbers in twodogatswocrds within athis senthreesquicnisciencetence' $'is for prime numbers in athis'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'owodayabcdefghijklthe' $''
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'qone two three four five six seven eight nineuicnibaczynek' $'two three six seven eight nineuicnibaczynek'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'odogAn apple a day keeps the doctor away' $'apple day keeps the'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'science threeshas brsentencniaonepplquicniscwoodaynceiencawayreeeehes of' $'science of'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'quiicniscwoidaynceience' $'quiicniscwoidaynceience'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'priimme' $'priimme'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'neZnNBxOHH' $''
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'wordwodayabcdefghijpklmnopqrstuvwxfivec' $''
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'fVLkz' $'fVLkz'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'qf' $'qf'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'quicnisciencethree some has inbrsentencehes ofinek' $'has'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'Thhe' $''
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'abcdefghijklmnopqrstuvbrseenteenncwWFWJaaehesPipwWFWJaawxyza' $''
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'aaaaquicnissixcience' $''
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'ofinekpr' $''
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'aoonpple' $''
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'science some has branhacses of' $'science has of'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'science thrseesquicniscience some has inbrsentencehes ofinekome has bcrsentencehes of' $'science has has of'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'ThAn apple a day keeps the doctor awaye cat inh the hat sat on the mat' $'apple day keeps the awaye cat inh the hat sat on the mat'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'thhreescience sbrsentennceheses of' $'thhreescience sbrsentennceheses of'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'bcrsethe quick bazy dogntebrseentenncehesnceheafThees' $'quick'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'wordors' $'wordors'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'wWFWJaa aaaa aaaaaaa aaaaaaaa aaaaatpeppeersuickesomeaaaaaaa aaaaaaaTherawithinaaaakeepsaaaaaaaapaA' $'wWFWJaa aaaaaaa'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'ThAn apple a day kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat' $'apple day the awaye cat hasin the hat sat on the'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'ovrlazuy' $''
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'kekepsrek' $''
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'ht' $'ht'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'woodayndce' $''
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'ovrlazuthia tesnappleime numbers in words within a sentenceaoofcfeeicky' $'ovrlazuthia numbers in words'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'ovrlazuthia' $'ovrlazuthia'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'qq' $'qq'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'thpriquikmeeg' $'thpriquikmeeg'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'oveeAn' $''
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'wsords' $''
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'science threesome has brsscience some has branhacses ofentencehes of' $'science has has of'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'athis' $'athis'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'wsds' $''
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'this is a atest for prisme numbers in woodaynce' $'is atest for numbers in'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'wWFW' $''
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'quicniscie some haswodaynek inbrsentencehes ofinbrseentenncehesPipwWFWJaaek' $'haswodaynek ofinbrseentenncehesPipwWFWJaaek'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'Peetquiker' $''
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'quicniscienthe qui dogce some has inbrsentencehesek' $'qui dogce has inbrsentencehesek'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'keepsrek' $''
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'ThAn apple a dayovrlazy kweeps the doctor awaye cat hasin the hat sat on the mawWFWJaat' $'apple the awaye cat hasin the hat sat on the'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'ovrlazuthian' $''
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'Pquicniscienthe quick brown fox jumps over the lazy dogce squicninekas inbrsentencehesekeeter' $'quick brown fox jumps the dogce'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'ofineat' $'ofineat'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'An apple a lazyoday keeps the doctor away' $'An apple keeps the'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'oveAn apple a day keeps the dooctor awayr' $'oveAn apple day keeps the dooctor awayr'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'gthhtree' $''
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'aonePiper two three fou r five six seven eight ngine' $'two three fou six seven eight ngine'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'wcordcats' $''
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'nusmbscience some has bProtencehess ofers' $'has bProtencehess ofers'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'owodayabcdefghiijklmnoptwodogatswordsqrstuyz' $''
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'daywodayabcdefghijklmnopqrstuvwxyz' $''
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'nusmnbscienquicniscie some hasthis is for prirs in wodaynce inbrsentencehes ofinekce' $'hasthis is for prirs in'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'tesAnnumbonrs' $'tesAnnumbonrs'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'ineZnNaoneppleo' $''
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'thia tes nappleime numbers in words within a sentedogenceaoe' $'tes numbers in words'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'threeshowodayabcdefghijklmnopqrstuyza' $'threeshowodayabcdefghijklmnopqrstuyza'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'afThe Ther quick brown fox jumps over the lazy doe mataa' $'afThe quick brown fox jumps the doe mataa'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'jumhewPro' $''
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'aone tnwo three fou r five six seven eight nine' $'three fou six seven eight'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'priisiiomofinTheke' $''
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'fobrancheovrlazuthiansx' $'fobrancheovrlazuthiansx'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'wodayatbcdepfghijpklmnopqrstuvwxfivec' $'wodayatbcdepfghijpklmnopqrstuvwxfivec'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'cdTOCiFqP' $''
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'uithis ittukickesomeowodogs for prime numbersofers ian wodayncek' $'for prime ian'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'pe' $'pe'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'bcrsentenncehes' $''
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'eofcfe' $''
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'aa aaaaa aaaaaa aaaaaaaa bcrsentebrseentenncehesnceheafThesaaaaaaaa' $'aa aaaaa'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'thinuquaoneppleekin' $'thinuquaoneppleekin'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'qnumbbeonrs' $'qnumbbeonrs'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'doegcem' $'doegcem'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'aopneppnle' $''
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'aaaaaaaaaaaakeepsaaaaaaaaptwPaaaaaaaaaaaakeepsaaaaaaaaapaAferoaA' $''
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'one two three quicniscie some has inbrsentencehes ofinekfour five six seven eight nine' $'one two three has six seven eight'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'mat' $'mat'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'thhreescience sbrsentenncethreeheses of' $'thhreescience of'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'aaaaapeppeatestersaaaaaaaaPeteroapaqauipriisiimofinekekA' $''
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'aoonlpple' $''
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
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
