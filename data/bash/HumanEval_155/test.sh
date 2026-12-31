source ./solution.sh

# check CASE NUM EVEN ODD
check() {
  local c=$1; shift
  local num=$1 expected="$2 $3" got
  got=$(even_odd_count "$num")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: even_odd_count %s: got %q, expected %q\n' "$c" "$num" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'7' 0 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'-78' 1 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'3452' 2 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'346211' 3 3
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'-345821' 3 3
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'-2' 1 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'-45347' 2 3
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'0' 1 0
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'2368' 3 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'-111' 0 3
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'-2468031' 5 2
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'1010101' 3 4
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'-123456789' 4 5
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'-590' 1 2
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'125890' 3 3
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'444444444' 9 0
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'-1111111' 0 7
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'-222222222' 9 0
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'-591' 0 3
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'444444443' 8 1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'444444445' 8 1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'-222222221' 8 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'-1111110' 1 6
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'-592' 1 2
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'-222222224' 9 0
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'-222222223' 8 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'-7' 0 1
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'2369' 2 2
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'-2468032' 6 1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'-112' 1 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'125889' 3 3
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'-589' 1 2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'-588' 2 1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'-123456790' 4 5
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'-593' 0 3
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'-2468033' 5 2
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'-222222225' 8 1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'-222222226' 9 0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'2367' 2 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'-110' 1 2
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'-113' 0 3
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'444444442' 9 0
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'1010100' 4 3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'-114' 1 2
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'-67' 1 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'-586' 2 1
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'-1111112' 1 6
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'1010099' 3 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'1010098' 4 3
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'-222222227' 8 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'-2468034' 6 1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'-123456791' 3 6
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'2366' 3 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'-9' 0 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'-123456792' 4 5
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'-587' 1 2
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'-1111113' 0 7
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'-2468035' 5 2
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'444444446' 9 0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'11' 0 2
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'-222222220' 9 0
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'444444447' 8 1
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'-109' 1 2
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'-6' 1 0
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'-585' 1 2
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'125891' 2 4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'-93' 0 2
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'-10' 1 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'12' 1 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'125888' 4 2
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'-115' 0 3
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'125892' 3 3
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'13' 0 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'-48' 2 0
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'37' 0 2
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'-97' 0 2
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'-94' 1 1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'-92' 1 1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'-98' 1 1
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'-11' 0 2
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'-1' 0 1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'36' 1 1
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'2370' 2 2
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'14' 1 1
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'-1111109' 1 6
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'15' 0 2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'-222222228' 9 0
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'-123456793' 3 6
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'34' 1 1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'-16' 1 1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'35' 0 2
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'10' 1 1
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'-68' 2 0
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'444444441' 8 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'-1111114' 1 6
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'-69' 1 1
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'-222222229' 8 1
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'444444440' 9 0
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'-15' 0 2
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'444444439' 7 2
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'33' 0 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'-5' 0 1
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'-2468036' 6 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'-1111115' 0 7
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'-53' 0 2
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'-358947934856' 5 7
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'54837398243239' 6 8
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'-78653034582' 6 5
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'-1021021021021021021021021021021021021021021021021' 32 17
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'-923456789' 4 5
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'9876543210' 5 5
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'246813579' 4 5
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'-1234567890987654321' 9 10
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'11111' 0 5
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'-2222' 4 0
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'54837398243240' 8 6
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'-923456790' 4 5
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'11112' 1 4
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'-358947934857' 4 8
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'-1234567890987654320' 10 9
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'-923456792' 4 5
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'-2221' 3 1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'-1021021021021021021021021021021021021021021021020' 33 16
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'-2219' 2 2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'54837398243238' 7 7
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'-70' 1 1
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'-71' 0 2
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'11110' 1 4
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'-2223' 3 1
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'-1021021021021021021021021021021021021021021021019' 31 18
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'-18' 1 1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'-358947934858' 5 7
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'-2220' 4 0
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'-1021021021021021021021021021021021021021021021018' 32 17
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'-923456788' 5 4
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'3' 0 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'-1234567890987654322' 10 9
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'-17' 0 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'-78653034583' 5 6
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'54837398243241' 7 7
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'246813578' 5 4
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'-1021021021021021021021021021021021021021021021022' 33 16
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'-85' 1 1
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'-923456793' 3 6
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'-78653034584' 6 5
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'11109' 1 4
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'-8' 1 0
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'-59' 0 2
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'-19' 0 2
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'-66' 2 0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'-923456794' 4 5
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'-923456787' 4 5
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'-58' 1 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'-923456785' 4 5
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'-2218' 3 1
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'9876543211' 4 6
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'-80' 2 0
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'46' 2 0
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'-358947934855' 4 8
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'-60' 2 0
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'-81' 1 1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'4' 1 0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'-1234567890987654323' 9 10
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'246813577' 4 5
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'-12' 1 1
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'-923456786' 5 4
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'-1021021021021021021021021021021021021021021021017' 31 18
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'-358947934854' 5 7
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'11107' 1 4
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'19' 0 2
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'5' 0 1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'9876543212' 5 5
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'-1021021021021021021021021021021021021021021021016' 32 17
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'54837398243242' 8 6
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'-61' 1 1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'-14' 1 1
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'18' 1 1
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'-1021021021021021021021021021021021021021021021015' 31 18
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'11106' 2 3
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'-13' 0 2
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'20' 2 0
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'-56' 1 1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'-923456795' 3 6
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'11108' 2 3
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'-1021021021021021021021021021021021021021021021023' 32 17
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'17' 0 2
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'2' 1 0
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'-923456784' 5 4
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'-65' 1 1
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'1' 0 1
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'54837398243243' 7 7
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'89' 1 1
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'-64' 2 0
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'-82' 2 0
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'-63' 1 1
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'64' 2 0
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'11105' 1 4
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'90' 1 1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'-358947934859' 4 8
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'99' 0 2
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'65' 1 1
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'11104' 2 3
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'11113' 0 5
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'-83' 1 1
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'6' 1 0
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'-62' 2 0
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'9876543213' 4 6
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'53' 0 2
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'-84' 2 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'-2224' 4 0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'66' 2 0
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'11103' 1 4
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'-358947934853' 4 8
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'-86' 2 0
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'67' 1 1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'-35' 0 2
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'-1021021021021021021021021021021021021021021021013' 31 18
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'-2217' 2 2
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'-2216' 3 1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'9876543215' 4 6
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'-923456783' 4 5
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'-3' 0 1
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'-57' 0 2
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'-77777777777777777777' 0 20
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'22222222222' 11 0
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'-33' 0 2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'13579' 0 5
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'-2468' 4 0
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'2147483647' 6 4
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'11111111111111111111' 0 20
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'-11111111111111111111' 0 20
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'-2147483648' 7 3
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'9876543209' 5 5
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'9876543208' 6 4
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'246813580' 6 3
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'246813581' 5 4
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'-1234567890987654319' 8 11
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'16' 1 1
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'78' 1 1
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'77' 0 2
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'76' 1 1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'-78653034581' 5 6
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'-1234567890987654318' 9 10
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'75' 0 2
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'-2225' 3 1
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'58' 1 1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'-78653034585' 5 6
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'246813576' 5 4
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'39' 0 2
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'246813583' 5 4
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'-1234567890987654324' 10 9
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'38' 1 1
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'48' 2 0
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'-21' 1 1
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'40' 2 0
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
echo OK
