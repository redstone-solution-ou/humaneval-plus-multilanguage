source ./solution.sh

# check CASE EXPECTED N
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(solve "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'1' 1000
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'110' 150
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'1100' 147
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'1001' 333
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'10010' 963
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'1' 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'1' 10
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'10' 101
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'100' 1111
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'101' 5000
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'100100' 9999
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'10010' 819
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'110' 15
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'1100' 75
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'1010' 820
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'10001' 818
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'111' 16
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'101' 1112
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'1000' 17
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'100011' 9998
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'100010' 9997
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'1011' 821
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'10' 2
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'11' 1110
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'110' 1113
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'1011' 74
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'10' 11
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'101' 14
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'1' 10000
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'1' 100
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'1010' 73
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'1001' 27
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'1000' 35
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'10000' 817
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'111' 1114
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'100001' 9996
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'1000' 1115
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'11' 12
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'1001' 18
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'1111' 816
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'100' 13
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'1001' 36
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'1010' 28
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'1011' 1109
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'1111' 96
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'10000' 97
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'110' 5001
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'1101' 76
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'1001' 1116
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'1001' 9
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'1110' 815
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'1100' 822
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'1000' 26
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'1101' 814
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'1001' 72
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'11111' 4999
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'1110' 95
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'1000' 8
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'11' 102
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'111' 25
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'11' 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'100000' 9995
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'1001' 1107
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'110' 33
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'1010' 19
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'100' 4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'1010' 1117
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'10' 20
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'1011' 1118
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'101' 5
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'110' 24
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'1101' 94
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'101' 23
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'111' 34
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'1110' 77
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'1011' 812
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'11110' 4998
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'110' 6
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'1100' 84
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'11101' 4997
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'1100' 813
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'1011' 29
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'100' 103
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'10001' 98
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'1111' 78
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'1010' 37
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'1011' 83
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'1100' 93
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'11' 21
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'1010' 1108
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'1100' 1119
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'100' 31
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'100' 1120
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'11111' 9994
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'1101' 85
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'10000' 79
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'111' 7
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'11' 30
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'1000' 71
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'11110' 9993
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'101' 32
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'111' 52
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'1001' 90
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'1010' 91
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'100000' 8888
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'11100' 7777
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'11000' 6666
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'10100' 5555
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'10000' 4444
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'1100' 3333
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'1000' 2222
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'10' 1010
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'11011' 7776
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'100001' 8889
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'1011' 3332
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'11001' 6667
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'11010' 6668
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'1001' 2223
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'1010' 2224
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'100' 22
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'11110' 7779
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'1010' 3331
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'11101' 7778
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'10011' 5554
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'10111' 6665
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'11011' 6669
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'111' 2221
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'11111' 8887
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'10010' 5553
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'1111' 4443
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'10110' 7780
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'1100' 57
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'10101' 5556
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'10110' 6664
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'1011' 56
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'10110' 5557
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'10001' 5552
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'1101' 3334
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'10011' 6670
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'10001' 4445
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'1110' 2219
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'1011' 2225
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'110' 60
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'10000' 5551
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'11110' 8886
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'1010' 1009
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'110' 2220
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'11' 1011
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'1001' 3330
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'1010' 55
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'1101' 2218
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'1111' 5550
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'1101' 58
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'100' 1012
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'10001' 3329
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'1110' 59
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'11010' 7775
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'10100' 6671
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'10101' 6672
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'1101' 2227
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'11101' 8885
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'111' 70
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'1000' 1007
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'1001' 54
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'1001' 1008
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'1110' 2228
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'1100' 2226
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'10101' 5547
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'1110' 4442
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'111' 2230
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'1000' 2231
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'101' 1013
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'10110' 5548
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'11000' 7782
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'1000' 44
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'11001' 7783
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'10000' 3328
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'1001' 2232
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'1010' 2233
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'10110' 6673
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'1000' 53
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'10111' 5549
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'1011' 2234
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'1111' 69
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'10101' 6663
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'11001' 7774
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'11000' 7773
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'10111' 7772
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'1110' 3335
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'10110' 7771
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'11100' 8884
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'110' 1014
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'1111' 3336
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'10000' 3337
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'1101' 4441
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'11011' 8883
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'10111' 5558
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'1111' 3327
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'1011' 65
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'1100' 66
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'1001' 63
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'10101' 7770
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'11000' 5559
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'10000' 5560
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'11101' 7769
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'10001' 5561
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'11001' 8890
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'10001' 3338
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'11010' 8882
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'11010' 8891
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'11100' 7768
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'1000' 62
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'10010' 5562
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'11001' 8881
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'1010' 64
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'11011' 7767
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
echo OK
