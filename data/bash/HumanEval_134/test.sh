source ./solution.sh

# check CASE EXPECTED TXT, where EXPECTED is true or false
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  ( check_if_last_char_is_a_letter "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false $'apple'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 true $'apple pi e'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 false $'eeeee'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true $'A'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 false $'Pumpkin pie '
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 false $'Pumpkin pie 1'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false $''
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 false $'eeeee e '
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 false $'apple pie'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false $'apple pi e '
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true $'Pumpkin pi e'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 false $'Pumpkin pie!'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 false $'pUMPKIN PIE'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 false $'!'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true $'aaaaa A'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 false $'aaaaa 1'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 false $'12'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false $'apple pie!'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false $'blueberry muffin!'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 false $'cake?'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 false $'pUMPKPIE'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false $'aaaaaa 1'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false $'cake?blueberry muffin!'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 true $'pUMPKPIEPumpkin pi e'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false $'?blueberry muffin!'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false $'Pumpkin pie!cake?'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false $'Pumpkin e!'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false $'applel pUMPKPIEPumpkin pi epie!'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false $'caake?'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 false $'c?blueberry muffin!ke?'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 false $'aaaaa aaaaa 1A'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true $'aaaaaa A'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 false $'aaaaaa aaaaa 1A'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false $'cake?blueberrymuffin!'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false $'cake?blueberrymuffinc!'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false $'ceberrymuffinc!'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false $'pUMPK'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false $'aaaaa aaaaaa 1A'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false $'1Pumpkin pie!cake?2'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false $'ceberrymu12ffinc!'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false $'?blueberruy muffin!'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false $'ceberrymuffinc!Pumpkin pie!cake?'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false $'acake?'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false $'aaaaa aaa'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false $'1Pumpkin pie!cake?applel pUMPKPIEPumpkin pi epie!2'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false $'aaaaa 1cake?'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 false $'cakel?blueberrymuffinc!'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false $'aaaaaa aaaa 1A'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false $'cblueberry muffin!'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false $'cake?blueberrymuffina!'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false $'caaaaaaaa aaaaa 1Ake?'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false $'cake?blueberrymufufinc!'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false $'aaaaaaaaaa Aa aaa'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false $'bluebepUMPKIN PIErry muffin!'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false $'ceberrymunc!Pumpekin pie!ecake?'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false $'ccake?'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false $'blueberry muf'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false $'cakel?blueberarymuffinc!'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false $'bluebepUMEPKIN PIErry muffin!'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false $'i?blueberry muffin!'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false $'Pblueberry mufumpkin e!'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false $'cakel?blupUMPKPIEPumpkin pi eeberrymuffinc!'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false $'aaaaaa aaaaa 1?blueberruy muffin!A'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false $'Pumpkin piie!cake?'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false $'ccakapple pie!e?'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false $'aaaaa pUMPKPIEPumpkin pi eaaaaa 1A'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false $'blueberry ceberrymuffinc!Pumpkin pie!cake?muf'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 false $'Peumpkine pie!cake?'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 true $'pUMPcake?blueberrymufufinc!KPIEPulmpkin pi e'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false $'1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false $'applel pUMPKPIEPumpkin pi epiie!'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false $'aaaaaa aaaaaa 1A'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false $'cbluebeerry muffin!'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false $'bluebepn!'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false $'pUcake?blueberry muffin!IE'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false $'jpBTU'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false $'apple p!ie!'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false $'OPxQV'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false $'ccakceberrymuffinc!Pumpkin pie!cake?apple pcakel?blueberrymuffinc!iie!e?'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 false $'acceberrymuffinc!Pumpkin pie!cake?ake?'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false $'pPUMPK'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false $'blueberry mceberrymuffinc!Pumpkin pie!cake?in!'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false $'aaaaaaaaaaaaaa 1cake?a pUcake?blueberry muffin!IEAa aaa'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 false $'21'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false $'cakel?bluebec?blueberry muffin!ke?rarymuffinc!'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 false $'cake?blueberry mu ffin!'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false $'aaaaapUMPK aaaaaa 1A'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false $'aaaaacake?aa aaaaa 1A'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false $'Pumie!cake?'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false $'OPxQVV'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false $'cmbluebeerry muffin!'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false $'pUcake?blueberry muffnin!IE'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 false $'acake?blueberrymuffin!aaaa 1'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false $'blueberry aaaaaa aaaaa 1An pie!cake?muf'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false $'apple piaaaaaa aaaa 1Ae!'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false $'cebOPxQVerrymuffinc!'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false $'bluebepbUMEPKIN PIErccakceberrymuffinc!Pumpkin pie!cake?bapple pcakel?blueberrymuffinc!iie!e?muffin!'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false $'bluebepUMEapple piaaaaaa aaaa 1Ae!muffinM!'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false $'cebcbluebeerry muffin!errymuffcinc!'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 true $'aaa1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2aaa A'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false $'21Peumpkine pie!cake?'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false $'cebcbluebeerry muffinPblueberry mufumpkin e!!errymuffcinc!'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false $'cake?blueberrymufficebOPxQVerirymuffinc!n!'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false $'cebcbluebeerry muffin!errymuffcinaaaaapUMPK aaaaaa 1Ac!'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true $'pUMblueberry ceberrymuffinc!Pumpkin pie!cake?mufPKPIEPumpkin pi e'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false $'applel pUMPKPIEPumpkin pi eppie!'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 false $'acake?bluebferrymuffin!aaaa 1'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 false $'cberry muffin!'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false $'21Peumpki?'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false $'aa1aaceberrymunc!Pumpekin pie!ecake?aa 1'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false $'Apple $%^pie'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false $'Hello, wor1d!'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 false $'The quick brown fox jumps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false $'apple pie... or is it?'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false $'My favorite food is fish, even though it swims.'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false $'apple pi\ne'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 false $'the quick brown fox jumps over the lazy dogs'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 false $'apple pie! '
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false $'appple pie 1 '
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 false $'A$pple $%^pie'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false $'Apple $%^$p$%^pieie'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 false $'$%^$p$%^pieie'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false $'food'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false $'My favorite food is fish, even thougeh it swims.'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false $'The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false $'The'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false $'Apple'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false $'pi'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false $'A$ppleapple pie!'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 false $'$%^$p$ieie'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 false $'aapple pie!pple pie!'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 false $'Hello, wor1d!!'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 false $'Apple $$%^pie'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false $'A$ppl'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false $'swims.'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 true $'p'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 false $'brown'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false $'brwor1d!!own'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false $'KeBambuP'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false $'thApple $%^$p$%^pieieps over the lazy dogs'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false $'over'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 true $'a'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 false $'apple piee! '
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false $'My favorite food is fish, even though it swims'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 false $'ffish,'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false $'My favorite food is fish, even thougeh it s$%^piewims.'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 false $'dogs'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false $'woquickr1d!'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false $'A$ppleapple piapple pie! e!'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false $'ap'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 false $'My favorite food is fish, even tho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 false $'foofd'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 false $'s$%^piewims.swims.'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 false $'$%^$p$%^pieeie'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 false $'A$ppleappl!e pie!'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false $'thApple'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 false $'aapplfavoritee pie!pple pie!'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 false $'ApA$pplple'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false $'apple pi\neapple piee! '
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 false $'$%^$p$%^pieeie$%^$p$%^pieeie'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 false $'apple pie..A$ppleappl!e pie!. or is it?'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 false $'applpi\ne'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false $'$%^$p$%^pieieps'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 false $'the quick brA$pplapple pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 false $'My favorite food is fish, even tho,ugh itjumps swims'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 false $'fooffd'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 false $'appl pie! '
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 false $'fofooffdod'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false $'Apple $%^$p$%^p'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false $'My favoriitte food is fiwims.'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 false $'ovoer'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 false $'wor!!'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 false $'broA$ppleappl!e pie!wn'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 false $'ofoofd'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 false $'apppl pie! '
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 false $'apple pie..A$ppleappl!e piei!. or is it?'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 false $'Apple $$%^ps$%^piewims.swims.ie'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 false $'Hello, wor1d!My favorite food is fish, even though it swims.'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 false $'apple pie..A$ppleappl!e pieipiapplet?'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 false $'ff'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false $'appple pie 1brwor1d!!own'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 false $'apThe quick brown fox jumps over the lazy dogs.lpple pie 1 '
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 false $'fox'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 false $'A$ippleapple pie!'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 false $'My favorite food is fisheven tho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 false $'or'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false $'A$ppleapplee pie!'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 false $'apple pie..A$ppleappl!e piei!. or is it?fopie!wnofd'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 false $'pieipiapplet?'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 false $'1brwor1d!!own'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 false $'woquickr1d!ap'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 false $'wor1appl pie! d!Mry'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 false $'A$ppleappl!e pie!ApA$pplple'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 false $'pie!ApA$pplple'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 false $'A$pple'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 false $'foxx'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 false $'Hello, woor1d!'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 false $'ee'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 true $'fooapppl pie! d'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false $'Hello,'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false $'quick'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 true $'foA$ippleappleoapppl pie! d'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 false $'foA$ippleoapppl pie! id'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 false $'lazy'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 false $'Helleo,'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 false $'ApA$ppl$%^$p$%^pe'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 false $'foA$ippleoapppl'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 false $'My favorite fod is fisheven tho,ugoh it swimse'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 false $'apple '
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 false $'jl'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 false $'My favorite food is fish, even though it swimis'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false $'A$ppleappl!pie...e pie!ApA$pplple'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 false $'My favorite food is fish,My even tho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 false $'A$pp$le'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 false $'appiei!. or is itf?fopie!wnofd'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 false $'favorite'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 false $'jumps'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 false $'brA$pplapple'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false $'Tehe'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 false $'!wor!!'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 false $'owoquickr1d!ap'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 false $'id'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false $'wor1d!Mya'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false $'fiwims.'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 false $'sdogs.'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 false $'bnnrown'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 false $'1brwor1wd!!own'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 false $'eHello, woor1d!'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 false $'MMy'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 false $'$$%^ps$%^piewims.swims.ie'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 false $'$%^e$p$%^p%ieeie$%^$p$%^pieeie'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 false $'bbroA$ppleappl!e'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 false $'$%^$p$%^pieeie$%^$p$%^pie'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 false $'My favorite food is fish, eveni tho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 false $'A$ppleappl!e fish,pie!ApA$pplple'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 false $'AA$ippleapple pie!'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 false $'appl apie! '
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 false $'broA$ppleae pie!wn'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 false $'My favorite food is fish, even though it swimisHello, wor1d!!'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 false $'it'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 false $'My favorite food is fems.'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false $'pie!.'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false $'swims.apppl pie! '
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 false $'t?'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 false $'brwor1d!1!own'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 false $'ppi'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 false $'1brwor1!d!!own'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 false $'Hello, 1woor1d!'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 false $'appe! '
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 false $'fofx'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 true $'n'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 false $'HelA$ippleapplelo,'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false $'applpi'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 false $'appl'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 false $'fooffoxxd'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 false $'pp'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 false $'eveni'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 false $'bnnrobwn'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 false $'$%^$p$%^pieiepsfood'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 false $'piei!.'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 false $'ApplAe $aapple pie!pple pie!$%^ps$%^piewims.swims.i'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 false $'thHello, 1woor1d!Apple $%^$p$%^pieieps over the lazy dogs'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 false $'A$ppleapple'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 false $'appfisl'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 false $'t??'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 false $'The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 false $'pieipipie!wnapplet?woquickr1d!'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 false $'Appl$e $$%^ps$%^piewims.swims.ie'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 false $'A$ippleapple pi'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 false $'!!wor!!'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 false $'appl pie ! '
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 false $'fooffoA$ip$pleoapppld'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 false $'A$ppKeBambuP'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 false $'A$$pple $%^pie'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 false $'KeBambuPA$ippleapple pi'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 false $'hWwY'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 false $'!w!r!!'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swims.A$pplple'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 false $'1woor1d!Apple'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false $'oovoer'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 false $'the quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 false $'foA$ippl1eopapppl'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 false $'$%^pie'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 false $'Heo,'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 false $'A$ppKeBamb'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 false $'AApsp^My favorite food is fish, even tho,ugh itjumps swimspie'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 false $'dogsn'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 false $'Hello, wor1d!!i!.'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 false $'ppfish,pie!Hello,'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 false $'pie!pple'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 false $'ppfish,p,ie!Hello,'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 true $'d'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 false $'Hello, wor1,d!'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 false $'AA$ippleapple pThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.ie!'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 false $'ffof'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 false $'evewor1appli'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 false $'A$$pple'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false $'nTehe'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 false $'$%^^pie'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 false $'applpieappl!es'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 false $'My favorite food is fish, even though imt swims.'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false $'thApple $%^$p$%^pieieps over the laozy dogs'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 false $'ffofwor!!'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 false $'KeBambuPA$ippleapple'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 false $'pieswimisHello,!pple'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 false $'Hel wor1d!!'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 false $'zLkykywysmc'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 false $'swims'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 false $'zLkykwysmc'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 false $'foooffd'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 false $'appe!'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false $'$%^$p$%^pieei$eo,'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 false $'broA$ppleappl!!wn'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 false $'thee quick brA$pplapplaA$ippleappleppple pie 1brwor1d!!owne pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 false $'apie!'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 false $'woaapple!!i!.'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 false $'The quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 false $'My favorite food, even thougeh it swims.'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swfoxims.A$pplple'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 false $'ppfish,piie!Hello,'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 false $'Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 false $'A$$pe'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 false $'OqmEHnVTg'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 false $'pie!$%^ps$%^piewims.swims.i'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 false $'the quick brA$pplapplappple pie 1Applerwor1d!!owne pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 false $'A$$applpieappl!es'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 false $'AA$ippleapie!'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 false $'fooapppl'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 false $'Hello,1 wor1d!!i!.'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 false $'d!Mry'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 false $'brA$pp$lapple'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false $'My favoriote food is fish,My even tho,ugh i t swims'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false $'KeBambuPA$ippleapplei'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 false $'MM'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 false $'thApple $%^$p$%^pieieps over the lazyit?fopie!wnofd dogs'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 true $'t'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false $'gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 false $'aapplfavoritee pie!ppapple piee! le pie!'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplple'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 false $'My favorite food is fish, even thougeh it s$%^ewims.'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 false $'A$A$ppleapplepp$le'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 false $'thApple $%^$p$%^pieieps over the lapie!nofd dogs'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 false $'appli apie! '
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 false $'brwor1d!woquickr1d!ap1!own'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 false $'Hel'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 false $'ffff'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 false $'pieipiappllet?'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false $'HelloMy favorite food is fish, even thougeh it s$%^piewims.,'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 false $'Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 false $'upquicA$pple'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 false $'s$%^pieappiei!.wims.swims.'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 false $'szLkykywysmc'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 false $'thAppl'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 false $'sdogs.t??'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 false $'fven'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false $'brA$pplapplaA$ippleappleppple'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 false $'oo'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 false $'quickbrwor1d!1!owfoA$ippleoapppl pie! idn'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 false $'$%^^pipe'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 false $'A$A$laozypp$le'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false $'ii'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false $'A$ppleapple piapple pie!e!'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 false $'aepplpieappl!es'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false $'$%$^$p$%^pieie'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 true $'i'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 false $'apThe'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 false $'HelloMy favorite food is fish, even thougeh it s$%^piewims.,over'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 false $'A$ipHello, wor1d!My favorite food is fish, even though it swims.ple pi'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 false $'ofwor!!'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 false $'ppfish,p,ie!Hello,zLmc'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false $'Appl$e $$%^ps$%^pi$%^$p$%^pieiepswims.ie'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 false $'A$ppleappl!e fish,pie!Hello, wori1d!My favorite food is fish, even though it swfoxims.A$pplple'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 false $'the quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplple'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 false $'My fa vorite food is fish, even tho,ugh itjumps swims'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 false $'appple'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 false $'Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^p'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 false $'iE'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false $'The quick brown foxk jumps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false $'A$eplple'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false $'doogsn'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 false $'applMy favorite food is fish, even thougeh it s$%^ewim s.'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 false $'$aapple'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 false $'broA$ppleappl!e'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 false $'$%%^e$p$%^p%ieeie$%^$p$%^pieeie'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 false $'My favoriote food is fish,Mtho,ugh i t swims'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 false $'A$ppApple $%^pie pie!ApA$pplple'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 false $'apppe!'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 false $'My favoriote fMood is fish,Mtho,ugh i t swims'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 false $'orver'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 false $'is'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 false $'pie..A$ppleappl!e'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 false $'My favorite food is fish, eveni tho,ugh it swwor1d!Myhifms'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 false $'My favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false $'Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.oppfish,p,ie!Hello,zLmcgs.^p'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 false $'HelloMy favorite food is fish, even thougeh it s$%^piewims.,overi'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 false $'Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.Apple $%^pie^p'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 false $'brpiei!.'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false $'foxk'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 false $'lA$ppleapple piapple pie!e!'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 false $'apThe quick brown fox jumps over the fooapppllazy dogs.lpple pie 1 '
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 false $'Hllo,1'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 false $'fems.'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 false $'pie!'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 false $'zbrown'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 false $'My favorite ftood is fish, even though imt swims.'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 false $'apppapple pie!e!'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 false $'appee!  '
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 false $'swfolxims.A$pplpple'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 false $'fffof'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false $'My favoriitteood is fiwims.'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 false $'eappe!'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 false $'ae'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 false $'pie!$%^ps$%^piewims.sA$ppleapplee pie!wims.i'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 false $'fooofd'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 false $'My favorite food is fish, evenMy favorite food is fewims'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 false $'pieipipie!wnapplet?woqui1d!'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 false $'ipiapple'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false $'swims.A$pplple'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 false $'KeleBambuPA$ippleapple pi'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 false $'A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 false $'iit'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 false $'My favorite fod is fie'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 false $'!r!!'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 false $'fowor1d!!i!.x'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 false $'dosgs'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 false $'bbnnrown'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 false $'!w!r!!!'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 false $'aei\ne'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 false $'swfolxims.A$pplple'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 false $'Apidple'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 false $'A$A$Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 false $'MylA$ppleapple favoriitte food is fiwims.'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 false $'Heollleo,'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 false $'!worMy favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.!!'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 false $'bnnroA$ppleapplee pie!bwn'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 false $'lHello, wor1d!!'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 false $'MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 false $'Apple $%^$$p$%^p'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 false $'foofA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplpled'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 false $'sUwxpM'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 false $'Hello,o woor1d!'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 false $'the quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!es'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 false $'A$A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple$pe'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 false $'fmJnMBo'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 false $'fmJfnMBo'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false $'My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 false $'My ifavorite food, even thougeh it swims.'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 false $'ifavoriteofwor!!'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 false $'A$ppleapeplee pie!'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 false $'A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it MylA$ppleapplexims.A$pplple'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 false $'A$ppleappl!e fish,pie!ApA$pplpleswims.'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 false $'quickbrwor1d!1!owfoA$ippleoapppl'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 false $'A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!Mryple'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 false $'ewims.'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 false $'app iei!. or is itf?fopie!wnofd'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 false $'the quick brA$pplapplappplee pie 1Athe quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!espplerwor1d!!owne pie! eappl!es'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 false $'ipialpple'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 false $'$%^$$p$%^p'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 false $'pi.'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 false $'ppi.'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 false $'foolA$ppleapple piapple pie!e!ofd'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 false $'gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 false $'ffooffd'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 false $'lA$ppleapple piapple pieA$ppApple!e!'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 false $'Hel1brwor1d!!ownelo,'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 false $'pie!$%^ps$%^p^iewims.sA$pp!wims.i'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 false $'A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!ofwor!!Mryple'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 false $'ipialnTeheple'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 false $'A$ppleapplee'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 false $'$%^$p$%^pie^eie'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 false $'pie!$%^piewims.sA$ppleapplee pie!wims.i'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 false $'woaapple!!i!.MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 false $'A$ppleappl!e pie!AppipA$ppdogs.^plple'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 false $'foofA$pplefoxxd'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 false $'Hello, wor1d!My favorite food mis fish,ugms.'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 false $'s.'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 false $'dy!Mry'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 false $'Appl$e'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 false $'My ifavorite.'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 false $'KMy favorite food is fisheven tho,ugh it swimsueBapplpiambuPA$ippleapple'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 false $'appewim\ne'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 false $'fooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleapplee pie!wims.ild'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 false $'even'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 false $'Apple $$%^ppiee!'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 false $'rovoer'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 false $'fie'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 false $'app iei!. or is itf?fo!wnofd'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 false $'oovHel wor1d!!oApple $$%^ppiee!er'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 false $'My favoriitteood sis fiwims.over'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 false $'A$ppleapplee swimsie!'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 false $'atho,ugoe'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 false $'ewims.gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 false $'My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swiHel1brwor1d!!ownelo,ms'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 false $'iQVJS'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 false $'apppl'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 false $'fewims'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 false $'Hllo,1oo'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 false $'ipie!'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 false $'$$%^^pie'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 false $'Hello,o'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 false $'foxkk'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 false $'Zrm'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 false $'A$A$Apple'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 false $'dogs.'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 false $'pi..'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false $'brwthApple $%^$p$%^pieieps over the lazy dogsor1d!!own'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false $'aa'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 false $'a$$%^^piee pie! '
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 false $'$%p^$p$%^pieie'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 false $'a,ugoe'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 false $'pie!$%^ps$%^piewims.sA$ppleapplee'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 false $'My faovorite food is fish, even tho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 false $'The quick bro wn fofirsh,xk jumps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 false $'the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!es'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 false $'thApple $%^$p$%^pieiepidns over the lazyit?fopie!wnofd dogs'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 false $'woMy favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swimsquickr1d!'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 false $'applMy'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 false $'$%^pie^p'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 false $'lA$ppleapple piapple pieA$ppApple!e!zLkykwysmc'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 false $'Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps eover the lazy dogs.^p'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 false $'e$%^$p$%^pieeie'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 false $'1woor1d!Aappplpple'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 false $'brA$pplapplaA$ippleapie!thoughle'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 false $'Apple $$%^ps$zbrown%^piewims.swims.iie'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 false $'brwthApple $%^$p$%^pieieps over the laz$y dogsor1d!!own'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 false $'1brwor1d!!owne'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 false $'nA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplpleTehe'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 false $'My fa vorite food ithe quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!ess fish, even tho,ugh itjumps swims'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 false $'My favorite fod is fisheven th o,ugoh it swimse'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 false $'$%^$p$%^pfavoriitteoodieeie'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 false $'wor1d!!'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 false $'My favorite fod is fisheven th o,ugoh pie!.swimse'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 false $'ap!'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 false $'woraapplfavoritee pie!ppapple piee! le pie!1d!Mya'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 false $'.dogs.'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 false $'wofoxkr1appl pie! d!Mry'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 false $'pfoA$ippl1eopapppliei!.'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 false $'fish,pie!ApA$pplpleswims.'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 false $'foofA$ppleappl!e'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 false $'fooapppllazy'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 true $'foA$ippleappleoaswimsueBapplpiambuPA$ippleapplepppl pie! d'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 false $'iQJswimsie!VJS'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 false $'thHello, 1wooer1d!Apple $%^$p$%^pieieps over the lazy dogs'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 false $'upquiHello, woor1d!cA$pple'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 false $'upquiHello,'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 false $'idn'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 false $'pfoA$ippl1eoppapppliei!.'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 false $'udoogsn'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 false $'$^%^$$p$%^p'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 false $'foooMy favorite food, even thougeh it swims.fd'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 false $'rbrownA$$pe'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 false $'$%apie!^$p$%^pieei$eo,'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 false $'woor1d!cpA$pple'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 false $'evewor1aHllo,1ppli'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 false $'A$pppleappl!e pie!AA$ppleapplp!e pie!ApA$pplplepA$pplple'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 false $'KMy favorite food is fisheven tho,ugh it swimsueBapplpiaembuPA$ippleapple'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 false $'upquicA$ppule'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 false $'apple pie..A$ppleap. or is it?'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 false $'eve$%^$p$%^pieiepsfoodn'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 false $'brwor1d!!n'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 false $'bThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.nnrown'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 false $'eveMy favorite food is fish, even tho,ugh it swimsoodn'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 false $'foooMy favorite food,swfoxims.A$pplpswimsele even thougeh it swims.fd'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 false $'A$A$Apple $%The equick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 false $'My favorite food is fish, even tApple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 false $'wewims.gxTheor1d!!'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 false $'ethApple'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 false $'A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, eve n though it swims.A$pplple'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 false $'My favoriote food is fish,Mtho,ugh i t shwims'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 false $'$$%^thApple $%^$p$%^pieieps over the laozy dogspie'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 false $'appiei!.'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 false $'.Hello, wor1d!My favorite food mis fish,ugms.'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 false $'KMy favorite food is fisheven tho,ugh it swimsueBapplpiampieA$ppApple!e!zLkykwysmcbuPA$imppleapple'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 false $'ftood'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 false $'wofoxkr1appl pie! d!'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 false $'apple pieei! '
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 false $'ththe quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!esApple'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 false $'pie!$%^ps$%^p^iewims.sA$pp!wiA$ppleappl!ems.i'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 false $'$$%^i$p$%^pie^eie'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 false $'lHello, wo!!'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 false $'swimsueBapplpiambuPA$ippleapple'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 false $'brA$pplapplappple'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 false $'My favorite food is p$%^pieieho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 false $'$$%^ps$%^piewims.sweims.ie'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 false $'thHellA$ppleappleo, 1wooer1d!Apple $%^$p$%^pieieps o1ver the lazy dogs'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 false $'pie!1d!Mya'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 false $'thApple $%^$p$%^pieiepidns over ^the lazyit?fopie!wnofd dogs'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 false $'favoriitte'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 false $'pie!wims.i'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 false $'eapple'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 false $'1brr1d!!owne'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 false $'ffoofffd'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 false $'A$ppleapple epiapple pie!e!'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 false $'d!!ownelo,'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 false $'apThe quick brown fox jumps over thfe fooapppllazy dogs.lpple pie 1 '
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 false $'oovHel wor1A$ippleapple pid!!oApple $$%^ppiee!er'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 false $'wor1dapplpi\ne!!'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 false $'s$%^ewim'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 false $'!worMy favorite fththeood is fish, even aapplfavoritee pie!pple pie!though imt swims.!!'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 false $'swimisHello,'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false $'dfood,'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 false $'wn'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 false $'My faveorite food is fish, even tAppple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 false $'AfooffofooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleappleexxd'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 false $'appppe!'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 false $'foofA$pptleappl!e fish,pie!Hello, wor1d!My the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!esfavorite fven though it swfolxims.A$pplpled'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 false $'woquickr!1d!ap'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 false $'ppA$ppleapple pie!i'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 false $'apple pie!foooMy favorite food, even thougeh it swims.fd'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 false $'Hello, wor1d!My favorite food is fish, e ven though it swims.'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 false $'appple pieei! '
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 false $'A$ppleappl!e'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 false $'A$pppleapple'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 false $'brworwor1dfood,d!!!1!own'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 false $'k '
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 false $'e1 '
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 false $'.'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 false $' '
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 false $'1'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 false $'                 '
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 true $'Z'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 false $'aeiou'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 false $'AEIOU'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 false $'quickover'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 false $'apple pitie!'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 false $'the quick brown foox jumps over the lazy dogs'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 false $'My'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 false $'Hello, d!'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 false $'pie'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 false $'The quick brown fox jumps over zy dogs.'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false $'foox'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 false $'appple pitie!'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 false $'appple pie! '
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 false $'apple piie!'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 false $'app1le pitie!'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 false $'qkuicky'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 false $'fish,'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 false $'The quick brown fox jumps over zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 false $'HHello, d!'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 false $'Apple $%appple pitie!^pie'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 false $'The quick brown fox jump app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 false $'applefavorite pifoox\ne'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 false $'nGwMUkIwSw'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 false $'pifoox'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 false $'jThe quick brown fox jumps over zy app1le pitie!dogs.umps'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 false $'The quick brown Hello,fox jumps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 false $'fooxit?'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 false $'quiover'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 false $'The quickapple pitie! brown fox jumps oapple piie!gs.'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 false $'The quick brown fox jumps over apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 false $'app1lee piti'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 false $'pitie!^piepie'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 false $'piie!'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 false $'applApple $%appple pitie!^pieefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 false $'foxMy'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 false $'Myy'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 false $'appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 false $'jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 false $'qkuickky'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 false $'wor1d!'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 false $'The quick brown Hello,fox jumsps over the lazy dogs.'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 true $'e'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 false $'apple pie... or  is it?'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 false $'$%^piwor1d!e'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 false $'applefavep pifoox\ne'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 false $'eeThe quickapple pitie! brown fox jumps oapple piie!gs.'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 false $'Apple $%appple ppitie!^pie'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 false $'The quickapple pitie! brown fox jumps oapiple piie!gs.'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 false $'appapplApple'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 false $'applejump pie... or is it?'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 false $'aThe quick brown fox jump app1le 1le pitie!'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 false $'applApple $%appppitie!dogs.umps^pieefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 false $'app1l'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 false $'Apple $%appple ppiptie!^pie'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 false $'appplappple pie! e 1 '
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 false $'HHello,d d!'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 false $'pitie!dogs.umps'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 false $'dgs'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 false $'pie!zy'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 false $'My favorite food is fish,jThe even though it swims.'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 false $'My favori$%apppletse food is fish,jThe even though it swims.'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 false $'appapplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 false $'app1'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 false $'applApple $%appple ppitie!^pieefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 false $'The quick brown fox jumps over zy app1le pitie!dogTs.'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 false $'$%appple'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 false $'browwn'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 false $'pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 false $'The quickapple pitie! bTrown fox jumps oapple piie!gs.'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 false $'$%apppleThe quick brown fox jumps over apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 false $'The qupick brown fox jump app1le pitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 false $'quickk'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 false $'$%apppleThe quick brown fox jumps over apple pie!zy app1lgs.'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 false $'ppitie!^pie'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 false $'The quick brown fy dogs.'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 false $'appitie!dogs.umpsap1l'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 false $'wd!'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 false $'Apple $%appple ppiltie!^pie'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 false $'Apple $%e^pie'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 false $'The quick brown foxver zy dogs.'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 false $'Hllo, wor1d!'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 false $'though'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 false $'applx\ne'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 false $'eeThe'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 false $'piie!gs.'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 false $'Apple $%appple ppiptthe quick brown fox jumps over the lazy dogsie!^pie'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 false $'piti'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 false $'HHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 false $'br'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 false $'applejump pie.. or is it?'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 false $'appleApple $%appple ppiltie!^piejump pie.. or is it?'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 false $'foxMyplx\ne'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 false $'broapple'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 false $'YRtcLsP'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 false $'iapplejump pie... or is it?'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 false $'swims.!'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 false $'pitie!^fish,jThepiepi'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 false $'quswims.!ickk'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 false $'favori$%apppletse'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 false $'The qupick brown fox  app1le pitie!dogs.pitie!ddogs!.'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 false $'qick'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 false $'$%e^pie'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 false $'Apple $%a ppple ppiltie!^pie'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 false $'applefavorite HHello, d!pifoox\ne'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 false $'appplappple piep! e 1 '
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 false $'quickoHello, wor1d!ver'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 false $'Apple iee'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 false $'jThe quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 false $'applx'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 false $'appe pitie!'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 false $'The quck brown fox jump app1le piptie!dogs.'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 false $'pitie!ogs.umps'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 false $'appfavoritequickapple pifox\ne'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 false $'The qupappe pitie!ick brown fox jump app1le pitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 false $'$%^piw1or1d!e'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 false $'$%^piwor'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 false $'HHello,'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 false $'pitie!'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 false $'jumsps'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 false $'jumpus'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 false $'appplappple piep! dgse 1 '
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 false $'favotrite'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 false $'Apple $%^pipe'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 false $'piifoox$%^piwor1d!e'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 false $'applAp^pipeefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 false $'bron'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 false $'The quick brown fox jump app1le pitie!dogso.'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 false $'The quick brown fox jumps over zy app1le pis.'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 false $'foodwd!'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 false $'pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 false $'appplapitie!^fish,jThepiepippple piep! dgse 1 '
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 false $'quck'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 false $'piptie!dogs.'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 false $'appapplApple $%appple pitie!^pieefavoriteqckapple pifoox\nele pitie!'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 false $'pitie!pdogs.'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 false $'My favorite ms.'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 false $'jThe quick broiswn fox jumps over zy app1le pitie!dogs.umps'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 false $'!wd!'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 false $'pis.'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 false $'Hello, wor1djump !'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 false $'jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 false $'pitie!^quickoHello, wor1d!verfish,jThepiepi'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 false $'$%apppleThe quickthough brown fox jumps over apple pie!zy app1lgs.'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 false $'aThe'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 false $'apple pie...p s it?'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 false $'jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumpsp oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 false $'favoripitie!dogs!.te'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 false $'aT'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 false $'jumspappfavoritejquickappleHHello,s'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 false $'bappthe quick brown foox jumpls over the lazy dogs '
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 false $'applefavoritte'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 false $'jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 false $'pifoeleox'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 false $'apeepleApple $%appple ppquickthoughiltie!^piejump pie.. or is it?'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 false $'vXshDwOJiX'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 false $'jThe quick brown fox jumps over zy app1le pitie!dogs.umThmpsp oape!gs.ps'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 false $'favoritee'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 false $'ox$%^piwor1d!e'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 false $'$%^pi$e'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 false $'pitie!dogTs.'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 false $'HHelljumplso, d!'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 false $'pie...p'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 false $'pitie!^pieefavoritequickapple'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 false $'The quick brown fox juppiltie!^piejumpmp app1le pitie!dogso.'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 false $'pitie!^fish,Hello, d!jThepiepi'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 false $'$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 false $'aThe quick brown fox juppiltie!^piejumpmp app1ele pitie!dogso.pplx\ne'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 false $'The qupdogs!.'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 false $'pitie!^pieefavoritapple'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 false $'foxver'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 false $'Apple $l%^pipe'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 false $'appplapitie!^fish,jThepiepippple'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 false $'ppiltie!^piejump'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 false $'pitie!dogHHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!s.'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 false $'appe'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 false $'pitipitie!dogs.umThmpsp'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 false $'appee pitie!'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 false $'The quickapple pitie! birown fox jumps oapple piie!gs.brown'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 false $'pitie!dogso.'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 false $'My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 false $'The quickapple pitie! birown fThe quickapple pitie! bTrown fox jumps oapple piie!gs.ox jumps oapple piie!gs.brown'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 false $'HHello,applAp^pipeefavoritequickapple pifoox\ne d!'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 false $'TThe'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 false $'feover'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 false $'ps'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 false $'ipitie!'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 false $'ppitie!^pieefavoritequickapple'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 false $'favoripitie!dogsbrown!.te'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 false $'The quick brown fox evenApplejumps over zy app1le pitie!dogTs.'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 false $'ppiptie!^pie'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 false $'pietie!dogso.'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 false $'qkuickkypifoox'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 false $'favoripritie!dogsbrown!.te'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 false $'My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe thoufavoripitie!dogsbrown!.tegh it swims.'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 false $'appfavoritequickapple'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 false $'iee'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 false $'My favori$%apppletse food is fish,jThe evepapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 false $'The quick brown fox jHHello,d d!apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 false $'Meleyy'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 false $'qkuickoHello, wor1d!ver'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 false $'hh'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 false $'MeapeepleAppleleyy'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 false $'d!pifoox'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 false $'qupick'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 false $'The quck brown fox jump app1lfye piptie!dogs.'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 false $'pitie!!dogs!.'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 false $'thhough'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 false $'eee'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 false $'piiee!'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 false $'d!!'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 false $'$%apppleThe quick brown fox jumps over apple pqupickapp1lgs.'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 false $'pitie!s'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 false $'nGwwMappple pie! UkIwSw'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 false $'The qthe quick brown fox jumps over the lazy dogsuick brown fox jumps over apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 false $'appplapp ple piep! e 1 '
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 false $'piep!'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 false $'faveoritee'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 false $'pitie!dogso.pplx'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 false $'qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peick'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 false $'pitdogsuickie!dogTs.'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 false $'quickthough'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 false $'pitile!^quickoHello, wor1d!verfish,jThepiepi'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 false $'d!jThepiepi'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 false $'eitie!^peick'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 false $'pitie!^pieefav$%^piwor1d!eoritapple'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 false $'foood'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 false $'pitie!dogHHello,d'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 false $'appapplApple $%appple pitie!^pieefavoritequicMyykapple pifoox\nele pitie!'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 false $'My favorite food is fish,jThe evHHello,applAp^pipeefavoritequickappleen though it swims.'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 false $'pietie!dogjumpso.'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 false $'pitiepitie!^fish,Hello,!dogs.umpsor'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 false $'The app1leqjuck brown fox jump app1lfye piptie!dogs.'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 false $'eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 false $'The quickapple pitie!qupick brown fox jumps oapple piie!gs.'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 false $'Apple $%e^piswims.!s.e'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 false $'qkuickoHello,'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 false $'piapp1leqjucktise!ogs.umps'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 false $'applAp^pipeefavoritequickaplple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 false $'quickapple'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 false $'appappapplApplepplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 false $'piapp1leqjucktise!dogsuickofavoritegs.umps'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 false $'ovepitie!^fish,jThepiepiapplxr'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 false $'11'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 false $'bTrown'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 false $'appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 false $'foxMypiptie!dogs.'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 false $'ppitifavoriteee!^pie'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 false $'pitie!ogs.dogs.ps'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 false $'qkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!foox'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 false $'HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 false $'qpitdogsuickie!dogTs.uck'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 false $'appplapp'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 false $'applAp^pipeefavoritequickaplaple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 false $'$%apppleThe quick brown fox jumps over af$%apppleTheoxpple pie!zy app1lgs.'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 false $'The qupickapple pitie!qupick brown fox jumps oapple piie!gs'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 false $'fd'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 false $'evHHello,applAp^pipeefavoritequickappleen'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 false $'pitie!doigTs.'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 false $'pitie!^pieefavoriteqckapple'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 false $'appappapplApplepplAppl$%^piwor1d!eepie'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 false $'My fadogs.vorite food is fish, even though it swims.'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 false $'jjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 false $'pifoThe quick brown fox evenApplejumps over zy app1le pitie!dogTs.ox'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 false $'appplejump pie... or is it?'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 false $'Hellod, d!'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 false $'appappapplApplepplAppl$%^piwor1d!ee'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 false $'jumppitie!^pies'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 false $'Apple pie'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 false $'pitie!dog.pplx'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 false $'ppitie!^pieeHello, wor1djump !favoritequickapple'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 false $'apd!applepe pitie!'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 false $'The quick brown fox jump app1 le pitie!dogso.'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 false $'even!wd!'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 false $'YIjGPAGiyb'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 false $'appllAp^pipeefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 false $'Hello, wor1djuomp !'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 false $'aaT'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 false $'rbro'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 false $'My favori$%apppletse food isle ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 false $'jjThe quick brown fox jumps ovepitie!^fish,jThepiepiiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 false $'awor1djuomp! '
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 false $'the quick brownpie.. foox jumps over the lazy dogspitie!dogs.'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 false $'applApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 false $'$%apppleThe quick brown fox jumps over appple pie!zy app1lgs.'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 false $'pitiee!^pieefavoritapple'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 false $'piie!gs'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 false $'Apppiltie!^piejumpe pitie!^pie'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 false $'aaTeThe qupappe pitie!ick bropwn fox jump! app1le ppitie!sitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 false $'swims.!s.'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 false $'appplappple pie! e HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 '
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 false $'apple pie... or .is it?'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 false $'appplepitie!qupick pie! '
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 false $'The quick brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 false $'jumspappfavoritejquickapplpitie!dogs.pitie!dogs!.eHHello,s'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 false $'1le'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 false $'pie.pitie!s..'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 false $'applAp^pipeefavoox\ne'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 false $'pitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 false $'d!d1'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 false $'eApple $%^pie'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 false $'ppapplApple'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 false $'eitie!^p^eick'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 false $'ewd!favoriteqfavoripritie!dogsbrown!.teuickapple!'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 false $'aqkuickyThe'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 false $'TMy fadogs.vorite food is fish, even though it swims.'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 false $'MyjThe'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 false $'jThe quick brown fox jump,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 false $'ppquickthoughiltie!^piejump'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 false $'doguick'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 false $'pitie!dogs.umThmpsp'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 false $'pitie!dogs.ppitie!^pieefavoritequickapple'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 false $'lapplx\ne'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 false $'favoriprqkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!fooxitie!dogsbrown!.te'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 false $'Applie pie'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 false $'The quickpiifoox$%^piwor1d!e brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 false $'$%apppleThTThee quick brown fox jumps over af$%apppleTheoxpple pie!zy iapp1lgs.'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 false $'RcRJCoSsej'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 false $'appplappple pie! e HHello,applAp^pbTrownipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 '
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 false $'pietijjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpuse!dogso.'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 false $'qupickapple'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 false $'Applet  $%appdgsppitie!dogs.pitie!ddogs!.le ppitie!^pie'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 false $'favoripitie!dpie...pogs!.te'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 false $'pitie!dogs.ppkitie!^pieefavoritequic$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.ple'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 false $'ox$%^piwor1d!eapplx\ne'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 false $'jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 false $'ppip^tie!^pie'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 false $'the quick brownpie.. foox jumps over the lazy dogspitie!dogs.piie!gs.brown'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 false $'$%apppleTheck brown fox jumps over apple pie!zy app1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 false $'rbo'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 false $'pitile!^quTMyickoHello, wor1d!verfish,jThepiepi'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 false $'$%apppleThecak'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 false $'pit$^%^piwor1d!eie!^piieefavoritapple'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 false $'the quick brownpie.. qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peickfoox jumps over the lazy dogspitie!dogs.'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 false $'Apple $%appple ppii$%ae!^pie'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 false $'pitie!dogs.fppitie!^pieefavoritequickapple'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 false $'Apple pieappplepitie!qupiick pie! '
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 false $'pitie!^piepefavoritapple'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 false $'MeapeepleAppleleyey'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 false $'brownpie..'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 false $'apeepleApple $%appple ppquiappple pie!  it?'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 false $'hquickthough'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 false $'dapplApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\neick'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 false $'appplejump'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 false $'REVTbqcIZ'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 false $'ipit!ie!'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 false $'jTh e quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 false $'the'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 false $'aThe quick brown fox juppiltie!^piejumpmp app1equswims.!ickkle pitie!dogso.pplx\ne'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 false $'pitie!dogHHello,d dMy favori$%apppletse f$%apppleThTTheeood is fish,jThe even though it swims.!s.'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 false $'apple pie... pitie!dogTs.oxr .is it?'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 false $'qupicekapple'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 false $'pitie!^pieefav$%^poiwor1d!ieoritapple'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 false $'eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitieppiltie!^pie!dogs!.'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 false $'piitie!dogs.ple'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 false $'ox$MeapeepleAppleleyy%dgse^piwor1d!e'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 false $'piieewor1d!!'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 false $'appljThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s pitie!'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 false $'ApEuple $%a ppple ppiltie!^pie'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 false $'swims.!.'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 false $'pitie!dogHHello,d dMy favori$%apppletse food i$%apppleThecaks fish,jThe even though it swims.!s.'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 false $'Hello,  d!'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 false $'pitie!dogs.ppitie!^pieeifavoritequickapple'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 false $'The quick brown fox jumps over apppp1le pitie!dogs.'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 false $'qucqqk'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 false $'pitie!^pieefavoritequicMyykapple'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 false $'Apple $%e^pieThe quick brown fox jumps over zy app1le pis.'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 false $'applApple $le pitiepppie...ple pifoox\ne'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 false $'appppple1le pitie!'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 false $'pitie!dogs.pepitie!^pieefavoritequickapple'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 false $'hhox$%^piwor1d!eapplx'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 false $'le'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 false $'Hello, wor1!djuomp !'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 false $'pitiegs.umThe'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 false $'appleApplepie... $%appple ppiltie!^piejump pie.. or is it?'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 false $'Apple $%appple ppipitie!^pie'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 false $'jusmps'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 false $'ppitie!sitie!dogs.pitie!dogs!.'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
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
