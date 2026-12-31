source ./solution.sh

# check CASE X Y EXPECTED
check() {
  local c=$1
  shift
  local x=$1 y=$2 expected=$3 got
  got=$(choose_num "$x" "$y")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: choose_num %s %s: got %q, expected %q\n' "$c" "$x" "$y" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 12 15 14
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 13 12 -1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 33 12354 12354
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 5234 5233 -1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 6 29 28
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 27 10 -1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 7 7 -1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 546 546 546
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 20 30 30
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 30 30 30
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 50 60 60
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 12 14 14
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 10 12 12
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 3 5 4
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 6 20 20
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 100 200 200
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 1 2 2
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 30 35 34
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 100 6 -1
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 6 30 30
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 101 6 -1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 21 3 -1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 14 14 14
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 100 100 100
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 100 35 -1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 35 101 100
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 60 60 60
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 35 35 -1
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 5 6 6
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 2 35 34
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 60 50 -1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 28 1 -1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 35 200 200
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 200 5 -1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 60 6 -1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 20 20 20
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 30 6 -1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 28 35 34
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 200 200 200
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 20 36 36
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 1 6 6
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 30 1 -1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 21 5 -1
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 35 199 198
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 11 14 14
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 201 201 -1
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 6 5 -1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 13 10 -1
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 12 16 16
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 199 12 -1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 14 13 -1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 1 1 -1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 60 11 -1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 13 35 34
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 100 30 -1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 12 12 12
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 15 14 -1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 5 5 -1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 36 29 -1
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 12 11 -1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 100 15 -1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 27 28 28
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 200 201 200
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 11 201 200
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 10 11 10
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 100 13 -1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 15 29 28
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 200 101 -1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 3 3 -1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 101 15 -1
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 36 35 -1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 34 101 100
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 101 101 -1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 1 14 14
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 30 21 -1
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 12 3 -1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 10 4 -1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 2 2 2
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 21 20 -1
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 30 50 50
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 200 199 -1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 3 101 100
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 6 15 14
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 50 59 58
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 11 11 -1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 12 13 12
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 29 35 34
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 30 201 200
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 99 5 -1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 60 21 -1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 20 5 -1
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 6 35 34
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 6 36 36
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 100 98 -1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 5 200 200
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 31 50 50
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 60 59 -1
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 59 21 -1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 101 34 -1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 1 15 14
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 201 1 -1
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 35 50 50
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 50 3 -1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 10 35 34
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 14 30 30
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 201 200 -1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 201 199 -1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 61 60 -1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 23 27 26
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 8 10 10
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 10 17 16
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 999 998 -1
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 7 20 20
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 17 21 20
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 31 99 98
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 1000 2000 2000
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 2 20 20
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 24 27 26
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 17 24 24
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 18 31 30
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 998 998 998
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 31 1 -1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 20 21 20
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 1 7 6
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 23 100 100
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 100 23 -1
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 101 100 -1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 18 32 32
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 99 99 -1
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 101 18 -1
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 998 31 -1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 7 24 24
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 2000 21 -1
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 19 20 20
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1000 2 -1
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 2 3 2
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 8 1 -1
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 31 999 998
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 1 23 22
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 18 33 32
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 10 2 -1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 100 998 998
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 10 20 20
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 31 20 -1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 8 24 24
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 24 24 24
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 32 1 -1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 18 18 18
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 20 19 -1
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 2 100 100
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 99 31 -1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 100 1000 1000
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 1 19 18
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 31 31 -1
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 32 7 -1
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 20 27 26
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 2 31 30
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 32 6 -1
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 10 10 10
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 2 5 4
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 2000 998 -1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 24 33 32
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 17 17 -1
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 8 9 8
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 33 2000 2000
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 20 31 30
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 1 8 8
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 102 22 -1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 1000 24 -1
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 9 10 10
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 18 6 -1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 24 99 98
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 10 101 100
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 100 10 -1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 24 7 -1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 2 17 16
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 1000 22 -1
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 20 22 22
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 23 21 -1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 9 24 24
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 32 3 -1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 9 5 -1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 3 1 -1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 2000 2000 2000
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 22 32 32
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 8 7 -1
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 3 2 -1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 31 32 32
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 27 6 -1
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 7 2000 2000
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 27 101 100
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 20 7 -1
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 2 1 -1
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 17 33 32
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 10 24 24
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 33 33 -1
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 100 31 -1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 23 18 -1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 99 998 998
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 23 31 30
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 21 21 -1
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 99 32 -1
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 1000 10 -1
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 1000 1 -1
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 100 22 -1
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 23 6 -1
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 2 21 20
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 18 8 -1
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 17 32 32
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 2 28 28
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 33 32 -1
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 4 7 6
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 23 23 -1
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 2001 2000 -1
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 22 99 98
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 1000 28 -1
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 1 2001 2000
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 22 4 -1
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 8 2 -1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 11 10 -1
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 8 8 8
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 32 22 -1
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 1999 2000 2000
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 23 32 32
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 5 24 24
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 17 102 102
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 32 32 32
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 7 18 18
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 29 28 -1
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 99 10 -1
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 22 31 30
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 2 4 4
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 99 100 100
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 7 1 -1
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 6 1999 1998
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 10 25 24
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 28 28 28
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 1000 2001 2000
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 17 7 -1
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1999 28 -1
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 27 27 -1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 21 19 -1
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 998 100 -1
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 32 33 32
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 24 10 -1
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 33 24 -1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 99 6 -1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 998 32 -1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 32 34 34
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 25 20 -1
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 33 3 -1
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 998 1999 1998
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 24 28 28
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 24 1999 1998
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 31 18 -1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 22 17 -1
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 99 3 -1
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 11 5 -1
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 999 102 -1
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 4 2 -1
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 23 24 24
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 24 9 -1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 8 998 998
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 99 20 -1
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 11 9 -1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 32 11 -1
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 20 1999 1998
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 19 24 24
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 1000 6 -1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 1999 1 -1
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 19 19 -1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 29 1 -1
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 5 31 30
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 1001 18 -1
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 29 18 -1
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 8 20 20
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 4 4 4
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 2000 99 -1
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 32 18 -1
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 1 18 18
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 10 1 -1
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 6 7 6
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 6 34 34
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 26 25 -1
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 24 25 24
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 9 9 -1
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 32 1001 1000
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 28 2 -1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 9 20 20
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 4 27 26
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 1 10 10
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 2000 16 -1
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 20 32 32
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 1999 1999 -1
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 102 10 -1
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 999 18 -1
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 9 8 -1
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 5 10 10
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 9 6 -1
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 999 999 -1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 2000 101 -1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 10 29 28
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 22 8 -1
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 16 6 -1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 10 32 32
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 17 34 34
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 10 28 28
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 7 102 102
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 1001 1001 -1
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 25 33 32
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 101 20 -1
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 27 100 100
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 23 101 100
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 18 17 -1
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 10 5 -1
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 22 21 -1
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 21 998 998
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 22 22 22
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 2 16 16
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 999 24 -1
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 18 21 20
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 1000 1000 1000
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 22 10 -1
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 99 999 998
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 7 6 -1
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 99 26 -1
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 11 102 102
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 998 999 998
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 1 99 98
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 102 20 -1
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 6 1000 1000
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 17 1000 1000
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 103 7 -1
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 1999 21 -1
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 1999 997 -1
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 7 9 8
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 1003 1002 -1
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 28 998 998
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 2 1002 1002
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 19 31 30
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 32 10 -1
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 1 999 998
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 7 3 -1
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 31 16 -1
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 7 99 98
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 7 17 16
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 99 98 -1
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 100 21 -1
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 100 11 -1
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 20 25 24
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 9 99 98
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 25 100 100
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 2 32 32
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 100 101 100
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 33 2001 2000
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 98 32 -1
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 2001 2001 -1
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 6 21 20
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 24 6 -1
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 4 20 20
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 1003 1001 -1
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 100 2000 2000
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 1999 1000 -1
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 30 7 -1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 103 998 998
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 999 99 -1
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 34 25 -1
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 19 3 -1
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 1002 1003 1002
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 34 4 -1
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 17 99 98
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 23 1001 1000
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 1 3 2
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 22 23 22
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 7 2 -1
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 1999 19 -1
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 3 32 32
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 6 18 18
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 23 997 996
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 17 29 28
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 27 62 62
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 26 28 28
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 1001 7 -1
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 22 5 -1
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 997 998 998
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 29 100 100
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 22 100 100
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 22 6 -1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 62 62 62
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 34 34 34
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 32 21 -1
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 29 6 -1
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 16 3 -1
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 998 10 -1
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 1999 99 -1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 27 7 -1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 17 98 98
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 34 5 -1
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 30 99 98
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 17 30 30
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 104 7 -1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 100 62 -1
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 28 27 -1
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 100 3 -1
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 4 998 998
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 3 21 20
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 10 98 98
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 1002 1999 1998
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 98 21 -1
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 4 10 10
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 25 17 -1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 24 23 -1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 2000 2001 2000
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 1003 998 -1
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 998 997 -1
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 32 1002 1002
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 28 1001 1000
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 22 1 -1
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 24 26 26
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 27 104 104
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 103 1001 1000
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 11 12 12
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 6 8 8
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 101 32 -1
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 1000 999 -1
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 10 21 20
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 999 28 -1
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 100 99 -1
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 34 33 -1
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 5 20 20
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 20 34 34
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 33 1002 1002
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 30 3 -1
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 1000 29 -1
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 12 29 28
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 4 24 24
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 20 102 102
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 29 98 98
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 70 70 70
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 18 62 62
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 18 19 18
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 5 16 16
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 1002 1002 1002
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 11 93 92
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 18 3 -1
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 98 7 -1
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 29 29 -1
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 16 17 16
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 34 2 -1
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 9 93 92
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 30 103 102
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 1001 70 -1
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 23 1999 1998
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 1001 998 -1
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 26 99 98
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 21 18 -1
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 998 8 -1
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 21 22 22
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 23 1 -1
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 1003 1003 -1
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 23 998 998
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 2000 3 -1
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 25 28 28
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 2 27 26
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 102 102 102
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 1004 1003 -1
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 103 99 -1
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 70 100 100
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 32 104 104
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 1003 7 -1
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 5 3 -1
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 18 98 98
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 25 27 26
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 22 1000 1000
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 103 103 -1
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 1000 1001 1000
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 1002 1001 -1
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 4 31 30
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 102 101 -1
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 2000 1004 -1
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 21 8 -1
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 99 70 -1
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 3 1002 1002
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 20 8 -1
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1003 1004 1004
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 33 30 -1
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 6 6 6
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 25 9 -1
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 31 4 -1
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 70 5 -1
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 31 28 -1
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 19 33 32
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 3 4 4
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 5 9 8
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 1999 1004 -1
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 104 29 -1
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 62 998 998
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 25 99 98
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 21 1999 1998
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 33 34 34
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 997 4 -1
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 102 998 998
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 1000 19 -1
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 23 10 -1
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 1004 1004 1004
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 997 2001 2000
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 998 6 -1
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 30 29 -1
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 10 998 998
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 4 9 8
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 70 32 -1
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 27 20 -1
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 102 21 -1
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 8 3 -1
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 19 4 -1
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 33 6 -1
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 12 23 22
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 1 17 16
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 29 99 98
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 102 99 -1
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 24 29 28
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 7 22 22
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 28 12 -1
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 1001 99 -1
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 22 71 70
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 3 27 26
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 999 23 -1
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 7 10 10
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 18 1 -1
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 63 102 102
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 25 29 28
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 103 6 -1
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 8 6 -1
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 28 25 -1
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 99 12 -1
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 10 27 26
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 32 30 -1
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 21 30 30
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 996 2001 2000
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 104 27 -1
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 28 17 -1
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 999 1000 1000
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 103 104 104
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 16 34 34
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 11 8 -1
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 2000 24 -1
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 16 35 34
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 32 31 -1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 26 23 -1
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 27 26 -1
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 9 21 20
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 18 20 20
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 29 17 -1
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 2 33 32
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 32 23 -1
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 22 9 -1
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 17 5 -1
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 10 22 22
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 34 20 -1
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 9 2 -1
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 11 998 998
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 35 1 -1
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 23 102 102
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 22 2001 2000
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 2000 23 -1
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 24 30 30
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 2000 62 -1
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 100 63 -1
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 996 4 -1
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 18 4 -1
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 101 71 -1
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 1003 20 -1
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 70 21 -1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 10 3 -1
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 72 71 -1
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 27 1002 1002
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 31 17 -1
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 1998 1999 1998
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 62 21 -1
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 71 71 -1
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 2001 21 -1
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 9 104 104
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 1004 18 -1
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 18 2 -1
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 7 1000 1000
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 19 32 32
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 17 2000 2000
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 104 103 -1
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 27 18 -1
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 21 31 30
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 1 1004 1004
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 1999 98 -1
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 21 7 -1
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 30 17 -1
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 1998 1998 1998
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 101 102 102
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 17 8 -1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 29 12 -1
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 2001 16 -1
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 1000000 1000001 1000000
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 10 23 22
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 27 23 -1
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 2000 999 -1
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 1 21 20
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 8 23 22
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 30 23 -1
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 10 16 16
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 23 8 -1
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 27 17 -1
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 2000 17 -1
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 7 31 30
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 7 27 26
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 999 30 -1
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 2000 100 -1
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 30 2 -1
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 21 10 -1
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 999 2000 2000
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 100 2 -1
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 10 18 18
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 99 2 -1
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 99 23 -1
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 22 2000 2000
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 1000 9 -1
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 10 2001 2000
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 30 22 -1
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 1000 17 -1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 999 17 -1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 999 100 -1
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 9 2000 2000
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 999 2001 2000
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 99 1000 1000
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 31 21 -1
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 2001 20 -1
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 27 2 -1
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 23 9 -1
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 29 23 -1
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 1999 29 -1
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 27 2001 2000
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 5 23 22
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 10 100 100
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 101 2000 2000
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 999 1 -1
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 99 7 -1
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 23 2001 2000
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 9 16 16
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 5 2 -1
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 10 9 -1
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 30 16 -1
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 27 2000 2000
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 17 2001 2000
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 998 1000 1000
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 22 18 -1
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 1999 999 -1
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 10 1999 1998
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 29 999 998
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 1999 31 -1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 99 16 -1
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 16 10 -1
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 11 30 30
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 11 2 -1
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 10 31 30
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 999 9 -1
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 99 1 -1
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 22 30 30
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 31 7 -1
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 23 17 -1
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 29 101 100
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 2002 2002 2002
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 999 2002 2002
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 2000 18 -1
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 16 21 20
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 99 17 -1
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 10 7 -1
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 21 16 -1
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 23 7 -1
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 1999 8 -1
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 999 20 -1
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 8 22 22
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 26 27 26
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 1000 16 -1
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 21 27 26
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 17 22 22
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 999 21 -1
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 15 21 20
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 26 7 -1
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 10 2000 2000
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 11 100 100
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 21 23 22
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 5 18 18
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 9 1999 1998
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 18 7 -1
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 99 101 100
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 44 1999 1998
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 44 43 -1
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 16 16 16
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 30 10 -1
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 2000 7 -1
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 11 99 98
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 99 24 -1
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 2000 1 -1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 11 31 30
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 28 2001 2000
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 999 10 -1
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 1001 24 -1
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 29 22 -1
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 2000 20 -1
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 7 999 998
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 2001 100 -1
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 99 30 -1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 18 43 42
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 6 17 16
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 24 2001 2000
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 102 30 -1
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 11 22 22
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 999 5 -1
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 99 1999 1998
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 20 1001 1000
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 19 7 -1
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 20 2000 2000
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 7 8 8
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 2001 1001 -1
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 98 99 98
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 7 19 18
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 102 15 -1
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 11 21 20
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 19 1001 1000
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 98 1000 1000
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 26 100 100
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 999 19 -1
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 21 1000 1000
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 2002 31 -1
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 23 99 98
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 26 2000 2000
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 98 17 -1
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 2002 30 -1
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 23 1002 1002
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 2001 9 -1
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 102 999 998
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 9 11 10
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 1999 11 -1
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 31 8 -1
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 29 997 996
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 100 102 102
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 23 98 98
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 1999 17 -1
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 5 102 102
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 28 8 -1
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 24 17 -1
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 29 5 -1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 15 15 -1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 1001 11 -1
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 999 26 -1
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 9 22 22
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 44 9 -1
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 2002 997 -1
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 2000 10 -1
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 7 23 22
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 18 2001 2000
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 5 1999 1998
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 2000 5 -1
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 101 10 -1
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 2003 11 -1
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 31 6 -1
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 30 5 -1
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 2001 7 -1
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 28 30 30
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 1999 30 -1
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 24 5 -1
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 1001 23 -1
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 998 1 -1
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 9 2002 2002
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 15 10 -1
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 16 9 -1
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 102 24 -1
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 998 29 -1
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 2002 2000 -1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 21 999 998
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 44 6 -1
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 25 2003 2002
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 10 999 998
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 102 100 -1
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 1001 100 -1
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 15 2 -1
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 19 22 22
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 2002 10 -1
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 23 15 -1
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 8 2001 2000
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 25 5 -1
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 2001 2002 2002
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 27 30 30
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 26 101 100
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 1001 22 -1
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 5 21 20
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 99 21 -1
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 28 29 28
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 6 2002 2002
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 2000 1000 -1
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 8 27 26
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 31 1001 1000
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 32 5 -1
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 2004 2003 -1
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 15 16 16
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 18 16 -1
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 10 15 14
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 1 30 30
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 1 1001 1000
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 2001 17 -1
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 2002 2001 -1
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 99 1002 1002
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 29 2001 2000
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 30 15 -1
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 6 1001 1000
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 20 26 26
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 30 100 100
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 1002 22 -1
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 10 1998 1998
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 31 10 -1
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 998 101 -1
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 28 31 30
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 26 102 102
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 1 997 996
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 23 22 -1
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 29 30 30
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 101 21 -1
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 7 32 32
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 998 23 -1
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 2003 7 -1
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 43 1 -1
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 1001 20 -1
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 24 2003 2002
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 17 999 998
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 1001 30 -1
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 1998 999 -1
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 22 27 26
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 14 15 14
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 1998 9 -1
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 9 2001 2000
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 998 28 -1
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 24 20 -1
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1 2000 2000
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 22 999 998
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 96 99 98
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 999 7 -1
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 99 25 -1
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 6 26 26
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 1001 101 -1
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 1 29 28
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 16 1 -1
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 100 5 -1
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 19 1999 1998
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 22 1999 1998
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 25 24 -1
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 3 998 998
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 44 99 98
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 2000 9 -1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 1998 31 -1
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 1999 27 -1
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 31 14 -1
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 15 999 998
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 27 29 28
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 1999 101 -1
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 24 104 104
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 998 9 -1
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 997 23 -1
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 26 6 -1
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 997 101 -1
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 4 22 22
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 2004 31 -1
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 31 30 -1
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 1000 23 -1
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 24 16 -1
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 98 98 98
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 28 16 -1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 100 19 -1
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 44 7 -1
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 16 5 -1
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 26 999 998
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 100 1002 1002
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 997 22 -1
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 16 2001 2000
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 2002 2003 2002
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 1998 2000 2000
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 16 15 -1
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 98 1001 1000
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 29 2003 2002
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 21 100 100
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 2000 1999 -1
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 1000 1999 1998
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 1999 102 -1
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 29 1002 1002
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 6 99 98
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 103 102 -1
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 100 1001 1000
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 31 24 -1
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 25 26 26
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 21 6 -1
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 8 26 26
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 26 5 -1
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 1000 998 -1
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 44 44 44
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 2004 8 -1
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 9 7 -1
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 20 16 -1
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 103 27 -1
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 102 18 -1
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 998 2001 2000
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 101 104 104
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 4 102 102
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 24 2004 2004
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 6 4 -1
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 2001 104 -1
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 17 28 28
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 100 43 -1
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 1001 2004 2004
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 1998 43 -1
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 2002 999 -1
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 43 30 -1
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 102 9 -1
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 2003 5 -1
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 1002 102 -1
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 1999 998 -1
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 2003 10 -1
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 14 2 -1
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 32 2001 2000
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 1000 30 -1
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 8 103 102
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 999 1999 1998
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 43 43 -1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 96 96 96
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 16 2002 2002
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 7 2002 2002
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 23 34 34
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 22 11 -1
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 5 15 14
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 26 26 26
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 8 5 -1
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 96 4 -1
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 15 20 20
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 12 8 -1
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 2 999 998
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 21 2000 2000
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 20 98 98
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 1 2004 2004
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 997 997 -1
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 21 102 102
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 18 9 -1
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 14 998 998
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 28 2003 2002
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 23 20 -1
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 2 22 22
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
