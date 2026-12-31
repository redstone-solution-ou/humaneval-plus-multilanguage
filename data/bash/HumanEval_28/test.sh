source ./solution.sh

# check CASE EXPECTED [STRING...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  # The final "x" keeps the trailing newlines of the output.
  got=$(concatenate "$@"; printf x)
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"$'\n'
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $''
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'xyz' $'x' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'xyzwk' $'x' $'y' $'z' $'w' $'k'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'applebananaorange' $'apple' $'banana' $'orange'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'pythonisagreatlanguage' $'python' $'is' $'a' $'great' $'language'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'RockPaperScissors' $'Rock' $'Paper' $'Scissors'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'123456789' $'123' $'456' $'789'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'Hello' $'Hello'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'hello' $'hello'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'world' $'' $'world'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'Pythonisaprogramminglanguage' $'Python' $'is' $'a' $'programming' $'language'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'a' $'a'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'pythonispythonhelloagreatlanguageis' $'python' $'is' $'pythonhello' $'a' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'Helloworld' $'' $'Hello' $'world'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'pythonispythonhelloapyothonhellogreatlanguageis' $'python' $'is' $'pythonhello' $'a' $'pyothonhello' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'1323pythonhello789' $'1323' $'pythonhello' $'789'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'pythonispythonhellogreatlanguageis' $'python' $'is' $'pythonhello' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'pythonislaPapernguagelanguage' $'python' $'is' $'laPapernguage' $'language'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'Paperwoorld' $'Paper' $'woorld'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'Helloworld' $'Hello' $'world'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'pythoni456ispyothonhellolanguage' $'python' $'i456' $'is' $'pyothonhello' $'language'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'applei456bananaorangeapple' $'apple' $'i456banana' $'orange' $'apple'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'pythonagreatlanguagelanguage' $'python' $'a' $'great' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'Scissorspythonagreatlanguagelanguage' $'Scissors' $'python' $'a' $'great' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'hellbananaohello' $'hellbananao' $'hello'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'pythonagreatlanguagelanguagepython' $'python' $'a' $'great' $'language' $'language' $'python'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'pythongreatlanguagelanguagepythoonpython' $'python' $'great' $'language' $'language' $'pythoon' $'python'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'PaperScissorslanguage' $'Paper' $'Scissorslanguage'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'oran456geapplebananaorange' $'oran456ge' $'apple' $'banana' $'orange'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'Helloworldworld' $'Hello' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'pythonispythonhelloagreatlanguageisis' $'python' $'is' $'pythonhello' $'a' $'great' $'language' $'is' $'is'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'RockPaperScisi456bananasoorsScissoors' $'Rock' $'Paper' $'Scisi456bananasoors' $'Scissoors'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'HellooHellowordldworld' $'Helloo' $'Hello' $'wordld' $'world'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'pythonislaPapernguagelanguagelanguage' $'python' $'is' $'laPapernguage' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'Helloworld' $'' $'Hello' $'world' $''
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'pythonagreatlanguagepythlaPapernguageonlanguage' $'python' $'a' $'great' $'language' $'pythlaPapernguageon' $'language'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'HellooHellowordldworldwordld' $'Helloo' $'Hello' $'wordld' $'world' $'wordld'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'PaperHellowoorld' $'Paper' $'Hello' $'woorld'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'1323789' $'1323' $'789'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'1323great789' $'1323' $'great789'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'pythongreatlanguagelanguagelaHelloonguagepythoonpythonpython' $'python' $'great' $'language' $'language' $'laHelloonguage' $'pythoon' $'python' $'python'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'orana45e6geapplebananaorange' $'orana45e6ge' $'apple' $'banana' $'orange'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'orldHelloworldworld' $'orld' $'Hello' $'world' $'world'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'applei456bananaapple' $'apple' $'i456banana' $'apple'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'pythonagreatlanguagelanguagea' $'python' $'a' $'great' $'language' $'language' $'a'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'hellbananao789' $'hellbananao' $'789' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'hell' $'hell'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'pythonislaPapernguagelaPaapernguagelanguagepython' $'python' $'is' $'laPapernguage' $'laPaapernguage' $'language' $'python'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'1323pythonhello789pythonhello' $'1323' $'pythonhello' $'789' $'pythonhello'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'pythonaaisagreatlanguage' $'python' $'aa' $'is' $'a' $'great' $'language'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'laPapernguage' $'' $'laPapernguage' $'' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'language' $'language' $'' $''
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'' $''
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'pythonisagereatlanguage' $'python' $'is' $'a' $'gereat' $'language'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'pythonisaprogrammgingPythonlanguagegereat' $'python' $'is' $'a' $'programmging' $'Python' $'language' $'gereat'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'orldHelloworldworldHello' $'orld' $'Hello' $'world' $'world' $'Hello'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'Helloworldaa' $'' $'Hello' $'worldaa' $''
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'pythoon1323789' $'pythoon' $'1323' $'789'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'13237891323' $'1323' $'789' $'1323'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'i456bananaorange' $'i456banana' $'orange'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'orana45e6geapplebanaworldaanabananaorange' $'orana45e6ge' $'apple' $'banaworldaana' $'banana' $'orange'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'rPaperPeaperHellowoorldPaper' $'rPaper' $'Peaper' $'Hello' $'woorld' $'Paper'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'rPaperPeaperHellowoorldPaperrPaper' $'rPaper' $'Peaper' $'Hello' $'woorld' $'Paper' $'rPaper'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'pythoon1323789pythoon' $'pythoon' $'1323' $'789' $'pythoon'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'pythonispythonhelloapyothonhellopythgreat789ongreatlanguageis' $'python' $'is' $'pythonhello' $'a' $'pyothonhello' $'pythgreat789on' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'orldHellopythlaPapernguageonworldworldaa' $'orld' $'Hello' $'pythlaPapernguageon' $'world' $'worldaa'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'1323789pythonhello' $'1323' $'789' $'pythonhello'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'123456' $'123' $'456'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'worldbananaorange' $'world' $'banana' $'orange'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'pythoon1323ppythonhelloythoon789pythoon' $'pythoon' $'1323' $'ppythonhelloythoon' $'789' $'pythoon'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'oran456gebananaorangeoran456ge' $'oran456ge' $'banana' $'orangeoran456ge'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'pythonlaPapernguagelaPapernguagelanguage' $'python' $'laPapernguage' $'laPapernguage' $'language'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'pythonispythonhelloapyothonhellopythgreat789ongreatlanguageislanguage' $'python' $'is' $'pythonhello' $'a' $'pyothonhello' $'pythgreat789on' $'great' $'language' $'is' $'language'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'applei456bananaapplei456banana' $'apple' $'i456banana' $'apple' $'i456banana'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'sisPythonisaprogramminglanguage' $'sis' $'Python' $'is' $'a' $'programming' $'language'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'sis1323789' $'sis' $'1323' $'789'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'i456bananappythonhelloythoonai456banana' $'i456banana' $'ppythonhelloythoon' $'a' $'i456banana'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'pythonispythonhellopyothonhellogreatlanguageis' $'python' $'is' $'pythonhello' $'pyothonhello' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'oran456geapplebananaorangeorange' $'oran456ge' $'apple' $'banana' $'orange' $'orange'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'pythonagreatlanguagepython' $'python' $'a' $'great' $'language' $'python'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'oran456gebanaorangeoran456ge' $'oran456ge' $'bana' $'orangeoran456ge'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'Rockorangeoran456geScisi456bananasoorsScissoors' $'Rock' $'orangeoran456ge' $'Scisi456bananasoors' $'Scissoors'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'pythonisagreatisis' $'python' $'is' $'a' $'great' $'is' $'is'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'Paperpythonisagereatlanguage' $'Paper' $'python' $'is' $'a' $'gereat' $'language'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'ispythonhellogreatlanguageis' $'is' $'pythonhello' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'pythonalanguagegreatlanguagepythlaPapernoguageonlanguage' $'python' $'a' $'language' $'great' $'language' $'pythlaPapernoguageon' $'language'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'pythonagreatapplepythlaPapernguageon' $'python' $'a' $'great' $'apple' $'pythlaPapernguageon'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'pythoon1323pythoon' $'pythoon' $'1323' $'pythoon'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'worldbananaorang' $'world' $'banana' $'orang'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'orldHelloworldworldworldorld' $'orld' $'Hello' $'world' $'world' $'world' $'orld'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'pythonispyothonhellopythonhelloagreatlanguageis' $'python' $'is' $'pyothonhello' $'pythonhello' $'a' $'great' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'islaPapernguagelaPaapernguagelanuagepythonlaPapernguage' $'is' $'laPapernguage' $'laPaapernguage' $'lanuage' $'python' $'laPapernguage'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'ScissorslanguageHellooHellowordldworldwordld' $'Scissorslanguage' $'Helloo' $'Hello' $'wordld' $'world' $'wordld'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'pythongreatlanguagelanguage' $'python' $'great' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'Helloo' $'Helloo'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'laPapernguage' $'' $'laPapernguage' $'' $'' $'' $'' $''
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'HelloHello' $'Hello' $'Hello'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'pythonislanguagelanguage' $'python' $'is' $'language' $'language'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'pythonispythonhelloapyothonhellolanguageis' $'python' $'is' $'pythonhello' $'a' $'pyothonhello' $'language' $'is'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'RRockPaperScissors' $'R' $'Rock' $'Paper' $'Scissors'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'12345678910' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'aababcabcdabcdeabcdef' $'a' $'ab' $'abc' $'abcd' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'Hello, World!' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'Thequickbrownfoxjumpsoverthelazydog' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'123456789101112131415161718' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'1232\xf0\x9f\xa6\x8c45678910' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumps' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'wowod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'a' $'wood'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'2' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\n\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them' $'be'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'wooodHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'woood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xe2\x98\x85has\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf18' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'18'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'1234678910' $'1' $'2' $'3' $'4' $'' $'6' $'7' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'Thisisalonglistbetweennofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe' $'This' $'is' $'a' $'long' $'list' $'betweenn' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them' $'be'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xe2\x98\x851\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x851' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'Howmuchwoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifacouldchuckwood' $'How' $'much' $'wood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf16\xf0\x9f\xa6\x9b\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'16' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'\xf0\x9f\x98\x80this\xf0\x9f\xa7\x90spaces\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHow' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'HowmuchwoodwouldawoodchuckchuckifawoodchuckcouldwoodHowwood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How' $'wood'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'HowmuchwoodwouldachuckifaaawoodchuckcouldwoodHow' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'aa' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90spaces\xe2\x98\x85has\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'123456789105' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'5' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'Hello123orld!Hello, World!' $'Hello123orld!' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'Howwoodwouldawoodchuckchuckifawoodchuckcouldchuck' $'How' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'hello\nworld7' $'hello\nworld' $'7'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90spaces\xe2\x98\x851\xe2\x98\x85!\xe2\x98\x85' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x851' $'\xe2\x98\x85' $'!' $'\xe2\x98\x85'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'aababcabcdabcde' $'a' $'ab' $'abc' $'abcd' $'abcde'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8aquick\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89could\xf0\x9f\x90\xa2!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'quick' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'could\xf0\x9f\x90\xa2' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumps' $'hello\nworld' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcould' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spac13s\xe2\x98\x851\xe2\x98\x85' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spac13s' $'\xe2\x98\x851' $'\xe2\x98\x85'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'string1232\xf0\x9f\xa6\x8c45671or8910' $'string' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'1or' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'Howmuchwoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifachuckwood' $'How' $'much' $'wood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'a' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'HwHowmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'Hw' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'lHello, W,orld!Hello, World!Hello, W,orld!' $'lHello, W,orld!' $'Hello, World!' $'Hello, W,orld!'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldchuckwoood' $'Hw' $'How' $'much' $'woHwod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'woood'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'12345678910list5' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'1234567891055' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5' $'5'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'Howmuchwoodawoodchuckchuckifacouldchuckwood\xf0\x9f\x90\xa8' $'How' $'much' $'wood' $'a' $'woodchuck' $'chuck' $'if' $'a' $'could' $'chuck' $'wood' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\xa2'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumps' $'12' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuckwoodcould' $'How' $'much' $'wowod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'could'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'chukck' $'if' $'a' $'woodchuck' $'could' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'12345678555910list5' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafHow\xf0\x9f\xa6\x8cany\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'How\xf0\x9f\xa6\x8c' $'any' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'123456\xe2\x98\x8578555910list5' $'1' $'2' $'3' $'4' $'5' $'6' $'\xe2\x98\x85' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'HowmuchwvSoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifachuckwoodwood' $'How' $'much' $'wvSood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'a' $'chuck' $'wood' $'wood'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'12jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps' $'12' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'123456789102' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'HowmuchwoodwouldachuckifawoodchuckcouldwoodHow' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'Howmuchwouldawoodchuckchuckifawoodchuckcould' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHow' $'This' $'mucch' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'Thequickbrownfoxjumpsoverthelazydogquick' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog' $'quick'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewleineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewleines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'Hello, World!Hellsingleo, World!' $'Hello, World!' $'Hellsingleo, World!'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'HowmuchwvSoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifachuckwoodwoodmuch' $'How' $'much' $'wvSood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'a' $'chuck' $'wood' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'12456789102' $'1' $'2' $'' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'Howmuchwoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifacouldchuckwooda' $'How' $'much' $'wood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'a' $'could' $'chuck' $'wood' $'a'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworld' $'hello\nworld' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Howmuchwoodawoodchuckchuckifacouldchuckwood' $'How' $'much' $'wood' $'a' $'woodchuck' $'chuck' $'if' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'hello\nworld77' $'hello\nworld' $'7' $'7'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuch' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'Hello, World!list' $'Hello, World!' $'list'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'Howmucuhwoodwouldawoodchuckchuckifawoodchuckcould' $'How' $'mucuh' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'wooodHowwoodawoodchuckchuckifawoodchuckcouldchuckwood' $'woood' $'How' $'wood' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'Howmuchwowodwouldawoodchuckchuckifawoodchuckcouldchuck\xf0\x9f\x90\xafwood' $'How' $'much' $'wowod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'\xf0\x9f\x90\xaf' $'wood'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums' $'12' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'Thisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthembe' $'This' $'is' $'a' $'long' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them' $'be'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'string1232\xf0\x9f\xa6\x8c45671or89' $'string' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'1or' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'1234\xf0\x9f\x8c\x9e5678555910list51list' $'1' $'2' $'3' $'4' $'\xf0\x9f\x8c\x9e' $'5' $'6' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5' $'1' $'list'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2118\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'118' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\x90\xaf'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'Howmuchwoodawoodchuckifacouldchuckwood' $'How' $'much' $'wood' $'a' $'woodchuck' $'if' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'Howmuchwoodwouldachuckifaaawoodchuckcouldwood' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'aa' $'woodchuck' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'Thisisalonglistofstringsspcacesthatneedstobeconcatenatedintoasinglestringwithoutanyextraspacesorcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'spcaces' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa87\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'7\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'Howmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwould' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much' $'would'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'ThismucchHowmuchwoodwouldachuckifawoodchuckcouldwoodHowwould' $'This' $'mucch' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How' $'would'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'chukck' $'if' $'a' $'woodchuck' $'could' $'wood' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'\xf0\x9f\x98\x80Hw\xe2\x98\x85\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90spaces\xe2\x98\x85has\xe2\x98\x85ithis!\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'\xf0\x9f\x98\x80' $'Hw\xe2\x98\x85' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'ithis' $'!' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!' $'Hello123orld!' $'Hello, World!' $'Hello, World!' $'Hello, World!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'hello\nw555orldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstring' $'hello\nw555orld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\n\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcouldchuckwoodwoodmuch' $'woood' $'How' $'much' $'wood' $'into' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'aa' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'HowmuchwowodawoodchuckchuckifawoodchuckcouldchuckHow' $'How' $'much' $'wowod' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'How'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'12345678910\xe2\x98\x8515' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'\xe2\x98\x851' $'5'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hellld' $'this\nstring\nhas\nmultiple\nnewleines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'Howch\xf0\x9f\x8c\x9euckmuchwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchwouldwould' $'How' $'ch\xf0\x9f\x8c\x9euck' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much' $'would' $'would'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'Howmuchwoodawoodchucmucchkifacouldwood' $'How' $'much' $'wood' $'a' $'woodchucmucchk' $'if' $'a' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'12456667895' $'1' $'2' $'4' $'5' $'6' $'66' $'7' $'8' $'9' $'5'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'abcabcd' $'abc' $'abcd'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'Thequickbrownfoxjumpsoverthelazydogover' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog' $'over'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'Howmuchwoodwouldawoodchuckchuckchukckifawoodchuckcouldchuckchthis\nstring\nhas\nmultiple\nnewleinesukckwoodchuckchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'chukck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'chthis\nstring\nhas\nmultiple\nnewleinesukck' $'woodchuck' $'chuck'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\xa210\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\xa210' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'aababcabcd\xf0\x9f\xa6\x89abc' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x89' $'abc'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'Hello, World!Hello, World!' $'Hello, World!' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2118\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'118' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\x90\xaf' $''
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'Howmuchwouldawoodchuckchuckifawoodchuckcouldawood' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'a' $'wood'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'\xf0\x9f\x8c\x9eth6is\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!' $'\xf0\x9f\x8c\x9e' $'th6is' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'12346678910' $'1' $'2' $'3' $'4' $'' $'66' $'7' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldajumpst!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'a' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'15523456789102' $'1' $'55' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2newline\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'newline' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'wooodHowwoodawoodchuckchuckifawoodchuckowoodcouldchuckwood' $'woood' $'How' $'wood' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'owood' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'Howmuchwoodaifwouldawoodchuckchuckchukckifawoodchuckcouldwoodchuck' $'How' $'much' $'wood' $'aif' $'would' $'a' $'woodchuck' $'chuck' $'chukck' $'if' $'a' $'woodchuck' $'could' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'Howmuchwoodawoodchuckchuckacouldchuckwood' $'How' $'much' $'wood' $'a' $'woodchuck' $'chuck' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90this\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'1234that5678910list5' $'1' $'2' $'3' $'4that' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'\xf0\x9f\x90\xbblHello, W,orld!\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb' $'lHello, W,orld!' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjums' $'12' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums' $'jums'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'Howmuchwouldawoodchuckchuckififwoodchuckcouldchuckwoodmuchwoodchuck' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'if' $'woodchuck' $'could' $'chuck' $'wood' $'much' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'123456789105' $'1' $'2' $'' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'Hello123orld!\xf0\x9f\x90\xbbDywneedstHello, World!Hello, World!Hello, World!Hello123orld!' $'Hello123orld!' $'\xf0\x9f\x90\xbbDywneedst' $'Hello, World!' $'Hello, World!' $'Hello, World!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'\xf0\x9f\x98\x80this\xf0\x9f\xa7\x90spaces\xe2\x98\x85!spaces' $'\xf0\x9f\x98\x80' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!' $'spaces'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'Howmuchwowodawoodchuckchuckiffawoodchuckcouldchuck' $'How' $'much' $'wowod' $'a' $'woodchuck' $'chuck' $'iff' $'a' $'woodchuck' $'could' $'chuck'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'Howmuchwoodawoodchuckchuck\xf0\x9f\xa7\x90acouldchuckwood' $'How' $'much' $'wood' $'a' $'woodchuck' $'chuck' $'\xf0\x9f\xa7\x90' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'1234This6\xe2\x98\x8578555910list5' $'1' $'2' $'3' $'4' $'This' $'6' $'\xe2\x98\x85' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'1this\nstring\nhas\nmultiple\nnewleines3abcdef456789105' $'1' $'this\nstring\nhas\nmultiple\nnewleines' $'' $'3' $'abcdef' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'Howmuchwoodfoxwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'fox' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'1234567891011131415161718' $'123' $'456' $'789' $'10' $'11' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'1245678910286' $'1' $'2' $'' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2' $'8' $'6'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjums' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'123strings4that5678910list5' $'1' $'2' $'3strings' $'4that' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa87\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'7\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldwoodchuckhello\nworldhello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'woodchuck' $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'7' $'7'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'abcabcdabc' $'abc' $'abcd' $'abc'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'jumps'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'Howmuchwoodwouldachuckaaawoodchuckcouldwood' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'a' $'aa' $'woodchuck' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogover' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'fox' $'jumps' $'fox' $'extra' $'the' $'lazy' $'dog' $'over'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'124without678910\xe2\x98\x85156' $'1' $'2' $'4' $'without' $'6' $'7' $'8' $'9' $'10' $'\xe2\x98\x851' $'5' $'6'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xa8\xf0\x9f\x90\xa818' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8' $'18'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'Howmuchwowodwouldawoodchuockchuckifawoodchuckcouldchuck\xf0\x9f\x90\xafwood' $'How' $'much' $'wowod' $'would' $'a' $'woodchuock' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'\xf0\x9f\x90\xaf' $'wood'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'12356789105' $'1' $'2' $'' $'3' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'this\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmultiple\nnewlines' $'lthis\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'123strings4that885678910list5' $'1' $'2' $'3strings' $'4that' $'88' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8aquick\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2this\nstring\nhas\nmulntiple\nnewlines\xf0\x9f\xa6\x89could\xf0\x9f\x90\xa2!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'quick' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'this\nstring\nhas\nmulntiple\nnewlines' $'\xf0\x9f\xa6\x89' $'could\xf0\x9f\x90\xa2' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'\xf0\x9f\x90\xbb2\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'2' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'\xf0\x9f\x98\x80this\xf0\x9f\xa7\x90spaces\xe2\x98\x85!spaces!' $'\xf0\x9f\x98\x80' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!' $'spaces' $'!'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'hello\nworldthis\ne\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'this\ne\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'aa' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'Howmuchwoodwouldawoodchuck2chuckifawoodchuckcouldchuckwoodHow' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'2' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'string1232\xf0\x9f\xa6\x8c4671or89' $'string' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'6' $'7' $'1or' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8ach\xf0\x9f\x8c\x9euck\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'ch\xf0\x9f\x8c\x9euck' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'HowmuchwoodwouldachuckifawoodchuckcouldwoodHowif' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How' $'if'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2newline\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'newline' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'12345Hellsingleo,679105\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e5Hellsingleo,6' $'1' $'2' $'3' $'4' $'5' $'Hellsingleo,6' $'7' $'9' $'10' $'5' $'\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e5' $'Hellsingleo,6'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'1123strings4that885678910list5' $'11' $'2' $'3strings' $'4that' $'88' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'1no\nnewline\nthis\nis\na..\nlong\nstring21105\xf0\x9f\xa6\x893456789105' $'1' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'2' $'110' $'5\xf0\x9f\xa6\x89' $'' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'umjumjumpsjumpsjums' $'um' $'jum' $'jumps' $'jumps' $'jums'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cthis\nstring\nhas\nmultiple\nnewlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworld' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'this\nstring\nhas\nmultiple\nnewlines' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hellld' $'this\nstring\nhas\nmultiple\nnewleines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'umjumjumpsjusjumsjum' $'um' $'jum' $'jumps' $'jus' $'jums' $'jum'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'\xf0\x9f\x90\xa8Hello, World!' $'\xf0\x9f\x90\xa8' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cthis\nstring\nhas\nmultiple\nnewlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweennjumpsthis\nstring\nhas\nmultipule\nnewlineshellldthis\nstring\nhas\nmultiple\nnewleineshello\nworldthis\nstring\nhas\nmultipule\nnewlinesthis\nstring\nhas\nmultipule\nnewlines' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'this\nstring\nhas\nmultiple\nnewlines' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hellld' $'this\nstring\nhas\nmultiple\nnewleines' $'hello\nworld' $'this\nstring\nhas\nmultipule\nnewlines' $'this\nstring\nhas\nmultipule\nnewlines'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethisspaces\xe2\x98\x85has\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'HowmuchwvSoodwoulda\xf0\x9f\x90\xa8woodchuckchuckifchuckwoodwoodmuch' $'How' $'much' $'wvSood' $'would' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'chuck' $'wood' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'1115523456789102' $'1' $'11' $'55' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'12jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps' $'12' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums' $'jumps'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'ThequickbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverHellsingleo, World!' $'The' $'quick' $'brown' $'Hellsingleo, World!' $'fox' $'jumps' $'fox' $'extra' $'the' $'lazy' $'dog' $'over' $'Hellsingleo, World!'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbccharacters!' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbccharacters' $'!'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'1234This699\xe2\x98\x8578555910list56' $'1' $'2' $'3' $'4' $'This' $'6' $'99' $'\xe2\x98\x85' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5' $'6'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8aquick\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89could\xf0\x9f\x90\xa2!!\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'quick' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'could\xf0\x9f\x90\xa2' $'!!' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89quick\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'quick\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18S!!' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'S' $'!!'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'HowmuchwvSood\xf0\x9f\xa6\x8ca\xf0\x9f\x90\xa8woodchuckchuckifchuckwoodwoodmuch' $'How' $'much' $'wvSood' $'\xf0\x9f\xa6\x8c' $'a' $'\xf0\x9f\x90\xa8' $'woodchuck' $'chuck' $'if' $'chuck' $'wood' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'Howmuchwoodwoodchuckchhuckacouldchuckwood' $'How' $'much' $'wood' $'woodchuck' $'chhuck' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'5' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlines1orjumpshello\nw14orldhello\nworldhello\nworldhello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'1or' $'jumps' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafHow\xf0\x9f\xa6\x8cany\xf0\x9f\xa6\x8c8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'How\xf0\x9f\xa6\x8c' $'any' $'\xf0\x9f\xa6\x8c8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'ThismulntipleHowmuchwoodwouldachuckifawoodchuckcouldwoodHow' $'This' $'mulntiple' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'1234689106' $'1' $'2' $'3' $'4' $'' $'6' $'8' $'9' $'10' $'6'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89w\xf0\x9f\xa6\x89\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa87\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89w' $'\xf0\x9f\xa6\x89\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'7\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodmuchmuch' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much' $'much'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumps' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'jumps'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'123strings5678910list5' $'1' $'2' $'3strings' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xe2\x98\x851\xe2\x98\x85' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x851' $'\xe2\x98\x85'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'12345Hellsingleo,67910Helabcdelsingleo,65\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e5Hellsingleo,6' $'1' $'2' $'3' $'4' $'5' $'Hellsingleo,6' $'7' $'9' $'10' $'Helabcdelsingleo,6' $'5' $'\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e5' $'Hellsingleo,6'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'1234567555910list5107' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'555' $'' $'9' $'10' $'list' $'5' $'10' $'7'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'1232\xf0\x9f\xa6\x8c456789e' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'8' $'9' $'e'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'Howmuchwoodwouldawoodchuckchuckawoodchuckcouldchuckwoodmuch' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'Howmuchwoodaawoodchuckifa\xf0\x9f\xa6\x8aSwcouldchuckwood' $'How' $'much' $'wood' $'aa' $'woodchuck' $'if' $'a' $'\xf0\x9f\xa6\x8aSw' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'\xf0\x9f\xa6\x81\xf0\x9f\x90\xbc\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'hello\nworld' $'hello\nw14orld'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'12345678910\xe2\x98\x851' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'\xe2\x98\x851'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'abcd' $'abcd'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!inesthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines' $'lthis\nstring\nhas\nmultipule\nnewllHello, W,orld!ines' $'this\nstring\nhas\nmultiple\nnewlines' $'lthis\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'ThequickwooodbrownHellsingleo, World!foxjumpsfox11extrathelazyover' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'fox' $'jumps' $'fox' $'11' $'extra' $'the' $'lazy' $'over'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'123468106' $'1' $'2' $'3' $'4' $'' $'6' $'8' $'10' $'6'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworld' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'jumps' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'jumps' $'hello\nworld' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'Hello123orld!f' $'Hello123orld!' $'f'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'string1232\xf0\x9f\xa6\x8c45671or89109' $'string' $'1' $'2' $'3' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'1or' $'8' $'9' $'10' $'9'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn\xf0\x9f\x90\xaf\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89!!118\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'' $'\xf0\x9f\xa6\x89' $'!!' $'118' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\x90\xaf' $''
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cHw\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'Hw\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x89\xf0\x9f\xa6\x89\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\xa6\x89\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'ThequickwooodbrownHellsingleo, World!jumpsfox11extrathelazyover' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'jumps' $'fox' $'11' $'extra' $'the' $'lazy' $'over'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazyover' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'fox' $'jumps' $'fox' $'extra' $'the' $'lazy' $'over'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa21or\xf0\x9f\x90\xbb\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'1or' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18S!!' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'S' $'!!'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nmultiple\nnewlines' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'jumps' $'hello\nworld' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'\xf0\x9f\xa6\x81\xf0\x9f\x90\xbc\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c!!\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'!!' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'\xf0\x9f\x90\xbbnewline\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'newline' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'Howmuchwoodawoodchuckchuck\xf0\x9f\xa7\x90acouldchuckwood' $'How' $'' $'much' $'wood' $'a' $'woodchuck' $'chuck' $'\xf0\x9f\xa7\x90' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'ThisisalongofstringsthatneedstobeconcatenatedintoasinglestringwithoutwoHwodspacesorcharactersinbetweenthembe' $'This' $'is' $'a' $'long' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'woHwod' $'spaces' $'or' $'characters' $'in' $'between' $'them' $'be'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'hello\nworldjumjumpsjumps' $'hello\nworld' $'jum' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'Howmuchwoodawooodchuckchuckacouldchuckwood' $'How' $'much' $'wood' $'a' $'wooodchuck' $'chuck' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'Hello123orld!\xf0\x9f\x90\xbbDywneedstHello, World!Hello, World!Hello123orld!' $'Hello123orld!' $'\xf0\x9f\x90\xbbDywneedst' $'Hello, World!' $'Hello, World!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethisspaces\xe2\x98\x85has\xe2\x98\x85!this' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'!' $'this'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumps' $'hello\norld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'jumps'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworldhello\nw14orld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'hello\nworld' $'hello\nw14orld'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'aabaabcabcdabcde' $'a' $'ab' $'aabc' $'abcd' $'abcde'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'1this\nstring\nhas\nmultiple\nnewleines3or456789105wood' $'1' $'this\nstring\nhas\nmultiple\nnewleines' $'' $'3' $'or' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'5' $'wood'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'12456789102862' $'1' $'2' $'' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2' $'8' $'6' $'2'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'jumthis\nstring\nhas\nmultiple\nnewlinesju\xf0\x9f\xa6\x8c8mpsjumpsjumpsjums' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'ju\xf0\x9f\xa6\x8c8mps' $'jumps' $'jumps' $'jums'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'jumthis\nstring\nhas\nmultiple\nnewlinesju\xf0\x9f\xa6\x8c8mpsjumpsthis\nstring\nhas\nmultiple\nnewlinsmuchjumpsjumsjum' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'ju\xf0\x9f\xa6\x8c8mps' $'jumps' $'this\nstring\nhas\nmultiple\nnewlins' $'much' $'jumps' $'jums' $'jum'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'\xf0\x9f\xa6\x81\xf0\x9f\x90\xbc\xf0\x9f\xa6\x9bmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x9b' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'123456789101113141516171813' $'123' $'456' $'789' $'10' $'11' $'13' $'14' $'15' $'16' $'17' $'18' $'13'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'1234567890' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9' $'0'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'HowmuchwouldawoodchuckchuckififwoodchuckcouldchuckwowoquvSickodmuchwoodchuockwould' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'if' $'woodchuck' $'could' $'chuck' $'wowoquvSickod' $'much' $'woodchuock' $'would'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethisspaceschuck\xe2\x98\x85!\xf0\x9f\x98\x80' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'spaces' $'chuck' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x98\x80'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlines' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'ThequickwooodbrownHellsingleo, World!jumpsfox11extratheorlazyover' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'jumps' $'fox' $'11' $'extra' $'the' $'or' $'lazy' $'over'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8aquick\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b188\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2this\nstring\nhas\nmulntiple\nnewlines\xf0\x9f\xa6\x89could\xf0\x9f\x90\xa2!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'quick' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'188' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'this\nstring\nhas\nmulntiple\nnewlines' $'\xf0\x9f\xa6\x89' $'could\xf0\x9f\x90\xa2' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwoood' $'Hw' $'How' $'much' $'woHwod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'woood'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyextraspaces$orcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'$' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'\xf0\x9f\x8c\x9ethisspaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbccharacters!' $'\xf0\x9f\x8c\x9e' $'this' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbccharacters' $'!'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckwooodcould' $'Hw' $'How' $'much' $'woHwod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'woood' $'could'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'123456789' $'1' $'2' $'3' $'4' $'5' $'6' $'7' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'Thequickbrownfoxjumpsoverlazydogquick' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'lazy' $'dog' $'quick'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'Hello123orld!Hello, World!Hello, World!Hello, World!Hello123orld!Hello123orld!' $'Hello123orld!' $'Hello, World!' $'Hello, World!' $'Hello, World!' $'Hello123orld!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'jumju\xf0\x9f\xa6\x8c8mpsjumpsjumpsjumsjumps' $'jum' $'ju\xf0\x9f\xa6\x8c8mps' $'jumps' $'jumps' $'jums' $'jumps'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'umjumjumpsjumpsjumsum' $'um' $'jum' $'jumps' $'jumps' $'jums' $'um'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'1234This699\xe2\x98\x85strings8555910list56' $'1' $'2' $'3' $'4' $'This' $'6' $'99' $'\xe2\x98\x85' $'strings' $'8' $'555' $'' $'9' $'10' $'list' $'5' $'6'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'123567899' $'1' $'2' $'3' $'5' $'6' $'7' $'8' $'9' $'9'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'t!!shis\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpst!!his\nstring\nhas\nmultiple\nnewlinest!!his\nstring\nhas\nmultiple\nnewlinesjumpshello\nworldt!!his\nstring\nhas\nminultiple\nnewlines' $'t!!shis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'jumps' $'hello\nworld' $'t!!his\nstring\nhas\nminultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafmuhch18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'muhch' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\xa2'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'12345678910list5' $'1' $'2' $'3' $'' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafhello\nw14orld\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'hello\nw14orld' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8lthis\nstring\nhas\nmultipule\nnewlines7\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'lthis\nstring\nhas\nmultipule\nnewlines' $'7\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafmuhch18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'muhch' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\xa2'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumps' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa87\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2$multipule\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'7\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'$multipule' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8aquick\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89could\xf0\x9f\x90\xa2!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'quick' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'could\xf0\x9f\x90\xa2' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\xa2'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwould' $'How' $'much' $'would' $'woodchuck' $'chuck' $'if' $'if' $'wook' $'could' $'chuck' $'wowoquvSickod' $'much' $'woodchuock' $'would'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'Thequickbrownfoxjumpsoveradogquick' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'a' $'dog' $'quick'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'this\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbccharacters!\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbccharacters' $'!' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'1256789105' $'1' $'2' $'' $'' $'5' $'6' $'7' $'8' $'9' $'10' $'5'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'H\xf0\x9f\x90\xbccharacterswHowmuchwouldawoodchuckchuckifawoodchuckcouldawood' $'H\xf0\x9f\x90\xbccharactersw' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'a' $'wood'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbccharacters!' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbccharacters' $'!'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'Howmuchwoodwouldachuckaaabetweencouldwood' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'a' $'aa' $'between' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x9bmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c!!\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x9b' $'' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'!!' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'Howmuchwouldachuckaaawoodchuckcouldwood' $'How' $'much' $'would' $'a' $'chuck' $'a' $'aa' $'woodchuck' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'Hello, World!Hello123orld!' $'' $'Hello, World!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'Thisisalonglistofstringsthatneedstobehellointoasinglestringwithoutanyextraspacesorcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'hello' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'spaces' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'\xf0\x9f\x90\xa85Hello, World!' $'\xf0\x9f\x90\xa85' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'hel\nworld' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlineschthis\nstring\nhas\nmultiple\nnewleinesukckthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworldhello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'chthis\nstring\nhas\nmultiple\nnewleinesukck' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'umjumpsjumsjum' $'um' $'jumps' $'jums' $'jum'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'ThismucchHowwoo\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9bdchuckmuchwood0wouldachuckHowmuhchifawoodchuckcouldwoodHow' $'This' $'mucch' $'How' $'woo\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9bdchuck' $'much' $'wood0' $'would' $'a' $'chuck' $'Howmuhch' $'if' $'a' $'woodchuck' $'could' $'wood' $'How'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'123468910663' $'1' $'2' $'3' $'4' $'' $'6' $'8' $'9' $'10' $'6' $'6' $'3'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'this\nstring\nhas\nmultiple\nnewlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x89minultiple\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'this\nstring\nhas\nmultiple\nnewlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x89' $'minultiple\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'HowmuchwouldwoodchuckchuckfifwookcouldchuckwowoquvSickodmuchwoodchuockwouldchuckchuck' $'How' $'much' $'would' $'woodchuck' $'chuck' $'f' $'if' $'wook' $'could' $'chuck' $'wowoquvSickod' $'much' $'woodchuock' $'would' $'chuck' $'chuck'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'hello\nworldthis\ne\nnewlinesjumpsdDywneedsto2\xf0\x9f\xa6\x8ceepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'this\ne\nnewlines' $'jumps' $'dDywneedsto2\xf0\x9f\xa6\x8ceepuledstg' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'aa' $'this\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'hello\nworldjumpsdDywneedsto2\xf0\x9f\xa6\x8ceepuledstgthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'jumps' $'dDywneedsto2\xf0\x9f\xa6\x8ceepuledstg' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'aa' $'this\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'1235678989' $'1' $'2' $'3' $'5' $'6' $'7' $'8' $'9' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12' $'12' $'jumwowoquvSickod' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'th6is' $'jumps' $'12'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cHellsingleo,\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'Hellsingleo,' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethisthsspaces\xe2\x98\x85has\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'ths' $'spaces' $'\xe2\x98\x85has' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9espaceschuck\xe2\x98\x85!\xf0\x9f\x98\x80' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'spaces' $'chuck' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x98\x80'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'12jumwowoquvSickodjumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum' $'12' $'jumwowoquvSickod' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'th6is' $'jumps' $'12' $'jum'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'Howmuchwoodwouldawoodchuckchuckacoculdwoodchuckcouldchuckwoodmuch' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'a' $'coculd' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'12345woHwod678910\xe2\x98\x851' $'1' $'2' $'3' $'4' $'5woHwod' $'6' $'7' $'8' $'9' $'10' $'\xe2\x98\x851'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'hello\nworldjumthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'hello\norldhello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringjumsjumps' $'hello\norld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'jums' $'jumps'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethiss\xe2\x98\x85hass\xe2\x98\x85!13this' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'s' $'\xe2\x98\x85hass' $'\xe2\x98\x85' $'!' $'13' $'this'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'HowmuchHwawoodchuckchuck\xf0\x9f\xa7\x90acouldchuckwood' $'How' $'' $'much' $'Hw' $'a' $'woodchuck' $'chuck' $'\xf0\x9f\xa7\x90' $'a' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12' $'12' $'jumwowoquvSickod' $'multipule' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'th6is' $'jumps' $'12'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckacoculdwoodchuckcouldchuckwoodmuch' $'How' $'much' $'wood' $'couldthis\ne\nnewlines' $'would' $'a' $'woodchuck' $'a' $'coculd' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbccharacters' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbccharacters'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglewithoutanyextraspaces$orcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'without' $'any' $'extra' $'spaces' $'$' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumpsjumpsjumps' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'jumps' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'muchwoodwouldawoodchuckchuckifawoodchuckcouldwoodawood' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wood' $'a' $'wood'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'ThequickwooodbrownHellsingleo, World!foxjumpsfoxextrathelazydogoverlazy' $'The' $'quick' $'woood' $'brown' $'Hellsingleo, World!' $'fox' $'jumps' $'fox' $'extra' $'the' $'lazy' $'dog' $'over' $'lazy'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'1234\xf0\x9f\x8c\x9e5678555910list51list5' $'1' $'2' $'3' $'4' $'\xf0\x9f\x8c\x9e' $'5' $'6' $'7' $'8' $'555' $'' $'9' $'10' $'list' $'5' $'1' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'13Hw\xe2\x98\x854667716xoGhI889' $'1' $'3' $'Hw\xe2\x98\x854' $'' $'66' $'7' $'716' $'xoGhI8' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn\xf0\x9f\x90\xaf\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9bbe18bEEC\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89!!118\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf18\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9cbetweenn\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'be' $'18' $'bEEC' $'\xf0\x9f\xa6\x8c' $'' $'\xf0\x9f\xa6\x89' $'!!' $'118' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'18' $'\xf0\x9f\x90\xaf' $'' $'\xf0\x9f\x90\xaf'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'124567891028625' $'1' $'2' $'' $'4' $'5' $'6' $'7' $'8' $'9' $'10' $'2' $'8' $'6' $'2' $'5'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'hello\nworldjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nworldaathis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmulntiple\nnewlines' $'hello\nworld' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'aa' $'this\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'jumthis\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumps' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums' $'jumps'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'789HowmuchwoodawoodchucmucchkifaacoDywnesedstldwooda' $'789' $'How' $'much' $'wood' $'a' $'woodchucmucchk' $'if' $'aa' $'coDywnesedstld' $'wood' $'a'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'Hello123orld!662\xf0\x9f\xa6\x8ceeds\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9ct\xf0\x9f\x90\xbbDywneedstHello, World!Hello, World!Hello, World!\xf0\x9f\x90\xbbDywneeedstHello123orld!Hello, World!' $'Hello123orld!' $'662\xf0\x9f\xa6\x8ceeds\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9ct' $'\xf0\x9f\x90\xbbDywneedst' $'Hello, World!' $'Hello, World!' $'Hello, World!' $'\xf0\x9f\x90\xbbDywneeedst' $'Hello123orld!' $'Hello, World!'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'1234561011131415161718' $'123' $'456' $'10' $'11' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\n\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\n\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc9\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b17\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'9' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'17' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'77' $'77'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlinesnohello\nworldthis\nstring\nhas\nmulntiple\nnewlinesthis\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'no' $'hello\nworld' $'this\nstring\nhas\nmulntiple\nnewlines' $'this\nstring\nhas\nmultipule\nnewlines'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spaces\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c5\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nneweshello\nworldhello\nworlrdthis\nstring\nhas\nmultiple\nnewleineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewes' $'hello\nworld' $'hello\nworlrd' $'this\nstring\nhas\nmultiple\nnewleines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'abcdthis\nstring\nhas\nmultiple\nnewlineslthis\nstring\nhas\nmultipule\nnewlineshello\nworldthis\nstring\nhas\nmulntiple\nnewlines' $'abcd' $'this\nstring\nhas\nmultiple\nnewlines' $'lthis\nstring\nhas\nmultipule\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmulntiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'\xf0\x9f\x90\xbblHello, ld!\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb' $'lHello, ld!' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'t!!his\nstring\nhas\nmultiple\nnewlineshello\nworldthist!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlineshel\nworldjumpst!!his\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'thist!!his\nstring\nhas\nmultiple\nnewlines' $'this\nstring\nhas\nmultiple\nnewlines' $'hel\nworld' $'jumps' $'t!!his\nstring\nhas\nmultiple\nnewlines' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'HowmuchwowodachuckifawoodchuckcouldchuckHowmuch' $'How' $'much' $'wowod' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'How' $'much'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'Dywnt\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x89' $'Dywnt\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'Hello123orld!fHello123orld!' $'Hello123orld!' $'f' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'Howmuchwoodawoodchuckchuckifawoodchuckwood' $'How' $'much' $'wood' $'' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'wood'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'Howmuch11woodawoodchucmucchkifacouldwood' $'How' $'much' $'11' $'wood' $'a' $'woodchucmucchk' $'if' $'a' $'could' $'wood'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90spcaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbccharacters' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90' $'spcaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbccharacters'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'\xf0\x9f\x8c\x9ethis\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90spaces\xe2\x98\x85!' $'\xf0\x9f\x8c\x9e' $'this' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbbDywneedst'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'wooodHowmuchwoodintowouldawoodchuckchuckifawoodchuckcoucouldthis\nce\nnewlinesldchuckwoodwoodmucha' $'woood' $'How' $'much' $'wood' $'into' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'coucouldthis\nce\nnewlinesld' $'chuck' $'wood' $'wood' $'much' $'a'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x8cmultipulenewlins\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x8c' $'multipule' $'newlins' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'\xf0\x9f\x8c\x9ethi\xf0\x9f\x90\xbcs\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x8c\x9e' $'thi\xf0\x9f\x90\xbcs' $'' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'\xf0\x9f\x8c\x9eth6is\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!!' $'\xf0\x9f\x8c\x9e' $'th6is' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!' $'!'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6isjusmps12' $'12' $'jumwowoquvSickod' $'multipule' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'th6is' $'jusmps' $'12'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'\xf0\x9f\xa6\x8anewlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8a' $'newlines\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'this\nstring\nhas\nmultiple\nnewlinesjumpsjumpsjumsjumsthis\nstring\nhas\nmultiple\nnewlines' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'jumps' $'jums' $'jums' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'this\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbccharacters!\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\xa7\x90' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbccharacters' $'!' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\xa7\x90'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'Howmuchwoodcouldthis\ne\nnewlineswouldawoodchuckcoculdwoodchuckcouldchuckwoodmuchwoodchuck' $'How' $'much' $'wood' $'couldthis\ne\nnewlines' $'would' $'a' $'woodchuck' $'coculd' $'woodchuck' $'could' $'chuck' $'wood' $'much' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'1234567891011131415161718789' $'123' $'456' $'789' $'10' $'11' $'13' $'14' $'15' $'16' $'17' $'18' $'789'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'1FGgYu23568Hellsingleo, World!78910list5' $'1' $'FGgYu2' $'3' $'' $'5' $'6' $'8Hellsingleo, World!' $'7' $'8' $'9' $'10' $'list' $'5'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'inthis\nstring\nhas\nmultiple\nnewlinesjumps' $'in' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'Howmuchwouldawoodchuckchuckififwoodchuck\xf0\x9f\x90\xaf\xf0\x9f\x90\xafcouldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'if' $'woodchuck' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'could' $'chuck' $'wowoquvSickod' $'much' $'woodchuock' $'would' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'Thebrownfoxoveradogquick' $'The' $'brown' $'fox' $'over' $'a' $'dog' $'quick'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesjumpsthis\nstring\nhas\nmultipule\nnewlineshello\nw14orldhello\nworldhello\nworld1orhello\nw14orld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'jumps' $'this\nstring\nhas\nmultipule\nnewlines' $'hello\nw14orld' $'hello\nworld' $'hello\nworld' $'1or' $'hello\nw14orld'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!aab\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'aab' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cbetween\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x89789\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\x90\xbbDywneedst\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'between' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x89' $'789' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbbDywneedst' $'\xf0\x9f\xa6\x81'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xa8\xf0\x9f\x90\xa818\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8' $'18' $'\xf0\x9f\xa6\xa2'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafspcaces\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!mulntiple\xf0\x9f\xa6\x8c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf\xf0\x9f\x90\xa8\xf0\x9f\x90\xa818' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xafspcaces' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'' $'\xf0\x9f\xa6\x89' $'!!' $'mulntiple\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xaf\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa8\xf0\x9f\x90\xa8' $'18'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'\xf0\x9f\x90\xbb8Hellsingleo,\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8couldthis\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb8Hellsingleo,' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'couldthis\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'\xf0\x9f\xa6\x81\xf0\x9f\x90\xbc\xf0\x9f\xa6\x9bmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2wooo\xf0\x9f\x90\xbccharactersd\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\xa6\x9b' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'wooo\xf0\x9f\x90\xbccharactersd' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'12aab2\xf0\x9f\xa6\x8c45671or8910' $'1' $'2' $'aab' $'2\xf0\x9f\xa6\x8c' $'4' $'5' $'6' $'7' $'1or' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'\xf0\x9f\xa7\x90' $'\xf0\x9f\xa7\x90'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90this\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbccoDywnesedstld\xe2\x98\x85!\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e\xe2\x98\x85' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'this' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'coDywnesedstld' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\x8c\x9e' $'\xe2\x98\x85'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89HwHow\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'How' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'jumthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsjumps' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b18\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89!!\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'18' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'!!' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'Hello123orld!662\xf0\x9f\xa6\x8ceeds\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9ct\xf0\x9f\x90\xbbDywneedstHello, World!Hello, World!\xf0\x9f\x90\xbbDywneeedstHello123orld!Hello, World!Hello123orld!' $'Hello123orld!' $'662\xf0\x9f\xa6\x8ceeds\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9ct' $'\xf0\x9f\x90\xbbDywneedst' $'Hello, World!' $'Hello, World!' $'\xf0\x9f\x90\xbbDywneeedst' $'Hello123orld!' $'Hello, World!' $'Hello123orld!'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'HwHowmuchwoHwodwouldawoodchuckchuckifawoodchuckcouldwooood' $'Hw' $'How' $'much' $'woHwod' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'wooood'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'HomuchwowodawoodchuckchuckifawoodchuckcouldchuckHow' $'Ho' $'much' $'wowod' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'How'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'1234This699\xe2\x98\x85strings8555910li8Hellsingleo,st56' $'1' $'2' $'3' $'4' $'This' $'6' $'99' $'\xe2\x98\x85' $'strings' $'8' $'555' $'' $'9' $'10' $'li8Hellsingleo,st' $'5' $'6'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8acharacters\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b5\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'characters' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'5' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'12jumwowoquvSickodthis\nstring\nhas\nmultiple\nnewlineswooodjumjumpsth6isjumps12jum' $'12' $'jumwowoquvSickod' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'jumps' $'th6is' $'jumps' $'12' $'jum'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'12jumwowoquvSickodmultipulejumthis\nstring\nhas\nmultiple\nnewlineswooodjumth6is12multipule' $'12' $'jumwowoquvSickod' $'multipule' $'jum' $'this\nstring\nhas\nmultiple\nnewlines' $'wooodjum' $'th6is' $'12' $'multipule'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90spaces\xe2\x98\x85!' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'spaces' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'HowmuchwouldwoodchuckchuckififwookcouldchuckwowoquvSickodmuchwoodchuockwouldwoodchuck' $'How' $'much' $'would' $'woodchuck' $'chuck' $'if' $'if' $'wook' $'could' $'chuck' $'wowoquvSickod' $'much' $'woodchuock' $'would' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'12346789' $'1' $'2' $'3' $'4' $'6' $'7' $'8' $'9'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'beHowmuchwouldawoodchuckchuckifwooodchuckawoodchuckcould' $'be' $'How' $'much' $'would' $'a' $'woodchuck' $'chuck' $'if' $'wooodchuck' $'a' $'woodchuck' $'could'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xafHow\xf0\x9f\xa6\x8cminultiple\xf0\x9f\xa6\x9bany\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'How\xf0\x9f\xa6\x8c' $'minultiple\xf0\x9f\xa6\x9b' $'any' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xf0\x9f\xa7\x908Hellsingle5woHwodo, World!\xe2\x98\x85strings!' $'\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90\xf0\x9f\xa7\x90' $'8Hellsingle5woHwodo, World!' $'\xe2\x98\x85' $'strings!'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'\xe2\x98\x85\xf0\x9f\xa6\xa2\xf0\x9f\x8c\x9eth6is\xf0\x9f\xa7\x90spaces\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xe2\x98\x85\xf0\x9f\xa6\xa2' $'\xf0\x9f\x8c\x9e' $'th6is' $'\xf0\x9f\xa7\x90' $'spaces' $'\xf0\x9f\x90\xbc\xf0\x9f\x90\xbc' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'\xf0\x9f\x98\x80Jy$\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e\xf0\x9f\xa7\x90\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'Jy' $'$' $'\xf0\x9f\x8c\x9e\xf0\x9f\x8c\x9e' $'\xf0\x9f\xa7\x90' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbct!!shis\nstring\nhas\nmultiple\nnewlines\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbct!!shis\nstring\nhas\nmultiple\nnewlines' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8a'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'Howmucuhwoodwouldawoodchuckchuckifacould' $'How' $'mucuh' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'could'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'\xf0\x9f\xa6\x81\xf0\x9f\xa6\x89Hw\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8cmultipule\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x8c\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x89Hw' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'multipule' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'AbC' $'A' $'b' $'C'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'xYzWk' $'x' $'Y' $'z' $'W' $'k'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'xyz' $'x' $'' $'y' $'z'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'x' $'x'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $' ' $' '
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'aababcdabcdeabcdef' $'a' $'ab' $'abcd' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'1234567891011121415161718' $'123' $'456' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'12345678910111213141516171811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'1234567891011121314needs15161718456' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'needs' $'15' $'16' $'17' $'18' $'456'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'Thequickbrownstringsfoxjumpsoverthelazydog' $'The' $'quick' $'brown' $'strings' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckchuck' $'How' $'much' $'wood' $'would' $'thea' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'chuck'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'12345678910any11121314string15161718' $'123' $'456' $'789' $'10' $'any' $'11' $'12' $'13' $'14' $'string' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'thataababcabcdabcdeabcdefabc' $'that' $'a' $'ab' $'abc' $'abcd' $'abcde' $'abcdef' $'abc'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'12345678910any11121314string15161718any' $'123' $'456' $'789' $'10' $'any' $'11' $'12' $'13' $'14' $'string' $'15' $'16' $'17' $'18' $'any'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'Howmuchwoodwouldtheaawoodchuckchuckifawoodchuckcouldchuckwoodchuckcchuck' $'How' $'much' $'wood' $'would' $'thea' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'cchuck'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'aamuchbabcdabcdeabcdef' $'a' $'amuchb' $'abcd' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'aababcdeabcdef' $'a' $'ab' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'aamuchbabcd' $'a' $'amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'12345678910111213141516lazy1811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'1234567891011121415161718123' $'123' $'456' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f18\xe2\x98\x85\xf0\x9f\x8c\x88!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'18' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'12345678910111213141516lazy3131811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'Thequickbrownfox8jumpsoverthelazydog' $'The' $'quick' $'brown' $'fox' $'8' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'Thequ\xf0\x9f\xa7\x90ckbrownfoxjumpsoverthelazydog' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'1234568789101112\xf0\x9f\xa6\x9b141516lazy3131811' $'123' $'456' $'8789' $'10' $'11' $'12' $'\xf0\x9f\xa6\x9b' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchucka' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'a'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'12345678910111213141516lazy31131811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'3113' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a\xf0\x9f\xa6\x8a' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'spaces' $'or' $'characters' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'aababcabcd\xf0\x9f\xa6\x8cabcdeabcdef' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'1235668910' $'1' $'2' $'3' $'' $'5' $'66' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'Hello, World!Hello, Woworldrld!' $'Hello, World!' $'Hello, Woworldrld!'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'123\xe2\x98\x8545678910111213141516thealazy31131811' $'123' $'\xe2\x98\x85' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'ababcabcd\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8cabcdeabcdef' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'quickHello, World!sovertrings' $'quick' $'Hello, World!' $'sovertrings'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'thheThequickbrownfoxjumpsoverthelazydog' $'thhe' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'12345687891011121614\xf0\x9f\xa6\x9b141516lazy3131811' $'123' $'456' $'8789' $'10' $'11' $'12' $'1614' $'\xf0\x9f\xa6\x9b' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbcwoodchuck\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9cno\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x81woodchuck\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'woodchuck' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'no\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x81' $'woodchuck' $'\xf0\x9f\x90\xa8'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'12345678910111213141516thealazy31131811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'123789101112131415123161718' $'123' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'123' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'313hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring' $'313' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'12345678910111213141516lazy3113181116' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'3113' $'18' $'11' $'16'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'ababcabcd\xf0\x9f\xa6\x8cabcdeabcdef' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'\xf0\x9f\xa6\x9cmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwood' $'\xf0\x9f\xa6\x9c' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'aamuchbabcdchbabcdeabcdef' $'a' $'amuchb' $'abcd' $'chb' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'123456789101112111131415115161718' $'123' $'456' $'789' $'10' $'11' $'12' $'111' $'13' $'14' $'15' $'115' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'1234567891078111long13141516lazy3131811' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'123456789101112131411516lazy3113181116' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'115' $'16' $'lazy' $'3113' $'18' $'11' $'16'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'12345678910111213141516lazy313181110' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'1234561amuchb07891011121415161718' $'123' $'456' $'1amuchb0' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyspacesorcharactersinbetweeniinthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'spaces' $'or' $'characters' $'in' $'between' $'iin' $'them'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'Thisisalonglistofstringsthatneedstobeconcatenatedintoasinglestringwithoutanyorcharactersinbetweeniinthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'that' $'needs' $'to' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'or' $'characters' $'in' $'between' $'iin' $'them'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'12366811910' $'1' $'2' $'3' $'' $'66' $'8' $'11' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'wouislthis' $'wmultipleood' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'Howmuchwoodwouldifwoodchuckchuckifawoodchuckcouldchuckwoodmuch' $'How' $'much' $'wood' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'much'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'12345678910111213141516lazy3131811110' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'\xf0\x9f\x90\xbbchuck\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'chuck' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'12345611478910any11121314string15161718' $'123' $'456' $'114' $'789' $'10' $'any' $'11' $'12' $'13' $'14' $'string' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'123456101112131415117' $'123' $'456' $'10' $'11' $'12' $'13' $'14' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x81any\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x81any' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'Thequ\xf0\x9f\xa7\x90ckbrownspacesfoxjumpsthelazydog' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'jumps' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'chara1longctershello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines' $'chara1longcters' $'hello\nworld' $'characters' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'has' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'12345678910111211415161718123' $'123' $'456' $'789' $'10' $'11' $'12' $'1' $'14' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'Thisisalonglistofstringsneedsttobeconcatenatedintoasinglestringwithoutanyextraorcharactershello\nworldinbetweenthem' $'This' $'is' $'a' $'long' $'list' $'of' $'strings' $'needs' $'tto' $'be' $'concatenated' $'into' $'a' $'single' $'string' $'without' $'any' $'extra' $'or' $'characters' $'hello\nworld' $'in' $'between' $'them'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'Howmuchwoodwould\xf0\x9f\xa6\x8cawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'chuck'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x81'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'abcabcd\xf0\x9f\xa6\x8cabcdeabcdefabc' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef' $'abc'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'1234567891078111long13141516lazy313181111' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'11'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'qu\xf0\x9f\xa7\x90ckbrownspacesfoxjumpsthelazydog' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'jumps' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'123456789\xf0\x9f\xa6\x8c1112131415161718' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'1234567891078111long13141516lazy31318world11' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'world' $'11'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'Thequ\xf0\x9f\xa7\x90ckbrownspacesfoxjumpslazydogThe' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'jumps' $'lazy' $'dog' $'The'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c9' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c' $'9'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'Howmuchwoodcckwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch' $'How' $'much' $'wood' $'cck' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'helloaammuchbamuchbabcd' $'hello' $'a' $'ammuchb' $'amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'quick\xf0\x9f\xa6\x9cHello, World!sovertrings' $'quick' $'\xf0\x9f\xa6\x9c' $'Hello, World!' $'sovertrings'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'ababcabcdbetweenab\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8cabcdeabcdef' $'ab' $'abc' $'abcd' $'betweenab' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x899\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'thataababcabcdabcdeabcdefabca' $'that' $'a' $'ab' $'abc' $'abcd' $'abcde' $'abcdef' $'abc' $'a'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'Howmuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'wocodchuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'aababcabcd\xf0\x9f\xa6\x8cabcdeabc8789dabcdef' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abc8789d' $'abcdef'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'aababcabcd\xf0\x9f\xa6\x8cabcdeab\xf0\x9f\xa6\x8c' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'ab' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'123456789\xf0\x9f\xa6\x8c111213141516171813' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'13'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'1234567891011121111314151151618' $'123' $'456' $'789' $'10' $'11' $'12' $'111' $'13' $'14' $'15' $'115' $'16' $'18'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'313this\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring' $'313' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'Howmuchwoodwouldawoodchuckchuckifawoodchuckcotheauldchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'cotheauld' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'chara1longHello, Woworldrld!rshello\nworldcharactersno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines' $'chara1longHello, Woworldrld!rs' $'hello\nworld' $'characters' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'has' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'11112345678910111211415161718123' $'111' $'123' $'456' $'789' $'10' $'11' $'12' $'1' $'14' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'ababcabcd\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8cabcdeabcdefabcde' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'abcde' $'abcdef' $'abcde'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'123668119102' $'1' $'2' $'3' $'' $'66' $'8' $'11' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'12345610111213141511714' $'123' $'456' $'10' $'11' $'12' $'13' $'14' $'15' $'1' $'17' $'14'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'123amuchb7891078111long13141516lazy3131811789' $'123' $'amuchb' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'789'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'1234567891078111long13141516lazy313181178913' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'789' $'13'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwood' $'woodch8789uck' $'How' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'wood'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'aamuchbchb313abcdef' $'a' $'amuchb' $'chb' $'313' $'abcdef'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'123456that101112fox13141516lazy18be' $'123' $'456' $'that' $'10' $'11' $'12' $'fox' $'13' $'14' $'15' $'16' $'lazy' $'18' $'be'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'12366811910210' $'1' $'2' $'3' $'' $'66' $'8' $'11' $'9' $'10' $'2' $'10'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'Thequickbrownxfox8jumpsoverthelazydog' $'The' $'quick' $'brown' $'xfox' $'8' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'12345678910111415161718' $'123' $'456' $'789' $'10' $'11' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'1234567891078111long13141516Thelazy313181111' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'The' $'lazy' $'313' $'18' $'11' $'11'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'1234567891011121314151617181110' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'123668119109' $'1' $'2' $'3' $'' $'66' $'8' $'11' $'9' $'10' $'9'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'1231645678910111213141516lazy3131811110' $'123' $'16' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'amucmhbaamuchbabcd' $'amucmhb' $'a' $'amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'1234561011121314415117' $'123' $'456' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'thheThequickbrownfoxjupmpsoverthelazydog' $'thhe' $'The' $'quick' $'brown' $'fox' $'jupmps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'123no78910111213141516thealazy31131811' $'123' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8110\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\xa212\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'10' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\xa2' $'12' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'123456789\xf0\x9f\xa6\x8c111213141516without181312' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'without' $'18' $'13' $'12'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'chtock\xf0\x9f\x90\xbbchuck\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'chtock' $'\xf0\x9f\x90\xbb' $'chuck' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2How\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2How' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'singleababcdeabcdef' $'single' $'ab' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'123789101112131415161718' $'123' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'1234567891078111long1314115166313181178913' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'115' $'16' $'6' $'313' $'18' $'11' $'789' $'13'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'thheThequickbrownfoxjupmpsoverthedog' $'thhe' $'The' $'quick' $'brown' $'fox' $'jupmps' $'over' $'the' $'dog'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'1234567891078111long131411516631318117891310123' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'115' $'16' $'6' $'313' $'18' $'11' $'789' $'13' $'10' $'123'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'\xf0\x9f\x90\xbbchuck\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c9\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb' $'chuck' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xbc'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'!'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'12358910' $'1' $'2' $'3' $'' $'5' $'8' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'1231645678910111213141516lazy313181111015' $'123' $'16' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110' $'15'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'123456789101112131516171811' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'15' $'16' $'17' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'aababcd\xf0\x9f\xa6\x8cabcdeachara1longctersbc8789dabcdef' $'a' $'ab' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'achara1longctersbc8789d' $'abcdef'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'123566893jupmps10' $'1' $'2' $'3' $'' $'5' $'66' $'8' $'9' $'3jupmps' $'10'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'789101112131415123161718' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'123' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'no78910111213141516thealazy311318' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'123133456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117' $'123' $'133' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'12345678910111213141516171818' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'18'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'woodch8789uckHowwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuckmuchwoodwood' $'woodch8789uck' $'How' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'wood' $'wood'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'Howmuchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwoodchuck' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'extra123456between78910111213141516lazy3131811110' $'extra123' $'456' $'between789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'12345678910111213141516lazymuch31318111010' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'much' $'313' $'18' $'11' $'10' $'10'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'aababcdeabcdefabcde' $'a' $'ab' $'abcde' $'abcdef' $'abcde'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'qu\xf0\x9f\xa7\x90ckbrownspacesfoxjumpsthethis\nstring\nhas\nmultiple\nnewlinesdog' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'jumps' $'the' $'this\nstring\nhas\nmultiple\nnewlines' $'dog'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'hello\nwrldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines' $'hello\nwrld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'Howmuchwoodwould\xf0\x9f\xa6\x8cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'would' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'chuck'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'cotheauld14no789101113141516thealazy311318' $'cotheauld14' $'no' $'789' $'10' $'11' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'Thequ\xf0\x9f\xa7\x90ckbrownsspacesfoxjumpslazydogThe' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'sspaces' $'fox' $'jumps' $'lazy' $'dog' $'The'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'123456789\xf0\x9f\xa6\x8c1112131413316without18131331212' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'133' $'16' $'without' $'18' $'13' $'133' $'12' $'12'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'1234567891078111long131411516631318117891378' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'115' $'16' $'6' $'313' $'18' $'11' $'789' $'13' $'78'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'123amuchb7891078newlines1long13141516lazy3131811789' $'123' $'amuchb' $'789' $'10' $'78' $'newlines' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'789'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'muchwoodwould\xf0\x9f\x90\xbcawoodchuckchuckifawoodchuckcouldchuckwoodchucka' $'much' $'wood' $'would' $'\xf0\x9f\x90\xbc' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'a'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'Howmuchwoodwouldifwoodchuckchuckifawoodchuckcoulldchuckwood' $'How' $'much' $'wood' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'coulld' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckaa' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'coulld' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'a' $'a'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'6123456789101112131411516lazymuch31318111010' $'6' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'115' $'16' $'lazy' $'much' $'313' $'18' $'11' $'10' $'10'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'Homuchwoodwouldawoodchuckchuckwocodchuckifawoodchuckcouldchuckwoodchuck' $'Ho' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'wocodchuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'amucmhba!amuchbabcd' $'amucmhb' $'a' $'!amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'1235678910111213141516lazy3131811' $'123' $'56' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f18\xe2\x98\x85\xf0\x9f\x8c\x88!\xf0\x9f\x8c\x9e18' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'18' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!' $'\xf0\x9f\x8c\x9e' $'18'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'Howmuchwoodwould\xf0\x9f\xa6\x8cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'would' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'Hw' $'chuck'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'123456\xf0\x9f\xa6\x8c1112131415161718114' $'123' $'456' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'114'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d' $'123' $'133' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'abc8789d'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'no78910111213141516lazy311318' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'' $'lazy' $'3113' $'18'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'aababcdabcdeabcdefabcd' $'a' $'ab' $'abcd' $'abcde' $'abcdef' $'abcd'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'helloamhbaammuchbamuchbabcd' $'hello' $'amhb' $'a' $'ammuchb' $'amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'1234561a..7891011100\xf0\x9f\xa6\x81any11415161718123' $'123' $'456' $'1a..' $'789' $'10' $'11' $'100' $'\xf0\x9f\xa6\x81any' $'1' $'14' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'12345678910111213141516amucmhb171818' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'amucmhb' $'17' $'18' $'18'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuck' $'How' $'much' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'coulld' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'12345678910111213141516171818456' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'18' $'456'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'123456789\xf0\x9f\xa6\x8c11112131415161718' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'111' $'12' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'123610111213141516lazy181110' $'123' $'6' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'18' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'12345678910111213141516thealazy311318113113' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11' $'3113'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'123133456456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151abc8789d11' $'123' $'133' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'abc8789d' $'11'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117' $'123' $'133' $'4566' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'12345678910111213151617181111' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'15' $'16' $'17' $'18' $'11' $'11'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'chtock\xf0\x9f\x90\xbb8789\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'chtock' $'\xf0\x9f\x90\xbb' $'8789' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9bstrings\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'strings' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x81'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x9b9' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x9b' $'9'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121441511715' $'123' $'133' $'4566' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'144' $'15' $'1' $'17' $'15'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'1chara1longcters3668the910' $'1' $'chara1longcters' $'3' $'' $'66' $'8' $'the' $'9' $'10'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'brownthis\nstring\nhas\nmultiple\nnewlines77891hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringno\nnewline\nthis\nis\na..\nlong\nstring' $'brownthis\nstring\nhas\nmultiple\nnewlines7789' $'1' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'a\xf0\x9f\xa6\x9babcabcdabcdefab' $'a' $'\xf0\x9f\xa6\x9b' $'abc' $'abcd' $'abcdef' $'ab'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'wouislthis' $'wmultipleood' $'iif' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwoodwood' $'How' $'much' $'wood' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'coulld' $'chuck' $'wood' $'wood'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'12345666811910' $'1' $'2' $'3' $'' $'456' $'66' $'8' $'11' $'9' $'10' $''
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'abcno\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2abcd\xf0\x9f\xa6\x8cabcdeabcdefabcno\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2' $'abc' $'no\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef' $'abc' $'no\nnewline\nthis\nis\na..\nlong\nstring\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'1234561amuchb07abcde891011811121415161718' $'123' $'456' $'1amuchb0' $'7abcde89' $'10' $'118' $'11' $'12' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'12345678910111213141516lazy31318111jupmps0' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'1jupmps0'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'12378910111213\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c161718' $'123' $'789' $'10' $'11' $'12' $'13' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'1234561011121314151171' $'123' $'456' $'10' $'11' $'12' $'13' $'14' $'15' $'1' $'17' $'1'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c77\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'77\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'1234561amuchb07abcde89101181112141516171811' $'123' $'456' $'1amuchb0' $'7abcde89' $'10' $'118' $'11' $'12' $'14' $'15' $'16' $'17' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'Howmuchwoodwouldachuckifawoodchuckcouldchuckwoodchuckwoodchuckmuch' $'How' $'much' $'wood' $'would' $'a' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'123456789101113141516thealazy311318113113' $'123' $'456' $'789' $'10' $'11' $'13' $'14' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11' $'3113'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'123457891011121415161718123' $'123' $'45' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'12345678910111215161718' $'123' $'456' $'789' $'10' $'11' $'12' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'789106111213141512312abc3161718' $'789' $'10' $'6' $'11' $'12' $'13' $'14' $'15' $'123' $'12abc3' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'45678910111213171811123!amuchb11' $'456' $'789' $'10' $'11' $'12' $'13' $'17' $'18' $'11' $'123!amuchb' $'11'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'Thequ\xf0\x9f\xa7\x90ckbrownspacesfoxthelazydog' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'between78910111213\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c161718' $'between' $'789' $'10' $'11' $'12' $'13' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'123456789101112spaces1314151617181510' $'123' $'456' $'789' $'10' $'11' $'12' $'spaces' $'13' $'14' $'15' $'16' $'17' $'18' $'15' $'10'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'45678910111213171811123!amuchb11123!amuchb' $'456' $'789' $'10' $'11' $'12' $'13' $'17' $'18' $'11' $'123!amuchb' $'11' $'123!amuchb'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'singleaababcdeabcdef' $'single' $'aab' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'1236111213141516lazy181110' $'123' $'6' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'18' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'Hello, World!Hello, Waborld!Hello, Woworldrld!' $'Hello, World!' $'Hello, Waborld!' $'Hello, Woworldrld!'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'123133456456no\nnewline\nthis\nis\na..\nlong\nstring103jupmps111213144151abc8789d' $'123' $'133' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'3jupmps' $'11' $'12' $'13' $'144' $'15' $'1' $'abc8789d'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'aamuchbabcdamuchb' $'a' $'amuchb' $'abcd' $'amuchb'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'1234561amuchb0789101112141611718' $'123' $'456' $'1amuchb0' $'789' $'10' $'11' $'12' $'14' $'16' $'117' $'18'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'abcdefHello, Woworldrld!aababcabcd\xf0\x9f\xa6\x8cabcdeabcdef' $'abcdefHello, Woworldrld!' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'aababcdeabcdefthisa' $'a' $'ab' $'abcde' $'abcdef' $'this' $'a'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'12345678910111214151617' $'123' $'456' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'Howmuchwouldifwoodchuckchuckifawoodchuckcoulldchuckwoodchuckmuch' $'How' $'much' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'coulld' $'chuck' $'wood' $'chuck' $'much'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c9\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'123133456456no\nnewline\nthis\nis\na..\nlong\nstringabc878Dr\xf0\x9f\xa6\x9b9d103jupmps111213144151abc8789d15' $'123' $'133' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'abc878Dr\xf0\x9f\xa6\x9b9d' $'10' $'3jupmps' $'11' $'12' $'13' $'144' $'15' $'1' $'abc8789d' $'15'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'12345678910111213141516171811a' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'11' $'a'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'Howmuchwood\xf0\x9f\xa6\x8cawoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuck' $'How' $'much' $'wood' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'1amuchb0chuck' $'woodchuck' $'much' $'chuck'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'aamuchbabcdabcdeabcdefabcdef' $'a' $'amuchb' $'abcd' $'abcde' $'abcdef' $'abcdef'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'hello\nwrldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlines' $'hello\nwrld' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'aababcdeabcde' $'a' $'ab' $'abcde' $'abcde'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'124567891011121314lazyy1516thealazy31131811311310' $'12' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'lazyy' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11' $'3113' $'10'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'1236101112131415lazy181110' $'123' $'6' $'10' $'11' $'12' $'13' $'14' $'15' $'lazy' $'18' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'124567891011121314lazyy1516thealazy3113181131131012' $'12' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'lazyy' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11' $'3113' $'10' $'12'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'123456101113141511714' $'123' $'456' $'10' $'11' $'13' $'14' $'15' $'1' $'17' $'14'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'12345687891011121614\xf0\x9f\xa6\x9b1415163123lazy3131811' $'123' $'456' $'8789' $'10' $'11' $'12' $'1614' $'\xf0\x9f\xa6\x9b' $'14' $'15' $'16' $'3123' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'Thequickbrownstringsfoxjumpsoverthelazydogthe' $'The' $'quick' $'brown' $'strings' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog' $'the'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa2\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9b9\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x9b' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'Howmuchwoodwould\xf0\x9f\xa6\x8cawoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'would' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'Hw' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'Howmuchwoodwouldawoodchuckchuckifawoodchuck14couldchuckwoodchucka' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'14' $'could' $'chuck' $'wood' $'chuck' $'a'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'no78910111213141516lazy31131818' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'' $'lazy' $'3113' $'18' $'18'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'12345678910111211415161718characters123' $'123' $'456' $'789' $'10' $'11' $'12' $'1' $'14' $'15' $'16' $'17' $'18characters' $'123'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'12345678791078111long1311516lazy3131811' $'123' $'456' $'' $'7879' $'10' $'78' $'11' $'1long' $'13' $'1' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f18\xe2\x98\x85\xf0\x9f\x8c\x88!achara1longctersbc8789d\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'18' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!' $'achara1longctersbc8789d' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'quick\xf0\x9f\xa6\x9cHello, World!sovertringsquick' $'quick' $'\xf0\x9f\xa6\x9c' $'Hello, World!' $'sovertrings' $'quick'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'Howmuchwoodwouldifwoodchuckchuckifacoulldchuckwooodwood' $'How' $'much' $'wood' $'would' $'if' $'woodchuck' $'chuck' $'if' $'a' $'coulld' $'chuck' $'woood' $'wood'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'aab18charactersababcd\xf0\x9f\xa6\x8c\xf0\x9f\x90\xafabcdeachara1longctersbc8789dabcdef' $'a' $'ab18characters' $'ab' $'abcd' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\x90\xaf' $'abcde' $'achara1longctersbc8789d' $'abcdef'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'chtock\xf0\x9f\x90\xbbchuck\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa29\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c' $'chtock' $'\xf0\x9f\x90\xbb' $'chuck' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'aabc1amuchb0damuchbabcd' $'a' $'abc1amuchb0d' $'amuchb' $'abcd'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'Howmuchwoodwouisldifwoodchuckchuckifcoulddawoodchuckcouldchuckwoodwoodchuck' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'if' $'couldd' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'45678910111213177811123!amuchb11123!amuchb' $'456' $'789' $'10' $'11' $'12' $'13' $'17' $'78' $'11' $'123!amuchb' $'11' $'123!amuchb'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'Howmuchwoodwouldawoodchuckchuckawoodchuckcotheauldchuckwoodchuck' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'a' $'woodchuck' $'cotheauld' $'chuck' $'wood' $'chuck'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'Thequ\xf0\x9f\xa7\x90ckbrownspacesfoxthelazyfox' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'the' $'lazy' $'fox'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'aababcdeab13cde' $'a' $'ab' $'abcde' $'ab13cde'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'aababcabcd\xf0\x9f\xa6\x8cabcdeabc8789dabcdefabcd' $'a' $'ab' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abc8789d' $'abcdef' $'abcd'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'12378910111213\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c16118' $'123' $'789' $'10' $'11' $'12' $'13' $'\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x8c' $'16' $'1' $'18'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'123456that101112fox13wouisld14characters1516lazy18be' $'123' $'456' $'that' $'10' $'11' $'12' $'fox' $'13' $'wouisld' $'14' $'characters' $'15' $'16' $'lazy' $'18' $'be'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'11112345678910111211415world1718123' $'111' $'123' $'456' $'789' $'10' $'11' $'12' $'1' $'14' $'15' $'world' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'45610111218characters1013141511714' $'456' $'10' $'11' $'12' $'18characters10' $'13' $'14' $'15' $'1' $'17' $'14'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'12345610111213141511712' $'123' $'456' $'10' $'11' $'12' $'13' $'14' $'15' $'1' $'17' $'12'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'1234578910111214151617or18123' $'123' $'45' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'or' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'aaa..babcabcd\xf0\x9f\xa6\x8cabcdeabcdef' $'a' $'aa..b' $'abc' $'abcd' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'12cckS7891011121314lazyy1516thealazy31131811311310' $'12' $'cckS' $'789' $'10' $'11' $'12' $'13' $'14' $'lazyy' $'15' $'16' $'thea' $'lazy' $'3113' $'18' $'11' $'3113' $'10'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'12345678910111213141ab18characters5161718' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'1ab18characters5' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'hello\nworldno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworld' $'hello\nworld' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'45678910111211317woodch8789uck11123!amuchb11123!amuchb' $'456' $'789' $'10' $'11' $'12' $'113' $'17' $'woodch8789uck' $'11' $'123!amuchb' $'11' $'123!amuchb'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'1234561a..7891011100\xf0\x9f\xa6\x81any11415161718123\xf0\x9f\xa6\x81any16' $'123' $'456' $'1a..' $'789' $'10' $'11' $'100' $'\xf0\x9f\xa6\x81any' $'1' $'14' $'15' $'16' $'17' $'18' $'123' $'\xf0\x9f\xa6\x81any' $'16'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'123456456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117' $'123' $'456' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$!!\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'!!' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'!'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'12345678910111111213141516lazy31131811' $'123' $'456' $'789' $'10' $'111' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'3113' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'123amuchb7891078newlines1long13141516lazyiif3\xf0\x9f\xa7\x901811789' $'123' $'amuchb' $'789' $'10' $'78' $'newlines' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'iif3\xf0\x9f\xa7\x90' $'18' $'11' $'789'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'Thequ\xf0\x9f\xa7\x90ckbrownfoxjumpsthelazydogdog' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'fox' $'jumps' $'the' $'lazy' $'dog' $'dog'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'12345789101112141516171812311' $'123' $'45' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18' $'123' $'11'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'Thequickbrownstrings66trsingsfoxjumpsoverthelazydog' $'The' $'quick' $'brown' $'strings66trsings' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'1237891011121314161718' $'123' $'789' $'10' $'11' $'12' $'13' $'14' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\xa291\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x81' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\xa2' $'9' $'1' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x81'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'Howmuchwoodwould\xf0\x9f\xa6\x8camucchwoodchuckchuckifwouldawoodchuckcouldchuckwoodchuckwoodchuckmuchHwchuckwoodchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'mucch' $'woodchuck' $'chuck' $'if' $'would' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck' $'much' $'Hw' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xa2\xf0\x9f\xa6\x89\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\x90\xa2\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\x90\xbc'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'muchwoodwouisldifwoodchuckchuckifawoodchuckcouldchuckwoodwouisld' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'wouisld'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'Howmuchwoodwouisldifwoodchuckchuckawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'muchwoodwouldawoodchuckchuckifawoodchuckcouldchuckwoodchuckwoodchuck' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x8110\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\xa212\xf0\x9f\xa6\x9c\xf0\x9f\x90\xa2\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'10' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\xa2' $'12' $'\xf0\x9f\xa6\x9c' $'\xf0\x9f\x90\xa2' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'12310111213141512316171811' $'123' $'10' $'11' $'12' $'13' $'14' $'15' $'123' $'16' $'17' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'Howmuchwoodwouisldifwoodchuckchuckifawouisoldwoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'if' $'a' $'wouisold' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f18\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'18' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'Thequickbrownfoxjumpslaz\xf0\x9f\xa6\x8cyoverthelazydog' $'The' $'quick' $'brown' $'fox' $'jumps' $'laz\xf0\x9f\xa6\x8cy' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'12345678910111213141516171811a15123' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'11' $'a' $'15' $'123'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'HowmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifaHwwoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'wouislthis' $'wmultipleood' $'iif' $'aHw' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'123789101112\xf0\x9f\x90\xaf1315123161718' $'123' $'789' $'10' $'11' $'12' $'' $'\xf0\x9f\x90\xaf' $'13' $'15' $'123' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'\xf0\x9f\x90\xbb\xf0\x9f\xa6\x81\xf0\x9f\xa6\x8a\xf0\x9f\x90\xbc\xf0\x9f\x90\xa8\xf0\x9f\x90\xaf\xf0\x9f\xa6\x9b\xf0\x9f\xa6\x8c\xf0\x9f\xa6\x89\xf0\x9f\xa6\x9c77\xf0\x9f\x90\xa2abcdefHello, Woworldrld!\xf0\x9f\x8c\x9e\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\xa6\x81' $'\xf0\x9f\xa6\x8a' $'\xf0\x9f\x90\xbc' $'\xf0\x9f\x90\xa8' $'\xf0\x9f\x90\xaf' $'\xf0\x9f\xa6\x9b' $'\xf0\x9f\xa6\x8c' $'\xf0\x9f\xa6\x89' $'\xf0\x9f\xa6\x9c' $'77\xf0\x9f\x90\xa2' $'abcdefHello, Woworldrld!\xf0\x9f\x8c\x9e\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb' $'\xf0\x9f\x90\xbb'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'1234567891078111long131411516631318117891310123456' $'123' $'456' $'789' $'10' $'78' $'11' $'1long' $'13' $'14' $'115' $'16' $'6' $'313' $'18' $'11' $'789' $'13' $'10' $'123' $'456'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodawoodchuckcouldchuckwood' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'wouislthis' $'wmultipleood' $'a' $'woodchuck' $'could' $'chuck' $'wood'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'123456789101cotheauld14121415this\nstring\nhas\nmultiple\nnewlines161718' $'123' $'456' $'789' $'10' $'1cotheauld14' $'12' $'14' $'15' $'this\nstring\nhas\nmultiple\nnewlines' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'12newlines778934561011121314415117' $'12newlines77893' $'456' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'Howmuchwood\xf0\x9f\xa6\x8cawoodchuckchuckifawoodchuckcouldchuckwood1amuchb0chuckwoodchuckmuchchuckwoodchuck' $'How' $'much' $'wood' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'1amuchb0chuck' $'woodchuck' $'much' $'chuck' $'woodchuck'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'no78910111213141516lazy3113183113' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'' $'lazy' $'3113' $'18' $'3113'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'1123456789\xf0\x9f\xa6\x8c1112131415161718' $'1123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'no7891011extra12312141516311318' $'no' $'789' $'10' $'11' $'extra123' $'12' $'14' $'15' $'16' $'' $'3113' $'18'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'1231334566456no\nnewline\nthis\nis\na..\nlong\nstring10111213144151171123' $'123' $'133' $'4566' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17' $'1' $'123'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'quick\xf0\x9f\xa6\x9c144Hello, World!sovertrings' $'quick' $'\xf0\x9f\xa6\x9c' $'144' $'Hello, World!' $'sovertrings'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'123610111131415qX\xf0\x9f\xa6\x8a1110' $'123' $'6' $'10' $'11' $'1' $'13' $'14' $'15' $'qX' $'\xf0\x9f\xa6\x8a' $'11' $'10'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'hello\nworldthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlinesthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'1234561amuchb07891011121416117878918' $'123' $'456' $'1amuchb0' $'789' $'10' $'11' $'12' $'14' $'16' $'117' $'8789' $'18'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'12345679891078111long13141151663131811789137818' $'123' $'456' $'7989' $'10' $'78' $'11' $'1long' $'13' $'14' $'115' $'16' $'6' $'313' $'18' $'11' $'789' $'13' $'78' $'18'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'1234561a..7891011100\xf0\x9f\xa6\x81any11415161718123123' $'123' $'456' $'1a..' $'789' $'10' $'11' $'100' $'\xf0\x9f\xa6\x81any' $'1' $'14' $'15' $'16' $'17' $'18' $'123' $'123'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'123no789101112131415woodch8789uck16thealazy3113laaoQsy1811laaoQsy' $'123' $'no' $'789' $'10' $'11' $'12' $'13' $'14' $'15woodch8789uck' $'16' $'thea' $'lazy' $'3113' $'laaoQsy' $'18' $'11' $'laaoQsy'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'quickHello, World!sovertringssovertrings' $'quick' $'Hello, World!' $'sovertrings' $'sovertrings'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'123456789\xf0\x9f\xa6\x8c111213141516without1813121313' $'123' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'without' $'18' $'13' $'12' $'13' $'13'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'Howmuchwoodwould\xf0\x9f\xa6\x8cawoodchuckchuckifawoodchuckcouldchuckwoodchuckodchuckmuchchuck' $'How' $'much' $'wood' $'would' $'\xf0\x9f\xa6\x8ca' $'woodchuck' $'chuck' $'if' $'a' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'odchuck' $'much' $'chuck'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'hello\nworldnewlinesno\nnewline\nthis\nis\na..\nlong\nstringthis\nstring\nhas\nmultiple\nnewlineshello\nworldthis\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'newlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'this\nstring\nhas\nmultiple\nnewlines' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'aamumchbabcdamuchb' $'a' $'amumchb' $'abcd' $'amuchb'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'45610111218characters10131415117141' $'456' $'10' $'11' $'12' $'18characters10' $'13' $'14' $'15' $'1' $'17' $'14' $'1'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'\xf0\x9f\xa6\x9cHello, World!sovertringscuvYLYHquick' $'\xf0\x9f\xa6\x9c' $'Hello, World!' $'sovertrings' $'cuvYLYH' $'quick'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'1231645678910111213141516lazy313181111015456' $'123' $'16' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110' $'15' $'456'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'123164567891011Hello, Woworldrld!1213141516lazy313181111015' $'123' $'16' $'456' $'789' $'10' $'11' $'Hello, Woworldrld!' $'12' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11' $'110' $'15'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'12345678910111215161718123' $'123' $'456' $'789' $'10' $'11' $'12' $'15' $'16' $'17' $'18' $'123'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'123456789101112131415161718456' $'123' $'456' $'789' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'456'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'12345610111213141516amucmhb171818' $'123' $'456' $'10' $'11' $'12' $'13' $'14' $'15' $'16' $'amucmhb' $'17' $'18' $'18'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'13323566893jupmps102' $'1' $'33' $'2' $'3' $'' $'5' $'66' $'8' $'9' $'3jupmps' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'Howmuchwoodwouldawoodchuckchuckifacoulldwoodchuckcouldchuckwoodchuckachubrownthiscka' $'How' $'much' $'wood' $'would' $'a' $'woodchuck' $'chuck' $'if' $'a' $'coulld' $'woodchuck' $'could' $'chuck' $'wood' $'chuck' $'a' $'chubrownthisck' $'a'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'Howmuchwoodwouisldifwoodchuckchuckwouislthiswmultipleoodiifawoodchuckcouldchuck' $'How' $'much' $'wood' $'wouisld' $'if' $'woodchuck' $'chuck' $'wouislthis' $'wmultipleood' $'iif' $'a' $'woodchuck' $'could' $'chuck'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'1231334566456no\nnewline\nthis\nis\na..\nlong\nstring1011121314415117456no\nnewline\nthis\nis\na..\nlong\nstring' $'123' $'133' $'4566' $'456no\nnewline\nthis\nis\na..\nlong\nstring' $'10' $'11' $'12' $'13' $'144' $'15' $'1' $'17' $'456no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'12345678911178111long13141516lazy3131811' $'123' $'456' $'789' $'111' $'78' $'11' $'1long' $'13' $'14' $'15' $'16' $'lazy' $'313' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$!!\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f\xe2\x98\x85\xf0\x9f\x8c\x88114\xf0\x9f\x98\x80!' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'!!' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'\xe2\x98\x85' $'\xf0\x9f\x8c\x88' $'114\xf0\x9f\x98\x80' $'!'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'313456nothis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstring' $'313' $'456no' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'123454789101113141ab18characters516171814' $'123' $'454' $'789' $'10' $'11' $'13' $'14' $'1ab18characters5' $'16' $'17' $'18' $'14'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'11239789456789\xf0\x9f\xa6\x8c111213141516171811' $'1123' $'9789' $'456' $'789' $'\xf0\x9f\xa6\x8c' $'11' $'12' $'13' $'14' $'15' $'16' $'17' $'18' $'11'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'123456789101112141516171812311' $'123' $'456' $'789' $'10' $'11' $'12' $'14' $'15' $'16' $'17' $'18' $'123' $'11'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'313this\nstring\nhas\nmultiple\nnewlines' $'313' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'chara1longHello, Woworldrld!rshello\nworldno\nnewline\nthis\nis\na..\nlong\nstringhasthis\nstring\nhas\nmultiple\nnewlines' $'chara1longHello, Woworldrld!rs' $'hello\nworld' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'has' $'this\nstring\nhas\nmultiple\nnewlines'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'aaa..babc\xf0\x9f\xa6\x8cabcdeabcdef' $'a' $'aa..b' $'abc' $'\xf0\x9f\xa6\x8c' $'abcde' $'abcdef'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'Hello, World!hello\nworldthis\nstring\nhas\nmultiple\nnewlinesno\nnewline\nthis\nis\na..\nlong\nstringhello\nworldhello\nworld' $'Hello, World!' $'hello\nworld' $'this\nstring\nhas\nmultiple\nnewlines' $'no\nnewline\nthis\nis\na..\nlong\nstring' $'hello\nworld' $'hello\nworld'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'23566893jupmps10' $'2' $'3' $'' $'5' $'66' $'8' $'9' $'3jupmps' $'10'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'1332356689102' $'1' $'33' $'2' $'3' $'' $'5' $'66' $'8' $'9' $'10' $'2'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'7891011extra12312141516311318' $'789' $'10' $'11' $'extra123' $'12' $'14' $'15' $'16' $'' $'3113' $'18'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'Thequ\xf0\x9f\xa7\x90ckbrownspacesfoxjumpsiflazydogThe' $'The' $'qu\xf0\x9f\xa7\x90ck' $'brown' $'spaces' $'fox' $'jumps' $'if' $'lazy' $'dog' $'The'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'amucmhbaamuchb1jupmps0' $'amucmhb' $'a' $'amuchb' $'1jupmps0'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'\xf0\x9f\x98\x80\xf0\x9f\x8c\x9e$10\xf0\x9f\xa7\x90\xf0\x9f\x90\xbf\xef\xb8\x8f18\xe2\x98\x85!\xf0\x9f\x8c\x9e' $'\xf0\x9f\x98\x80' $'\xf0\x9f\x8c\x9e' $'$' $'10' $'\xf0\x9f\xa7\x90' $'\xf0\x9f\x90\xbf\xef\xb8\x8f' $'18' $'\xe2\x98\x85' $'!' $'\xf0\x9f\x8c\x9e'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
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
echo OK
