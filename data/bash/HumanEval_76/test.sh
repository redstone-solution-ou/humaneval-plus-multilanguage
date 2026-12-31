source ./solution.sh

# check CASE EXPECTED X N   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( is_simple_power "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: is_simple_power $*: got $result, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 true 16 2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 143214 16
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 4 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true 9 3
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 true 16 4
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 false 24 2
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false 128 4
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 false 12 6
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 true 1 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 true 1 12
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true 25 5
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 true 81 3
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true 64 4
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 true 36 6
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 false 10 2
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 false 20 5
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 false 15 3
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false 35 5
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 true 49 7
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true 125 5
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 5 5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false 23 5
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false 25 23
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false 23 2
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false 21 2
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false 6 5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false 6 7
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false 81 6
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false 64 6
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 true 2 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 false 2 5
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true 23 23
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 false 25 6
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false 82 3
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false 82 7
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 true 81 81
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false 10 3
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false 36 5
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false 15 23
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false 7 15
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false 82 2
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false 10 81
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false 49 8
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false 81 7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false 21 35
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false 20 23
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 false 81 25
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 true 35 35
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false 81 5
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false 83 4
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false 64 21
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false 23 81
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 true 64 64
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false 49 82
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false 8 6
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false 4 5
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false 125 2
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false 82 1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false 8 64
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false 11 23
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false 49 4
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false 11 7
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false 125 6
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false 24 25
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false 64 5
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false 5 4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false 20 19
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 true 15 15
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false 82 5
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 true 4 4
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 true 11 11
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 true 25 25
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false 24 10
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false 3 10
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false 23 15
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 true 82 82
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false 11 10
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false 80 81
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false 3 2
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true 36 36
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false 8 5
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false 5 6
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false 35 49
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 true 6 6
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false 19 5
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 false 8 49
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 true 49 49
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false 37 6
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false 3 4
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false 65 64
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false 6 81
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false 37 15
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 false 65 5
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false 10 11
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false 82 65
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false 82 23
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false 24 23
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false 66 65
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 true 10 10
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false 7 11
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false 7 25
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false 4 24
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false 49 3
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 true 84 84
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true 2187 3
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false 8192 4
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true 16777216 4
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 true 1099511627776 2
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 109 true 27 3
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 true 243 3
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false 245 5
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 true 65536 2
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false 245 27
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false 2188 3
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 116 true 245 245
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 false 2188 2189
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false 4 3
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 true 2189 2189
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false 4 65536
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 false 243 2
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false 65537 65536
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false 2189 2188
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false 2 6
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false 2187 2189
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false 245 244
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false 81 2188
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false 16777216 16777217
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 false 5 27
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 false 243 6
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 false 82 245
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 true 3 3
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false 4 16777217
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false 245 16777217
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 true 2188 2188
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 false 81 16777217
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false 243 4
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false 245 2188
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false 242 16777216
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false 3 65537
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 false 2188 16777216
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 false 246 5
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false 242 1099511627776
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 true 240 240
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false 1099511627776 2187
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 false 2188 2
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false 3 65536
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false 243 16777217
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false 16777217 81
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 true 242 242
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 152 false 16777217 16777216
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 153 true 243 243
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 false 26 27
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 157 false 245 16777216
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false 2 81
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 160 false 4 2187
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 true 65536 65536
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false 4 16777216
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 false 82 246
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 true 16777217 16777217
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 false 3 5
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 false 65537 5
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 false 27 246
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false 2188 16777217
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 172 false 2187 244
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 false 65537 245
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 true 16777216 16777216
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 176 false 65536 65537
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 178 false 243 242
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 false 2187 1099511627776
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false 2189 3
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true 1099511627775 1099511627775
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true 246 246
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 false 65537 3
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 false 240 16777216
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 false 1099511627776 242
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false 16777215 16777216
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 188 false 246 245
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 false 81 246
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 false 8192 27
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 false 16777215 245
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 false 16777216 240
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 false 246 65536
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 false 2187 245
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 false 244 1099511627776
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 false 5 1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 false 65537 6
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 true 65537 65537
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false 4 1099511627775
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 false 2 16777217
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 false 2188 2187
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 false 1099511627776 1
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 204 false 240 2188
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 false 27 16777217
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 207 false 1099511627776 1099511627777
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 209 false 1099511627775 1099511627776
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 false 2187 2188
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false 1099511627775 244
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 true 244 244
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 false 246 243
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 true 2187 2187
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 215 false 1099511627775 5
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 false 4 246
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 false 16777215 4
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false 2186 2187
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 false 1099511627777 2187
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 false 16777216 27
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true 2186 2186
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false 65537 1099511627776
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false 2187 16777216
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 false 246 16777217
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 false 65538 65536
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 false 1099511627777 3
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 false 80 2188
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 false 27 245
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 false 83 82
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 231 false 247 246
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 233 false 83 81
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 235 false 5 245
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 true 247 247
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 false 246 247
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 239 true 1 4
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 false 243 65536
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false 244 27
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false 246 2189
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 false 2187 16777215
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 false 246 16777215
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 true 27 27
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 247 false 245 2189
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 false 5 3
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 false 16777216 2188
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 false 1099511627778 243
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 false 2188 1099511627777
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false 27 2188
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 false 2188 6
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 false 16777216 28
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 false 2187 6
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 257 false 2 82
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 false 245 246
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 false 2 1099511627778
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 false 16777215 27
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 262 false 1099511627778 241
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 false 244 65537
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 false 80 243
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 false 1099511627777 16777216
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 false 241 240
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 false 246 2
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 false 8192 1099511627778
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 270 false 246 244
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 272 false 2186 3
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 275 false 16777216 6
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 276 false 27 28
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 false 66 95
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 false 26 246
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false 2187 2186
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 281 false 246 1099511627776
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 false 4 2188
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 true 66 66
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 false 4 82
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 false 81 243
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 287 false 81 16777216
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 true 1 27
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 false 95 4
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 false 3 242
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 false 241 82
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 false 65538 65537
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 false 65536 26
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 false 81 65538
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 true 1 245
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 false 1099511627778 1099511627777
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false 2 3
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 false 242 82
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 false 240 65537
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 300 true 1099511627778 1099511627778
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false 2186 1099511627775
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 false 244 6
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 false 83 1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 true 8192 8192
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 false 2187 242
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 false 65537 27
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 false 2186 5
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 309 false 28 2190
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 false 0 1
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false 1099511627775 1
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 false 4 80
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 false 245 1099511627775
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 true 1 2
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 true 65538 65538
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 318 false 241 65538
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 false 2187 1099511627774
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 false 65537 81
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 322 false 1099511627776 2190
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 false 16777215 2188
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 false 242 1
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 true 1099511627777 1099511627777
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 327 false 96 4
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 false 242 2190
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 false 2186 82
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 false 242 241
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false 1099511627777 1099511627776
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false 16777215 26
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 333 false 65536 5
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 335 false 2190 241
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false 3 16777217
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 false 1099511627775 1099511627774
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 339 false 245 247
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 false 16777217 2188
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 false 245 4
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 false 66 16777214
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 false 65537 2185
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true 1 3
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 false 2188 1099511627776
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 false 65538 244
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 false 94 95
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false 81 82
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 false 65537 2188
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 false 1099511627775 2
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 false 29 243
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 false 65537 28
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 false 8193 8192
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 355 false 244 245
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false 6 2
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 false 1099511627778 1099511627779
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 false 27 1099511627776
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 360 false 247 8192
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false -1 0
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false 1099511627776 244
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 false 1099511627777 26
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false 6 4
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 false 2189 241
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 false 1099511627778 2188
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 false 1099511627774 1
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 false 28 16777216
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 false 3 16777216
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 371 false 65537 65538
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 373 false 1099511627776 3
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 375 false 6 16777215
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 false 83 95
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 false 8193 2
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 false 244 2188
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false 16777218 81
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false 5 26
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false 81 66
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 false -1 -2
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true 1 244
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 385 false 2187 65536
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 false 1099511627774 -2
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 false -2 0
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 false 82 27
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 false 29 81
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 391 false 82 81
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 392 false 2 1099511627776
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 true 1 246
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 false 81 2187
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false 83 1099511627775
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 397 false 80 1099511627774
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 false 242 243
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false 82 6
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 false 246 81
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 false 243 1099511627775
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 false 16777217 2185
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 false 1099511627774 80
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 false 6 -2
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 true 1 8192
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 409 false 27 26
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 false 83 80
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false 4 27
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 false 29 82
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 414 false 247 28
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 false 16777214 16777215
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 false 1099511627774 242
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 false 242 3
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 false 247 1099511627776
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false 2188 241
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 false 246 3
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 true 80 80
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 false 16777215 2
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 424 false 242 96
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 426 false 81 16777215
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 428 false 96 242
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 true 1 65537
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 false 2189 82
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 false 246 1099511627778
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 true -2 -2
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 true 16777215 16777215
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 435 false 2187 1099511627775
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 false 8193 4
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 false -1 1099511627775
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 false 4 65537
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 false 16777217 2187
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 441 false 240 16777217
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 false 26 -2
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 444 true 26 26
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 false 4 6
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 false 240 241
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false 1099511627778 82
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 false 4 65535
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 false 16777217 1099511627778
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 false 8191 82
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 false 16777217 243
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 false 96 65537
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 453 true 1099511627776 1099511627776
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 false 95 96
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 456 false 244 8191
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 false 1099511627774 244
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 false 65536 247
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 false 243 2189
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 false 1099511627774 16777215
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 false 95 2
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 false 80 3
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 466 false 2190 16777217
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 false 247 245
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 469 false 16777214 27
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 false -2 5
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 false 1099511627779 65536
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 false 2187 95
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 false 241 1099511627776
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 false -1 67
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 true 95 95
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 false 2190 65536
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 false 6 242
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 479 false 247 2
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 false 241 65536
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 false 241 239
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 true 1 1099511627778
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 484 false 244 95
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 false 8192 246
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 false 241 66
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 false 16777216 65537
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 false 244 16777214
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 false 97 242
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 true 29 29
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 false 3 241
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 false 8192 16777216
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 false 96 3
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 false 248 2185
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 true 241 241
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 false 16777215 65536
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 false 80 245
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 false 245 95
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 false 2187 1099511627779
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 false 2187 2
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 false 2189 1099511627779
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 true 67 67
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 505 false 3 246
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 false 16777215 16777214
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false 82 2188
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false 80 5
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 false 80 1099511627775
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 false 2186 245
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 false 4 2190
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 513 false 2189 2
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 false 67 1099511627779
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 false 240 6
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 518 false 244 4
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 false 81 2
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 false 65537 83
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 523 false 1099511627777 1099511627778
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 525 false 8192 8193
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 false 246 2188
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 false 2189 2190
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 false 80 16777216
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 false 242 1099511627778
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 true 93 93
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 false 95 246
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 true 7 7
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 true 2190 2190
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 535 false 241 242
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 false 240 244
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 false 248 82
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 false 244 1099511627775
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 false 65537 82
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 false 1099511627775 242
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 false 16777215 240
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 false 3 244
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 false 16777214 16777216
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 false 2 27
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 true 28 28
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 547 false 242 1099511627775
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 false 247 1099511627779
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 false 65536 65538
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 false 241 16777216
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 false 16777216 66
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 false 81 28
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 false 2186 16777215
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 false 2190 245
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 false 1099511627776 2191
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 false 0 2
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 false -8 2
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 true 16 -2
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 false -1 1
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 true 0 0
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 false -1 2
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 false 10 -3
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 false 3 1000000
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 true 101 101
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 false 2 8192
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 567 false 2 65537
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 false 8193 3
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 false 3 81
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 571 true 8 8
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 573 false 5 8193
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 false 2186 4
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 false 8 245
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 false 5 246
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 578 false 4 2186
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 false 243 65537
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 false 28 245
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 false 16777216 3
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 false 243 28
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 false 8192 245
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 false 5 81
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 586 false 246 2187
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 false 81 4
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 false 6 8193
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 false 28 8192
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 false 65537 8
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 false 8191 245
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 false 244 3
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 false 65536 1
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 false 247 2187
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 false 65537 2
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 false 3 243
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 false 8191 8
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 false 2 1
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 false 2187 4
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 false 246 4
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 false 8190 8191
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false 246 8
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 604 true 65535 65535
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 606 false 245 81
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 true 1 2187
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 false 5 2186
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 true 1 1099511627776
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 false 246 8192
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 false 25 26
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 false 244 5
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 615 false 25 246
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 false 1099511627777 2
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 false 65536 6
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 false 2186 8191
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 false 28 65536
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 622 false 6 3
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 false 5 65535
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 false 3 27
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 false 245 2
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 false 243 27
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 false 28 65537
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 false 8192 2187
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 true 1 8193
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 false 2 1099511627777
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 631 false 8194 3
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false 5 8
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 false 1099511627776 8192
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 false 1099511627776 8193
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 false 2187 1099511627777
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 637 false 65537 2187
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 false 26 3
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 false 28 5
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 641 false 5 8194
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 false 7 6
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 false 1099511627776 81
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 false 25 3
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 false 8192 247
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 647 false 7 8
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 649 false 2 8193
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 false 246 8191
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 false 1099511627776 2186
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 false 243 8192
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 false 0 3
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 656 false 7 5
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 false 65536 65535
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 659 false 7 4
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 false 5 8195
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 false 6 8
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 663 false 29 5
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 false 3 28
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 false 5 8192
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 false 2186 1
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 668 false 9 8
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 false 16777216 1
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 false 2187 8195
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 672 false 2187 26
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 true 1 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 false 247 3
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 677 false 247 5
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 679 false 246 82
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 681 false 5 7
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 false 246 2186
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 false 25 2186
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 false 243 245
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 false 1099511627779 2186
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 false 8190 27
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 false 2187 -99
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 false 8 65535
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 false 10 9
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 false 65536 27
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 692 false 9 4
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 false 29 3
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 true 2185 2185
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 false 9 65536
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 696 false 28 8191
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 false 65536 3
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 699 false 25 1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 false 244 29
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 false 0 82
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 706 false 2187 7
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 false 2 8194
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 709 false 245 65537
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 711 false 29 2185
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 713 false 247 6
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 true -99 -99
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 false 2 7
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 false 245 1099511627779
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 false 7 2
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 719 false 8190 7
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 false 9 1099511627777
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 722 false 8195 2187
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 false 8 7
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 false 65537 247
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 false 6 247
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 false 2186 8192
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 729 false 242 245
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 733 false 28 246
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 false 6 8194
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 false 242 1099511627779
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 false 1099511627779 2185
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 false 243 246
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 false 2 8191
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 false -75 -73
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 false 6 1099511627778
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 742 false 6 29
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 false 8189 8190
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 false 242 65537
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 false 2 25
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 false 65535 4
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 true 8194 8194
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 false 3 25
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 false 6 8195
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 false 8193 2187
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 false 8195 65535
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 false 1099511627777 8192
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 false 1099511627779 1
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 false -74 -75
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 false 3 247
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 false 2186 1099511627779
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 false 6 16777216
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 759 false 2186 6
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 false 1099511627777 65537
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 true 8189 8189
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 763 false 8191 2188
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 764 false -100 -99
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 766 false 245 8
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 false 2187 81
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 false 10 -73
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 false 8191 247
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 true 1099511627779 1099511627779
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 false 8194 8193
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 773 true 8193 8193
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 false 8190 65535
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 false 2186 8195
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 false 82 25
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 false 26 29
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 false 65537 8195
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 false 8193 8194
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 781 false 2 1099511627779
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 783 false 3 -74
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 false 65535 27
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 false 8191 65535
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 787 false 245 65538
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 true 8190 8190
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 false 245 26
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 791 true 50 50
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 false 2 -73
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 false 6 8192
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 false 65536 10
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 false 16777216 1099511627778
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 false 244 8192
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 798 false 8192 3
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 800 true 8195 8195
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 802 false 65537 65535
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 805 false 9 8195
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 808 false 7 244
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 false 1099511627780 -99
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 true 8191 8191
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 false 65535 65537
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 813 false 65539 65538
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 true 1 5
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 false 16777217 3
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 false 27 65536
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 false 9 2
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 true 9 9
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 false 8193 6
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 false 1099511627775 2186
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 false 25 1099511627778
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 false 3 1
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 false 240 65536
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 false 1099511627780 -100
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 false 2 65536
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 827 false 2 65539
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 false 1099511627777 65534
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 829 false 29 28
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 831 false -56 81
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 false -74 8192
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 false 8 242
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 835 false 8 50
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 837 false 1099511627777 247
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 false 1099511627776 16777217
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 false 28 3
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 false 245 28
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 false 65535 65536
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 false 65535 8191
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 844 false 8192 6
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 false 2 247
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 false 246 1
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 false -72 -73
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 false 2187 65535
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 false 8194 8190
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 false 65534 6
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 false 2186 8
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 false 8193 2188
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 false 50 242
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 false 8195 11
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 false 245 -72
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 false 8193 -16
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 false 246 1099511627779
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 false 8190 4
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 false 246 9
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 861 false 16777216 8191
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 false 244 65538
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 false 8193 1099511627775
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 false 1099511627778 1
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 false 241 -99
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 false 5 2187
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 false 6 246
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 false 1099511627779 1099511627780
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 false 65537 8192
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 false 2185 2187
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 false 4 8191
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 873 false -71 -73
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 false 29 30
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 false 8191 -100
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 false -72 6
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 false 1099511627777 2186
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 false 8190 3
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 false 8194 16777217
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 false -99 65535
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 882 false 7 65536
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 false 8190 2187
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 false 26 4
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 false 65534 246
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 886 false 1099511627780 245
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 false 51 242
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 false 65536 29
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 false 4 1
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 false 2188 -99
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 false -71 2187
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 false 8 28
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 false 2187 -72
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 false 11 2185
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 898 false -56 245
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 false 1099511627780 -16
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 false 243 -70
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 false 1099511627775 65536
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 false 1099511627778 5
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 false 47 82
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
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
echo OK
