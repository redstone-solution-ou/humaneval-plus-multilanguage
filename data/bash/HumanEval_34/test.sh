source ./solution.sh

# check CASE [ITEM...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a items=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    items+=("$1")
    shift
  done
  shift
  local want got
  want=$(printf '%s\n' "$@")
  got=$(unique "${items[@]}")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 5 3 5 2 3 3 9 0 123 -- 0 2 3 5 9 123
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 1 1 1 1 -- 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 2 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 0 0 0 0 -- 0
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 -1 5 -1 3 5 2 5 -- -1 2 3 5
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 7 1 0 0 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 --
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 2 2 2 2 2 2 -- 2
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 11 1 -- 1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 2 1 2 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 16 0 1 0 0 1 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 18 2 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 0 0 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 2 2 5 2 2 2 -- 2 5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 1 1 1 -- 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 2 1 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 24 2 2 5 2 2 2 2 2 -- 2 5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 2 1 2 1 1 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -1 1 -- -1 1
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 29 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 31 2 1 2 1 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 34 2 1 2 1 1 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 37 2 1 1 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 1 0 0 1 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 41 1 1 0 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 2 1 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 3 1 1 1 -- 1 3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 45 1 1 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 1 0 1 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 48 2 1 1 1 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 50 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 2 1 1 1 0 2 1 1 -- 0 1 2
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 53 2 1 1 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 59 0 1 0 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 61 2 1 1 2 1 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 66 -1 1 2 1 1 -- -1 1 2
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 1 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 0 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 3 1 2 1 1 3 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 0 0 1 0 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 74 2 -1 5 2 2 2 2 -- -1 2 5
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 3 1 1 -- 1 3
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 80 2 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 1 1 0 1 1 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 2 5 2 2 2 -- 2 5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 2 2 2 2 2 -- 2
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 85 0 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 0 0 1 0 0 1 1 1 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 88 -2 -5 5 0 -84 2 -19 -- -84 -19 -5 -2 0 2 5
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 2 1 2 1 1 -19 1 2 1 -- -19 1 2
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 94 1 2 2 3 4 4 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 96 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 99 -1 -2 -3 -3 -4 -4 -4 -5 -6 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
  check 101 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 103 1 2 2 3 4 4 5 6 7 7 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 1 2 2 3 4 4 5 6 7 7 7 8 -4 8 8 9 9 9 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 109 1 2 1 2 1 1 2 1 2 3 4 3 4 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 113 -1 -2 -3 -3 -4 -4 -4 -5 -6 -4 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 1 2 2 3 4 4 5 6 7 7 7 8 -4 8 8 9 9 9 10 9 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -1 -2 -3 -3 -4 -4 -4 -5 -6 -1 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 118 -1 -2 -3 -3 -4 -4 -5 -4 -6 -1 -2 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 121 -1 -2 -3 -4 -4 -4 -5 -6 -2 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 131 1 2 2 3 4 4 5 6 7 7 7 8 8 8 9 9 9 10 7 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 9 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1 2 2 3 4 4 5 6 7 7 7 8 8 8 6 9 9 9 10 7 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1 2 2 3 4 4 5 6 7 7 7 8 8 8 6 9 9 9 10 5 7 2 8 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 136 1 2 3 4 4 5 6 7 7 7 8 8 8 9 9 9 10 7 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 139 1 2 2 3 4 4 5 6 7 7 7 8 8 -6 9 9 9 10 7 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 1 2 2 3 4 4 5 0 6 7 7 7 8 -4 8 8 9 9 9 10 9 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 150 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 9 7 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 157 1 2 2 3 4 4 4 6 7 7 7 8 8 8 8 9 9 10 -- 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 159 1 2 2 3 4 4 5 6 7 7 8 -4 8 8 9 0 9 10 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 161 1 2 2 3 4 4 5 6 7 7 7 8 -4 8 8 9 9 9 10 1 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -1 -2 10 -3 -4 -4 -4 -5 -6 -4 -6 -- -6 -5 -4 -3 -2 -1 10
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 164 1 2 2 3 4 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 167 -1 -2 -3 -3 -4 -4 -5 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 169 -1 -2 -3 -3 -4 -4 -4 -5 -6 -1 -3 -2 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 -1 -2 7 10 -3 -4 -4 -4 -5 -6 -4 -6 -- -6 -5 -4 -3 -2 -1 7 10
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 172 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 3 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -1 -2 -3 -3 -3 -4 -4 -5 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 177 1 2 3 4 4 5 6 7 7 7 8 -4 6 8 8 9 9 9 10 9 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 186 1 2 2 3 4 4 5 0 6 7 7 7 8 -4 8 8 9 3 9 9 10 9 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 188 1 2 2 3 4 4 5 6 9 7 7 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 193 -1 -2 -3 -3 -4 -4 -4 -5 -3 -6 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 195 2 2 3 4 6 4 5 6 7 7 7 8 8 8 9 9 9 10 -- 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 199 1 2 1 3 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 -1 -2 7 -3 -4 -4 -4 -5 -6 -4 -6 -- -6 -5 -4 -3 -2 -1 7
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 1 2 2 3 4 4 5 6 7 7 7 8 8 8 6 9 9 10 5 7 2 8 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 3 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 210 1 2 1 2 1 1 2 1 2 3 4 3 4 3 4 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 1 2 1 1 1 2 1 2 3 4 3 4 3 4 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 213 2 2 3 4 6 4 5 6 7 7 7 8 8 8 9 9 9 10 9 -- 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 216 1 2 2 3 4 4 4 6 7 7 7 8 8 9 9 9 10 9 -- 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 1 2 3 4 4 5 6 7 7 7 8 8 8 9 9 9 10 7 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 224 1 9 2 2 3 4 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 9 4 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 227 1 2 2 3 4 4 5 6 7 7 8 -4 8 9 0 9 10 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 231 7 1 2 2 3 4 4 5 6 7 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 237 7 1 2 2 3 4 5 6 7 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 -1 -2 10 -3 -4 -4 -4 -5 -6 -4 -6 -4 -- -6 -5 -4 -3 -2 -1 10
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 240 1 2 3 4 4 5 6 7 7 7 8 -4 6 8 8 9 9 9 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 243 1 2 2 3 4 4 5 0 6 7 7 7 8 -5 8 8 9 9 9 10 9 -- -5 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 -1 -2 -3 -3 -4 -4 -4 -5 -3 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 247 2 1 2 2 3 4 4 4 5 6 2 7 7 7 8 8 8 9 9 9 10 9 9 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 249 1 2 2 3 4 4 5 0 6 7 7 7 10 8 -4 8 8 9 9 9 10 9 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 257 1 2 2 3 4 4 5 6 7 7 8 -4 8 8 9 1 9 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 264 -1 -2 -3 -4 -5 -4 -5 -3 -6 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 272 7 1 2 2 3 4 4 5 6 7 7 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 278 1 2 1 2 1 1 2 1 2 2 4 3 4 3 5 3 4 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 285 1 2 3 4 4 6 7 7 7 8 -4 6 8 8 9 9 9 10 -- -4 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 288 1 2 1 2 1 3 1 2 1 2 2 4 3 4 3 5 3 4 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 299 -1 -2 -3 -3 -4 -4 -5 -3 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 304 1 2 0 1 2 0 1 2 1 2 3 4 4 3 4 3 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 307 1 2 1 2 1 5 3 1 2 1 2 2 4 3 4 3 5 3 4 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 309 1 2 2 3 4 4 5 6 -1 7 7 8 8 8 6 9 9 10 5 7 2 8 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 315 1 2 2 3 4 4 4 6 7 7 7 8 8 9 9 9 10 -1 9 10 7 -- -1 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 3 1 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 323 1 2 2 3 4 4 5 6 7 7 8 -4 8 8 9 9 9 10 4 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 -1 -2 10 -3 -4 -4 -1 -5 -6 -4 -6 -4 -- -6 -5 -4 -3 -2 -1 10
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 327 -2 -2 -3 -3 -4 -4 -5 -3 -- -5 -4 -3 -2
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 329 1 2 2 3 4 4 5 6 7 7 7 8 -4 8 8 9 9 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 331 1 2 1 2 1 1 2 1 2 3 3 4 3 4 2 4 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 1 2 1 1 1 2 2 2 3 4 3 4 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 335 1 2 1 2 1 3 1 2 1 2 2 4 3 4 5 3 4 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 337 -1 -2 -3 -3 -4 -4 -5 -6 -1 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 -2 -2 -3 -3 -4 -4 -5 -3 -3 -- -5 -4 -3 -2
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 342 -1 -2 -3 -3 -4 -4 -5 -6 -1 -1 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 345 -1 -2 -3 -4 -5 -4 -5 -7 -3 -6 -- -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 347 1 2 1 2 1 2 1 2 3 3 4 3 4 2 4 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 350 -2 -3 -3 -4 -4 -5 -- -5 -4 -3 -2
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 355 1 2 2 3 4 5 7 -- 1 2 3 4 5 7
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 360 1 2 2 3 4 4 5 6 7 7 7 8 -4 8 8 9 9 9 10 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 362 1 2 3 4 4 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 1 2 3 4 4 4 5 6 7 1 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 373 -1 -2 7 -3 -4 -4 -4 -5 -6 -4 -6 -4 -- -6 -5 -4 -3 -2 -1 7
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 379 1 2 2 3 4 0 4 5 6 7 6 -- 0 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 390 1 2 1 2 1 5 -61 3 1 2 1 2 2 4 3 4 3 5 3 4 2 -- -61 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 1 2 1 1 1 2 2 2 3 3 4 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 1 2 1 1 1 2 2 2 3 4 3 4 3 4 1 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 1 2 2 3 4 4 5 6 7 7 7 8 8 8 6 9 9 10 5 7 2 8 4 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 395 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 402 1 2 1 2 1 1 2 1 -6 3 3 4 3 4 3 4 -- -6 1 2 3 4
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 405 1 2 3 4 4 4 6 7 7 7 8 8 9 9 10 9 -- 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 407 1 2 2 3 5 4 4 5 6 7 7 7 8 8 8 6 9 9 10 5 7 2 8 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 415 1 2 2 3 4 4 5 0 6 -4 7 7 8 -4 8 8 9 9 9 10 9 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -6 1 2 2 3 4 4 5 6 7 7 8 -4 8 9 0 9 10 -- -6 -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 421 -1 -2 -3 -3 -4 -7 -4 -5 -6 -1 -3 -2 -- -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 423 -2 -2 -3 -3 -4 -4 -3 -- -4 -3 -2
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 429 1 2 2 3 4 4 4 7 7 7 8 8 8 8 9 9 10 -- 1 2 3 4 7 8 9 10
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 435 -1 -2 -3 -4 -5 -4 -5 -3 -6 -2 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 3 7 1 2 2 3 4 5 7 7 -- 1 2 3 4 5 7
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 438 -1 -1 -3 -3 -5 -4 -5 -3 -1 -- -5 -4 -3 -1
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 444 -1 -2 7 -3 -4 -4 -4 -1 -4 -6 -4 -- -6 -4 -3 -2 -1 7
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 -1 -2 -6 -3 -3 -4 -4 -5 -3 -6 -1 -1 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 448 -2 -3 -4 -4 -5 -- -5 -4 -3 -2
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -1 -2 10 -3 -4 -4 -4 -5 -6 -4 123 -6 -- -6 -5 -4 -3 -2 -1 10 123
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 453 1 2 3 4 4 5 6 -1 7 7 8 8 8 6 9 9 10 5 7 2 8 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -1 -2 -3 -3 -4 -7 -4 -5 -6 -3 -1 -3 -2 -4 -- -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 456 1 2 2 3 4 4 5 0 6 -4 7 7 8 -4 8 8 9 9 9 10 9 9 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 459 1 2 3 8 4 4 5 6 7 7 7 8 -4 6 8 8 9 9 9 10 9 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 463 2 1 2 2 4 4 4 5 6 2 7 7 7 8 8 8 9 9 9 10 9 9 -- 1 2 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -1 -2 -3 -3 -4 -4 -4 -5 -1 -3 -2 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 474 2 2 3 4 6 4 5 6 7 7 7 8 8 8 9 9 10 -- 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -1 -2 -3 -3 -4 -4 -4 -5 -1 -2 -3 -- -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 477 1 2 1 1 1 2 2 2 1 3 4 3 4 3 4 1 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 492 1 2 1 2 9 1 2 1 -6 3 3 4 3 3 4 3 -- -6 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 7 1 2 2 3 4 4 5 6 7 7 2 7 2 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 496 -1 -2 -6 10 -3 -4 -4 -5 -6 8 -- -6 -5 -4 -3 -2 -1 8 10
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 499 1 2 2 3 4 4 4 6 7 7 7 8 8 9 9 9 10 -1 10 9 10 7 -- -1 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 501 1 2 2 3 4 4 5 6 9 7 7 7 8 -4 8 8 9 9 10 -- -4 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 1 2 2 3 4 4 5 6 7 7 7 8 8 8 9 9 9 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -1 -2 -3 0 -3 -4 -4 -4 -5 -1 -3 -2 -- -5 -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 508 -1 -2 10 -3 -4 -4 8 -1 -5 -6 -4 -6 -4 -- -6 -5 -4 -3 -2 -1 8 10
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 1 2 2 3 -4 4 5 6 7 7 -4 8 9 0 9 10 -- -4 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 512 1 2 2 3 4 4 5 6 7 7 7 8 8 9 9 9 10 7 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 518 -1 -2 7 10 -3 -4 -4 -4 -5 -6 -6 -3 -- -6 -5 -4 -3 -2 -1 7 10
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 521 7 2 2 3 4 5 6 7 -- 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 523 1 2 1 1 1 2 2 2 3 3 4 3 4 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -1 -2 -6 -3 -3 -1 -4 -4 -5 -3 -6 -1 -1 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 527 1 2 2 4 4 4 5 6 7 -- 1 2 4 5 6 7
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 529 2 1 1 1 2 1 2 2 4 3 4 3 5 3 4 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 1 2 1 2 9 1 2 -1 -6 3 3 4 3 3 4 3 -- -6 -1 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 1 1 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 1 -- 1
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 5 5 5 5 5 5 -- 5
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 535 -1 -2 -3 -3 -4 -4 -4 -5 -6 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 1 2 2 3 4 3 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -1 -2 -3 -3 -4 -4 -4 -5 -6 -2 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 540 1 9 3 4 4 4 5 6 7 -- 1 3 4 5 6 7 9
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1 2 2 3 4 4 4 5 6 7 7 7 -1 8 8 9 9 9 10 8 6 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 1 2 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 2 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 549 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 64 8 -57 66 4 9 98 28 -- -57 4 8 9 28 64 66 98
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 -1 -2 -3 -3 -4 -4 -4 -5 4 -6 -3 -- -6 -5 -4 -3 -2 -1 4
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 553 1 2 -4 2 3 4 3 4 5 6 7 -- -4 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 557 1 2 2 3 4 4 4 5 6 7 7 7 -1 8 8 9 2 9 9 10 8 6 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 1 2 2 2 4 3 4 5 6 7 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 1 2 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 1 2 2 3 4 4 5 6 7 7 7 -1 8 8 9 9 9 10 8 6 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 -1 -2 -3 65 -4 -4 -4 -5 4 -6 -3 -- -6 -5 -4 -3 -2 -1 4 65
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 563 1 98 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 -1 -2 -3 -3 -4 -4 -4 -5 -6 -2 0 -3 -1 -- -6 -5 -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 1 2 1 2 1 2 1 2 3 4 3 28 4 0 3 4 3 4 2 2 -- 0 1 2 3 4 28
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 1 98 2 2 3 4 4 4 -3 5 6 7 7 7 8 8 8 9 9 9 10 -- -3 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 1 98 2 2 3 4 4 4 -3 5 6 7 7 7 5 8 8 9 9 9 9 -- -3 1 2 3 4 5 6 7 8 9 98
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 569 -1 9 -2 -3 -3 -4 -4 -5 -4 -5 -6 -- -6 -5 -4 -3 -2 -1 9
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 571 1 2 1 2 28 1 1 2 4 3 4 4 3 4 4 -- 1 2 3 4 28
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 573 -1 -2 -3 -3 -4 -4 -4 -6 -2 0 -3 -1 -- -6 -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 576 -1 -2 -3 -3 -4 -4 -4 -4 4 -6 -3 -- -6 -4 -3 -2 -1 4
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 1 2 1 2 2 1 2 3 4 3 4 0 3 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 1 9 123 4 4 4 5 6 7 -- 1 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 583 1 2 1 2 28 1 1 2 4 3 4 4 4 3 4 4 -- 1 2 3 4 28
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 586 1 1 2 1 2 1 2 3 4 3 4 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 1 9 123 2 4 4 4 5 6 7 -- 1 2 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 590 -2 -3 -3 65 -4 -4 -5 -6 -2 -- -6 -5 -4 -3 -2 65
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 592 1 2 2 3 4 4 4 5 6 7 7 7 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 595 1 98 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 9 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 1 2 1 2 1 2 1 2 3 4 3 4 0 2 4 3 4 2 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 8 9 9 -6 10 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 601 -4 65 0 -2 -3 -3 -4 -4 -4 -4 4 -6 -3 -4 -- -6 -4 -3 -2 0 4 65
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 605 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 -6 10 6 1 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 607 1 0 1 2 1 2 1 2 3 4 3 4 4 0 3 4 3 4 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 615 1 9 123 2 4 4 5 6 7 -- 1 2 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 618 1 2 1 2 1 2 1 2 3 4 3 4 0 2 4 3 4 2 3 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 1 2 1 2 2 1 2 3 4 3 -4 4 0 3 4 3 4 2 4 -- -4 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 622 1 2 1 2 2 1 2 3 4 3 0 3 4 3 4 2 4 2 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 627 1 2 2 3 4 4 4 5 6 7 7 7 4 8 8 9 9 9 10 8 6 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -1 -2 -3 -3 -4 -4 -4 -5 4 -6 0 -- -6 -5 -4 -3 -2 -1 0 4
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 1 -2 2 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 2 -- -2 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 1 2 2 3 4 4 4 5 6 7 7 7 -1 8 8 9 2 9 9 1 8 6 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 1 8 6 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 636 1 2 2 3 4 4 4 5 7 7 4 7 8 8 8 9 9 9 -2 10 -- -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 1 98 2 2 3 4 4 4 5 6 7 6 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 1 2 2 3 -6 9 4 5 6 7 7 7 -1 8 8 9 9 9 10 8 6 -1 -- -6 -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 1 2 1 2 2 1 2 3 4 3 3 -4 4 0 3 4 3 4 2 4 -- -4 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 641 1 2 1 2 1 2 1 2 3 4 3 4 0 2 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 8 9 9 -6 10 4 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 1 2 -4 2 3 6 4 3 1 4 5 6 7 -- -4 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 646 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 8 9 9 3 9 9 4 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 648 1 2 2 3 4 4 4 5 5 7 7 4 7 8 8 8 9 3 9 9 4 -- 1 2 3 4 5 7 8 9
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 651 1 9 123 2 4 4 4 5 6 -- 1 2 4 5 6 9 123
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 654 -1 -2 -3 -3 -4 -4 -5 -6 -3 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 1 2 -4 2 3 6 4 3 1 4 5 6 7 7 -- -4 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 1 2 1 2 1 2 1 2 3 4 3 4 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 1 2 2 3 4 4 3 4 5 6 7 7 4 7 8 8 8 9 9 -6 10 4 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 659 -1 9 -2 -3 -3 -4 -4 -4 -5 -4 -5 -6 -- -6 -5 -4 -3 -2 -1 9
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 2 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 663 1 2 1 2 1 2 1 2 2 3 4 3 4 0 3 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 665 1 2 2 3 4 4 4 5 6 7 7 7 -1 8 8 9 2 9 9 3 8 6 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 666 1 2 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 3 2 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 64 8 -57 66 4 9 28 -- -57 4 8 9 28 64 66
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 64 8 -57 66 4 -3 28 66 -- -57 -3 4 8 28 64 66
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 670 10 1 2 2 3 4 4 4 5 7 7 7 8 8 8 9 9 -6 10 6 1 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 1 98 4 2 3 4 4 4 5 6 7 7 8 8 8 9 9 9 10 9 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 1 2 1 2 1 2 1 2 3 4 3 4 0 2 4 3 4 2 3 1 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 676 1 2 1 2 1 2 1 2 3 4 3 4 4 3 4 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 680 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 2 3 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 1 2 1 2 2 1 2 3 4 3 -4 4 0 3 4 3 4 2 4 1 -- -4 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 683 -1 -2 -3 -3 -4 -4 -4 -5 -6 -2 0 -1 -- -6 -5 -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 687 1 2 2 3 1 9 4 4 5 6 7 7 7 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 1 9 123 4 4 5 6 7 -- 1 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 690 1 2 8 3 4 4 4 5 7 7 4 7 8 8 8 9 9 9 -2 10 -- -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 1 -2 2 1 2 1 2 1 2 3 4 3 4 0 3 4 3 4 2 4 -- -2 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 700 1 98 2 2 3 4 4 4 5 6 7 6 7 8 8 8 9 9 9 10 5 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 703 -1 -2 -3 -3 -4 -4 -4 -5 -6 -3 -6 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 1 1 2 1 2 1 2 3 4 3 4 -4 4 3 4 -- -4 1 2 3 4
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 708 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 -6 10 6 1 2 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 711 1 9 123 2 4 7 4 4 4 5 6 7 -- 1 2 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 714 1 2 -4 2 3 6 4 3 1 4 5 6 7 7 3 -- -4 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 -6 10 6 1 9 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -2 -3 -3 65 -4 -4 -6 -2 -- -6 -4 -3 -2 65
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 718 1 -3 2 3 4 3 4 5 6 7 -- -3 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 720 -1 -2 -3 -3 -4 -4 -5 -6 -3 -3 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 725 -1 -2 -3 -4 -3 -4 -4 -4 -4 -5 -6 -2 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 727 1 2 2 3 1 9 4 4 5 6 7 7 7 8 8 9 9 9 10 8 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -1 -2 -3 -3 -2 -4 -4 -5 -6 -3 -3 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 732 -2 -2 -3 -5 -3 -4 -4 -4 -5 -6 -2 -3 -- -6 -5 -4 -3 -2
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 736 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 9 9 10 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 739 1 2 1 2 1 2 1 3 2 3 4 3 4 0 3 4 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 1 2 1 2 2 1 2 3 4 3 -4 4 0 3 4 3 4 2 9 4 -- -4 0 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 743 1 98 2 3 4 4 4 5 6 7 6 7 8 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 1 2 2 3 4 4 3 4 5 6 7 7 4 8 7 8 8 8 9 9 -6 10 4 -6 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 746 1 2 8 4 4 4 5 7 7 4 7 8 8 8 9 9 9 -2 10 -- -2 1 2 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 1 2 -4 2 3 6 4 3 64 1 4 5 7 6 3 -- -4 1 2 3 4 5 6 7 64
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 1 9 123 4 4 4 5 6 7 1 -- 1 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 751 64 8 -57 66 4 9 98 28 98 -- -57 4 8 9 28 64 66 98
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 1 2 2 3 4 4 4 5 6 7 6 7 8 8 8 9 9 -6 10 6 1 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -1 -2 -3 -3 -4 -3 -4 -4 -5 -6 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 757 1 2 1 2 2 1 2 3 4 3 0 3 4 3 4 2 4 2 2 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 762 -4 65 0 -3 -3 -3 -4 -4 -4 -4 4 -6 -3 -4 -- -6 -4 -3 0 4 65
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 1 2 2 3 4 4 -6 5 6 7 7 7 8 8 8 9 9 9 10 4 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 765 -1 -2 -3 -3 -2 -4 -6 -6 -3 -3 -3 -- -6 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 769 0 -2 -3 -3 -4 -4 -4 -5 -6 -2 0 -1 -- -6 -5 -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 1 2 2 3 4 4 4 5 6 7 7 7 8 8 8 9 9 9 10 2 -- 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 1 2 8 -3 3 4 4 4 5 7 7 4 7 8 8 8 9 9 9 -2 10 8 -- -3 -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 2 1 2 1 98 2 1 3 2 3 4 3 4 0 3 4 3 4 2 4 2 -- 0 1 2 3 4 98
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 775 1 9 123 2 4 4 5 6 7 4 -- 1 2 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 776 -1 -2 -3 -3 -4 -4 -4 -4 -5 -6 -3 -- -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 778 -1 -2 -3 7 -3 -4 -4 65 -5 -6 -2 0 -3 -1 -1 -- -6 -5 -4 -3 -2 -1 0 7 65
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 782 1 2 1 2 2 1 2 3 4 3 4 0 3 4 2 3 4 2 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 785 1 98 2 2 3 4 4 4 5 7 6 7 8 8 8 9 9 9 10 5 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 787 -4 65 -5 0 -2 -3 -3 -4 -4 -4 -4 4 -6 -3 -4 -- -6 -5 -4 -3 -2 0 4 65
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 1 2 1 2 2 1 2 3 4 3 5 -4 4 0 3 4 3 4 2 4 -- -4 0 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 10 1 2 2 3 4 4 4 5 7 7 7 8 8 8 9 9 -6 10 6 1 -6 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 791 1 2 1 2 1 2 2 1 2 3 4 3 4 4 3 4 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 797 1 2 2 3 4 4 4 5 6 7 7 7 7 -1 8 8 9 2 9 9 3 8 6 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 799 -1 65 -5 0 -2 -3 -3 -4 -4 -4 -4 4 -6 -3 -4 -- -6 -5 -4 -3 -2 -1 0 4 65
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 801 1 2 2 3 4 4 4 5 6 7 7 -1 8 4 8 9 2 9 9 10 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 808 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 9 9 -6 10 4 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 811 -1 9 -6 -2 -3 -3 -4 -4 -4 -5 -4 -5 -6 -- -6 -5 -4 -3 -2 -1 9
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 813 -1 -3 -3 -4 -4 -4 -5 -6 -3 -6 -- -6 -5 -4 -3 -1
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 1 2 2 3 4 8 3 4 5 6 7 7 4 8 7 8 8 8 9 9 -6 10 4 -6 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 818 1 2 2 3 4 4 4 5 6 7 7 7 -1 8 8 8 9 2 9 9 1 8 6 5 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 9 10 6 2 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 1 98 2 2 3 4 4 5 6 7 7 7 8 -3 8 9 9 9 10 9 -- -3 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 1 9 3 4 4 4 5 0 6 7 -- 0 1 3 4 5 6 7 9
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 1 98 2 2 3 4 4 4 5 6 7 6 7 8 8 8 9 9 9 10 8 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 1 2 8 3 4 4 4 5 7 7 4 4 7 8 8 8 9 9 9 -2 10 -- -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 1 2 0 2 0 0 1 3 2 3 4 3 4 3 4 3 10 4 2 4 -- 0 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 1 2 2 3 4 4 3 5 6 7 7 4 8 7 8 8 8 9 9 -6 10 4 -6 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 827 1 2 2 3 4 4 5 6 7 2 -- 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 2 1 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 835 1 9 123 2 4 4 5 6 7 2 -- 1 2 4 5 6 7 9 123
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 837 1 98 2 2 3 4 4 4 5 7 7 6 7 8 8 8 9 9 9 10 5 9 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 839 1 2 8 -3 3 4 4 4 5 7 7 4 7 8 8 8 9 9 9 -2 10 8 7 -- -3 -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 842 1 2 1 2 2 1 2 3 4 3 -4 4 0 4 3 4 2 9 4 3 -- -4 0 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 1 2 2 3 4 4 4 5 6 7 7 7 7 -1 8 8 9 2 9 9 3 8 6 5 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 847 1 98 2 2 3 4 4 4 5 6 7 6 7 8 8 9 9 9 10 -- 1 2 3 4 5 6 7 8 9 10 98
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 64 8 -57 66 4 9 98 28 8 -- -57 4 8 9 28 64 66 98
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 853 4 1 2 2 3 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 1 8 6 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 1 1 2 3 7 4 4 4 5 6 7 7 -1 8 8 9 2 9 9 10 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 1 2 1 2 1 2 1 2 3 4 3 4 3 4 3 4 2 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 862 0 -2 -3 -3 -4 -4 -4 -5 -6 -2 0 -- -6 -5 -4 -3 -2 0
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 864 1 2 8 4 4 4 5 7 7 4 7 8 3 8 8 9 9 9 -2 10 -- -2 1 2 3 4 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 873 1 -3 2 3 3 4 5 6 7 -- -3 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 881 1 2 2 3 4 4 -6 4 6 7 7 7 8 8 8 9 9 9 10 4 -- -6 1 2 3 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 1 9 2 2 3 4 5 4 5 6 7 7 -1 8 4 8 9 2 9 9 10 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 885 64 7 -57 66 4 9 98 28 -- -57 4 7 9 28 64 66 98
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 888 1 9 2 3 4 5 4 5 6 7 7 -1 8 4 8 9 2 9 9 8 6 2 9 -- -1 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 64 8 -57 66 4 8 98 28 -- -57 4 8 28 64 66 98
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 894 1 64 9 123 4 4 5 4 6 7 -- 1 4 5 6 7 9 64 123
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 1 2 0 2 0 0 1 3 2 3 4 3 4 3 3 10 4 2 4 -- 0 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 897 1 2 2 3 4 4 4 5 6 7 7 4 7 8 8 8 9 9 -6 10 8 -- -6 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 1 2 2 3 -1 4 4 5 6 7 2 -- -1 1 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
hep_chunk_0006
echo OK
