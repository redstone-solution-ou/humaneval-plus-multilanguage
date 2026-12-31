source ./solution.sh

# check CASE DESCRIPTION TOTAL EXPECTED
check() {
  local c=$1; shift
  local s=$1 n=$2 expected=$3 actual status
  actual=$(fruit_distribution "$s" "$n")
  status=$?
  if [[ $status -ne 0 || "$actual" != "$expected" ]]; then
    printf 'case %s: fruit_distribution %q %s: got %q (exit status %s), expected %q\n' \
      "$c" "$s" "$n" "$actual" "$status" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'5 apples and 6 oranges' 19 8
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'5 apples and 6 oranges' 21 10
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'0 apples and 1 oranges' 3 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'1 apples and 0 oranges' 3 2
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'2 apples and 3 oranges' 100 95
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'2 apples and 3 oranges' 5 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'1 apples and 100 oranges' 120 19
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'10 apples and 20 oranges' 50 20
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'3 apples and 4 oranges' 9 2
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'7 apples and 8 oranges' 30 15
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'2 apples and 0 oranges' 5 3
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'0 apples and 0 oranges' 10 10
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'0 apples and 1 oranges' 1 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'10 apples and 0 oranges' 15 5
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'3 apples and 5 oranges' 12 4
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'5 apples and 5 oranges' 12 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'8 apples and 2 oranges' 15 5
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'2 apples and 0 oranges' 12 10
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'2 apples and 0 oranges' 30 28
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'0 apples and 0 oranges' 9 9
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'0 apples and 1 oranges' 50 49
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'0 apples and 1 oranges' 15 14
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'0 apples and 1 oranges' 14 13
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'0 apples and 0 oranges' 30 30
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'0 apples and 1 oranges' 10 9
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'0 apples and 1 oranges' 12 11
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'10 apples and 20 oranges' 30 0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'2 apples and 0 oranges' 13 11
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'3 apples and 4 oranges' 30 23
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'8 apples and 2 oranges' 10 0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'0 apples and 1 oranges' 2 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'10 apples and 20 oranges' 51 21
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'3 apples and 5 oranges' 10 2
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'5 apples and 5 oranges' 15 5
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'0 apples and 1 oranges' 9 8
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'0 apples and 1 oranges' 8 7
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'0 apples and 1 oranges' 13 12
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'0 apples and 0 oranges' 1 1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'7 apples and 8 oranges' 15 0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'3 apples and 5 oranges' 51 43
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'3 apples and 4 oranges' 8 1
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'3 apples and 5 oranges' 13 5
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'0 apples and 1 oranges' 51 50
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'2 apples and 0 oranges' 11 9
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'10 apples and 0 oranges' 30 20
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'2 apples and 0 oranges' 14 12
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'0 apples and 0 oranges' 29 29
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'10 apples and 20 oranges' 52 22
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'0 apples and 1 oranges' 4 3
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'2 apples and 0 oranges' 50 48
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'2 apples and 0 oranges' 51 49
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'0 apples and 1 oranges' 11 10
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'5 apples and 5 oranges' 11 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'2 apples and 0 oranges' 52 50
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'3 apples and 4 oranges' 12 5
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'3 apples and 4 oranges' 10 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'10 apples and 0 oranges' 29 19
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'2 apples and 0 oranges' 3 1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'2 apples and 0 oranges' 6 4
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'3 apples and 5 oranges' 9 1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'2 apples and 0 oranges' 29 27
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'2 apples and 0 oranges' 8 6
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'0 apples and 0 oranges' 12 12
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'2 apples and 0 oranges' 10 8
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'3 apples and 5 oranges' 14 6
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'2 apples and 0 oranges' 9 7
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'5 apples and 5 oranges' 13 3
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'0 apples and 0 oranges' 15 15
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'3 apples and 4 oranges' 13 6
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'0 apples and 0 oranges' 14 14
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'0 apples and 0 oranges' 0 0
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'3 apples and 4 oranges' 50 43
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'2 apples and 0 oranges' 15 13
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'10 apples and 5 oranges' 20 5
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'3 apples and 7 oranges' 15 5
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'15 apples and 8 oranges' 30 7
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'24 apples and 18 oranges' 50 8
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'50 apples and 50 oranges' 100 0
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'100 apples and 100 oranges' 200 0
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'1 apples and 99 oranges' 105 5
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'99 apples and 1 oranges' 105 5
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'20 apples and 0 oranges' 25 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'1 apples and 99 oranges' 100 0
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'99 apples and 1 oranges' 104 4
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'20 apples and 0 oranges' 199 179
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'50 apples and 50 oranges' 199 99
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'1 apples and 99 oranges' 199 99
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'50 apples and 50 oranges' 200 100
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'20 apples and 0 oranges' 198 178
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'24 apples and 18 oranges' 105 63
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'24 apples and 18 oranges' 100 58
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'99 apples and 1 oranges' 106 6
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'3 apples and 7 oranges' 20 10
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'3 apples and 7 oranges' 25 15
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'1 apples and 99 oranges' 104 4
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'97 apples and 1 oranges' 198 100
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'97 apples and 1 oranges' 105 7
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'20 apples and 0 oranges' 26 6
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'3 apples and 7 oranges' 198 188
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'50 apples and 50 oranges' 105 5
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'20 apples and 0 oranges' 197 177
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'50 apples and 50 oranges' 106 6
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'50 apples and 50 oranges' 104 4
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'15 apples and 8 oranges' 198 175
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'0 apples and 0 oranges' 11 11
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'24 apples and 18 oranges' 106 64
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'1 apples and 99 oranges' 103 3
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'99 apples and 1 oranges' 103 3
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'1 apples and 99 oranges' 197 97
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'99 apples and 1 oranges' 198 98
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'97 apples and 1 oranges' 200 102
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'50 apples and 50 oranges' 103 3
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'0 apples and 0 oranges' 199 199
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'15 apples and 8 oranges' 26 3
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'24 apples and 18 oranges' 49 7
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'15 apples and 8 oranges' 106 83
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'20 apples and 0 oranges' 99 79
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'99 apples and 1 oranges' 197 97
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'3 apples and 7 oranges' 21 11
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'3 apples and 7 oranges' 103 93
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'3 apples and 7 oranges' 101 91
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'24 apples and 18 oranges' 51 9
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'100 apples and 100 oranges' 201 1
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'20 apples and 0 oranges' 50 30
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'99 apples and 1 oranges' 199 99
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'20 apples and 0 oranges' 200 180
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'0 apples and 0 oranges' 106 106
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'97 apples and 1 oranges' 199 101
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'3 apples and 7 oranges' 16 6
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'20 apples and 0 oranges' 27 7
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'50 apples and 50 oranges' 101 1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'97 apples and 1 oranges' 100 2
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'1 apples and 99 oranges' 106 6
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'0 apples and 0 oranges' 197 197
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'20 apples and 0 oranges' 107 87
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'10 apples and 5 oranges' 21 6
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'1 apples and 99 oranges' 196 96
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'24 apples and 18 oranges' 104 62
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'99 apples and 1 oranges' 102 2
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'20 apples and 0 oranges' 30 10
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'1 apples and 99 oranges' 101 1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'97 apples and 1 oranges' 107 9
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'50 apples and 50 oranges' 102 2
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'24 apples and 18 oranges' 99 57
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'15 apples and 8 oranges' 197 174
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'97 apples and 1 oranges' 201 103
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'15 apples and 8 oranges' 105 82
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'15 apples and 8 oranges' 100 77
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'15 apples and 8 oranges' 28 5
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'0 apples and 0 oranges' 198 198
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'0 apples and 0 oranges' 50 50
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'24 apples and 118 oranges' 198 56
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'97 apples and 1 oranges' 103 5
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'10 apples and 5 oranges' 51 36
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'20 apples and 0 oranges' 104 84
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'24 apples and 118 oranges' 199 57
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'20 apples and 0 oranges' 31 11
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'15 apples and 8 oranges' 107 84
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'10 apples and 5 oranges' 30 15
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'3 apples and 7 oranges' 106 96
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'20 apples and 0 oranges' 106 86
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'24 apples and 18 oranges' 48 6
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'20 apples and 0 oranges' 48 28
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'1 apples and 99 oranges' 107 7
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'20 apples and 0 oranges' 101 81
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'0 apples and 0 oranges' 200 200
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'15 apples and 8 oranges' 49 26
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'1 apples and 99 oranges' 198 98
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'50 apples and 50 oranges' 197 97
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'10 apples and 5 oranges' 199 184
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'3 apples and 7 oranges' 197 187
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'20 apples and 0 oranges' 196 176
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'3 apples and 7 oranges' 12 2
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'3 apples and 7 oranges' 26 16
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'0 apples and 0 oranges' 25 25
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'3 apples and 7 oranges' 10 0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'15 apples and 8 oranges' 199 176
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'99 apples and 1 oranges' 101 1
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'10 apples and 5 oranges' 15 0
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'15 apples and 8 oranges' 196 173
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'3 apples and 7 oranges' 22 12
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'97 apples and 1 oranges' 104 6
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'24 apples and 118 oranges' 196 54
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'1 apples and 99 oranges' 102 2
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'97 apples and 1 oranges' 196 98
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'24 apples and 18 oranges' 98 56
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'20 apples and 0 oranges' 105 85
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'20 apples and 0 oranges' 102 82
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'99 apples and 1 oranges' 200 100
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'24 apples and 11 oranges' 49 14
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'97 apples and 1 oranges' 197 99
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'24 apples and 118 oranges' 197 55
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'20 apples and 0 oranges' 28 8
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'0 apples and 0 oranges' 49 49
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'0 apples and 0 oranges' 99 99
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'20 apples and 0 oranges' 201 181
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'3 apples and 7 oranges' 105 95
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'10 apples and 5 oranges' 28 13
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'3 apples and 7 oranges' 27 17
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'3 apples and 7 oranges' 28 18
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'15 apples and 8 oranges' 104 81
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'24 apples and 18 oranges' 199 157
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'15 apples and 8 oranges' 48 25
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'0 apples and 0 oranges' 20 20
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'24 apples and 18 oranges' 196 154
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'24 apples and 18 oranges' 195 153
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'24 apples and 18 oranges' 103 61
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'15 apples and 8 oranges' 99 76
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'3 apples and 7 oranges' 104 94
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'10 apples and 5 oranges' 27 12
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'24 apples and 18 oranges' 97 55
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'99 apples and 1 oranges' 196 96
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'10 apples and 5 oranges' 101 86
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'15 apples and 8 oranges' 103 80
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'24 apples and 11 oranges' 107 72
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'15 apples and 8 oranges' 108 85
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'50 apples and 50 oranges' 201 101
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'10 apples and 5 oranges' 29 14
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'0 apples and 0 oranges' 105 105
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'0 apples and 0 oranges' 104 104
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'10 apples and 5 oranges' 105 90
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'3 apples and 7 oranges' 17 7
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'3 apples and 7 oranges' 14 4
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'10 apples and 5 oranges' 104 89
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'3 apples and 7 oranges' 29 19
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'1 apples and 9 oranges' 105 95
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'15 apples and 8 oranges' 31 8
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'1 apples and 9 oranges' 31 21
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'0 apples and 0 oranges' 100 100
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'3 apples and 7 oranges' 99 89
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'15 apples and 8 oranges' 32 9
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'1 apples and 9 oranges' 104 94
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'1 apples and 9 oranges' 28 18
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'1 apples and 9 oranges' 49 39
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'10 apples and 5 oranges' 106 91
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'3 apples and 7 oranges' 31 21
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'0 apples and 0 oranges' 31 31
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'1 apples and 9 oranges' 29 19
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'0 apples and 0 oranges' 28 28
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'10 apples and 5 oranges' 19 4
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'1 apples and 9 oranges' 50 40
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'99 apples and 1 oranges' 201 101
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'10 apples and 5 oranges' 22 7
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'3 apples and 7 oranges' 18 8
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'1 apples and 9 oranges' 27 17
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'20 apples and 0 oranges' 100 80
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'0 apples and 0 oranges' 17 17
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'0 apples and 0 oranges' 101 101
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'1 apples and 9 oranges' 14 4
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'1 apples and 9 oranges' 11 1
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'0 apples and 0 oranges' 22 22
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'1 apples and 9 oranges' 101 91
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'91 apples and 9 oranges' 105 5
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'10 apples and 5 oranges' 25 10
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'0 apples and 0 oranges' 16 16
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'1 apples and 9 oranges' 103 93
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'3 apples and 7 oranges' 19 9
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'03 apples and 7 oranges' 19 9
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'1 apples and 9 oranges' 20 10
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'10 apples and 5 oranges' 31 16
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'10 apples and 5 oranges' 16 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'3 apples and 7 oranges' 30 20
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'0 apples and 0 oranges' 18 18
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'1 apples and 9 oranges' 26 16
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'0 apples and 0 oranges' 103 103
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'1 apples and 9 oranges' 21 11
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'0 apples and 018 oranges' 103 85
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'50 apples and 50 oranges' 202 102
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'10 apples and 5 oranges' 48 33
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'1 apples and 9 oranges' 10 0
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'1 apples and 9 oranges' 22 12
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'10 apples and 5 oranges' 50 35
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'0 apples and 018 oranges' 105 87
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'0 apples and 0 oranges' 107 107
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'0 apples and 018 oranges' 201 183
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'1 apples and 9 oranges' 19 9
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'15 apples and 8 oranges' 27 4
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'1 apples and 9 oranges' 25 15
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'10 apples and 5 oranges' 18 3
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'03 apples and 7 oranges' 21 11
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'10 apples and 5 oranges' 202 187
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'0 apples and 0 oranges' 13 13
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'1 apples and 9 oranges' 15 5
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'0 apples and 0 oranges' 21 21
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'20 apples and 0 oranges' 29 9
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'0 apples and 018 oranges' 200 182
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'0 apples and 018 oranges' 49 31
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'1 apples and 9 oranges' 201 191
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'0 apples and 0 oranges' 102 102
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'0 apples and 018 oranges' 99 81
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'91 apples and 9 oranges' 103 3
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'0 apples and 018 oranges' 100 82
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'99 apples and 1 oranges' 107 7
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'03 apples and 7 oranges' 20 10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'1 apples and 9 oranges' 32 22
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'0 apples and 018 oranges' 106 88
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'1 apples and 9 oranges' 13 3
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'3 apples and 7 oranges' 107 97
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'15 apples and 8 oranges' 29 6
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'0 apples and 0 oranges' 48 48
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'10 apples and 5 oranges' 99 84
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'03 apples and 7 oranges' 100 90
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'99 apples and 1 oranges' 108 8
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'10 apples and 5 oranges' 26 11
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'91 apples and 9 oranges' 106 6
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'3 apples and 7 oranges' 202 192
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'03 apples and 7 oranges' 51 41
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'0 apples and 018 oranges' 104 86
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'03 apples and 7 oranges' 18 8
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'50 apples and 50 oranges' 107 7
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'10 apples and 5 oranges' 200 185
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'1 apples and 9 oranges' 12 2
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'0 apples and 0 oranges' 19 19
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'1 apples and 9 oranges' 200 190
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'1 apples and 9 oranges' 18 8
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'03 apples and 7 oranges' 99 89
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'1 apples and 9 oranges' 100 90
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'1 apples and 9 oranges' 48 38
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'10 apples and 5 oranges' 100 85
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'91 apples and 9 oranges' 100 0
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'03 apples and 7 oranges' 98 88
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'3 apples and 78 oranges' 202 121
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'03 apples and 7 oranges' 28 18
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'03 apples and 7 oranges' 52 42
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'10 apples and 5 oranges' 49 34
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'03 apples and 7 oranges' 97 87
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'3 apples and 7 oranges' 51 41
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'99 apples and 1 oranges' 202 102
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'0 apples and 0 oranges' 52 52
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'3 apples and 78 oranges' 99 18
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'10 apples and 5 oranges' 103 88
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'15 apples and 8 oranges' 202 179
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'0 apples and 018 oranges' 20 2
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'1 apples and 9 oranges' 17 7
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'020 apples and 018 oranges' 49 11
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'1 apples and 9 oranges' 99 89
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'10 apples and 5 oranges' 52 37
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'03 apples and 7 oranges' 103 93
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'10 apples and 5 oranges' 17 2
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'3 apples and 7 oranges' 108 98
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'3 apples and 7 oranges' 49 39
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'1 apples and 9 oranges' 16 6
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'03 apples and 7 oranges' 201 191
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'1 apples and 9 oranges' 199 189
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'1 apples and 9 oranges' 30 20
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'1 apples and 9 oranges' 202 192
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'100 apples and 100 oranges' 202 2
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
hep_chunk_0006
echo OK
