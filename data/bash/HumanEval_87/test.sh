source ./solution.sh

# check N [EXPECTED_LINE...] -- [ROW...] X
check() {
  local c=$1; shift
  local want got status
  local -a lines=()
  while [[ $1 != -- ]]; do
    lines+=("$1")
    shift
  done
  shift
  want=$(printf '%s\n' "${lines[@]}")
  got=$(get_row "$@")
  status=$?
  if ((status != 0)); then
    printf 'case %s: got exit status %d with output %q, expected status 0 with output %q\n' "$c" "$status" "$got" "$want"
    exit 1
  fi
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 "0 0" "1 4" "1 0" "2 5" "2 0" -- "1 2 3 4 5 6" "1 2 3 4 1 6" "1 2 3 4 5 1" 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 "0 1" "1 1" "2 1" "3 1" "4 1" "5 1" -- "1 2 3 4 5 6" "1 2 3 4 5 6" "1 2 3 4 5 6" "1 2 3 4 5 6" "1 2 3 4 5 6" "1 2 3 4 5 6" 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 "0 0" "1 0" "2 1" "2 0" "3 2" "3 0" "4 3" "4 0" "5 4" "5 0" "6 5" "6 0" -- "1 2 3 4 5 6" "1 2 3 4 5 6" "1 1 3 4 5 6" "1 2 1 4 5 6" "1 2 3 1 5 6" "1 2 3 4 1 6" "1 2 3 4 5 1" 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 -- 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 -- "1" 2
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 "2 2" -- "" "1" "1 2 3" 3
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 -- "" "" "" "" 10
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 "1 1" -- "1 2 3" "4 5 6" 5
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 "0 1" "0 0" "1 0" -- "1 1" "1 2 3" "4 5 6 7" 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 "0 1" "2 0" -- "1 0 4" "4 8 -1 1" "0" "5 5 5 -3" 0
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 "0 4" "0 3" "0 2" "0 1" "0 0" "1 0" "2 0" "4 2" "4 1" "4 0" -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "" "0 0 0" 0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 "0 2" -- "1 2 3" "4 5 6" "7 8" 3
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 -- 5
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 -- "" "" "" 1
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 "1 2" "2 0" -- "1 2" "2 3 4" "4 5 6 7" "7 8 9 10 11" 4
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 "4 7" "4 6" "4 5" "4 4" "4 3" "4 2" "4 1" "4 0" -- "1 1 1 1" "2 2 2 2 2" "3 3 3" "4 4" "5 5 5 5 5 5 5 5" 5
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 "1 2" "2 0" "3 0" "5 2" -- "1 2" "2 3 4" "4 5 6 6 7" "4 5 6 6 7" "7 8 9 10 11" "2 3 4" 4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 -- "" "" "" 6
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "" "0 0 0" -1
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 "1 1" -- "3 1 2 3" "4 5 6" 5
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 "4 7" "4 6" "4 5" "4 4" "4 3" "4 2" "4 1" "4 0" -- "1 1 1 1" "2 2 2 2 2" "3 3 3" "4 4" "5 5 5 5 5 5 5 5" "2 2 2 2 2" 5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -- "" "" "" "" 6
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 "1 0" -- "" "0 1 1" "" 0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 "1 2" "2 0" -- "1 2" "2 3 4" "4 5 6 7" "7 8 9 10 11" "7 8 9 10 11" 4
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 25 -- "" "0 1 1" "" -1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 "3 2" -- "1 2" "2 3 4" "4 5 6 7" "7 8 9 10 11" 9
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 "2 3" -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "" "-1 0 0 0 0" 3
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 "0 2" -- "1 2 3" "7 8 7" 3
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 30 -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "0 0 0" -1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 "0 4" "0 3" "0 2" "0 1" "0 0" "1 0" "2 0" "3 2" "3 1" "3 0" "4 0" -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "0 0 0" "0 1 2 3 4 5 6 7 8" 0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 "1 1" -- "3 1 2 3" "4 5 6" "3 1 2 3" 5
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -- "0 0 0 0 0" "0 1 2" "0 1 2 3 4 5 6 7 8" "0 0 0" "0 0 0 0 0" "0 0 0" -1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 "2 3" -- "" "" "-3 35 54 0 -3 -92 68 7" "" "" 0
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -- "1 2" "2 3 4" "4 5 6 7" 9
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -- "3 1 2 3" "4 5 6" 8
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 "0 1" "0 0" "1 0" "2 0" -- "1 1" "1 11 3" "1 11 3" "4 5 6 7" 1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 "1 1" "3 1" -- "3 1 2 3" "4 5 6" "3 1 2 3" "4 5 6" 5
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -- "0" 1
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 "0 0" -- "1" 1
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 "0 0" "1 1" "2 3" "2 0" "3 2" "3 1" -- "1 2" "2 1 3" "1 3 2 1" "2 1 1" 1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 7
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 "0 11" "0 9" "0 7" "0 5" "0 3" "0 1" -- "1 5 3 5 7 5 9 5 11 5 13 5" 5
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -- "" "" "" "" "" 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -- "" "" "" "" "" 10
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 "0 0" "1 0" "2 0" "3 0" -- "1" "1" "1" "1" 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -- "1" "1" "1" "1" 2
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 "0 1" "1 1" "2 1" "3 1" "4 1" -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 2
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 -- "2 0" 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
  check 50 "0 2" "1 0" "2 2" "3 0" "4 2" -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 3
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -- "" 1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 52 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 10
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -- "" "" 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 10
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -- "" 0
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 "0 2" "1 0" "2 3" "3 3" "4 0" "5 2" -- "1 2 3" "3 2 1" "1 2 9 3" "1 2 9 3" "3 2 1" "1 2 3" 3
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -- "" "" -98
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 62
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 "0 0" -- "0" 0
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -- "" "" "" "" 1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" -27
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" -27
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -- "" "" "" "" "" 0
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -- "" "" "1" "1" "1" 0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 -- "3 2 1" "1 2 9 3" "1 2 9 3" "3 2 1" "1 2 3" 7
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 -- "1 3 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 62
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -- "4 3 2 5" "2 1 6" -27
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -- "1 2 7" "3 2 1" "1 2 7" "1 2 3" "3 2 1" "1 2" 10
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 -- "3 2 1" "1 2 9 3" "3 2 1" "1 2 3" 8
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 "0 0" "1 0" "2 0" -- "1" "1" "1" 1
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 8
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -- "1 5" "2 1 3" "4 3 2 5" "2 1 6" 10
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 9
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -- "" 7
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 49
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" "2 1 6" 0
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 "0 0" -- "1 0 0" "" "" "" "" "" 1
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 5
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" "2 1 6" 9
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -- "0" 9
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -- "1 2 3" "3 2 1" "1 2 1 3" "1 2 1 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 34
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -- -89
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -- "" "" "" "" "" 2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -- "1 2 3" "1 2 3" "3 2 1" "1 2 3" 5
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -- 10
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 "0 0" "1 1" "2 2" "2 1" -- "1 2" "2 1 3" "2 1 1" 1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 -- "3 2 1" "3 2 2" "1 2 9 3" "3 2 2" "1 2 3" 8
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" -27
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 92 -- "" "" "" "" "" 62
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 -- "" "" "" "" "" "" -98
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 34
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 -- "" 6
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 -- 6
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 "0 11" "0 9" "0 7" "0 5" "0 3" "0 1" -- "1 5 3 5 -66 5 9 5 11 5 13 5" 5
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 "0 2" "1 0" "2 2" "3 0" "4 2" "5 0" -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" "3 2 1" 3
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 -- "4 3 2 5" -27
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
  check 100 -- "1 2 3" "3 2 1" "1 2 1 3" "1 2 1 3" "3 2 1" "1 2 3" "1 2 3" 5
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -- "1 0 0" "" "" "" "" "" 9
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 74
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 103 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" "1 2 3" 4
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" 45
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 106 "0 6" "0 4" "0 3" "0 1" "1 0" -- "0 1 0 1 1 0 1 0" "1 0 0" "" "" "" "" "" 1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" -26
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 "0 0" "1 1" "1 0" "2 1" "3 1" "3 0" -- "1 2" "1 1" "2 1 3" "1 1" 1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 -- "1 2" "2 1 3" "4 3 2 4 5" "4 3 2 4 5" "2 1 6" "2 1 6" 62
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -- "-6 -38 25 3 45" 0
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -- "" "" "" -98
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 -- "" "" "" 0
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 114 "0 1" "1 1" "2 1" "3 1" "4 1" "5 1" -- "1 2 3" "3 2 1" "1 2 3" "3 2 1" "1 2 3" "1 2 3" 2
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -- -1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 -- "" "" 13
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" -73
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -- "" 8
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 -- "1 5" "2 1 3" "4 3 2 5" "2 1 6" 44
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -- "" "" "" "" 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -- "" "" "" -1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -- "" "" "" "" 4
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 "0 0" -- "5" 5
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -- "1 2 3" "4 5 6" "7 8 9" 0
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 "0 2" "0 1" "0 0" "1 2" "1 1" "1 0" "2 2" "2 1" "2 0" -- "1 1 1" "1 1 1" "1 1 1" 1
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 "0 0" "1 0" "2 0" "3 0" -- "1 2 3 4" "1 2 3" "1 2" "1" 1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 -- "" "" "" 5
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 "0 2" -- "1 2 3 4 5" 3
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 "1 0" -- "1" "2" "3" 2
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 131 "3 2" -- "1 2" "2 1 3" "4 3 2 5" "2 1 6" 6
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 133 "0 10" "0 8" "0 6" "0 4" "0 2" "0 0" -- "5 3 5 7 5 9 5 11 5 13 5" 5
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -- "-59 0" 1
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -- "-59 0" 80
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 "4 2" -- "2 1" "1 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 6
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -- "1 0" "1 0" 80
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 139 "0 0" "1 0" "2 0" "3 0" "4 0" -- "1" "1" "1" "1" "1" 1
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -- "1 5 3 5 7 5 9 5 11 5 13 5 3" 0
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 -- "5 3 5 7 5 9 5 11 5 13 5" "5 3 5 7 5 9 5 11 5 13 5" 4
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -- 0
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -- "1 2" "2 1 3" "1 3 2 1" "2 1 1" "1 2" -95
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 -- "1" "1" "1" "1" 9
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 -- "1 5 3 5 7 5 9 5 11 5 13 6 5 3" 0
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 -- "1" "1" "1 1" "1" 2
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -- "2 1" "1 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 7
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -- "1" "1" "1" "1" "1" 2
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -- "1" "1" "1" "1" 0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 -- "2 1" "1 4 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 7
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 -- "1" "1" "" "1" 0
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -- "1" "1" 0
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -- "1" "1" "1 1" "1 2" "1 1" 3
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -- "1" 10
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 -- "2 1" "1 2 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 7
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 "3 3" -- "2 1" "1 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 5
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 "4 3" -- "80 2 1" "80 2 1" "1 2" "80 2 1" "4 3 2 5" "2 1 6" "80 2 1" 5
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 158 -- "2 1" "1 2 2" "2 1" "4 3 2 5" "2 1 6" "2 1" "2 1" 7
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -- 2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 -- "1" "1" "11 1" "1" "1" 2
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -- "2 1" "1 2 2" "2 1" "4 3 2 5" "2 1" 8
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -- "1" "1" "1 1" "1" 7
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 -- "1" "1" "2 1" "2 1" "1" "2 1" 11
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 "4 2" -- "2 0 1" "1 2" "2 0 1" "4 3 2 5" "2 1 6" "2 0 1" 6
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -- "1 2" "2 1 3" "1 3 2 1" "2 1 1" "1 2" -96
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 -- "-59 0" "-59 0" 80
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 "1 0" "2 0" "3 0" -- "" "1" "1" "1" "" 1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 "3 3" -- "2 2" "1 2" "2 2" "4 3 2 5" "2 1 6" "2 2" "2 2" 5
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 -- "1" "1" "11 1" "1" 2
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 -- "1 2" "2 1 3" "1 3 2 1" "2 1 1" "1 2" "1 2" 11
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -- -96
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 -- "1" "1" "11 1" 0
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -- "1" "1" "-59 11 1" 0
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 -- -59
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -- "1 0" "1 0" "1 0" 81
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 "0 0" "1 0" "2 2" -- "1" "1" "-59 11 1" 1
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -- "1" "1 1" "11 1" "1 1" "1" 2
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 "3 3" -- "2" "1 2" "2" "4 3 2 5" "2 1 6" "2" "2" 5
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -- "2 1" "1 2 2" "1 2 2" "2 1" "4 3 2 5" "2 1 6" "2 1" 7
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 181 "0 11" "0 9" "0 7" "0 5" "0 3" "0 1" "1 11" "1 9" "1 7" "1 5" "1 3" "1 1" -- "1 5 3 5 7 5 9 5 11 5 13 5" "1 5 3 5 7 5 9 5 11 5 13 5" 5
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 -- "1" "1" "-59 11 1" 81
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 -- "1" "1" "1" "1" "1" 0
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -- "1" 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 -- "1" "1" "" "1" -28
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -- "1 0" "1 0" -32
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 "0 10" "0 8" "0 6" "0 4" "0 2" "0 0" "1 10" "1 8" "1 6" "1 4" "1 2" "1 0" -- "5 3 5 7 5 9 5 11 5 13 5" "5 3 5 7 5 9 5 11 5 13 5" 5
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -- "1 1" "1" "1" "1" "1 1" "1" 2
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 "1 0" "2 0" "3 0" "5 0" -- "" "1" "1" "1" "" "1" 1
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -- "" "" "" "" "" -32
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 "4 2" -- "2 1 1" "1 2" "2 1 1" "4 3 2 5" "2 1 6" "2 1 1" 6
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 -- "1" "1" "1" 9
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 -- 79
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -- "1" "2 1 3" "1 3 2 1" "2 1 1" "1" -96
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -- "-59" 1
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 -- -58
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 198 -- "1" "1" "" "1" -1
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -- "-59 0" "-59 0" "-59 0" 80
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 "0 0" "4 0" -- "2" "1" "11 1" "1" "2" 2
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 -- "2 1" "4 3 3 2 5" "1 2 2" "2 1" "4 3 3 2 5" "2 1 6" "2 1" "2 1" 7
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 "3 1" -- "1" "1" "1 1" "1 2" "1 1" 2
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 -- "2 1" "1 2 2" "2 1" "4 3 3 2 5" "2 1 6" "4 3 3 2 5" "2 1" "2 1" 7
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 206 -- "2 1" "1 2 2 2" "2 1" "4 3 2 5" "2 1 6" "2 1" "1 2 2 2" "2 1" 7
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -- "1" "0" "1" "0" "1" 2
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 -- "1" "1" "1 1" "79 2" "1 1" 3
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 -- "0" "" "" "" "" -32
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -- "1" "1" "1" "1" 81
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 -- "1 0" "1 0" "1 0" "1 0" 81
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
