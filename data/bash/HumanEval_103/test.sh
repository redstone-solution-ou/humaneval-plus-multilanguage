source ./solution.sh

# check CASE EXPECTED N M
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(rounded_avg "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: rounded_avg %s: got %q, expected %q\n' "$c" "$*" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'0b11' 1 5
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'0b1010' 7 13
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'0b1111001010' 964 977
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'0b1111100100' 996 997
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'0b1011000010' 560 851
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'0b101101110' 185 546
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'0b110101101' 362 496
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'0b1001110010' 350 902
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'0b11010111' 197 233
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -1 7 5
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 -1 5 1
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'0b101' 5 5
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'0b1' 1 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'0b110' 3 9
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'0b11110' 25 35
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'0b10100' 10 30
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'0b10010110' 100 200
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'0b1111' 15 15
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'0b1010' 10 10
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'0b1001011' 50 100
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'0b111010' 15 100
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -1 200 30
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'0b1001100' 51 100
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 -1 51 50
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'0b1110011' 30 200
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'0b110100' 3 101
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'0b100011' 35 35
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -1 4 3
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'0b110010' 50 50
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'0b110' 4 9
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'0b11110' 9 50
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -1 6 5
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'0b100' 3 6
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'0b1001' 9 9
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'0b110' 6 6
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'0b1110100' 30 201
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'0b11001' 25 25
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'0b10000' 15 16
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -1 9 6
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -1 200 6
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'0b1010' 3 16
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -1 9 3
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'0b1100100' 1 200
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 -1 201 200
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'0b10111' 16 30
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'0b110' 6 7
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -1 201 25
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'0b1110' 14 15
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'0b110' 2 9
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 -1 10 6
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -1 10 4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'0b10010' 7 30
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -1 16 5
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'0b1010' 9 10
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'0b10' 2 2
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -1 101 16
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 -1 6 4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'0b10000' 16 16
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'0b110001' 49 49
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'0b10010110' 101 200
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'0b11110' 29 30
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -1 7 3
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -1 15 14
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -1 201 31
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -1 4 2
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'0b11001001' 201 201
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'0b100' 2 7
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'0b110' 2 10
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -1 4 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'0b10100' 15 25
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 -1 30 16
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'0b10100' 8 31
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 -1 5 3
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'0b100' 4 4
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -1 31 30
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -1 3 1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'0b10111' 14 32
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'0b1000' 7 10
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -1 10 5
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -1 202 25
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -1 202 15
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'0b11110100001001000000' 999999 1000000
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'0b10101011111000' 10000 12000
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'0b10010101011111111' 54321 98765
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'0b1101111011000101010' 123456 789012
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'0b1100001101010000' 1 100000
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'0b1000100110' 100 1000
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'0b111110100000' 3000 5000
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'0b11000011010100000' 99998 100003
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'0b11101010011000' 10000 20000
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'0b10110011101100' 3000 20000
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'0b1011110100010' 100 12001
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'0b1111010011011111100' 3000 1000000
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'0b101110111000' 3000 3000
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -1 1000 100
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 -1 100000 1
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'0b11000011010100011' 100003 100003
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'0b1111010011011111100' 3000 1000001
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'0b1100110100010110' 5000 100003
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 -1 100003 1
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'0b1111010011011111100' 3000 999999
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -1 101 1
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -1 123456 20001
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 -1 1000000 100
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -1 1000 10
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -1 1000001 20000
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'0b1110101001100010' 20001 100003
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -1 54322 54321
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'0b101110111000' 3000 3001
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'0b101110111000' 2999 3001
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'0b100111000100000' 20000 20000
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'0b100111000100000' 19999 20000
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'0b1111101000' 1000 1000
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'0b11110100001001000000' 1000000 1000000
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -1 999999 3000
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'0b101110111001' 3001 3001
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'0b11110100001000111111' 999999 999999
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'0b1111010011011111100' 3001 1000000
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'0b1011101110000' 1 12000
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 -1 789012 100002
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'0b1100001101110111' 75 100003
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'0b1011110010110' 75 12000
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'0b10111011101' 1 3001
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'0b1100001110000010' 99 100000
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -1 999999 1000
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'0b1101010001101110' 10000 98765
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'0b1100100' 100 100
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'0b11110100001001000000' 999999 1000001
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 -1 100003 20000
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -1 100 99
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'0b1111010001100010100' 1000 1000001
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -1 100002 3000
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -1 99 1
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 -1 54321 100
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -1 100000 2
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'0b10011101000010' 99 20000
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -1 54321 101
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'0b11000011010011111' 99998 100000
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 -1 100001 1
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'0b11000011010100010' 100002 100003
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -1 100001 20000
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'0b1110101001100000' 19999 100001
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'0b1001011' 75 75
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -1 1000000 999999
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'0b1001110001000' 5000 5000
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'0b110101000011010' 2 54322
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'0b1100011' 99 99
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -1 1000000 54322
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'0b1110101001100000' 19998 100001
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'0b1101010000110001' 54321 54321
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 -1 10 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'0b1110101001011111' 20001 99997
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'0b1100001110000001' 101 99997
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -1 99997 100
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'0b11110100001000111110' 999998 999999
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'0b1101010000110010' 54321 54322
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -1 54321 12000
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 -1 999998 12000
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 -1 10 9
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'0b1101100100001011010' 100001 789012
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 -1 123456 98765
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -1 20000 99
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -1 999997 123456
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'0b1100001101110100' 75 99997
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'0b1101100100001011100' 100005 789012
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -1 99999 99
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'0b1100001110000010' 101 100000
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'0b1000100110' 101 1000
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'0b1100110111100100011' 54322 789012
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'0b1100001110000011' 101 100001
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'0b1010' 10 11
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -1 999999 12000
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'0b1100100100101100' 3001 99999
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -1 5000 3000
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'0b11000011010011101' 99997 99997
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'0b11000000101000010100' 789012 789012
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 -1 1000000 54321
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -1 54321 99
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'0b11110100001001000000' 1000000 1000001
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -1 3000 75
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 -1 99999 99998
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'0b100111000011110' 19997 19998
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'0b101110110111' 2999 2999
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 -1 100 98
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -1 99998 100
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'0b11000000111001101' 98765 98765
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -1 123456 99
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'0b1100001110000000' 100 99997
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -1 1000000 75
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 -1 10000 2999
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'0b10111011100000' 11999 12000
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 -1 100001 100000
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'0b1100110100010110' 5000 100004
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'0b1110101001100' 3000 12001
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'0b11110100001000111110' 999998 999998
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'0b1101010000110000' 54320 54321
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'0b1111011100010010000' 12000 1000000
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'0b1111011011111100' 3001 123456
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 -1 99999 20000
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'0b1101100100001011011' 100001 789013
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 -1 20000 19998
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 -1 20001 12001
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 -1 54323 54321
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'0b1011110100001' 98 12000
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'0b10111011100000' 12000 12000
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 -1 999999 100
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -1 54320 12000
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -1 10000 75
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'0b1100100100101010' 3000 99997
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'0b10011101000000' 100 19997
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -1 1000000 2999
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'0b1100001101010001' 2 100000
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 -1 999997 3001
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -1 3001 3000
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 -1 100005 100003
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'0b11000011010100001' 100001 100001
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'0b11000011010100000' 100000 100000
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'0b100111000100001' 20001 20001
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -1 19999 1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'0b1111000100100001' 2 123456
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'0b111110101' 2 1000
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'0b1111010000100100100' 10 999998
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 -1 99998 99
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -1 3001 2999
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 -1 12001 12000
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'0b1100010' 98 99
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 -1 3000 2999
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'0b1111010000101010001' 100 999998
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'0b1100101' 101 101
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 -1 99999 100
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'0b110101001001010' 100 54320
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -1 12000 11998
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'0b10000000101100111000' 54321 999998
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'0b10011100001111' 9999 9999
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'0b10000110010001101110' 99997 999999
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'0b1100001110000010' 98 100002
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'0b10000000101100111000' 54321 1000000
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'0b1011110010101' 75 11999
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'0b1100010' 98 98
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'0b10011100010001' 10001 10001
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'0b10111011100001' 12001 12001
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'0b11000000101000010101' 789013 789013
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'0b1111100100000110000' 19998 1000001
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 -1 54320 3001
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'0b1100001110000001' 100 99998
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'0b1010010' 73 92
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'0b11000011010100010' 100001 100004
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'0b1101010000110000' 54320 54320
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -1 100004 100003
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'0b100111000100' 1 5000
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'0b11000011010100000' 100000 100001
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 -1 54322 99
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'0b1001000100101010' 20001 54322
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 -1 100004 99997
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'0b101110111001' 3000 3002
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 -1 789013 100004
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'0b11011010011000101010' 789013 1000000
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 -1 1000000 1
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 -1 98765 4999
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -1 3001 1
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'0b10011101000010' 99 20001
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'0b101110111000' 2999 3000
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'0b1101010000110010' 54321 54323
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -1 99997 54323
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 -1 54320 3002
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 -1 99999 20001
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 -1 20001 11998
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -1 999999 92
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'0b100111000011111' 19998 20000
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 -1 100002 19998
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'0b11111010000' 1000 3000
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'0b1101011011011001' 10001 100001
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'0b1100000101011100110' 3000 789012
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 -1 1000000 999998
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 -1 2 1
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -1 100001 10
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -1 3002 3001
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'0b11000011010011110' 99998 99998
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'0b1111010000100100101' 10 1000000
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 -1 100002 10
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'0b1100100100101110' 3001 100003
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'0b10110011101100' 3001 20000
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 -1 20000 10000
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'0b10' 1 2
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'0b10011100010000' 1 19998
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'0b10011100010001' 1 20001
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -1 1000000 789013
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'0b11110100001001000001' 1000001 1000001
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'0b1100100' 100 101
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'0b110010' 2 99
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'0b1110101001100001' 20000 100002
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 -1 9999 3000
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'0b101111' 2 92
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'0b11000011010100010' 100002 100002
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'0b11000011010100' 4999 20001
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'0b1101010000110010' 54322 54322
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'0b11111001111111' 12000 19998
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'0b110' 1 10
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'0b101010' 9 75
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'0b11000000101000010011' 789011 789011
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'0b110111111110100' 2999 54321
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 -1 54322 100
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'0b1111010011011111100' 3001 999999
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'0b1111011100010010000' 12000 999999
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'0b10001001001001000000' 123456 1000000
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 -1 3002 75
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 -1 3000 2998
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -1 1000001 73
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -1 100001 5000
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 -1 5000 92
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -1 100003 5000
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'0b11000011010100100' 100004 100004
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'0b10001100000110000' 20001 123456
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'0b11000011010100000' 99999 100000
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'0b110010' 1 100
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 -1 20001 20000
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 -1 20000 3001
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 -1 1000000 100004
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -1 12001 11998
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'0b1110011111110111' 20001 98765
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'0b1100100' 99 100
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'0b1110101001011110' 19997 100000
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'0b110111111110100' 2999 54322
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -1 99997 10001
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'0b10011100110110' 75 20000
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'0b1100100100101100' 3000 99999
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 -1 101 100
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'0b10011101000001' 100 19998
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'0b1110101001100000' 20002 99997
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'0b101110111000' 2998 3001
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'0b1100110100010100' 5001 99998
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -1 99998 19999
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'0b1100001101010100' 10 99997
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 -1 98766 98765
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'0b11000011010100010' 100001 100003
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'0b1110101001100' 3000 12000
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -1 20000 12000
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'0b10000110010001110000' 100001 999999
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'0b110101000011010' 2 54323
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -1 1000000 10
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -1 5001 102
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 -1 1000000 3000
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 -1 54320 5000
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -1 19998 99
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'0b101110110110' 2998 2998
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 -1 98765 75
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -1 999997 100004
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 -1 789011 99997
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 -1 100000 20001
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 -1 789014 11998
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'0b11000000101000010110' 789014 789014
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -1 4999 3000
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'0b110101001001100' 101 54322
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'0b1100001110000010' 98 100003
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 -1 11999 11998
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'0b100111111000' 102 5001
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'0b1001110000110' 4998 4999
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -1 100001 1000
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'0b110111' 10 100
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'0b1111011100010001110' 12000 999997
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -1 100002 3002
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 -1 100002 99999
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'0b1001110101101' 75 9999
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 -1 3000 98
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'0b10111011011111' 11999 11999
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'0b1100011011000010' 3000 98765
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 -1 1000001 2998
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'0b11110100001000111110' 999997 999998
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'0b1111011100010010000' 12001 999999
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 -1 19997 19996
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'0b111110100' 2 999
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'0b100111000011101' 19997 19997
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'0b1011110100000' 98 11998
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -1 99998 98765
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -1 1000000 101
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -1 100005 20001
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'0b1011000' 74 101
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -1 4998 1
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'0b10011101000001' 99 19999
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 -1 123456 75
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'0b1100000010100010000' 10 789013
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'0b101110111010' 3001 3002
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'0b1100110' 102 102
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'0b10000110010001110000' 100000 1000001
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 -1 100000 20002
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'0b10111011100' 1 3000
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 -1 98765 19999
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'0b100111000011110' 19996 20000
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'0b1110101001100000' 19997 100004
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 -1 54322 12000
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'0b1111011100010010000' 11999 1000000
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'0b1100000011110000' 18 98765
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 -1 5000 100
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'0b1100001110000010' 101 99999
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 -1 5001 100
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'0b1111100100000110000' 19999 1000000
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'0b101110110111' 999 4999
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 -1 98765 9999
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'0b11000011010010' 5000 19997
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 -1 2999 99
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 -1 54321 20002
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -1 1000001 92
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 -1 100001 54321
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'0b1111010000100100000' 1 1000000
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'0b11000011010011110' 99997 100000
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -1 100002 99998
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 -1 100001 54320
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -1 54323 3001
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'0b1111100100000101110' 19999 999997
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'0b1111010000101001110' 92 1000000
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -1 12001 75
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 -1 789013 3000
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'0b1000100111' 102 1000
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -1 123455 99
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -1 2999 2998
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -1 100001 3001
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -1 999 10
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'0b1011110100010' 101 11998
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 -1 100002 74
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'0b1100100100101100' 2998 100002
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'0b11110100001000111101' 999997 999997
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 -1 54322 3000
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'0b1001110111010' 98 10001
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 -1 789013 789012
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'0b10011101000010' 102 19998
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'0b11000010000110101' 98765 99997
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'0b1100110100010100' 5000 100001
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'0b1001110001000' 4999 5000
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'0b1111010000100100001' 1 1000001
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 -1 789012 12001
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'0b11000011010100' 5001 19999
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'0b11000011010011110' 99997 99998
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 -1 1000001 1000000
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 -1 98 10
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -1 999998 999997
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -1 999 7
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 -1 100005 100
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'0b100111000011111' 19999 19999
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'0b1111100111' 999 999
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'0b11000000101000010110' 789013 789014
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'0b11110001001000000' 123456 123456
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'0b1100001101010100' 10 99998
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'0b1100001110000100' 103 100002
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -1 1000000 9999
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 -1 12002 12001
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'0b1100000011101111' 17 98765
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'0b1111010000101000100' 73 999999
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -1 19997 75
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'0b1111010000101000101' 75 999999
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -1 100001 54323
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'0b10011100010110' 10 20002
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'0b11000011010011110' 99997 99999
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -1 789012 54323
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 -1 999998 1000
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'0b10111011011110' 11998 11998
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -1 100004 75
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 -1 789012 20001
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'0b11000011010011111' 99999 99999
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -1 102 101
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -1 5002 5001
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'0b1100100100101110' 3001 100002
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'0b1001110001110' 11 10000
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -1 1002 1001
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'0b11000011010011101' 99996 99998
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -1 789013 98766
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -1 100006 12001
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 -1 54319 3001
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'0b10000000101100111000' 54320 999999
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'0b1000100110' 102 999
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -1 100000 999
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'0b110111111110101' 3000 54322
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'0b1111100110' 998 998
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'0b11000011010100110' 100005 100006
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'0b11000000111001110' 98766 98766
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'0b1011110010100' 74 11998
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -1 999998 12001
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 -1 11 9
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'0b10010110101100110' 54320 99997
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 -1 999999 999998
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 -1 123455 100
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'0b11000000111001110' 98765 98766
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -1 101 10
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'0b1100000011101100' 10 98765
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'0b110101001001011' 102 54320
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -1 123455 3000
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -1 54320 999
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 -1 20002 998
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'0b10000100110101' 5002 12000
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 -1 789012 98766
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'0b11111010000' 999 3000
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -1 100000 99999
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -1 1000000 73
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 -1 10001 998
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 -1 20001 19998
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'0b1110101001100' 5001 10000
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'0b100101' 1 73
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -1 1003 1000
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 -1 100006 100003
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'0b10111011111' 7 2999
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'0b11111010000001' 12001 20001
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'0b1111011011111101' 3002 123456
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'0b100111000011100' 19996 19996
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'0b1111100100000101111' 19997 1000001
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'0b1001110111001' 98 10000
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -1 100003 54320
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'0b1100001101010010' 2 100003
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 -1 103 10
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 -1 789012 98
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'0b10110011101100' 2998 20001
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'0b11000001101' 99 2999
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 -1 98765 3001
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 -1 1001 10
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 -1 998 997
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'0b100111110011' 93 5001
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 -1 20001 4999
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 -1 54322 2998
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'0b1000010' 66 66
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'0b11000011010011110' 99998 99999
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'0b10100100000100' 1000 20000
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'0b1100100100101100' 3000 100000
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -1 99998 99997
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 -1 100000 54321
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 -1 1000001 100002
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 -1 54323 54320
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -1 100 92
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 -1 9999 5001
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -1 5000 998
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -1 123455 12001
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'0b1101010000110011' 54323 54323
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'0b111000' 11 100
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'0b1111101000' 999 1000
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'0b1111101000' 999 1001
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -1 99998 54320
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -1 54320 3000
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'0b11110001001000000' 123455 123456
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 -1 5000 2
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'0b1100001101010000' 1 99998
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -1 123456 123455
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'0b10011100010000' 10000 10000
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'0b1100000010100111100' 100 789012
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -1 98766 1
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 -1 10002 10000
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -1 98765 10000
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 -1 99998 9999
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -1 789012 10000
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'0b11110001001000000' 123455 123457
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'0b11101010011000' 10000 20001
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 -1 100 1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -1 789012 789011
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'0b11101010011000' 10001 20000
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 -1 789011 100000
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'0b10011100010011' 10003 10003
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'0b1100000011100111' 1 98765
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 -1 123455 100003
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'0b11110001000111111' 123455 123455
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'0b1101111011000101010' 123456 789011
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'0b11011010011000101010' 789011 1000000
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 -1 123456 1000
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 -1 20000 9999
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -1 99999 54321
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -1 98765 98764
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'0b1101100100001011010' 99999 789012
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'0b1100001110001111010' 12000 789012
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'0b11000000111001100' 98764 98765
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'0b11110001000111110' 123454 123455
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 -1 123456 54321
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'0b11000010000111000' 98765 100003
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 -1 123457 98766
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 -1 98764 10000
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'0b11000000111001010' 98762 98763
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'0b1100010101000110' 1000 100003
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'0b1100000100011001' 100 98766
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'0b1100001100010010010' 10002 789011
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'0b11011001000000101' 98763 123455
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -1 123458 98767
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'0b11011001000000110' 98764 123456
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'0b11101010011001' 10002 20000
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -1 123458 1
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'0b11000000111001011' 98763 98763
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'0b11000000111001100' 98764 98764
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -1 3000 99
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 -1 10001 2
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'0b1101100100001011010' 100000 789011
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'0b1100001110001111001' 11999 789011
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'0b1111001100010100' 1000 123456
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 -1 99999 98765
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'0b11110001001000001' 123457 123457
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'0b11011010011000101001' 789011 999999
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -1 98766 5000
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -1 98764 9999
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'0b1101100100001011001' 99999 789011
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'0b1100001011011100' 1000 98767
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -1 98764 20000
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -1 4999 1
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'0b1111000100100000' 2 123455
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 -1 123456 99998
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'0b1001000100101000' 20000 54320
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -1 10001 9999
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -1 789011 12000
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'0b10011101000011' 100 20002
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'0b1100001110001111010' 12001 789012
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'0b1111101001' 1001 1001
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -1 20001 19999
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'0b1110101001100000' 20001 100000
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -1 21 6
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'0b11000000111001111' 98767 98767
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'0b1101100100001011010' 99999 789013
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'0b10011100010010' 10002 10002
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'0b1101101011000010' 12001 100003
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'0b1001110001001' 5001 5001
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -1 10001 10000
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'0b1110101001100001' 20002 100000
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -1 99999 1000
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 -1 98765 10002
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'0b10001001001001000000' 123456 999999
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'0b11000011010100' 4999 20002
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -1 1001 100
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'0b1111101010' 1001 1002
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'0b1100001110001111010' 12000 789011
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 -1 5001 5000
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'0b110101001001011' 101 54321
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -1 98764 10002
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 -1 98765 1000
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'0b111110110100010' 10002 54321
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'0b111110110100000' 10000 54321
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -1 123456 20000
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'0b1110011111110110' 20001 98764
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 -1 789013 54320
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -1 19999 5001
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 -1 12000 68
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 -1 98766 5
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'0b1111101010' 1002 1003
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'0b11011010001110000' 99999 123457
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'0b10000010010101010' 10003 123456
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'0b1101010001110000' 10002 98766
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -1 98764 1001
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 -1 5001 99
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -1 98763 98762
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'0b10011100010000' 9999 10000
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'0b1010101111101' 1000 10002
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 -1 123454 98765
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'0b1101011011011010' 10000 100003
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -1 98764 100
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -1 12000 1001
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'0b1100001011011010' 1002 98763
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'0b10011100010010' 10001 10002
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -1 12001 68
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -1 789013 54319
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -1 123458 99
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'0b11000011010010' 4998 19999
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'0b110101000011011' 5 54321
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'0b1101100010111110000' 98765 789012
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'0b11000010000110100' 98763 99998
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'0b11000010000110101' 98764 99998
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -1 99998 1002
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'0b1111001100010100' 1001 123456
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -1 999999 54321
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 -1 789013 789011
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -1 6 2
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -1 123455 54321
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 -1 54320 1000
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'0b111110110100010' 10003 54321
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -1 20000 3000
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -1 98762 3000
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -1 54319 3000
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'0b10000010010101000' 10000 123455
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'0b1111101010' 1002 1002
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'0b1010101111011' 999 9999
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 -1 98767 98763
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'0b1100000011101000' 5 98763
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -1 99 98
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'0b1100101010101011' 5002 98764
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'0b10011100010001' 10000 10002
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -1 98764 10001
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'0b100111000100010' 20002 20002
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 -1 10003 5001
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 -1 123454 98764
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -1 10003 10002
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 -1 98766 99
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -1 10002 1000
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'0b111110110100000' 10000 54320
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 -1 1002 1
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'0b11000000111001010' 98762 98762
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -1 10002 5000
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'0b11110001000111110' 123454 123454
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 -1 98766 54320
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -1 5000 99
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'0b10010101011111110' 54320 98765
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -1 10003 5002
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -1 98766 10000
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'0b1110101001100001' 19999 100003
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'0b11000000101000010010' 789010 789010
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -1 98765 5000
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -1 20002 10002
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'0b111110110' 1 1002
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'0b10011101000100' 101 20002
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'0b1100000011100110' 1 98763
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'0b10011101000010' 100 19999
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -1 789013 54318
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -1 98763 99
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 -1 98762 10001
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 -1 5002 99
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -1 54321 5000
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'0b1100000100000111' 68 98762
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'0b1100000010100111011' 100 789010
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'0b11011001000000100' 98762 123455
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'0b1100000100011000' 100 98765
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'0b1111101011' 1003 1003
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'0b1101010000101110' 54318 54318
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'0b1100110100010100' 5001 100000
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'0b11110001001000010' 123458 123458
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 -1 789014 100000
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 -1 5003 5002
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -1 789012 9999
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'0b1100000100001010' 68 98769
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -1 68 67
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'0b1100001100010010010' 9999 789012
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'0b10000100110100' 5001 12000
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'0b111110110100001' 10001 54321
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -1 20001 3000
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 -1 123457 123456
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'0b1100010101000011' 999 99999
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'0b10101011111000' 10000 11999
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'0b1000011' 67 67
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'0b100' 1 6
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -1 98762 9999
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'0b100111000101' 1 5001
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'0b1000000110001000' 12000 54320
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'0b1100001100010010010' 10001 789011
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'0b100' 2 5
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'0b10010101011111111' 54322 98764
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'0b1100110100010100' 5001 99999
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'0b1111101011100100' 5001 123456
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 -1 1000000 67
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'0b1100110100010101' 5002 100000
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'0b1100101100100' 1002 11999
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'0b1101100001011000' 12000 98767
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -1 123455 123454
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'0b111100' 21 99
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'0b11000010000110110' 98761 100003
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -1 1000 67
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 -1 99998 101
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -1 54322 2
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 -1 1000 999
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'0b100111000110' 2 5003
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 -1 20001 10002
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -1 123457 5
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'0b111111000' 5 1003
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -1 21 7
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -1 100003 54321
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'0b1101010001101100' 9999 98762
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 -1 789012 1
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'0b10000000101100111001' 54321 1000001
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'0b11000000111010001' 98769 98769
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -1 98 1
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -1 99999 5
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'0b11110100001001000010' 1000001 1000002
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'0b1100110100010110' 5003 100000
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 -1 54318 10002
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'0b1100000010100111010' 100 789009
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -1 123455 5000
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'0b10011100010010' 10001 10004
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'0b1110011111111001' 20001 98769
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -1 123456 101
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'0b1101011011011001' 10004 99998
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'0b1101010001101101' 9999 98763
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -1 20002 1
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'0b111110110100000' 9999 54320
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'0b10011100010001' 9999 10003
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -1 12002 68
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 -1 123454 100003
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'0b1101011011011010' 10003 100001
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'0b1000100110' 100 1001
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'0b1101010000110000' 54318 54321
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'0b10011101000010' 100 20000
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -1 20002 20001
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -1 123454 11999
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -1 123456 3000
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 -1 100003 3000
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'0b1111101100' 1003 1004
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -1 100004 99998
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'0b1111101001' 1000 1002
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'0b10011100010010' 1 20002
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'0b1100010101000010' 1000 99996
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -1 100003 100002
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'0b1010100' 68 101
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -1 1002 2
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'0b10011100010000' 9998 10003
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 -1 789009 98767
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -1 9998 6
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'0b1100000010100101010' 68 789009
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'0b10101011111000' 10001 11999
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'0b10111011100000' 12000 12001
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'0b11110100001001000010' 1000002 1000002
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -1 1000001 789013
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -1 123458 123456
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -1 54321 20001
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'0b10010110101101000' 54322 99998
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'0b10100100000100' 998 20002
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -1 789011 54319
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'0b11' 2 4
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'0b10011100011100' 22 20002
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'0b11011001000000110' 98762 123457
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -1 123454 12000
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -1 98769 10001
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 -1 999999 4999
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -1 54321 20000
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'0b11110001001000000' 123456 123457
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -1 100004 20001
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'0b11000011010011110' 99996 99999
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 -1 20000 10001
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -1 100001 10004
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -1 789013 20000
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'0b10010101100000000' 54323 98764
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'0b11110001001000000' 123455 123458
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -1 123457 54321
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'0b10000010010101000' 10001 123456
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -1 98765 12000
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 -1 54323 5
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -1 123458 123455
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -1 100002 9999
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'0b11000011010011110' 99996 100001
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'0b1111010000101010000' 98 999999
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -1 789011 101
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'0b11000011010100010' 100000 100004
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 -1 10001 98
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'0b1101010000101111' 54319 54319
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'0b10010110101101000' 54321 99999
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -1 100003 10002
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 -1 10003 67
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'0b1100101100010' 998 11999
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'0b1001110111010' 102 9998
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'0b110101000011000' 1 54320
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -1 98766 98761
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 -1 100005 1004
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'0b10101101100111000' 54321 123455
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 -1 98763 10001
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'0b10011100010100' 10004 10004
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 -1 98766 10004
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 -1 123457 101
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -1 789013 20001
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'0b110110000001110' 1003 54320
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'0b11111010010' 1003 3001
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'0b1100000111011001100' 4999 789010
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'0b1100001101010010' 1 100003
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 -1 98767 98766
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 -1 9998 999
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 -1 789010 1000
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 -1 100003 2999
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'0b110101000011001' 2 54320
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'0b10110011101100' 3000 20001
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'0b1101011011011000' 10001 99999
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -1 10002 66
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'0b10011101000010' 101 20000
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -1 98765 1003
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'0b1101100010111110010' 98766 789013
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'0b1001110000111' 4999 4999
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 -1 123457 100001
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 -1 54319 101
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'0b10010101011111111' 54323 98763
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 -1 21 5
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 -1 123454 54321
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'0b10010110101101000' 54322 99997
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 -1 789011 1001
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 -1 99999 20002
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 -1 5003 5001
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 -1 789015 123455
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -1 10003 2
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'0b1001110001010' 5002 5002
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -1 789012 11999
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 -1 99996 22
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'0b11000000111001100' 98763 98764
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'0b1100110111100100000' 54319 789009
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -1 1002 1000
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'0b111110111' 7 999
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'0b1111000101010010' 101 123456
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 -1 11999 1002
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 -1 12000 9998
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 -1 100 4
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'0b1110011111110110' 20002 98762
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'0b1100001011011100' 1004 98764
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 -1 1000002 10003
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -1 54317 54316
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 -1 100004 4998
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'0b1100000011110001' 21 98765
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'0b10011100010000' 9997 10003
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'0b1100001011011000' 1000 98761
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'0b1001110001000' 5000 5001
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'0b1111010000101000010' 67 1000000
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'0b1100000011110010' 24 98764
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'0b10000110010001101110' 99996 1000000
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'0b10101101100111010' 54322 123457
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 -1 999999 789012
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'0b1100100100101110' 3000 100003
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 -1 9999 9998
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 -1 98763 5001
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'0b10010110101101000' 54319 100001
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -1 789013 5001
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'0b1100001101001110' 1 99996
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 -1 54320 4998
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 -1 99999 102
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 -1 5002 1000
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'0b111' 7 7
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'0b1011110100011' 102 12000
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'0b1111010000101010001' 98 1000000
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -1 99998 10003
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -1 99998 54319
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -1 100004 1004
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 -1 100001 12000
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'0b1100000011101000' 1 98766
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 -1 20002 5
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 -1 123455 100004
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -1 98770 10001
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'0b1000100110' 99 1000
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 -1 123457 20002
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'0b10100100000100' 999 20002
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'0b100111000100000' 19999 20001
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'0b11011010001110000' 99998 123457
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'0b1100000100010111' 98 98764
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 -1 98765 4998
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 -1 123457 98770
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'0b110110000001011' 1000 54318
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'0b111110' 22 101
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 -1 123458 10003
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'0b10000000101100111000' 54320 1000000
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'0b11000011010100100' 100003 100004
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'0b111110110011111' 10003 54315
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'0b110101001001010' 100 54319
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'0b1111010000101000001' 67 999999
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'0b1111010000101000000' 67 999998
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 -1 98765 10004
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 -1 99999 5001
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'0b10111011100010' 12002 12002
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 -1 99995 1003
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 -1 54320 20001
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 -1 10004 5001
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'0b1111000101010010' 98 123457
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 -1 7 6
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -1 54317 2
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 -1 123456 9997
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'0b1100001100010010000' 9998 789010
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'0b10000110010001110000' 99999 1000001
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 -1 99998 20001
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 -1 789009 123458
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'0b1100001' 97 97
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 -1 1000002 98766
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'0b11000011010010' 4997 19999
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'0b10111011011111' 11998 12000
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'0b1111001100010100' 1000 123457
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'0b1100010110000011010' 19999 789012
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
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
