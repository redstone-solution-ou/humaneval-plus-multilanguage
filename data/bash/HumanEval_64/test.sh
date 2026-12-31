source ./solution.sh

# check CASE WORD EXPECTED
check() {
  local c=$1; shift
  local word=$1 expected=$2 got
  got=$(vowels_count "$word")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'abcde' 2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'Alone' 3
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'key' 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'bye' 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'keY' 2
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'bYe' 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'ACEDY' 3
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'hello' 2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'apple' 2
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'time' 2
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'glue' 2
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'candy' 2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'parody' 3
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'monkey' 3
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'why' 1
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'bay' 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'aeiouy' 6
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'JBXFOFH' 1
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'c' 0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'aeiouyaeiouy' 11
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'aeiouoy' 7
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'applebay' 4
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'eaeiouy' 7
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'applebaglue' 5
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'glumonkeye' 4
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'ndy' 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'ctieme' 3
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'wyhy' 1
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'parpody' 3
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'apndyple' 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'glumonglluekeye' 6
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'ctiparpodyecme' 5
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'aeicouyaeiouy' 11
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'pplebay' 3
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'glumonglluekewyhyye' 6
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'aeiooy' 6
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'applaebay' 5
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'bpplebay' 3
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'bayy' 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'hwhy' 1
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'aeioyoy' 6
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'aaappleeioauy' 10
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'candaeioyoyyndy' 7
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'candaeioyoyynad' 7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'glumonappleglluekeye' 8
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'aeioowyhyy' 6
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'cthelloieme' 5
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'ctiieme' 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'glumonkeyee' 5
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'aeuyaeibayouy' 10
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'bcandaeioyoyynadpplebay' 10
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'eaeiy' 5
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'aeioappleuyaeiouy' 13
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'bcandaeioyoeyynadpplebay' 11
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'aeuyaeibayoyuy' 10
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'applebaglueaeiye' 9
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'aeictiemeoappleuyaeiouy' 16
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'ttimeime' 4
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'aeiouyaeglumonkeyeiouy' 15
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'aeioydndyoy' 6
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'aeioowyhyoy' 7
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'ahelloaappleeioauy' 12
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'glumone' 3
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'aeiyy' 4
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'gluemone' 4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'bcandyndaeioapplebaglueyoyynadpplebay' 15
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'ctiparpodyaecme' 6
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'glumoaeioowyhyyne' 8
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'applebaglueaeiyectiieme' 13
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'ba' 1
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'nddy' 1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'eaeeiouy' 8
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'pardy' 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'aba' 2
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'glumopnappleglluekeye' 8
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'applebagluyeaeiye' 9
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'aeicandaeioyoyynadooewyhyy' 14
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'glumlonkoeaeioowyhyoyyee' 12
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'aeuyaeeibayouy' 11
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'teglumonglluekeyeime' 9
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'cmonkeyandy' 4
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'candaeioyd' 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'canddaeyd' 3
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'aeiouwyhyyaeglumonkeyeiouy' 15
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'cthelloiecanddyndyme' 6
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'pzUzSiO' 3
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'aeyaeibayoyuy' 9
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'aeeyaeibayoyuy' 10
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'bcandyndaeioapplaebaglueyoyynadpplebay' 16
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'aeiyycandaeioyoyynad' 10
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'ctiemictiiemee' 8
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'aeicandaeioyoyynadooewyhyyaeiouyaeiouypzUzSiO' 26
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'hKaAyE' 3
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'canddy' 2
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'gluemglumlonkoeaeioowyhyoyyeaeiouoye' 20
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'applaebbaglumonglluekewyhyyey' 11
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'aeiyycandaeihwhyoyoyynad' 10
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'applebaglueaeiyectiieeme' 14
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'aeuyaeiyuy' 8
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'aeioappleuyaeiiouy' 14
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'y' 1
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'applebageluyeaeiye' 10
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'eapple' 3
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'ctipttimeimearpodyaeceme' 11
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'acanddyteglumonapplaebbaglumonglluekewyhyyeyglluekeyeimeeyaeibayoyuy' 29
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'ctmeimearpodyaeceme' 9
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'pctiparpodyecmearpody' 8
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'bcdfghjklmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'aAAaAaaAaaaaa' 13
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'ABCDEFGHIJKLMNOPQRSTUVWXYZ' 5
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'AEIOUYXW' 5
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'cryptography' 3
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'psychology' 3
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'dizziness' 3
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'abstemiousness' 6
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'facetiousness' 6
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'bcdfghjklmnpabstemiousnessqrstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'bcdfghjklmnpabstemiousnessqrstvxyz' 6
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'aeiouyfacetiousness' 11
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'asbstemiousness' 6
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'psypsychology' 3
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'facetioubcdfghjklmnpqrstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'ABCDEFGHIJKLMNOPQRSTUVWXZ' 5
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'AEIOUYYXW' 5
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'cpsychology' 3
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'cryptograpy' 3
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'aAEIOUYXWouy' 9
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'cryptographcy' 3
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'aeioaAAaAaaAaaaaauyfacetiousness' 24
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'psypsycfacetioubcdfghjklmnpqrstvwxyzsnesshology' 9
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'iaeaeiouyfacetiousnessioouy' 19
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'bcdfgjhjklmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'AEW' 2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'cryptogracpy' 3
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'facetioubcdffghjklmnpqrstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'aAAaAaaAaaa' 11
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'iaeaeiouyfacetiousnessioAEIOUYYXWouy' 24
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'aOAEIOUYXWouy' 10
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'cryptograpyy' 3
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'psyc' 0
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'cpsyccryptographyhology' 5
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'cryptograacpsychologyOAEIOUYXWouycpy' 14
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'aieiouy' 7
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouycpy' 14
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'aeioaAAaAaaAaaaaauyfacfacetiousnessetiousness' 30
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'aeioiaeaeiouyfacetiousnessioouyuy' 24
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'aeiouyfaceftiousness' 11
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy' 28
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'aAAaaAaaAaaaaa' 14
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'aoeiouyfaceaeiouyfacetiousnessss' 19
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'psypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhology' 24
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'aieioABCDEFGHIJKLMNOPQRSTUVWXZuy' 12
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'dizzinesds' 3
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'iaeaeiiouyfacetiousnessioouy' 20
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'aaaAaaa' 7
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'oaAEIOUYXWouy' 10
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'cpsbcdfghjklmnpabstemiousnessqrstvwxyzology' 9
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'bcdfgbhjklmnpabstemiousnessqrstvxyz' 6
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'aeiocryptographcyuyfacetiousness' 13
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'pssypsychology' 3
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'asbstemiousnessaeiouyfaceftiousness' 17
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'facetioubcdffghjklfmnpqrstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'bcdfghjklgmnpabstemiousnessqrstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'facetioubcdffbcdfghjklmnpabstemiousnessqrstvxyzghjklmnpqrstvwxyzsness' 12
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaa' 32
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'iaeaeiiouyfacetioiusnessioouy' 21
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'bcdfgjhabstemiousnessjklmnpqrstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuynessjklmnpqrstvwxyz' 30
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'psiaeaeiiouyfacetioiusnessioouyyc' 20
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns' 28
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'aeipsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy' 28
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'bcdfgjhabstemiousnessjklmnpqrstvvwxyz' 6
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyz' 32
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'iaeaeiiouyfacetiocryptograacpsychologyOAEIOUYXWouycpyiusnessioouy' 34
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyz' 32
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'cryptogracaAEIOUYXWouypy' 11
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'crypotography' 4
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'aieioABCDEFGHIJKCLMNOPQRSTUVWXZuy' 12
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'aeipsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychsologyOAEIOUYXWouycpyholuyuy' 28
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'cryptogracfacetioubcdffghjklfmnpqrstvwxyzsnesspy' 9
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousness' 36
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'facetioubcdffghjklmnpqrswxyzsness' 6
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'pbcdfghjklgmnpabstemiousnessqrstvwxyzlogy' 8
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'facetioubcdffghjklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzstvwxyzsness' 38
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'bcdfgjhabstfecryptogracaAEIOUYXWouypymiousnessjklmnpqrstvvwxyz' 16
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'aieieouy' 8
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'aeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuy' 30
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'bcdfghjklgmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'psycpbcdfghjklgmnpabstemiousnessqrstvwxyzlogy' 8
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiousness' 42
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'facetioubcdfghjwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'bcdfgbhjklmnpabstemiousnessqrstvaOAEIOUYXWouyxyz' 15
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'aieiiouy' 8
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'aaaaaAaaaa' 10
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy' 47
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'aipbcdfghjklgmnpabstemiousnessqrstvwxyzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'OAEIOUYXW' 6
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'cryptiaeaeiouyfacetiousnessioAEIOUYYXWouyogracpy' 26
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'psypsycfacetioubcdfghjklmnpqrstvwxyfzsnesshology' 9
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'facetioubcdffghjklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss' 34
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'bcdfgjhabstemiousnessjklmnpqrstvvxwxyz' 6
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'crypttographcy' 3
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'aeiouyfaceftiousnesasbstemiousness' 17
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'aeioiaeaeiocpsyccryptographyhologyouyfacetiousssioouyuy' 28
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'aeiouyfaceftiousneness' 12
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyz' 11
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'psiaeaeiiobcdfghjcetioiusnessioouyyc' 18
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'aeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns' 29
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'bcdfghjklmnpqrstvyz' 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousness' 36
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'psypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhology' 30
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'afacetinessetiousness' 10
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'aeiouyfacetiousnessy' 12
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'aeiouyfacetiousnbcdfghjklmnpqrstvyzessy' 12
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'fazcetioubcdffghjklmnpqrstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'psyypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxysouycpyhology' 19
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 25
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 32
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness' 43
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'aeioiaeaeiocpsyccryptographyhologyuyfacouyuy' 21
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'OAEaAAaaAaaAaaaaaUYXW' 18
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'aoeiouyfaceaeiouyfacetieousnessss' 20
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'facetioubcdffghstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'ai' 2
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'aiei' 4
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'yy' 1
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'pcsypsycfacetioubcdfghjklmnpqrstvwxyzsnesshology' 9
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxyzsness' 31
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnessWouy' 21
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'aaaaaAapsychologyaaa' 12
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'aeiiociaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns' 29
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'abs' 1
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'psypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychyologyOAEIOUYXWouycpyhology' 30
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'aAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaa' 20
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'facettioubcdffghstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'iaeaeiouyfacetiousnessiioAEIOUYYXWouy' 25
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'aeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessy' 18
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'aAAaaAaacrypotographyAaaaaa' 17
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessiaoouyuyenns' 29
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'aAEIcryptograpyOUYXWouy' 11
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'facetioubcdaeiouyfacetiousnbcdfghjklmnpqrstvyzessyffghjklmnpqrstvwxyzsness' 17
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 14
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'iaeaoeiiouyfacetiousnessioouy' 21
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuy' 52
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'aAEIaAAaaAaaAaaaaaograpyOUYXWouy' 25
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwaAEIOUYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 40
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'cryptbcdfgjhjklmnaieioABCDEFGHIJKCLMNOPQRSTUVWXZuycdfgjhjklmnpqrstvwxyzcpy' 12
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'psypsycfacetioubcdfghjklmdizziycpyhology' 10
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'AEIYOUYYXW' 5
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'aipbcdfghjklgmnpabstemiousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'bcdfgjhabqrstvwxyz' 1
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'aeiocryptographcyuyfacetpsycinousness' 13
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'afacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousness' 48
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'psypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhology' 49
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhology' 34
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'crypytograpyy' 3
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstograpahyhology' 35
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'aeiocryptographcyyuyfacetpsycinousness' 13
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'afacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness' 44
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'cryptogracaAEIOUYXWoucpsyccryptographyhologyypy' 15
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'cryptbaeiouycdfgjhjklmnpqrstvwxyzograacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 20
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'iaeaoeiiouyfacetiioouy' 18
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'facettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWess' 24
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyyz' 11
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'aaaaaaAapsychologyaaai' 14
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'aOAEIOUYXWaeiocryptographcyuyfacetiousnessouy' 23
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'asbstemioussnessaeiouyfaceftiousness' 17
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'asbstemiousnessaeioouyfaceftiousnesis' 19
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'kBhhbjyoPZ' 1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'aeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy' 29
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'aeiocryAEWptographcyyuyfacetpsycinousness' 15
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'facetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs' 38
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'aAAaaAaaAaaiacryptogracaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyz' 46
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'cpsycholaaaaaaAapsychologyaaaiogy' 17
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'aaeiouyfaceftiousnenessieiiouy' 20
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'afacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqfacetioubcdffghstvwxyzsnesssiAousness' 49
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'facetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzsness' 23
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'aeipsypsycfacetoubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy' 27
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy' 58
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'aAAaaAaaAaaiacryptogracaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyz' 47
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'iaeaeiiouyfacetiocryptograacpsychologyOAEIOUYXWoguycpyiusnessioouy' 34
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'aeioiaeaeiocpsyccryptographyholaogyuyfacetiousnessioouyuyenns' 29
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'bcdfgbhjklmnpabstemiousneABCDEFGHIJKLMNOPQRSTUVWXZssqrstvxyz' 11
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'bcdfghjklgmnpqrtvwxyz' 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'aeipbcdfghjklgmnpabstemiousnessqrzlogyeiiouy' 16
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'aeiiociaeaeiocpsyccryptographyhologyuyfacetiousnyenns' 23
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz' 40
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'aAAaaAaaAaaiaeaeiouyfacetiaousnessioouyaaa' 33
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'aAAaAaaAaaaaaa' 14
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'bcdfgbhjklmnpabsbcdfgbhjklmnpabstemiousnessqrstvaOAEIOUYXWouyxyztemiousnseABCDEFGHIJKLMNOPQRSTUVWXZssqrstvxyz' 26
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouy' 21
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjklmnpqrstvwxyzsness' 12
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'OAEIOUYXOW' 7
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'bcdfgbhjklmnpabsteemiousnessqrstvxyz' 7
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'iaeaeiouyfacetiouaeioiaeaeiocpsyccryptographyhologyuyfacouyuysnessioAEIOUYYXWouy' 44
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy' 44
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'aeipbcdfghjklgmnpabstemiousnessqrzlogyyeiiouy' 16
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'pcsypsycfacebcdfghjklgmnpqrstvwxyzrstvwxyzsnesshology' 6
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'aeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy' 26
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'aeiouyfacetiousneses' 12
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'aipbcdfghjklgmnpabstepmiousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'basbstemiousness' 6
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'ABCDEFGHIJKLMNOPQRSTUYZ' 5
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'facetioubcdffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 38
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'dizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessness' 27
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousinessioouyuynessjklmnpqrstvwxyz' 31
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'aieioABCDEFGHIJKLMNOPQRiaeaeiiouyfacetiousnessioouySTUVWXZuy' 31
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'aAAaaAaaAaaniaeaeiouyfacetiousnessioouyaaa' 32
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'iaeaoeiiouyfacetiiooaeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioaAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaaouyuyuy' 66
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'iaeaeiouyfacetiousnessioAEIYXWouy' 22
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'facetioubcdffghjklfmniaeaeiiouyfacetiouspsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhologynessioouypqrstvwxyzsness' 73
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'aOAEIOUYXfazcetioubcdffghjklAEIaeiocryptographcyuyfacetiousnessOUYXWmnpqrstvwxyzsnessWouy' 34
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'crypytograpaeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyy' 54
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'bcdfgjhabstemiousnessjdklmnpqrstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'asbstemiousnessaeioouyfaceftiousnesais' 20
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'cryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessy' 52
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'dizzinesdcryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouycpys' 16
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'facetioubcdffghjpbcdfghjklgmnpabstemiousneaeiouyfaceftiousnnesasbstemiousnessYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 51
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'bcdfghjklmnpabstemiousnessqrsstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'aeiouyfaceftiousneneuss' 13
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'aAAaaAaaAaaiacryptogrWacaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyz' 47
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'bcdfcrypytograpyyghjklmnpabstemiousnessqrsstvwxyz' 8
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuy' 53
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnesspsyc' 36
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouaeiouyfacetiousnesesy' 26
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'bcdfghjklmnpabstemiousnesssqrsstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'gAaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy' 27
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'aOAyEIOUYXWouy' 10
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'cryptogracaAEIOUYXWoucpsycocryptographyhologyypy' 16
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'aieiiaaaAaaaouy' 15
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'aeiouyfaceeftiousness' 12
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'asbstemiousnessaeiouyfac' 12
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'afacetineousness' 8
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'psypsycfacetioubcdfghjklmnpqqrstvwxyzsnesshology' 9
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'cpsyccrypaeiioiaeaeiocpsyccryptographyhoglogyuyfacetiousnessioouyuyennstograpahyhology' 35
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'iAEIOUYYXWaeaeiiouyfacetaaaaaAapsychologyaaaiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy' 75
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'asbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsness' 51
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrsdizzinesstvwxyzsiaeaeiouyfacetiousnessioouyness' 46
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdfghjklmnvwxyzy' 56
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'aoeiouyfaceaeiouyfacetiousnescsss' 19
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'bcdfghjklgmnpqrstvwxyzai' 2
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'aeioiaoeaeiocpsyccryptographyhologyouyfaceteiousssioouyuy' 30
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'cryptog' 1
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'rcrypotography' 4
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'ciaeaeiouyfacetiousnessioouy' 19
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'cryptogracpyaAEIOUYXWouy' 11
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'casbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsness' 51
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'asbstemioussnessaeioucryptogracfacetioubcdffghjklfmnpqrstvwxyzsnesspyyfaceftiousness' 25
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'psypsycfacetioubcdfghjklmdizziyycpyhology' 10
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'aipcbcdfghjklgmnpabstepmiousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'aAAaaaAaaAaaaaa' 15
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'dizziaieABCDEFGHIJKLMNOPQRSTUYZiness' 12
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'afacetinessetiousnness' 10
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'aieieoyuy' 8
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 58
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'cpsycholog' 2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'fazcryptogcetioubcdffghjklmnpqrstvwxyzsness' 7
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'aa' 2
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'facettioubcdffghstvwxyzsfnOAEaAAaaAaaAaaaaaUYXWess' 24
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 32
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'aAAaAaaAaafacetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessa' 43
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'afacetioubcdfghjklmnpuyfacfacetiousnessetiousness' 19
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 94
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnesaisaaauyfacfacetiousnessetiousness' 38
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyz' 77
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'aAAaAaaAaafacetioubgcousnessioouypqrstvwxyzsnessa' 24
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'aeiocryptographccpsychologfacetpsyaicinousness' 16
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'asfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussnessaeiouyfaceftiousness' 46
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'cpsyccrypaeiioiaeaeiuocpsyccryptographyhologyuyfacetiousnessioouyuyennstograpahyhology' 36
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'f' 0
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'afacetineousnesss' 8
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'ABCDEFGHIJKLrcrypotographyMNOPQRSTUYZ' 8
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'facetioubcdffbcdmfghjklmnpabstaeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuy' 36
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'iaeaoeiiouyfacetiouisnessioouy' 22
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyhOAEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 14
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'aieioABCDEFGHIJKLMNOPQRSTUVWXZpsiaeaeiiobcdfghjcecpsyccryptographyhologytioiusnessioouyycuy' 34
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 143
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiousnessessjklmnpqrstvwxyz' 63
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcryptogracaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness' 46
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'OUYXW' 2
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'cpsaAEIcryptograpyOUYXWouyychology' 13
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'aeiouyffazcetioubcdcpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhologyffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy' 59
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'aeiouyfaceftiousnesasbstemiousnuess' 18
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'aeiaeaoeiiouyfacetiouisnessioouyipsypsycfacetoubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy' 48
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'bcdfghjklmnpabsteusnessqrstyyvxyz' 4
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'aAAaieioABCDEFGHIJKLMNOPQRSTUVaAAaaAaacrypotographyAaaaaaWXZuyaAaaAaafacetioubgcousnessioouypqrstvwxyzsnessa' 52
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'absaipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy' 45
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfafacetineousnessghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy' 52
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYdizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessnesscpyhologyessqrzlogyeiiouy' 69
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'eiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy' 25
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogynessioouypqrstvwxyzsness' 18
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'aeiouyfaceftiousnesfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzsness' 34
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'cpsyccrypaeiioiaeaeiuocpsyccryptographyhologyuyfacetiousnessioouyuyennscpsyccryptographyhologytograpahyhology' 40
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'bcdfgjhabstfecryptogracaAEIOUYXWouygpymiousnessjklmnpqrstvvwxyz' 16
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'aeiouyffazcetioubcsnessy' 12
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'hhZCavYLHr' 1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness' 49
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'asfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussneytiousness' 39
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'aoeiouyfaceaeiouyfaceetieousnessss' 21
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'psypsycfacetioubcdfghjklmnpqrstvwxyfzsnesshologyfazcetioubcdffghjklmnpqrstvwxyzsness' 14
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'AaeioiaeaeiocpsyccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyIOUYXW' 56
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwaAEIOUYXWoutyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 40
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'aeibcdfghjklmnpabstemiousnessqrsstvwxyzouyfacetiaousness' 18
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'aAAaaAaaAaaiaeaeiouyfacetiousneouyaaabcdfghjklmnpqrstvwbcdfghjklgmnpqrstvwxyzz' 30
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'aieioABCDEoFGHIJKCLMNOPaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzQRSTUVWXZuy' 90
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'aaeiouyfaceftiousnenesouy' 16
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy' 51
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'aaeiouyefaceftiousnaenessieiiouy' 22
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'bcdfghjklpcsypsycfacetioubcdfghjklmnpqrstvwxyzsnesshologymnpabstemiousnessqrsstvwxyz' 14
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'cpsghjklmnpabstemiousnessqrstvwxyzology' 9
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'crcpy' 1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz' 41
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessiosness' 30
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'ioAEIYXWouy' 8
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'AYXsZdlSV' 1
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetioouyuyennstograpahyhology' 31
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'aeioaAAaAaaAaaaaauyfacfacetiousnessetiousnessABCDEFGHIJKLrcrypotographyMNOPQRSTUYZ' 38
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'aeioaAAdizziaieABCDEFGHIJKLMNOPQRSTUYZinessaAaaAaaaaauyfacetiousness' 36
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsonesaisaaauyfacfacetiousnessetiousness' 39
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPRSTUVWXZuyxyz' 11
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'afacetioubcdfghjklmnpuyfacfacetiousnessetiosness' 18
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'absaipbcdfghjklgmnpabstemiousnpsypsycfacetiouaieiiouybcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy' 52
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxaeiouyffazcetioubcsnessyeyuy' 31
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'facetifoubcdffghjklfmnpqrustvwxyzsness' 7
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'aaeiouyfaceftiofusnenesouy' 16
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'sGYls' 0
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'bcaAAaaAaaAaaaaadfgjhabstemiousnessjdklmnpqrstvwxyz' 20
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness' 49
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'facetiobcdfghjklmnpqrstvyzubcdffghjklmnpqrstvwxyzsness' 6
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXcpy' 12
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'abcdfgbhjklmnpabsteemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa' 130
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 58
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyafacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnesaieioABCDEFGHIJKLMNOPQRSTUVWXZuysetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousnesshology' 93
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousnessy' 54
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'cpology' 3
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'psypsycfqacetioubcdfghjklmnpqrstvwxyzsnesshology' 9
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'aieioABCDEFologyypyZuy' 11
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'dizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabcdfghjklmnvwxyz' 15
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzldizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabcdfghjklmnvwxyzogykaipbcdfghjklgmnpabstemiousnessqrstvwxyzlogyeiiouyessioouypqrsstvwxyzsness' 47
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'aieioABCDEFGHIJKLMNOPQRSTUVWXZpsiaeaeiiobcdfghjcecpsyccrypbtographyhologytioiusnessioouyycuy' 34
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'crypytograpaeioiaeaeiocpsyaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyy' 71
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'cryptograIOUYXWouy' 8
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'asbsiousness' 5
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmcryptogracaAEIOUYXWouypynpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouysness' 68
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'cpsycholaaaaaaAapsyafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnesschologyaaaiogy' 53
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'aAAaAaaAaafacetiaeibcdfghjklmnpabstemiousnessqrsstvwxyzouyfacetiaousnessoubgcousnessioouypqrstvwxyzsnessa' 42
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'AEIYXW' 3
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'ciaeaeiouyfacefacetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxyzsnessousnessioouy' 49
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'asbstemiousnessaeioouyfaceftiousnciaeaeiouyfacetiousnessioouyesais' 38
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'iaaAAaAaaAaaaaaeaoeiiouyfacetiiooaeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioaAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaaouyuyuy' 79
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYdizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaabcdfgjhjklmnpqrstvwxyzyhologyessqrzlogyeiiouy' 64
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'psiaeaeiiobcdfghjcetioiusneasbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnessssioouyyc' 69
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'psypsychologyOUYXW' 4
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 143
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdcryptogracpyaAEIOUYXWouyfghjklmnvwxyzy' 66
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'bcdfgbhjkllmnpabstee' 3
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'abcdfgbhjklmnpabstciaeaeiouyfacetiousnessioouyeemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa' 148
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy' 56
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'aipcbcdfghjklgmnpabstepmiousnenssqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'aeioiaeaeiocpsyccryptographyhologyoaAAaaAaaAaaiacryptogrWacaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyzousssioouyuy' 71
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'aoeiouyfaceaeiouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsss' 52
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'bcdfgbhjklmnpabstemiousnessqrstvaOAEInOUYXWouyxyz' 15
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'aeioiaeabcdfghjklgmnpabstemiousnessqrstvwxyzs' 14
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'tcrypttographcy' 3
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'aipbcdsfghjklgmnpabstemiaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzousnessqrzlogyeiiouy' 47
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'asbstemiousnesfacetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 149
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'aeiiouyfaceftiousneness' 13
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'icpsychologyAEIOUYYXWaeaeiiouyfacetaaaaaAapsychologyaaaiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy' 77
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'cpoloygyaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy' 30
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'aeioiaeaeiocpsyccryptographyhcolaogyuyfacetiousnessioouyuyenns' 29
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 145
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'facetioubcdffghjklfmniaeaeiiouyfsacetiousnessioouypqrstvwxyzsness' 25
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'facetioubcdffghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmcrypbcdfgjhabstemiousnessjdklmnpqrstvwxyztogracaAEIOUYXWouypynpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouysnessjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 99
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'fazAEIYOUYYXWcetiofubcdffghjklmnpqrstvwxyzsness' 11
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'bcdfgjhabstemiosusnessjklmnpqrstvvwxyz' 6
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'faceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs' 39
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'dizznebcdfghjklmnpabstemiousnesssqrsstvwxyzss' 8
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'aOAyEIOUaeiouyfaceftiousnessYXWouy' 21
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'cryptbaeiouycdfgjhjklmnpqrstvwxyzogruaacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 21
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'rcgrypotographoy' 5
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'cryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrsbcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyztvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessy' 63
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'aipbcdfghjklgmnpabstgepmiousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'OOAEIOaeiouyfaceftiousneneussUYXW' 20
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'aoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessss' 26
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'craeioiaeaeiocpsyfaceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyptograacpsychologyOAEIOUYXWouycpy' 105
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'aeioiaeaeiocpsyccryptogaoeiouyfaceaaieaieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy' 57
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'aipbcdfghjklgmnpabstepmiousnessqrzlofacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessgyeiiouy' 39
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'psiaeaeiiobcdfghjcetioiusneasbstemiousnessaeiasbstemiousnessaeivouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnessssioouyyc' 69
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'asybstemioussnessaeiouyfaceftiousness' 17
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'afacetneousnesss' 7
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'asbstemiousnessaeioouyfaceftiousnesiaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdcryptogracpyaAEIOUYXWouyfghjklmnvwxyzyis' 84
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz' 42
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'iaeaeiouyfaceftiousnesasbstemiousnuessaeiouyfacetiousnessioAEIYXWouy' 40
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'aipbcdfghjklgmnpabstemciousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'psypsycholoogy' 4
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'cryptogracpOyaAEIOUYXWouy' 12
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'aeiiociaeaeiocpsyccusnyenns' 14
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetidoubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 145
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjkflmnpqrstvwxyzsness' 12
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'aeioiaeaeiocpsyccryptographyholaogyuyfacetiousnessioouyuyennns' 29
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstogyxyz' 36
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'fghjklmnpabstemiousnessqrstvxyz' 6
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetidoubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessf' 145
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'cryptogaoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessss' 27
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'aAAaaAaaAaayniaeaeiouyfacetiousnessioouyaaa' 32
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrsttvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 145
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'aipcbcdfghjklgaieiouyenssqrzlogyeiiouy' 16
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyouy' 27
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'abss' 1
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'cryptbaeiouycdfgjhjklmnpqrstvwxyzogruaacypsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 21
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'cpsyccrypaeiioiaeaeiuocpsyccryptographyholorgyuyfacetiousnessioouyuyennscpsyccryptographyhologytograpahyhology' 40
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'aeiocryptographcycinousness' 10
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'aeiouyfacetioucsness' 11
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'aeiocryAEWptographcyyuaAEIOUYXWouyess' 18
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'aeioaAAaAaaAaafacetioubcdffghjklmaOaeiouyfacetiousnessAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxaeiouyffazcetioubcsnessyeyuynpqrswxyzsnessaaauyfacfacetiousnessetiousness' 77
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'aAAaaAaafacetioufbcdffghjklmnpqrstvwxyzsnessAaaaaa' 20
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjkflmnpqrstvwxytcrypttographcyzsness' 14
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'facetioubcdffghjklmnpqrstvwxyzsnessAaaaaa' 12
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'fss' 0
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'fazcrypstogcetioubcdffghjklmnpqrstvwxyzsness' 7
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'aeiiouyfaceftiousnneness' 13
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'asbstemiousnessaeioouyfaceftiousnesiaeabcdfgbhjklmnpabstemiousnessqrstvxyzyfghjklmnvwxyzyis' 29
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'bcdfghaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnesspsycjklmnpqrstvyz' 36
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'bcdfgjhabstemiousnesvsjdklmnpqrstvwxyz' 6
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'aipbcdsfghjklgmnpabstemiaAAaaAaaAaaiaeaeiouyfacetiousnessiiouy' 35
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'yyyy' 1
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'aAAaaAaaAaaiaieioABCDEFologyypyZuyaeaeiouyfacetiousnessioouyaaa' 42
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'aAAaAaaAaafacetiaeibcdfghjklmnpabfacetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcrypnessa' 51
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwuxyzsnnessWouyouy' 28
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'gAaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessaceaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyztaAEIOUYXWouyiousnessy' 59
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'nxPZx' 0
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'psypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs' 40
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'psypsycfacetioubcdfghjklmdizzinhology' 10
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'aAAaaAaacrypotographyAAaaaaa' 18
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'afacetinefssetiousness' 10
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'aeioiaeaeiocpsyccroyptographyhologyuyfacetiousnessioouyuy' 29
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'psypsycfacetioubcdfghjklmdbizzinhology' 10
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'aAAaaAaaAaaiaeaeiouyfacetiaaousnessiooaoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessssuyaaa' 60
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'aeiouyfaceatiousneses' 13
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'hOUYXfacetioubcdfghjklmnpqrstvwxyzsnessWhZCavYLHr' 9
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'facetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaatabcdfghjklmnpqrstvwxyzs' 38
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'psypsycfsacetioubcdfghjklmnpqrstvwxyzssnesshology' 9
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'afacetioubcasfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussnessaeiouyfaceftiousnessdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness' 90
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuynessjklmcnpqrstvwxyz' 30
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'bcdfgjhabstfecryptogracaAmEIOUYXWouypymiousnessjklmnpqrstvvwxyz' 16
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'facetoiouabcdffghjkfacetaaeiouyfaceftiousnenesouyioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness' 64
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'afacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyiaeaoeiiouyfacetiousnessioouyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousness' 68
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'biaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzycdfghjklmnpqrstvwxyz' 57
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'aeiocryptographcyuyfacs' 8
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'aeioiaeaeiocpsyccryptographyhcolaogyuyfacetiopsypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsusnessioouyuyenns' 69
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographoyhologyypymnpqrstvwxyzsness' 50
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'aeiiociaeaeiocpsyccusniyenns' 15
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'cryptbaeiouycdfgjhjklmnpqrstvwxyzogbcdfghjklmnpabstemiousnessqrstvwxyzruaacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy' 27
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'dizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnessWouycdfghjklmnvwxyz' 35
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'aeioiaeaeiouyfacetiousniessioouyuy' 25
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'aeioiaeaeiouyfacetiousniuessioouyuy' 26
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'tcrycryptogracpyaphcy' 4
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'aeiouyffazcetioubcdcpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhologyffghjklmnpqrstvwxyzsnessacetaAEIOAEIYXWUYXWouyiousnessy' 62
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'craeioiaeaeiocpsyfaceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeioiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyptograacpsychologyOAEIOUYXWouycpy' 87
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'cpy' 1
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'facetioubcdffghjpbcdfghaeiiociaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennsjklgmnpabstemiousneaeiouyfaceftiousnnesasbstemiousnessYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 80
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'abbss' 1
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'bcdfghjklmnpqrsaieioABCDEFGHaieioABCDEFGHIJKLMNOPQRiaeaeiiouyfacetiousnessioouySTUVWXZuyIJKLMNOPQRSTUVWXZuyxyz' 41
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'aipcbcdfghjklgmnpabstepmihousnessqrzlogyeiiouy' 15
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaApsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhologyaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousnessy' 102
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'psypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaabcdwfghjklmnpqrstvwxyzs' 20
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'heBLBaAAaaAaaAaaiaeaeiouyfacetioafacetinefssetiousnessusnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz' 52
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'afactetinessetiousnness' 10
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'abstemiouaaeiouyfaceftiofusnenesouysnss' 20
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrsdizzinessafacetinessetiousnesstvwxyzsiaeaeiouyfacetiousnessioouyness' 56
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'psypsycfacetioubcdfghjklmdizzinfacetiAEIYXWoubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptografacetioubcdffbcdmfghjklmnpabstaeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuyacpsychologyOAEIOUYXWouycpyhoslogy' 68
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxycryptographyzsness' 33
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'ABCDEFGHIJKLrcrypotographyMNOZ' 7
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'bcdfpsypsycfacetioubcdfghjklmnpqqrstvwxyzsnesshologygjhabstfecryptogracaAmEIOUYXWouypymiousnessjklmnpqrstvvwxyz' 24
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'aAAaaAaaAaaiaeaeiouyfetiousnessioouyaaabcdfghjklmnpqrstvwxyz' 31
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'aieiaOAEIOUYXfaUYXWmnpqrstvwxyzsnnessWouyouy' 19
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'afacetioubcdfghjklmnpuyfacfacetiousnesseticrypotographyousness' 22
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'bcdfgjhabstfecryptogracaAEIOUYXWouypymiousnessjklcryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrsbcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyztvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessymnpqrstvvwxyz' 78
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'asbstemiousnessaeioouyfis' 13
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqsrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxy' 78
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'psypsycfacetioubcdfghjklmnpqrstvwxyxfzsnesshologyfazcetioubcdffghjklmnpqrstvwxyzsness' 14
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'facetifoubcudffghjklfmnpqqrustvwxyzsness' 8
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'craaeiouyfaceftiofusnenesouyypotography' 19
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyazy' 48
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'aeioiaeaeyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy' 54
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'cpsyccrypcpsaAEIcryptograpyOUYXWouyychologyennscpsyccryptographyhologytograpahyhology' 23
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'cryptogracaAEIOUYXWoucpsyccryptographyhologyaeiiociaeaeiocpsyccusniyennsypy' 30
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'hOUYXfacetioubcdfghjklmnpqravYLHr' 8
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'afactetinessetious' 9
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabscryptogracpOyaAEIOUYXWouytogyxyz' 47
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'crasbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnesstographyhologyypy' 56
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqsrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpvwxyzologyxy' 71
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaAAaaAaaAaaiaeaeiouyfetiousnessioouyaaabcdfghjklmnpqrstvwxyzaabcdfghjklmnvwxyzy' 78
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'facetioubcdffghjaAAaaAaafacetioufbcdffghjklmnpqrstvwxyzsnessAaaaaaklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss' 54
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'heBLBaAAaaAaaAaaiaeaeiouyfacetidfacetioubcdfghjklmnpqrstvwxyzsnessfghjklmnpabstogyxyz' 31
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'rcgrypotograpaOAEIOUYXfazcetioubcdffghjklAEIaeiocryptographcyuyfacetiousnessOUYXWmnpqrstvwxyzsnessWouyhoabssy' 39
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'aAAaaAaafacetioufbcpsypsycfacetioubcdfghjklmdizziycpyhologydffghjklmnpqrstvwxyzsnessAaaaaa' 29
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'facetioubcdffghjxyzsnessAaaaaaklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss' 41
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'fazcryptogcetioubcdffghjklmnpqrstvwxyaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessyzsness' 24
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsneasfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussneytiousnessssiAousnessy' 93
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'abcdfgbhjklmnpabsteemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaaeiouyfaceftiousneneussAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousniaeaeiiouyfacetiousnessioouyessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa' 162
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfgbcaAAaaAaaAaaaaadfgjhabstemiousnessjdklmnpqrstvwxyzhjklmnpabstogyxyz' 56
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'aeioaAAaAaaAaaaaauyfacfacetiousnessetyiousness' 30
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'aAEuIOUYXWouy' 10
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrsttvwxyzlozgyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 145
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'aoeiouyfacouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsss' 48
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'bcdfghjklmnpaieiieouyabstemioussnesssqrsstvwxyz' 14
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'aeipbcdfghjklgmnpabstaeiocryptographcyuyfacetiousnessemiousnessqrzlogyeiiouy' 29
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'fazcryptogcaoeiouyfacouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsssetioubcdffghjklmnpqrstvwxyzsnesscpology' 58
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'facetioubcdffghjpbcdfghfacetioubcdbcdfghjklmnpabsteusnessqrstyyvxyzfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness' 42
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetauAEIOUYXWouyiousnessy' 52
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'aAAaaAaaAaaiaeaeiouyfacetibcdfgbhjklmnpabstemiousneABCDEFGHIJKLMNdOPQRSTUVWXZsisqrstvxyzaousnessioouyaaa' 45
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqaeiocryptographcyyuyfacetpsycinousnessrstvwxyzsnnessWouyouy' 40
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'aAAaaAaaAaaiaeaeiouyfacetiousneiaeaoeiiouyfacetiousnessioouyfghjklmnpqrstvwxyz' 45
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'bcdfgjhabaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessiaoouyuyennsstemiousnessjklmnpqrstvwxyz' 35
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'Y' 1
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'Yy' 1
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'bb' 0
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'BCDFGHJKLMPQRSTVWXZ' 0
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'aeiou' 5
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'AEIOU' 5
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'AEIOUY' 6
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'Yaeiou' 5
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'AEIOUy' 6
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'tbcdfghjklmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'absetemiousneaeiouyss' 12
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'aeioaeiouyuy' 11
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'aedizzinessiouy' 9
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'cryptaedizzinessiouyography' 11
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'cryptaedizzinessiouyoegraphy' 12
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'asiouyAaaaaa' 10
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'aeio' 4
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'crypteaedizzinessiouyoegraphy' 13
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'aedizzinessiou' 8
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'cryptopgraphy' 3
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'AEIOUYaeioaeiouyuyXW' 15
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'absstemiousness' 6
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'faasiouyAaaaaacetiousness' 16
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'AEIOUYX' 5
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'tbcdfghjklmnpaeiotvwxyz' 4
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'abstem' 2
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'caeiouyryptopgraphy' 8
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'cryptofacetiousnesspgraphy' 9
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'absstemioussness' 6
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'cryptofacetieousnesspgraphy' 10
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'aeioaeiocryiptofacetiousnesspgyuy' 18
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'bckdfghjklmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'aeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy' 30
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'EEcryptofacetiousnesspgraphyTfnuhVC' 11
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'UCuMNjTHX' 2
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'cryptographty' 3
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'yptograp' 2
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'cryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphy' 27
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'ABCDEIFGHIJKLSGTUVWXYZ' 5
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'ybcdfghjklmnpqrstvwxyztograp' 2
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'aAAaAaaAaaaaatbcdfghjklmnpqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'aAAaAaaAaaaaatbcdfghjklmnvpqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'caeiouyryptopgriaphy' 9
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'yptograAEIOUYaeioaeiouyuyXWp' 17
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'aAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'bcdfghjklmnpqrdizzinessstvwx' 3
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'aAAcryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa' 39
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'aeiiy' 5
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'aedizzinesaAAaAaaAaaaaa' 18
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'absbtem' 2
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'AEIOUYfaasiouyAaaaXaacetiousnessXW' 21
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'dizzizness' 3
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa' 47
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'UCuMNjTCHX' 2
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'psychol' 1
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'tbcdfghdizzinessjklmnpqrstvwxyz' 3
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'bvwxaedizzinessiouyyz' 8
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'tbcdfghdizzinessjklmnpqrstvwxyzcryptofacetieousnesspgraphy' 13
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'abstaeiiyem' 6
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'bAGAJ' 2
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa' 32
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'ypgtograp' 2
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'cryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphy' 59
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'aedizzinesaAAaAaaApsycholaaaaa' 19
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'aycrypteaedizzinessiouyoegraphy' 14
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'abstaieiiyem' 7
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz' 29
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaa' 38
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'tbcdfghjklaeiiymnpqrstvwxyz' 4
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'absaedizzinessioubtem' 10
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'aoeioaeiouyeuy' 13
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgraphyceaaAaaaaa' 43
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'aAAcryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphynaAaaAaaaaa' 39
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'dizziznesns' 3
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'cryptografacetiousnessphty' 9
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'tbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwxyz' 17
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'aeioaeiocrpyiptofacetiousnesspgyuy' 18
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'AAEYXW' 3
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'aAAaAaaAaaaaatbabstemvpqrstvwxyz' 15
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW' 45
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'aedizzineAsaAAaAaaAaaaaa' 19
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'aAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaatofacetieousnesspgraphy' 51
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyz' 26
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'abssteminoussness' 6
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'ographty' 3
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'UCuMNujTHX' 3
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'aw' 1
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'aeicrypteaedizzinessiouyoegraphyoaeiouyuy' 23
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'absAAEYXWtemiousness' 9
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'tbcdfghdizzinessjklmnpqrstvxwxyz' 3
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'tbcdfghdizzitnessjmnpqrstvwxyz' 3
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'aAAaAaaAaaaaatbcdfghjklmnpqrstvwxybcdfghjklmnpqrstvwxyztograpyz' 15
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'aoeio' 5
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'aedizzinessioeuy' 10
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'AEIOUYfaasiouyAaaaXaacetiousnessXoW' 22
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtem' 68
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'oKyvC' 1
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'aeiifacetiousnessy' 11
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaa' 44
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'UCuoaoeioaeiouyeuyMNujTHX' 16
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'caedizzinessiouyryptaedizzinessiouyography' 19
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'aedizzinesaAAaAaaApsycholaaacryptografacetiousnessphtyaa' 27
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'cryptoaphty' 3
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'aAAcrypcaeiouyryptopgriaphytoaeiypgtograpoaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa' 49
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'fnacetiousness' 6
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'AaAAaAaaWAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW' 45
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'tbcdfghjklmnvwxyz' 0
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'bcdfghjklmnpqrstvwxaAAaAaaAaaaaatbabstemvpqrstvwxyzyz' 15
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa' 34
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'ooio' 4
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'iaeiiy' 6
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'crypteaedizzinessiouyoegraphaedizzinessiouy' 21
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'tbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz' 17
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'bcdfghjsklmnpqrdizzinessstvwx' 3
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'UCuoaaedizzinessiouoeioaeiouyeuyMNujTHX' 24
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'UCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaa' 33
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaetbcdfghdizzinessioaeiouyuyXW' 48
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'UCuMNujTX' 3
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'caeiouyryptoaedizzinesaAAaAaaAaaaaapgraphy' 26
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaa' 88
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'aAAcrypcaeioeiabstemiousnessopaeiocryiptofaceaaAaaaaa' 32
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'aAAcrypcaeiabsstemiousnessouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa' 38
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'aAAcaaAaaaaa' 11
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'tbcdfghjlmnpaeiotvwxyz' 4
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'aoeiocaedizzinessiouyryptaedizzinessiouyography' 24
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'bcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyz' 28
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'bcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgypuycrypteaedizzinessiouyz' 28
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'tbcdfgdhjklmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAbckdfghjklmnpqrstvwxyzaaaaa' 32
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'tbcdfghjklmnpyptograAEIOUYaeioaeiouyurstvwtxyz' 17
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'UCuMNujX' 3
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzm' 49
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'AMQRI' 2
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgrapshyceaaAaaaaa' 44
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'bcdfghjklcryptopgraphymnaeabsAAEYXWtemiousnessioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyz' 37
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'phsogy' 2
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'UCuMphsogyNjTHX' 3
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'didzziness' 3
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'cryptaedizzaAAcrypbcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzcaeiouyryptopgriaphytoaeioaeiocryiptofahyaAaaAaaaaainessiouyoegraphy' 71
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieousnesspgraphy' 119
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'fnacetiousnaedizzinesaAAaAaaApsycholaaaaaess' 25
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy' 56
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography' 112
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'diztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness' 20
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'aAAaAaaAAaaaaa' 14
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'aeiao' 5
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphyzzinessioeuy' 68
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'abssaeioaeiouyuytemiousness' 16
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'aeioaeiocryiyptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy' 30
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'aAAcrypcaeiouyryptopgriaphytoaeioaeriocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa' 47
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspegraphyzzinessioeuy' 43
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'tbcdfghdizzpinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieousnesspgraphy' 119
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyaedizzinessiouryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaatofacetieousnesspgraphy' 59
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'abssteminoAAEYXWussness' 9
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'crytptoapcryptaedizzinessiouyographyhty' 13
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessioeuyz' 27
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'aAAcrypcaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaaaiaeiiyeioeiabstemiousnessopaeiocryiptofaceaaAaaaaa' 84
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxyz' 15
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'s' 0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'AaedizzinesaAAaAaaAaaaaaI' 20
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'AEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXW' 48
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'abssteminoAAuEYXWussness' 10
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'AaAAaAaaWAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnoaeiouyuyXW' 40
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz' 72
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'aAAaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa' 45
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaa' 32
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'aAAaAAcrypcaecaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa' 52
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzm' 57
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'psycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogy' 28
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'oKyvcrypteaedizzinessiouyoegraphyC' 13
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'aAAaAAcrypcaecaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaAEIOUYXaAaaaaaaAaaAaaaaa' 57
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'' 0
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz' 21
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'aAAaAaaAaaaaatlbcdfghjklmnpqrstvwxfyz' 13
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'abstaeiiypsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyem' 33
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyz' 36
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'aAAatbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwxyzAaaAaaaaatbcdfghjklmnpqrstvwxyz' 30
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'tbcdfghjklmnpyptograAEIOUYaeioaeiouyurstvwtxydz' 17
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'aeioaeiocryiyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy' 87
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'caeiouyryptoaedizzinesaAAaAaabstemiousnessaAaaaaapgraphy' 32
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'AEIOUYaeioaeiouyiuyXW' 16
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'yptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWp' 19
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwaxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW' 46
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'tbcdfghdizzinessjklmnpqrstvwxwxyz' 3
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'sss' 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'caeiouyryptoaedizzinesaAAaAaabstcryptofacetieousnesspgraphyemiousnessaAaaaaapgraphy' 41
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'iaaeiiy' 7
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'UCuoaaedizzinessiouoeiooaeiouyeuyMNujTHX' 25
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz' 44
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'bcdfghjklmnpqrstvwxaAAaAaaaaaAaaAaaaaatbabstemvpqrstvwxyzyz' 21
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'aeiouuy' 7
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'bcdfghjkvlmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'tbcdfghdizzinessjklmnpqrstvwxzyz' 3
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'aoeiozcaediozzinessiouyryptaedizzinessiouyography' 25
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'tbcdsfghjklmnpyptograAEIOUYaeiobckdfghjklmnpqrstvwxyzaeiouyurstvwtxyz' 17
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiobAGAJuz' 46
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'crpyptography' 3
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'aediazzinesaAAaAaaApsychoaaaaa' 20
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'AEIOUYaeioaeiouyaAAcrypofaceaaAaaaaauyXWaAAaAaaAaaaaatbcdfghjklmnpqrstvwxyz' 42
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxzyzmiousnessaAaaaaapgraphy' 35
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'aAAaAaaAaaaaatlbcdfghjklmnpqrstvawxyz' 14
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'abssbcdfghjklmnaeioaeiocryiptofacetiousnesspggyuycrypteaedizzinessioeuyzteminoussness' 33
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'zoKyvcrypteaedizzinessiouyoegraphyC' 13
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'AEIOUYfaasiouyAaaatXaacetiousnessXoW' 22
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'aeioyaeiocryiptofacetiousnesspgyuy' 18
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'UCuAEIOUYaeioaeiouyiuyXWTX' 18
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'bcdfghjklmnpqrdizzinessstvtbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzwx' 39
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'tbcdfghjkmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'aUCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaaAAAEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXWaAaaAAaaaaa' 95
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'caeiouyryabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemhy' 74
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwaxyzEIOUyaeioaeiocrpyipAEIOUYXWtofacetiousnesspgyuyYaeioaeiouyuyXW' 51
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'aoeiAEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXW' 52
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'absasteminoAAuEYXWussness' 11
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzm' 57
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqrstwvwxyz' 21
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgrapaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaahyceaaAaaaaa' 90
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'fnacetiousnahedizzinesaAAaAaaApsycholaaaaaaess' 26
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptaycrypteaedizzinessiouyoegraphyofaceaaAaaaaa' 47
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaeiouyaAaaaaainessiouyoegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz' 77
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnesssopaeiocryiptofaceaaAaaaaa' 38
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'psycohol' 2
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieoussnesspgraphy' 119
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'cryptyoaphty' 3
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'cryptofacetieousnesspgraphyAaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyipawuyYaetbcdfghdizzinessioaeiouyuyXW' 51
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'UCuAEIOUYaeuioaeiouyiuyXWTX' 19
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'ovCKyvvC' 1
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'dizness' 2
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'absas' 2
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness' 30
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'ypgtogryarp' 2
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'tbcdfghjklmnpyptograAEIOUYaeioaeioueyurstvwbtxydz' 18
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'absaedizzicryptaedUCuMNujTHXegraphynessioubtemaxyz' 18
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'tbcdfgdhjkylmnpqrstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxmzyzmiousnessaAaaaaapgraphy' 35
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'psylchlol' 1
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'bcdfghjklmnaeioaeiaeiiyocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz' 33
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'AaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW' 58
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'ssss' 0
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'tbcdfghjklmnvwxyzcryptoaphty' 3
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'caedizzinessiodizziznessssiouyography' 16
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'dizzinesscaedizzinessiouyryptaedizzinessiouyography' 22
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'aeioaeiiouyuy' 12
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'fnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaess' 52
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'bcdfghjklmnaeioaeiaeiiyocryiptofacetiespsylchlolspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz' 32
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'aoefnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaesso' 56
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'pslychol' 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyz' 40
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'aedizzineAsaAAaaAaaAaaaaa' 20
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'UCuoaoeioaeiouyeuayMNujTHX' 17
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'AMQRaAAcrypcaeiabsstemiousnessouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaI' 40
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'tbcdfghdizzitnessjmnpqrstvyptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWpyz' 22
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'aAAaAaaAaaaaapqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'ABCDEIFGHIJKLSGTUVfnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaessWXYZ' 57
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'absbtbem' 2
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'aAAaAAcrypcaecaeiouyryptopgyiouyryptopgriaphytoaaoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyographyeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa' 162
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'aeioaeiocryiyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbicdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy' 88
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'bcdfghaaAaaaaatbabstemvpqrstvwxyzyz' 10
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'tbcdfghjklmoueyurstvwbtxyldz' 4
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'aooeioaouyeuy' 12
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'tbcdfghjklmnpyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz' 45
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'aAAaAaaAaaaaatlbcadfghjklmnpqrstvwxyz' 14
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'tbcdfgzhdizzinessjklmnpqrstvwxwxyz' 3
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybdfghjklmnpqrstvwxyztograpxyz' 15
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'bcz' 0
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'absmtaieiiyem' 7
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'aediazzineAsaAAaAaaAaaaaa' 20
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'caeiouyryabsaediabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmzzicryptaedizzaAAcryphcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemhy' 123
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'bcdfghjklmnpqrdizzinesvwx' 3
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaeiouyaAaaaaphynessioubtemaaaatbcdfghjklmnpqrstvwxyz' 68
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegratvwxyz' 29
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'aeypgtogryarpiao' 7
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'aeiifacetiousnessydiztbcdfghjklmnpyaoeiozcaediozzinessiouyryptaedizzinessiouyographyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness' 54
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'tbcdfgdhjklmnpqrqstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'aoefnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaayaaaesso' 56
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'tbcdfghdizzinnessjklmnpqrstvwxzyz' 3
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'caeiouyryabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraeioaphynessioubtemhy' 78
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa' 44
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'tbcdfghjkmnpqraAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaatvwxyz' 88
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'AEIOUYYX' 5
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'abssteminoaAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyzAAuEYXWussness' 23
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'AEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyzaaauyXW' 61
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaa' 75
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'aAAcryptoayptographynaAaaiaaeiiyAaaaaa' 23
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'pslychpsycohol' 2
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'tbcdfghjklmnpyptpsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyograAEIOUYaeioaeiouyurstvwtxyz' 44
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'bcdfjklmnpqrdizzinesvwx' 3
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'crroKyrvCyptopgraphy' 4
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'UCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaa' 32
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'tbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz' 46
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'UCUuMNNujX' 4
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'atbcdfghdizzinessjklmnpqrstvwxwxyzoeio' 8
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'tbcdfgdhdjklmnpqrqstvwxyz' 0
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'aAAaAAcrypcaecaaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaAEIOaeioaeiocryiaAAcryptoayptographynaAaaiaaeiiyAaaaaaptofacetiousnesspgyuyaaaaAaaAaaaaa' 93
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'UCuWlDVSrhNaoaoeioaeiouyeuayMNujTHX' 18
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'cryptograpabsaedizzicryptaedUCuMNujTHXegraphynessioubtemaxyzhty' 21
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'aeioaeiocryipntofacetiousnesspgyuy' 18
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXWjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyz' 94
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnhessopaaeiocryptoffacetiousnesspgraphyceaaAaaaaaaazinessiouyography' 70
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'absbtabsstemioussnessem' 8
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousUCuMNujXnesspgyuycryepteaedizzinessiouyoegraphy' 60
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacbckdfghjklmnpqrstvwxyzetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphyzzinessioeuy' 68
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'bcdfghjsklmnpaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaaqrdizzinessstvwx' 78
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'aAAaAaaAaaaaatbcdfghjklmnpqrstcdfghjkAlmnpqrstvwxyztograpyz' 16
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'ovCKyvvKC' 1
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'bcdfghjklncryptopgraphytbcdfghjkmnpqraAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaatvwxyzinessiouyz' 95
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'AEIOUYXXW' 5
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXWjklmnpyptograAEIOUYaeioaeioouyaAAcrypauyXWuyuyXWpqrsyz' 82
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocmryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzm' 57
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'abssteminoAkBlAEYXWussness' 9
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousneeaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaa' 74
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'crayptopgraphy' 4
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'abcdfghjklmnaoeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousUCuMNujXnesspgyuycryepteaedizzinessiouyoegraphy' 61
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'bvwxaedizzinessiocaeiouyryptoaedizzinesaAAaAaabstemiousnessaAaaaaapgraphyuyyz' 39
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'aeioaeiocryiyptofacetiousnesspaedizzinessiouyoegraphy' 28
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'AAEYX' 3
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'oKyvcrypteaeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdiznessaedizzinessiouyoegraphyC' 43
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'UCUuMcaedizzinessiouyryptaedizzinessiouyographyNNujX' 22
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'crypteaedizzinoessiouyoegratbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy' 60
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'aAAaAaaAafnacetiousnessaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyz' 46
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'abvwxaedizzinessiouyyzediazzineAsaAAaAaaAaaaaa' 28
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'bcdfghjklcryptopgraphymnaeioaeiyocryiptohfacetiousnesspgypuycrypteaedizzinessiouyz' 28
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'py' 1
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'tbcgdfghjkhz' 0
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'aeioaeiocrytbcdsfghjklmnpyptograAEIOUYaeiobckdfghjklmnpqrstvwxyzaeiouyurstvwtxyziyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbicdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy' 105
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'ogrraphty' 3
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'atbctbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzio' 49
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'bcdfghjklmnaeioaeiocryiptofacetiousnessAEIOUYYXpgyuycrypteaedizzinessiouyoegratvwxyz' 34
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'UCuMNjaAAcrypcaeiabstaeitbcdfghjklmnvwxyzcryptoaphtyiyemeioaeiocryiptofaceaaAaaaaa' 35
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'diztbcdfghjklmnpypztograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness' 20
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'AEIOUYfaasiouyAaIaaXaacetiousnessXoW' 23
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'oKyvcrypteaeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouypsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyuyXWpqrstvwtxyzzdiznessaedizzinessiouyoegraphyC' 70
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'UCTX' 1
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaebcdfghjsklmnpaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaaqrdizzinessstvwxoaeiouyaAAcrypauyXWuyuyXWpqrsyz' 145
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'aeiouutbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzy' 43
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'aooeio' 6
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeusnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography' 107
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'diznabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzms' 58
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'caeiouyryptoaedizzinesaAAacryptopgraphyAaabstetbcdfghdizzinessjUCuoaoeioaeiouyeuyMNujTHXklmnpqrstvwxzyzmiousnessaAaaaaapgraphy' 53
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiabssteminoAkBlAEYXWussnessouyryptoaedizzinesaAAaAaaAaaaaapgraphyz' 49
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiotbcdfghjklmnvwxyzcryptoaphtyuyoegraphy' 58
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'aeeio' 5
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'aoeiocaedizzinessiouyryptaedizaAAcrypuyography' 23
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'bcdfAMQRIghjklmnpqrstvwxyz' 2
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'bcdfghjkUCuoaaedizzinessiouoeioaeiouyeuyMNujaAAaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaaTHXlmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz' 98
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'caeiouyryptoaeedizzinesaAAaAaabstetbcdxzyzamiousnessaAaaaaapgraphy' 34
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'aAAatbcdfghjklmnvwxyzAaaAaaaaatlbcadfghjklmnpqrstvwxyz' 14
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyrycryptoaphtyptopgriaphytoaeiabstemiousnhessopaaeiocryptoffacetiousnesspgraphyceaaAaaaaaaazinessiouyography' 72
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'abbsas' 2
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'crypteaedizzinoessiouyoegratbcdfghjklmnpoKyvCyptograAEabsasIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy' 62
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'caeioaedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspeegraphyzzinessioeuyuyryptopgriaphy' 52
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaeioaeiiouyuyaedizzinesaAAaAaaAaaaaapgraphyz' 51
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdidizzinesszness' 33
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicriyptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieoussnesspgraphy' 120
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqirstvwxyz' 22
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'tbcdfghajklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz' 18
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'aAAcrypcaeiouyryptopgriaphytoaeiypgtogryarpabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa' 46
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxzyzmiousnessUCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaaAaaaaapgraphy' 67
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'aAAcrypcaeiouyryptopgriaphAMQRIytoaeiypgtogryarpabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa' 48
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'aaw' 2
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'aAAaAaaAaaaaatbcdfghjkllmnpqrstvwxyz' 13
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'yuyYaeioaeiouyuyXW' 11
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeioaAAaAaaAaaaaatbabstemvpqrstvwxyzuyryptoaeioaeiiouyuyaedizzinesaAAaAaaAaaaaapgraphyz' 66
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'aAAaAaaAaaaaatlbcadfghjklmnpqrstvwxtbcdfghdizzitnessjmnpqrstvyptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWpyzyz' 36
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'AaedizzinesaAAaAaAaaaaaI' 19
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'yptograAEIOUYaeioaeiottbEcdfyXWp' 16
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousinessopaaeaiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography' 114
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'pslychpsyctbcdfghajklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz' 18
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'oKCyvC' 1
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'UCuMNaeioaeiocryiptofacetiousnessapgyuy' 21
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'aedizzineAsaAAaaAaaAaaaaaUCuAEIOUYaeuioaeiouyiuyXWTX' 39
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'UCuMNjaAAcrypcaeiouyryptopaeiouutbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzygriaphytoaeioaeiocryiptofaceaaAaaa' 74
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'abAAEYXWtems' 5
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdidizzinesszneabcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphyss' 88
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocrayptofacetiousnesspgraphyceaaAaaaaa' 45
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'UCuMNjaAAcrypcaeiouyryptopgriapphytoaeioaeiocryiptofaceacrayptopg' 29
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'clUaEPUIN' 5
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'aedizzineAsaAAaaabstemiousnessAaaAaaaaa' 26
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'apiao' 4
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'ABCDEIFGHIJKLSGTUVfnfnacetiousnahediinesaAAaAaaApsycholaaaaaaessWXYZ' 31
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'tbcdfghjklmoueybtxyldz' 3
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'absaeddizzinesscaedizzinessiouyryptaedizzinessiouyographyizzicryptaedUCuMNujaphynessioubtemaaaatbcdfghjklmnpqirstvwxyz' 42
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'crypteaedizziouyoegratbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy' 57
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'bvwxaedizzinessiocaeiouyryptoUCuWlDVSrhNaoaoeioaeiouyeuayMNujTHXaedizzinesaAAaAaabstemiousnessaAaaaaapgraphyuyyz' 57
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
