source ./solution.sh

check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(largest_divisor "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: largest_divisor %s: got %q, expected %q\n' "$c" "$n" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 3 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 7 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 10 5
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 100 50
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 49 7
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 2 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 27 9
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 101 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 235 47
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 500 250
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 999 333
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 1000 500
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 36 18
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 72 36
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 81 27
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 499 1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 234 117
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 73 1
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 998 499
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 35 7
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 22 11
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 23 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 1001 143
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 74 37
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 236 118
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 82 41
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 75 25
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 99 33
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 76 38
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 77 11
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 24 12
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 28 14
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 80 40
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 238 119
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 29 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 237 79
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 56 28
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 57 19
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 997 1
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 30 15
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 4 2
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 102 51
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 37 1
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 233 1
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 103 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 78 39
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 55 11
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 5 1
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 58 29
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 21 7
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 83 1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 25 5
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 1003 59
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 996 498
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 11 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 501 167
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 34 17
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 232 116
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 995 199
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 231 77
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 33 11
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 79 1
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 502 251
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 1004 502
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 54 27
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 1005 335
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 1002 501
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 20 10
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 230 115
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 98 49
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 32 16
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 31 1
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 53 1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 65 13
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 59 1
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 38 19
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 52 26
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 19 1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 97 1
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 64 32
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 12 6
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 51 17
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 1006 503
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 39 13
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 40 20
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 60 30
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 61 1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 6 3
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 96 48
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 63 21
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 26 13
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 104 52
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 239 1
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 41 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 88 44
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 42 21
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 84 42
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 503 1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 43 1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 62 31
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 18 9
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 127 1
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 1321 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 500027 45457
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 732312 366156
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 1234567 9721
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 732313 23623
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 126 63
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 500028 250014
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 1322 661
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 732314 366157
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1234568 617284
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 1320 660
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 500029 1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 95 19
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 500030 250015
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 732311 1
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 1323 441
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 1234569 411523
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 1234566 617283
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 500031 166677
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 50 25
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 732315 244105
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 1234570 617285
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 732310 366155
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 128 64
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 732309 244103
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 1324 662
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 500026 250013
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 71 1
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 732316 366158
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 131 1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 125 25
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 500025 166675
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 70 35
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 48 24
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 47 1
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 46 23
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 994 497
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 69 23
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 124 62
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 1234572 617286
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 1325 265
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 500024 250012
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 132 66
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 1234571 94967
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 1319 1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 94 47
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 993 331
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 130 65
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 992 496
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 129 43
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 1318 659
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 732317 38543
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 732318 366159
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 990 495
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 44 22
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 989 43
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 732308 366154
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 732306 366153
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 732307 15581
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 732305 146461
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 732304 366152
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 1234565 246913
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 732303 244101
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 8 4
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 732302 366151
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 92 46
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 93 31
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
