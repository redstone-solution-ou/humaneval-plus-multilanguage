source ./solution.sh

check() {
  local c=$1; shift
  local x=$1 base=$2 expected=$3 got
  got=$(change_base "$x" "$base")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: change_base %s %s: got %q, expected %q\n' \
      "$c" "$x" "$base" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 8 3 $'22'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 9 3 $'100'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 234 2 $'11101010'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 16 2 $'10000'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 8 2 $'1000'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 7 2 $'111'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 2 3 $'2'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 3 4 $'3'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 4 5 $'4'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 5 6 $'5'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 6 7 $'6'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 7 8 $'7'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 10 5 $'20'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 15 4 $'33'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 25 6 $'41'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 33 7 $'45'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 45 8 $'55'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 50 9 $'55'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 13 5 $'23'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 17 3 $'122'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 42 8 $'52'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 15 2 $'1111'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 8 4 $'20'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 17 8 $'21'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 9 5 $'14'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 7 6 $'11'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 5 8 $'5'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 45 7 $'63'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 4 9 $'4'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 3 3 $'10'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 8 8 $'10'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 2 8 $'2'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 15 7 $'21'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 50 5 $'200'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 8 7 $'11'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 25 5 $'100'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 17 9 $'18'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 5 9 $'5'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 2 6 $'2'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 9 9 $'10'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 4 4 $'10'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 7 7 $'10'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 5 4 $'11'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 3 7 $'3'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 13 7 $'16'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 15 3 $'120'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 2 2 $'10'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 17 7 $'23'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 7 5 $'12'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 10 8 $'12'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 3 6 $'3'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 16 8 $'20'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 18 2 $'10010'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 15 5 $'30'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 6 6 $'10'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 46 8 $'56'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 7 9 $'7'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 50 2 $'110010'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 41 8 $'51'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 16 4 $'100'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 46 5 $'141'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 17 2 $'10001'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 3 2 $'11'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 3 9 $'3'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 13 8 $'15'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 9 6 $'13'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 42 7 $'60'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 10 4 $'22'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 45 6 $'113'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 15 8 $'17'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 43 7 $'61'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 5 5 $'10'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 3 5 $'3'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 4 3 $'11'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 13 9 $'14'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 9 8 $'11'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 33 9 $'36'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 6 3 $'20'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 10 7 $'13'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 8 9 $'8'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 18 7 $'24'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 19 7 $'25'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 43 5 $'133'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 46 7 $'64'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 8 5 $'13'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 16 7 $'22'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 34 3 $'1021'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 16 6 $'24'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 6 4 $'12'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 4 6 $'4'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 5 7 $'5'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 15 6 $'23'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 14 5 $'24'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 14 6 $'22'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 10 9 $'11'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 46 6 $'114'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 5 2 $'101'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 18 9 $'20'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 18 8 $'22'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 7 4 $'13'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 35 9 $'38'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 4 8 $'4'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 6 5 $'11'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 50 7 $'101'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 50 8 $'62'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 13 4 $'31'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 256 5 $'2011'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 2019 3 $'2202210'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 34567 9 $'52367'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 27 3 $'1000'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 987654321 8 $'7267464261'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 9999999 9 $'20731370'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 123456789 3 $'22121022020212200'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 2669 7 $'10532'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 48298461 8 $'270174735'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 245678 7 $'2042156'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 9999999 8 $'46113177'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 2019 4 $'133203'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 987654321 9 $'2484401020'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 245678 8 $'737656'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 123456789 8 $'726746425'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 2019 9 $'2683'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 6 9 $'6'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 2018 9 $'2682'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 123456789 4 $'13112330310111'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 2 4 $'2'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 34567 4 $'20130013'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 9 4 $'21'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 256 9 $'314'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 48298461 4 $'2320033213131'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 245678 3 $'110111000012'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 48298462 9 $'110784027'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 2669 4 $'221231'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1 3 $'1'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 2 9 $'2'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 48298462 4 $'2320033213132'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 2020 3 $'2202211'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 27 2 $'11011'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 2669 8 $'5155'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 4 2 $'100'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 2 5 $'2'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 245678 9 $'414005'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 9 7 $'12'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 48298461 2 $'10111000001111100111011101'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 9999999 6 $'554200143'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 9999999 5 $'10024444444'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 245678 4 $'323332232'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 26 2 $'11010'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 2020 4 $'133210'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 987654321 3 $'2112211110001000200'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 2018 8 $'3742'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 34568 9 $'52368'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 10 2 $'1010'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 10 3 $'101'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 27 8 $'33'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 256 4 $'10000'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 257 4 $'10001'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 34568 2 $'1000011100001000'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 9 2 $'1001'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 34569 2 $'1000011100001001'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 1 2 $'1'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 245678 5 $'30330203'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 2670 7 $'10533'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 2 7 $'2'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 27 9 $'30'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 5 3 $'12'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 34567 2 $'1000011100000111'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 34568 4 $'20130020'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 2669 2 $'101001101101'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 26 4 $'122'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 123456789 2 $'111010110111100110100010101'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2019 8 $'3743'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 34569 9 $'52370'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 34567 3 $'1202102021'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 0 3 $'0'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 257 8 $'401'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 2669 3 $'10122212'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 26 7 $'35'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 2019 5 $'31034'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 28 3 $'1001'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 123456790 8 $'726746426'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 34567 8 $'103407'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 257 7 $'515'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 48298461 6 $'4443111553'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 256 8 $'400'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 2669 6 $'20205'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 26 6 $'42'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 34568 3 $'1202102022'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 27 5 $'102'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 26 5 $'101'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 9999999 4 $'212021121333'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 48298460 2 $'10111000001111100111011100'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 2019 6 $'13203'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 48298460 9 $'110784025'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 48298463 6 $'4443111555'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 48298460 7 $'1124346560'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 123456790 9 $'277266781'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 48298463 9 $'110784028'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 27 6 $'43'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 34569 4 $'20130021'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 27 4 $'123'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 34570 9 $'52371'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 256 3 $'100111'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 245679 4 $'323332233'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 245679 8 $'737657'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 257 9 $'315'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 26 3 $'222'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 9999999 2 $'100110001001011001111111'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 1 6 $'1'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 48298463 8 $'270174737'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 2669 5 $'41134'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 123456791 9 $'277266782'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 257 6 $'1105'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 0 8 $'0'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 123456790 7 $'3026236222'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 257 3 $'100112'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 245679 9 $'414006'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 34570 7 $'202534'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 1 5 $'1'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 123456790 4 $'13112330310112'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 48298462 2 $'10111000001111100111011110'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 9999999 7 $'150666342'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 34569 3 $'1202102100'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 123456791 4 $'13112330310113'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 255 5 $'2010'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 123456788 4 $'13112330310110'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 123456792 4 $'13112330310120'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 255 6 $'1103'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 10000000 8 $'46113200'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 255 9 $'313'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 8 6 $'12'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 123456791 3 $'22121022020212202'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 255 2 $'11111111'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 1 8 $'1'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 34568 8 $'103410'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 10000000 5 $'10030000000'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 255 3 $'100110'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 48298461 3 $'10100212211000220'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 48298461 9 $'110784026'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 123456790 3 $'22121022020212201'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 34569 7 $'202533'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 34570 3 $'1202102101'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 123456789 6 $'20130035113'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 123456788 3 $'22121022020212122'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 257 5 $'2012'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 987654321 5 $'4010314414241'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 2020 9 $'2684'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 2018 6 $'13202'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 1 7 $'1'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 48298461 5 $'44331022321'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 6 8 $'6'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 48298462 8 $'270174736'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 34571 7 $'202535'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 0 7 $'0'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 34571 2 $'1000011100001011'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 28 7 $'40'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 34571 4 $'20130023'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 257 2 $'100000001'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 34569 5 $'2101234'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 11 9 $'12'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 48298461 7 $'1124346561'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 48298462 6 $'4443111554'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 245680 4 $'323332300'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 11 6 $'15'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 34568 5 $'2101233'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 10000000 6 $'554200144'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 48298462 3 $'10100212211000221'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 2018 3 $'2202202'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 34569 8 $'103411'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 245679 5 $'30330204'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 245680 3 $'110111000021'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 10000000 4 $'212021122000'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 10000000 7 $'150666343'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 9999999 3 $'200211001102100'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 34571 6 $'424015'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 28 9 $'31'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 1 4 $'1'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 11 7 $'14'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 2670 4 $'221232'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 0 5 $'0'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 123456791 8 $'726746427'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 123456788 2 $'111010110111100110100010100'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 9999998 5 $'10024444443'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 34571 8 $'103413'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 245679 3 $'110111000020'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 123456792 7 $'3026236224'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 34568 7 $'202532'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 123456792 5 $'223101104132'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 34568 6 $'424012'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 123456788 5 $'223101104123'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 2020 2 $'11111100100'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 2670 6 $'20210'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 48298460 8 $'270174734'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 245678 6 $'5133222'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 9999998 3 $'200211001102022'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 34570 5 $'2101240'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 48298460 5 $'44331022320'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 10000000 2 $'100110001001011010000000'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 123456792 3 $'22121022020212210'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 2020 8 $'3744'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 34571 3 $'1202102102'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 245680 8 $'737660'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 123456791 7 $'3026236223'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 6 2 $'110'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 123456788 8 $'726746424'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 255 8 $'377'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 123456792 2 $'111010110111100110100011000'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 258 5 $'2013'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 258 9 $'316'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 48298463 3 $'10100212211000222'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 2671 2 $'101001101111'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 245677 4 $'323332231'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 10000001 2 $'100110001001011010000001'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 10000001 8 $'46113201'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 48298463 4 $'2320033213133'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 34570 8 $'103412'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 34571 9 $'52372'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 48298462 7 $'1124346562'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 48298460 4 $'2320033213130'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 0 9 $'0'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 9999998 2 $'100110001001011001111110'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 11 3 $'102'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 9999998 6 $'554200142'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 2671 4 $'221233'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 2018 2 $'11111100010'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 245676 5 $'30330201'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 123456791 2 $'111010110111100110100010111'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 9999998 7 $'150666341'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 28 2 $'11100'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 28 5 $'103'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 10000001 6 $'554200145'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 34570 2 $'1000011100001010'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 245676 2 $'111011111110101100'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 11 5 $'21'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 2672 5 $'41142'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 48298460 6 $'4443111552'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 34570 4 $'20130022'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 256 6 $'1104'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 123456790 5 $'223101104130'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 48298464 4 $'2320033213200'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 2669 9 $'3585'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 123456790 2 $'111010110111100110100010110'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 0 2 $'0'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 123456790 6 $'20130035114'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 245677 5 $'30330202'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 2020 7 $'5614'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 255 4 $'3333'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 2019 2 $'11111100011'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 28 4 $'130'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 10000001 7 $'150666344'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 48298464 6 $'4443112000'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 30 2 $'11110'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 25 2 $'11001'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 123456788 6 $'20130035112'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 258 2 $'100000010'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 26 8 $'32'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 245679 6 $'5133223'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 2018 4 $'133202'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 0 4 $'0'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 34567 7 $'202531'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 2018 5 $'31033'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 27 7 $'36'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 10000000 9 $'20731371'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 987654320 8 $'7267464260'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 245679 7 $'2042160'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 3 8 $'3'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 245677 9 $'414004'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 34567 6 $'424011'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 987654320 6 $'242000505412'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 245677 7 $'2042155'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 245677 6 $'5133221'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 987654321 6 $'242000505413'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 28 8 $'34'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 987654320 9 $'2484401018'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 245677 8 $'737655'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 987654320 7 $'33321631442'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 987654320 5 $'4010314414240'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 4 7 $'4'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 245677 3 $'110111000011'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 256 2 $'100000000'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 245678 2 $'111011111110101110'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 26 9 $'28'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 245679 2 $'111011111110101111'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 2670 5 $'41140'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 2670 8 $'5156'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 987654322 6 $'242000505414'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 987654322 2 $'111010110111100110100010110010'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 2017 3 $'2202201'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 2020 5 $'31040'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 10000001 4 $'212021122001'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 0 6 $'0'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 987654321 2 $'111010110111100110100010110001'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 123456789 9 $'277266780'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 10000002 6 $'554200150'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 987654323 2 $'111010110111100110100010110011'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 10000002 7 $'150666345'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 123456788 9 $'277266778'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 28 6 $'44'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 2017 7 $'5611'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 25 7 $'34'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 2670 9 $'3586'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 987654322 8 $'7267464262'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 10000001 9 $'20731372'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 987654323 4 $'322313212202303'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 25 3 $'221'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 29 2 $'11101'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 10 6 $'14'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 987654323 7 $'33321631445'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 987654321 4 $'322313212202301'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 29 3 $'1002'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 2020 6 $'13204'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 987654320 2 $'111010110111100110100010110000'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 245676 3 $'110111000010'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 9999998 9 $'20731368'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 245676 4 $'323332230'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 245676 9 $'414003'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 2016 7 $'5610'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 987654319 6 $'242000505411'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 987654319 8 $'7267464257'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 10000002 5 $'10030000002'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 2671 6 $'20211'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 7 3 $'21'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 987654319 4 $'322313212202233'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 2017 2 $'11111100001'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 987654319 5 $'4010314414234'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 2670 3 $'10122220'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 2018 7 $'5612'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 25 4 $'121'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 987654319 7 $'33321631441'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 10000001 3 $'200211001102102'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 256 7 $'514'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 2016 5 $'31031'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 245677 2 $'111011111110101101'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 34567 5 $'2101232'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 2017 6 $'13201'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 29 4 $'131'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 10000001 5 $'10030000001'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 29 9 $'32'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 48298462 5 $'44331022322'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 987654320 3 $'2112211110001000122'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 9999998 8 $'46113176'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 48298463 7 $'1124346563'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 987654323 3 $'2112211110001000202'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 2671 8 $'5157'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 48298459 2 $'10111000001111100111011011'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 10000002 2 $'100110001001011010000010'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 987654322 4 $'322313212202302'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 987654323 6 $'242000505415'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 25 9 $'27'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 2016 4 $'133200'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 245680 7 $'2042161'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 123456789 7 $'3026236221'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 2668 8 $'5154'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 123456789 5 $'223101104124'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 987654322 3 $'2112211110001000201'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 245675 4 $'323332223'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 2017 8 $'3741'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 987654321 7 $'33321631443'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 48298463 5 $'44331022323'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 48298459 4 $'2320033213123'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 987654322 7 $'33321631444'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 48298459 3 $'10100212211000211'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 12 9 $'13'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 2021 2 $'11111100101'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 987654323 8 $'7267464263'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 12 8 $'14'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 987654319 9 $'2484401017'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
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
echo OK
