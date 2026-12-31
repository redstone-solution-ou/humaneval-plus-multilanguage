source ./solution.sh

# check CASE [EXPECTED...] -- [NUMBER...]
check() {
  local c=$1; shift
  local -a want=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    want+=("$1")
    shift
  done
  shift
  local got status
  got=$(remove_duplicates "$@")
  status=$?
  local IFS=$'\n'
  local expected="${want[*]}"
  if (( status != 0 )); then
    printf 'case %s: got exit status %s with output [%s], expected [%s]\n' \
      "$c" "$status" "${got//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' \
      "$c" "${got//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 --
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 1 2 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 1 4 5 -- 1 2 3 2 4 3 5
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 -- 1 1 2 2 3 3 4 4
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 1 2 3 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 -- 1 1 1 1 2 2 2 3 3 4 4 4
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 -- 1 1 1 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -- -1 0 1 0 -1 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -- 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 1 2 3 4 5 7 8 -- 1 2 3 4 5 6 6 7 8
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 1 2 3 4 5 6 7 8 -- 1 2 3 4 5 6 7 8 9 9 9 9
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 1 2 3 6 7 8 9 -- 1 2 3 4 4 6 7 8 9
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 1 2 3 4 6 7 8 9 -- 1 2 3 4 6 7 8 9
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 1 2 3 7 8 9 -- 1 2 3 4 4 7 8 9
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 1 2 3 4 5 6 7 -- 1 2 3 4 5 6 7 8 9 8 9 9
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 1 2 3 4 6 8 9 -- 1 2 3 4 6 8 9
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 4 -- 2 2 4
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 1 2 3 4 5 6 -1 7 -- 1 2 3 4 5 6 -1 7 8 9 8 9 9
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 1 2 3 6 7 8 9 -- 1 2 3 4 4 6 7 8 4 9
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 2 3 4 6 8 9 -- 2 3 4 6 8 9
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 1 3 7 8 9 -- 1 2 3 4 4 7 8 9 2
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 1 2 3 4 5 6 8 -- 1 2 3 4 5 6 7 8 9 7 9 9 9
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 1 2 3 6 7 8 9 -- 1 2 3 4 4 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -- 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -- 1 1 2 2 3 3 4 4 3
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 2 3 6 7 8 9 -- 1 2 3 4 4 6 1 7 8 9 4
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 1 4 6 7 8 -- 1 2 4 6 7 8 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 -- 1 1 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -- 2 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 1 2 3 5 6 7 -- 1 2 3 5 6 7 8 9 8 9 9
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 3 -- 1 1 1 2 2 3 4 4 4
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 1 7 8 9 -- 1 2 3 4 4 7 8 3 9 2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -- 1 1 1 1 2 2 2 3 3 4 4 4 1 3 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -- 2 1 2 1 1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -- 1 1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -- 1 1 1 1 2 2 3 3 4 4 1
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 1 2 3 4 5 7 -- 1 2 3 4 5 6 7 8 9 6 8 9 9
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 1 2 3 4 5 6 7 8 -- 1 2 3 4 5 6 7 8 9 9 9
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 1 2 3 4 6 8 -- 1 2 3 4 6 7 8 9 7 9 9 9
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 1 2 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 1 2 3 4 5 6 8 -- 1 2 3 4 5 6 7 8 9 7 9 9 9 9
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 3 -- 2 1 2 3 1 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 1 2 3 6 8 9 -- 1 2 3 4 4 6 7 8 9 7
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 2 3 4 5 6 7 8 -- 1 2 3 4 5 6 7 8 9 9 9 9 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 3 -- 1 1 2 2 3 4 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 6 3 -- 1 1 6 2 2 3 4 4
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 1 3 5 6 7 8 -- 1 3 4 5 6 7 8 9 9 4 9
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 1 2 3 6 -- 9 1 2 9 3 8 6 8 9
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -- 1 1 1 1 3 2 2 3 3 4 4 4 1 3 1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 2 -- 1 1 1 1 2 3 3 4 4 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 1 2 3 4 5 7 10 -- 1 2 3 4 5 6 7 8 10 6 8 9 9
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 1 2 3 4 5 7 -- 1 2 3 4 5 6 7 8 9 6 8 9 9 8
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 1 2 3 4 5 6 -- 1 2 3 4 5 6 7 8 7 9 7 9 9 9 8
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 1 2 4 6 7 8 -- 1 2 4 6 7 8
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 1 3 4 5 6 -1 7 -- 1 3 4 5 6 -1 7 8 9 8 9 9
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 1 -- -1 0 0 -1 1
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 1 2 3 5 7 -- 1 2 4 3 4 5 6 7 8 9 6 8 9 9
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -- 1 1 1 1 3 2 2 3 3 4 3 4 1 3 1 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 1 3 7 8 -- 1 2 2 3 4 4 7 8 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -- 2 1 2 2 1 1 1
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 1 2 4 7 8 -- 1 2 4 7 8
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 1 2 3 4 5 7 10 -- 1 2 3 4 5 6 7 8 10 6 8 9 9 9
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 1 2 3 5 6 7 -- 1 2 3 4 5 6 7 4 9 9 9 9
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 1 2 3 4 5 7 -- 1 2 3 4 5 6 7 8 6 8 9 9 9
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 1 0 -- 1 0 2 2 3 3 4 4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 0 10 1 -- -1 0 10 -1 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 0 10 -- -1 0 10 -1 -1
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 2 1 6 7 8 -- 2 1 3 4 5 6 3 7 8 9 9 4 9 5
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 1 2 3 0 8 9 -- 1 2 3 4 4 0 8 9
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 7 -- 1 1 1 1 3 2 2 3 3 4 4 4 1 3 7 1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 1 2 3 4 6 7 8 -- 1 2 3 4 5 6 7 8 9 9 9 9 5
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 1 3 7 8 -- 1 2 3 4 4 7 8 9 2 9
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 3 10 -- 2 2 3 2 10
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 2 -- 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 1 2 3 4 6 -- 1 2 3 4 5 6 7 8 7 9 7 9 9 9 8 5
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 9 3 10 -- 2 9 2 3 2 10
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 1 2 5 7 -- 1 2 4 3 4 5 6 7 8 9 6 8 9 9 6 3
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 1 2 3 4 6 9 -- 1 2 3 4 6 8 9 8
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 1 2 6 7 8 9 -- 1 2 3 4 4 3 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 1 2 4 5 6 -- 1 2 4 5 6 7 8 7 9 7 9 8 9 9 8
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 1 2 3 4 6 7 9 -- 1 2 3 4 6 7 9
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 2 6 7 8 -- 1 2 3 4 4 6 1 7 8 3 4
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 1 2 3 6 7 -- 1 2 3 4 4 6 7 8 9 8 9 9
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 1 -1 3 5 6 7 -- 1 -1 3 4 5 6 7 4 9 9 9 9
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -- 2 1 1 1 3 2 2 3 3 4 3 4 1 3 1 3
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 11 12 13 14 15 16 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -- 1 1 1 2 2 2 3 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 2 8 1 0 9 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -- 10 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 1 -- 2 2 2 2 2 2 2 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 1 3 5 7 9 11 13 15 17 19 -- 1 3 5 7 9 11 13 15 17 19
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -- 1 1 1 2 2 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 0 1 3 5 7 9 11 15 17 19 -- 0 1 3 5 7 9 11 13 15 17 19 13
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 12 -- 12 1 1 2 2 3 3 4 2 4 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 1 5 7 9 11 13 15 17 19 -- 1 5 7 9 11 13 15 17 19
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 8 1 0 9 -- -10 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 12 6 -- 12 1 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 12 3 -- 12 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 6 -- 12 1 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5 12 1 5 2
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -- 1 1 1 2 2 2 3 3 3 4 4 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 -- 1 1 1 2 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 1 5 9 11 13 15 17 19 -- 1 5 7 9 11 13 15 17 19 7
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 12 3 -- 12 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1 -- 2 2 2 2 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 0 1 3 7 9 11 -5 15 17 19 13 -- 5 0 1 3 5 7 9 11 -5 15 17 19 13
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 4 5 8 1 0 9 -- -10 4 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -- 1 1 1 2 2 2 3 3 4 4 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 5 12 9 11 13 15 17 19 7 -- 1 5 12 9 11 13 15 17 19 7 1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 2 1 0 9 -30 -- -10 5 2 5 -10 12 12 1 0 -5 9 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -30 3 14 -- -30 1 1 2 2 3 4 14 4 4 5 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -- 1 1 1 2 2 3 3 4 5 4 5 5 5
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 6 -- 12 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5 12 1 5 2
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -- 1 1 1 2 2 3 3 4 5 4 5 5 5 2
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 5 2 4
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 3 -- 1 1 2 2 3 4 5 4 5 5 5
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 12 0 3 -- 12 1 1 2 5 0 2 3 4 2 4 4 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 0 1 3 5 7 9 11 15 1000 19 -- 0 1 3 5 7 9 11 13 15 1000 19 13
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 0 1 6 -- 12 0 1 2 3 3 4 2 5 4 4 6 5 5 2 5 12 5 2
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 1000 -- 1 1 1 2 2 3 3 1000 4 5 4 5 5 5 2
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 15 -- 1 1 1 2 2 2 15 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2 2
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 12 3 7 -- 12 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 5 2 11 17 8 1 0 9 -30 -- -10 5 2 11 17 -10 8 12 12 1 0 -5 9 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 2 5 4 5 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 0 1 3 5 7 9 20 11 15 17 19 -- 0 1 3 5 7 9 20 11 13 15 17 19 13
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -30 3 14 -- -30 1 1 2 2 3 4 14 4 4 5 5 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 1000 -- 1 1 1 2 2 3 3 1000 4 5 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 12 3 -- 12 1 1 2 5 2 3 4 4 4 5 4 2 5 4 2 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 0 15 -- 1 0 1 1 2 2 2 15 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 1 5 9 13 15 17 19 -- 1 5 7 9 11 13 15 17 19 7 11
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -10 -- 1 -10 1 1 2 2 2 3 3 4 5 4 5 5 5 2 4
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 12 6 3 -- 12 1 1 2 6 2 3 4 2 4 4 5 5 4 2 5 4
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -10 -- 1 -10 1 1 2 2 2 3 3 4 5 4 5 5 5 2 4 2
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 12 3 -- 12 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 12 3 -- 12 1 1 2 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 12 3 -- 12 1 1 2 2 4 2 4 3 4 5 5 4 2 5 4 5 2
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2 3 2
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 0 1 5 7 9 11 15 17 8 -- 0 1 19 5 7 9 11 13 15 17 8 19 13
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 12 13 -- 12 1 1 2 2 3 4 2 4 3 4 5 13 4 2 5 4 5 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 12 3 -- 12 1 1 2 2 3 4 2 4 5 5 5 4 2 5 4
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -- 1 1 1 2 4 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 4 5
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 8 1 0 9 -- -10 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 12
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 12 -- 12 1 1 2 2 3 3 4 2 3 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -30 3 -- -30 1 1 2 2 3 4 14 4 4 14 5 4 2 5 4 5 14
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 5 -- 1 1 1 4 2 4 2 3 3 4 4 4 5
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 12 3 -10 -- 12 1 1 2 5 2 3 -10 4 4 5 4 2 4 4 2 2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 5 12 9 11 13 15 17 7 -- 1 5 12 9 11 13 15 17 19 7 1 19
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 6 -- 12 1 2 2 3 3 4 2 5 5 4 6 5 5 2 5 12 1 5 2
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 6 -- 12 1 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5 12 1 5 3
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 1 5 6 9 11 13 15 17 19 7 -- 1 5 6 9 11 13 15 17 19 7
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 4 3 -- 2 2 2 2 2 2 4 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 13 6 -- 13 1 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 3 -- 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 3 1 -- 2 2 2 2 2 2 3 2 1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 4 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 13 3 -10 -- 13 1 1 2 5 2 3 -10 4 5 4 2 4 4 2 2
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 4 5 8 1 0 9 2 -- -10 4 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 2 -30 12
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2 2 2
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 4 2 5 4 2 12
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 15 -- 1 1 1 2 2 15 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 -- 1 1 1 1 2 2 3 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 4 5 6 9 -- 1 2 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 12 3 -- 12 0 2 5 0 2 3 4 2 4 4 5 5 4 2 5 4 2 5
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 5 2 4 5
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 12 1 -- 12 1 2 5 2 4 2 4 4 5 5 4 2 5 4 2 2
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 1
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 1 3 5 7 9 11 15 17 19 -- 1 3 5 7 9 11 13 15 17 19 13
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 11 14 15 16 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 12 14 15 16 17 13 18 19 20
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 0 1 5 7 9 11 15 17 8 -- 0 1 19 5 7 9 11 13 15 17 8 19 13 19
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2 3 2
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -- 1 1 1 2 2 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 12 1 15 -- 12 1 15 5 2 4 2 4 4 5 5 4 2 5 4 2 2
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 5 4 5
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -30 3 14 -- -30 1 1 2 2 3 4 14 4 4 5 5 4 1 5 4 5
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 5
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 8 1 0 9 -- -10 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 12 20
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 12 20 -- 12 1 1 2 2 3 3 4 2 2 3 20 4 5 5 2 5 2
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 11 14 15 16 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 12 14 15 16 17 13 18 19 20 13
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 12 3 11 6 -- 12 1 1 2 5 2 3 4 2 4 4 11 5 5 4 2 5 4 2 6 2 2
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 5 2 4 3
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 1 5 9 13 12 8 15 17 19 -- 1 5 7 9 11 13 12 8 15 17 19 7 11
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -- 10 10 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 1 -- 2 2 2 2 3 2 3 2 1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 1 2 6 7 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 9 9 9 9 10 11 11 12 11 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 -10 -- 1 -10 1 1 2 3 3 4 5 4 5 5 5 2 4 3
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 4 2 5 4 2 12 4 4
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 5 12 9 11 13 17 19 7 -- 1 5 12 9 11 13 15 15 17 19 7 1
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 6 -- 1 1 2 2 3 3 4 4 4 5 5 6 2
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 1 3 5 4 7 9 11 13 15 17 19 -- 1 3 5 4 7 9 11 13 15 17 19
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 4 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 -- 1 1 1 2 2 2 3 3 4 4 4 5 5
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 1 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 2 9 2 2 3 2
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 4 5 6 9 -- 1 2 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 3 14 16 10 18 19 20 7 10 20 16 18 16
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 10
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 15 -- 1 1 1 2 4 2 15 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 5 12 13 15 17 -- 11 1 5 12 7 11 13 15 17 19 7 1 19 7
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 5 6 8 9 12 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 4 12 14 16 18 19 20 18 10 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 1 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 2 9 2 2 3 2
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 12 3 -- 12 1 1 1 4 2 3 4 4 4 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 5 12 9 10 11 13 17 19 7 -- 1 5 12 9 10 11 13 15 15 17 19 7 1
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 12 -- 12 1 1 2 2 3 3 4 3 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 -- 1 1 1 2 2 2 3 3 4 4 4 5 5 3
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 12 3 -- 12 0 2 5 0 2 3 4 2 4 4 5 5 4 2 5 4 2 5 5
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 13 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 5
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 1 6 9 11 13 15 17 19 7 -- 1 5 6 9 11 13 15 17 19 7 5
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 1 2 6 7 8 10 15 16 17 20 -- 1 2 3 3 3 4 4 19 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 5
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 1 2 6 7 8 10 11 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 12 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 1 3 5 4 1000 7 9 11 13 15 19 -- 1 3 5 4 1000 7 9 11 13 15 19
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 10 11 11 12 3 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 -10 18 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 5 18 4
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 0 1 16 -- 12 0 1 2 3 3 4 2 5 4 4 16 5 5 2 5 12 5 2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 1 5 7 9 11 13 10 15 17 19 -- 1 5 7 9 11 13 10 15 17 19
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 12 6 -- 12 1 1 2 6 2 3 4 2 4 4 5 5 4 2 5 4 3
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 18 9 11 13 17 19 7 -- 1 18 9 11 13 15 15 17 19 7 1
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 2 -30 4 -10 5 6 17 8 9 -- 1 2 3 -30 1 4 -10 5 7 6 17 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 3 6 -- 1 1 2 2 3 2 4 4 4 5 5 6 2
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 12 -- 12 1 1 2 5 2 4 4 2 4 4 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -30 3 -- -30 1 1 2 2 3 4 14 4 4 14 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 12 3 11 -- 12 0 2 5 0 2 3 4 4 4 5 5 11 4 2 5 4 2 5 5
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 4 5 6 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 8 18
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 12 3 -- 12 4 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 12 6 3 15 -- 12 1 1 2 6 2 3 4 2 4 4 5 5 15 2 5 4
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -- 1 1 1 2 2 3 3 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 0 1 3 5 7 9 18 15 1000 19 -- 0 1 3 5 7 9 11 13 18 15 1000 19 13 11
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 0 -- 1 1 1 2 2 3 3 4 5 4 0 5 5 5 2
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 12 3 -- 12 1 1 2 5 2 3 4 2 2 4 4 5 4 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 12 -- 12 1 1 2 2 3 4 3 4 5 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 1 5 7 9 11 17 19 -- 1 3 3 5 7 9 11 13 15 17 19 13 15 13
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 12 3 0 7 -- 12 1 1 2 4 2 3 4 0 2 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 1000 4 -- 1 1 1 2 2 3 3 1000 4 5 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 -10 -- 1 -10 1 1 2 2 2 3 3 4 5 4 5 5 5 2 4 2 2
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 10 -- 1 10 1 1 2 2 3 3 4 5 4 5 5 5
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 12 -- 12 1 1 2 2 3 4 3 4 5 5 5 4 2 5 4 2 1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -- 1 1 1 2 2 2 5 3 3 4 4 4 5 5 3
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -- 1 1 1 2 2 2 3 3 4 4 4 3 5 2 5 3
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 8 1 9 -- -10 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 12 12 20 0
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 -5 -- 1 1 1 2 2 5 3 3 4 4 -5 5 5 3
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 -- 1 1 1 1 2 2 3 3 4 4 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 2 -30 4 -10 5 6 17 8 -- 1 2 3 -30 1 4 -10 5 7 6 17 8 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 8 0 9 -- -10 5 -30 5 -10 8 12 12 0 -5 9 -5 20 20 -30 12 12 20
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 1 6 9 11 13 15 19 7 -- 1 5 6 9 11 17 13 15 17 19 7 5
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 12 3 0 7 -- 12 1 1 2 4 2 3 4 0 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 2 6 8 10 11 15 16 17 19 20 -- 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 12 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3 7
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 1 9 -- -10 5 -30 5 -10 12 12 1 0 -5 9 -5 20 20 -30 12 12 12 20 0
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 5 2 4 3 2
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 3 -- 1 1 2 2 3 4 2 4 4 5 5 4 2 5 4 5 4 1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 6 9 11 15 17 7 -- 1 5 6 9 11 13 15 17 7 5 1 13
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 12 3 0 7 -- 12 1 1 2 4 3 4 4 0 2 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 12 1 -- 12 1 2 5 2 4 2 4 4 5 5 4 2 5 4 2
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 -10 8 1 0 9 -- 5 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 12
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 12 13 -- 12 1 1 2 2 3 4 2 4 3 4 5 13 4 5 4 5 1
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 18 9 11 13 12 17 0 19 7 -- 1 18 9 11 13 12 15 15 17 0 19 7 1
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 5 12 9 11 13 17 19 7 -- 1 5 12 9 11 13 15 15 17 19 7 1 15
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 12 4 -- 12 1 1 2 5 2 3 3 2 3 4 3 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -- 1 1 1 1 2 2 4 3 4 4 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 12 3 20 -- 12 4 1 1 2 2 3 4 2 4 4 5 5 4 20 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2 4
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 10 -- 1 10 1 1 2 2 3 3 4 5 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 3 5 7 9 11 13 14 17 -- 1 3 5 7 9 11 13 14 1 17 19 19
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -- 1 1 1 2 2 2 3 3 3 4 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -- 1 1 1 2 2 2 5 3 3 4 4 4 5 3
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 0 1 6 -- 12 0 1 2 3 3 4 2 5 4 4 6 5 5 2 5 12 5 2 2
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 6 -- 12 1 2 2 3 3 4 2 5 4 4 6 5 5 2 5 12 1 5 2 4
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 1 2 6 7 8 10 15 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 17 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 1 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 9 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 2 6 10 11 15 16 17 19 20 -- 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 8 10 12 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3 7
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 6 -- 1 1 1 2 2 3 3 4 4 5 6 5
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 1 3 5 7 9 15 17 19 -- 1 3 5 7 9 13 15 17 19 13
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 0 1 16 -- 12 0 1 2 3 3 4 2 5 4 4 16 5 5 2 5 12 5 2 4
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 5 4 5 5
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 5 -- 1 1 1 2 2 2 3 3 4 4 4 4 3 5 1
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 12 3 -- 12 1 1 2 2 5 2 3 4 2 4 4 5 5 4 2 5 4 2 1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 0 1 3 5 9 20 11 15 17 19 -- 0 1 3 5 7 9 20 11 13 15 17 19 13 7
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 3 -- 1 1 2 2 3 4 2 4 4 5 5 4 2 4 5 4 1
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -- 1 1 4 1 2 4 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 9 11 13 12 17 0 19 7 -- 1 18 9 11 13 12 15 15 17 0 19 7 1 18
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 1 -- 2 2 2 2 2 2 2 2 1
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 1 2 6 7 8 10 15 19 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 17 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 16 4
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 12 3 0 7 -- 12 1 1 2 4 2 3 4 0 4 4 5 5 4 2 5 4 7 5 1
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 12 3 -30 -- 12 1 1 2 2 3 4 2 4 5 5 5 4 2 5 -30 4
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 1 5 7 9 11 17 19 8 -- 1 3 3 5 7 9 11 13 15 17 19 8 15 13
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 12 3 9 11 -- 12 0 2 5 0 2 3 9 4 4 4 5 5 11 4 2 5 5 2 5 5
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 12 6 -- 12 1 1 2 2 3 3 4 2 5 4 6 5 5 2 5
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 0 -- 5 1 1 1 2 2 3 3 4 5 4 0 5 5 5 2
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 0 15 -- 1 0 1 1 2 2 2 15 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 1 2 6 7 8 10 15 16 17 20 -- 1 2 3 3 4 4 19 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 5 12
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 12 1 -- 12 1 2 2 3 4 2 2 4 3 4 5 5 4 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 5 11 17 8 0 9 -9 -30 -- -10 5 1 11 17 -10 8 12 12 1 0 -5 9 -5 -9 20 20 -30
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 5 12 9 11 17 19 7 -- 1 5 12 9 11 13 15 15 17 19 7 1 13
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 3 5 7 9 11 13 15 17 -- 1 3 5 7 9 11 13 15 1 17 19 19
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 11 14 15 16 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 12 14 15 16 17 13 18 19 20 13 2
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 12 -- 12 1 1 2 2 3 4 2 4 3 4 4 5 4 2 5 4 5 1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 12 3 -30 -- 12 1 1 2 2 3 5 2 4 5 5 5 4 2 5 -30 4
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 10 5 -- 1 1 1 4 2 4 2 10 3 3 4 4 4 5
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -- 1 1 1 2 2 2 3 3 4 4 4 4 5 5
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -5 -- 1 1 1 2 2 3 -5 3 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 -- 1 1 2 3 2 3 4 2 4 3 4 4 5 4 2 5 4 5 1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 5 4 2
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 8 1 0 9 21 20 -- -10 5 -30 5 -10 8 12 12 1 0 -5 9 -5 21 20 -30 12 12
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 4 5 6 9 -- 1 2 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 8 18
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 6 11 14 15 16 17 18 19 20 -- 1 2 3 4 5 3 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 12 14 15 16 17 13 18 19 20 13 2
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 0 1 3 5 9 20 11 15 17 19 -9 -- 0 1 3 5 7 9 20 11 13 15 17 19 -9 13 7
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 12 3 0 7 -- 12 1 1 2 4 3 5 4 4 0 2 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 12 6 16 3 10 15 -- 12 1 1 2 6 2 16 3 4 2 4 4 5 5 10 15 2 5 4 4
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 12 4 -- 12 1 1 5 2 3 3 2 3 4 3 5 5 2 5 5
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 1 -5 9 -- -10 5 -30 5 -10 12 12 1 0 -5 9 5 20 20 -30 12 12 12 20 0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 12 13 -- 12 1 1 2 2 3 4 2 4 3 4 5 13 4 5 4 5 1 1
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 5 12 9 11 17 19 7 -- 1 5 12 9 11 13 15 15 17 19 7 1 13 13
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 12 3 15 14 -- 12 0 2 5 0 2 3 15 4 2 4 4 5 5 4 2 5 14 2 5 5
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 3 -- 1 1 2 2 3 4 2 4 4 5 5 4 4 5 4 1
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 12 3 15 14 -- 12 0 2 5 0 2 3 15 4 2 4 4 5 5 4 2 5 14 2 5 5 5 5
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 19
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 11 1000 -- 1 1 11 2 2 3 3 1000 4 5 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 12 3 -- 12 1 1 2 2 4 2 4 3 4 5 5 4 4 2 4 5
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 0 1 3 5 7 9 10 18 15 1000 19 13 -- 0 1 3 5 7 9 11 10 18 15 1000 19 13 11
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 1 6 11 17 13 -9 18 19 7 -- 1 5 6 11 17 13 -9 18 19 7 5
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 2 4 5 6 8 9 -- 1 2 3 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 19
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 1 2 6 7 10 14 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 9 9 9 9 10 11 11 12 11 12 13 13 13 13 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 1 -- 2 2 2 2 3 2 2 3 2 1
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 15 -- 1 1 1 15 2 2 3 3 4 5 4 5 5 5 2 5 3
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 8 0 -5 9 -- -10 5 -30 5 -10 8 12 12 0 -5 9 20 20 -30 12 12 20
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 12 3 -- 12 1 1 2 5 2 3 4 2 2 4 4 5 4 4 2 4 5 4 2
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 3 -10 -- 1 1 1 2 2 3 4 4 5 4 5 -10 5 5 2 5
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 12 -- 12 1 1 2 2 3 3 4 2 5 4 5 5 5 2 5 4 4 1
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 5 4 5 2
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 1 6 11 17 13 -9 18 19 -5 -30 7 -- 1 5 6 11 17 13 -9 18 19 -5 -30 7 5
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 5 -- 1 1 6 2 2 3 3 4 4 5 6 2
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 8 1 0 9 11 -- -10 5 -30 5 -10 8 12 12 1 0 20 -5 9 -5 20 20 -30 11 12 20
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 0 -- 1 1 4 1 2 4 2 3 3 4 4 0 4 5 5 5
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 12 3 6 -- 12 1 1 2 2 4 2 4 3 4 5 6 4 4 4 5
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -- 1 1 1 2 2 2 3 3 3 4 4 5 5 5 3 5 4
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 -- 1 1 1 2 2 3 3 4 4 4 5 5 5 4
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 3 -- 1 1 2 2 3 4 5 4 2 5 5 5
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 2 6 8 10 11 15 16 17 19 20 -- 2 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 12 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3 7
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 -- 1 1 1 1 2 2 4 3 4 4 4 5 5 5 3 4
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 0 1 3 5 7 9 21 18 15 1000 19 13 -- 0 1 3 5 7 9 11 21 18 15 1000 19 13 11
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 5 4
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 1 5 9 13 12 8 15 18 19 -- 1 5 7 9 11 13 12 8 15 18 19 7 11
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 12 13 -- 12 1 1 2 2 3 4 2 4 3 4 5 13 4 5 5 1 1
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -- 1 1 2 2 2 3 3 4 4 4 4 5 5
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -- 1 1 1 2 2 3 3 4 5 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 2 -- 1 1 1 1 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 2 4 5 6 9 -- 7 1 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 3 14 16 10 18 19 20 7 10 20 16 18 16
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 7 -- 1 1 2 2 3 3 4 2 5 4 5 5 5 2 7 5 4 4 1
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 13 -- 1 1 2 2 3 4 4 3 4 5 13 4 2 5 4 5 1
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 12 15 -- 12 0 2 5 0 2 3 15 4 2 3 4 5 5 4 2 5 2 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 4 5 6 9 -- 1 2 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 3 14 16 10 18 19 20 7 10 20 16 1 18 16 16
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 -- 1 1 1 2 2 3 3 4 5 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 9 11 13 17 19 7 -- 1 9 11 13 15 15 17 19 7 1
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 6 8 11 15 16 17 19 20 -- 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 12 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3 7
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 6 3 15 -- 12 1 1 2 6 2 3 4 2 4 4 5 5 15 2 5 4 12 12
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 12 3 999 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 5 999 4 5 4
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 -10 8 1 9 -- 5 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 0 12
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 12 1 -- 12 1 2 2 2 3 4 2 4 3 4 5 5 4 5 4 5
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 0 1 14 5 7 9 10 18 15 1000 19 13 -- 0 1 14 5 7 9 11 10 18 15 1000 19 13 11
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 0 1 3 9 20 11 15 17 19 -9 -- 0 1 3 7 9 20 11 13 15 17 19 -9 13 7
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 12 3 -- 12 1 1 2 5 2 3 4 2 2 4 4 5 4 4 2 4 5 4 2 2
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -30 3 -- -30 1 1 2 2 3 4 14 4 4 14 5 4 2 5 4 5 14 14
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 14 6 7 8 9 9 9 9 10 11 11 9 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 0 1 6 -- 12 0 1 2 3 3 4 2 4 4 6 4 5 2 5 12 2
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 0 1 3 5 7 9 18 15 1000 19 -- 0 1 3 5 7 9 11 13 18 15 1000 19 13 11 13
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 6 9 11 13 15 17 19 7 -- 1 5 6 9 1 11 13 15 17 19 7 5
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 3 4 7 9 11 13 15 17 19 -- 1 3 5 4 7 9 11 13 15 17 19 5 1
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 4 5 6 9 -- 1 2 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 14 16 10 18 19 20 7 10 20 16 1 18 16 16
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 4 4 2 4 5
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 4 5 2
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 6 3 14 15 -- 12 1 1 2 6 2 3 4 14 2 4 4 5 5 15 2 5 4 12 12
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 -10 18 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 18 4
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 3 8 6 -- 1 1 2 2 3 2 4 4 8 5 5 6 2
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 12 6 13 -- 12 1 1 2 2 3 4 2 4 3 4 6 13 4 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 13 1 -5 9 -- -10 5 -30 5 -10 12 13 1 0 -5 9 5 20 20 -30 12 12 12 20 0
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 0 1 3 5 9 20 11 15 17 19 -- 7 0 1 3 5 7 9 20 11 13 15 17 19 13 7
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 1 5 9 13 15 17 19 -- 1 8 5 7 9 11 8 13 15 17 19 7 11
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 2 19 -- 1 1 1 1 2 3 3 4 4 19 4 5 5
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 12 3 -- 12 1 1 2 5 2 3 4 2 2 4 4 5 4 4 5 4 2
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 14 6 7 8 9 14 9 9 9 10 11 11 9 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 2 -30 4 -10 5 6 17 8 -- 1 2 3 -30 1 4 -10 5 7 6 17 8 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 3
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 17 -10 -- 17 -10 1 1 2 2 3 3 4 5 4 5 5 5 2 4 5 5 5
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 10 3 5 -- 1 1 1 4 2 4 2 10 3 4 4 4 4 5
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 12 3 7 -- 12 1 1 2 1 2 3 4 2 4 4 5 5 4 2 5 4 7 5 4
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 -10 8 1 9 -- 5 5 -30 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 12 0
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 2 4 3 2
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 12 0 4 -- 12 1 1 2 2 3 3 0 3 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 -10 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 2 4 3 2 2
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 1 2 6 7 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 9 9 9 9 10 11 9 11 12 11 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 0 1 3 5 7 9 20 11 15 17 19 -- 0 1 3 5 7 9 20 11 13 15 17 19 13 13
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 5 4 4
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 16
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -1 0 -- 1 1 1 -1 2 2 3 3 4 5 4 0 5 5 5 2
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 9 -- 9 10 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 1 9 3 -- 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 1 -- 3 1 2 2 3 4 2 4 4 5 5 4 2 5
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 12 3 -- 12 4 1 1 2 2 3 4 2 4 4 5 5 4 2 5 5 4
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 1 5 4 1000 7 9 11 13 15 19 -- 1 3 5 4 1000 3 7 9 11 13 15 19
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 1 -- 10 10 10 10 10 10 10 1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 4 5 6 9 14 -- 1 2 3 2 1 4 5 7 6 7 18 9 10 3 12 14 16 18 19 20 18 12 7 16 10 18 19 20 7 10 20 16 1 18 16 16
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 6 3 15 -- 12 1 1 2 6 2 3 4 2 4 4 5 5 15 2 5 4 12 12 4
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -10 3 -- 1 -10 1 1 2 2 2 3 4 5 4 5 5 5 2 4 2
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 0 -- 1 1 4 1 2 4 2 3 3 4 4 4 0 4 5 5 5
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 6 -- 1 1 2 2 3 3 4 4 4 5 5 6 2 2
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 -- 1 1 1 2 2 2 3 3 3 4 4 5 5 3 4
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 0 16 -- 12 0 1 2 3 3 4 1 5 4 4 16 5 5 2 5 12 5 2 4
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 -- 1 1 1 2 2 2 3 3 4 4 4 3 5 2 5 3 1
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 -30 -10 -- -30 1 -10 1 1 2 2 2 3 3 4 5 4 5 5 5 2 4 2 2
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 -10 18 -- 1 -10 1 1 2 2 3 3 4 5 4 5 5 18 4 4
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 -5 -- 1 1 1 2 2 3 3 -5 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 2 4 5 6 8 9 -- 1 2 3 1 4 5 7 6 7 8 18 10 9 10 3 12 14 16 18 19 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 19 3
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 16 -- 1 1 1 2 2 2 3 3 3 4 4 4 5 5 16 3 5 3
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 2 -30 4 -10 5 6 17 8 -- 1 2 3 -30 1 4 -10 5 6 17 8 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 12 1 3 -- 12 1 2 2 2 3 4 2 4 4 5 5 4 2 5 4 5
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 0 -- 1 3 1 4 1 2 4 2 3 3 4 4 0 4 5 5 5 2 4
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 12 3 -- 12 1 1 2 2 4 2 4 3 4 5 5 4 2 5 4 5 2 4
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 -30 -- -30 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 1 5 11 13 15 19 -- 17 1 5 7 9 11 13 15 17 19 7 9
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 7 -- 1 1 2 2 3 3 4 2 5 4 5 5 5 2 7 5 4 4 1 1
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 11 -1 -- 10 10 10 10 11 -1 10 10 10
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 1 5 9 13 12 15 17 19 -- 1 5 7 9 11 13 12 8 15 17 19 7 11 8
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 12 20 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 20 4 5 5
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 4 6 -- 12 1 2 2 3 3 4 2 5 5 6 5 5 2 5 12 1 5 2
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 -- 2 2 2 2 2 2 2 2 1 1
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 1 2 6 7 8 10 15 19 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 17 9 9 9 10 11 11 12 12 12 13 13 13 14 14 15 16 17 18 18 19 16 4
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 -- 2 2 2 2 3 2 3 2 1 1
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 19 20 7 10 20 16 18
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 12 3 -- 12 1 1 2 5 2 3 4 2 4 4 5 5 4 1 2 5 4 2 2 2
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 4 5 6 9 -- 1 2 3 2 1 20 4 5 7 6 7 8 18 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 8 18
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 12 -- 1 1 1 12 2 2 4 3 4 4 4 5 1 4 5 3 4
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 3 6 -- 1 1 2 2 3 2 4 4 5 5 6 2
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 0 3 7 9 11 15 17 19 13 -- 5 0 1 3 5 7 9 11 1 15 17 19 13
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 6 3 14 15 -- 12 1 1 2 6 2 3 4 14 4 4 5 5 15 2 5 4 12 12 4
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 16 -- 1 1 1 2 2 2 3 3 3 4 4 4 5 5 16 3 5 3 4
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 1 5 4 5 4
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 12 3 999 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 5 999 4 4 4
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 12 6 -- 12 1 1 2 2 2 6 4 2 4 4 5 5 4 5 4 2
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -9 0 -- 1 1 4 -9 2 4 2 3 3 4 4 4 0 4 5 4 5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 1 3 5 7 9 11 15 17 -- 1 3 5 7 9 11 13 15 17 19 13 19
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 2 1 -31 9 -30 -- -10 5 2 5 -10 12 12 1 -5 -31 9 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 5 8 1 9 -- -10 5 -30 -10 8 12 12 1 0 0 -5 9 -5 20 20 -30 12 12 12
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 3 5 4 1000 7 9 11 13 15 19 -- 3 5 4 1000 7 9 11 13 15 19
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -30 3 999 -- -30 1 1 2 2 3 4 14 4 999 14 5 4 2 5 4 5 14
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 12 3 -- 12 1 1 1 4 2 3 4 4 4 5 4 2 5 4 2 5
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 -31 -- 2 2 2 2 2 2 2 2 -31 1 1
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 12 999 5 0 -10 -- 12 1 1 2 2 3 999 4 2 4 3 4 5 4 4 0 4 -10
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 12 3 13 -- 12 1 1 2 2 4 4 3 4 5 13 5 4 4 2 4 5
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 1 2 6 7 8 15 17 19 -- 1 2 3 3 3 4 4 5 5 10 5 5 6 7 8 3 9 9 9 10 11 11 11 12 12 12 13 13 13 14 14 15 16 17 18 18 19 16 4 12
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -10 999 18 -- 1 -10 1 1 2 2 3 3 4 5 4 5 999 5 18 4 4 1
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 12 3 0 7 -- 12 1 1 2 4 2 3 4 0 4 4 5 4 2 5 4 7 5 1
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 1 2 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 6
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 12 3 999 9 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 5 999 9 4 4
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 13 1 3 0 7 -- 13 1 2 2 4 3 5 4 4 0 2 4 4 5 5 4 2 5 4 7 5
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 1000 -- 1 1 1 2 2 2 3 3 3 1000 4 4 5 5 3 4
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 5 12 9 11 8 17 19 7 -- 1 5 12 9 11 13 15 15 8 17 19 7 1 13
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 6 -- 12 1 1 2 2 3 3 4 2 5 4 4 6 5 5 3 2 5 12 1 5 2
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -- 1 1 1 1 2 3 3 2 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 12 3 9 11 -- 12 0 2 5 0 2 3 9 4 4 4 4 5 5 11 4 2 5 5 2 5 5
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 12 3 -- 12 2 1 1 2 2 4 2 4 3 4 5 5 4 2 5 4 5 2 4
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 13 3 1 -- 2 2 2 2 2 13 3 2 1
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 6 3 15 -- 1 1 2 6 2 3 4 2 4 4 5 5 15 2 5 4 12 12 4
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 12 3 -- 12 1 1 2 2 2 3 4 2 4 4 5 5 4 2 1 5 4 5
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -9 0 -- 1 1 4 -9 2 4 2 3 3 4 4 4 0 4 5 4 1 5
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 12 4 15 -- 12 1 1 5 2 3 3 2 3 4 3 5 5 2 5 15 5
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 12 3 11 1 -- 12 0 2 5 0 2 3 4 4 4 5 5 5 11 4 2 5 4 1 5 5 5
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 2 4 5 6 9 -31 12 -- 7 1 3 2 1 4 5 7 6 7 18 9 10 3 -31 14 16 18 19 20 18 12 7 3 14 16 10 18 19 20 7 10 20 16 18 16
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 8 1 -- 2 2 2 2 8 2 2 2 2 1
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 9 11 13 12 15 17 0 19 7 -- 1 18 9 11 13 12 15 17 0 19 7 1 18
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 12 3 0 8 -- 12 1 1 2 4 2 3 4 0 2 4 5 5 4 2 5 4 8 5 4
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 1 5 7 9 11 13 10 15 16 19 -- 1 5 7 9 11 13 10 15 16 19
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 14 14 15 16 17 18 18 19 20 16 9
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1 9 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 2 9 2 2 3 2 2 2
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -10 -- 1 -10 1 1 2 2 2 3 3 5 4 5 5 5 2 4 2 2
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 1 5 7 9 11 15 17 8 6 0 -- 1 19 5 7 9 11 13 15 17 8 6 0 19 13
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 6 -- 12 1 2 2 3 3 4 2 5 5 4 6 5 5 2 5 12 1 5 2 4
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 5 12 11 17 19 7 -- 1 5 12 11 13 15 15 17 19 7 1 13 13
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 1 2 6 7 8 10 11 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 13 12 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 3
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -- 1 1 1 2 2 2 3 4 4 4 3 5 2 5 3 1
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 2 4 5 6 9 -10 -- 1 2 3 3 1 20 4 5 7 6 7 8 18 9 10 3 12 14 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 -10 16 8 18
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 -5 -- 1 1 1 2 2 3 -5 3 4 4 5 5 5 1
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 3 1000 -- 1 1 1 2 2 3 1000 4 5 4 5 5 5 2 5
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 1 6 16 3 10 15 -- 1 2 6 16 3 4 2 4 4 5 5 10 15 2 5 4 4
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -10 -5 -- 1 -10 1 1 2 2 3 3 4 5 4 5 -5 5 5 2 4 5
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 6 11 14 15 16 17 18 19 -- 1 2 3 4 5 3 7 8 9 10 1 2 3 4 5 6 7 8 9 10 11 12 13 12 14 15 16 17 13 18 19 13 2
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 -10 6 -- 1 -10 1 1 2 2 3 3 4 5 4 5 6 5 2 4 3
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 7 6 -- 12 1 1 7 2 2 3 3 4 2 5 4 4 6 5 5 2 5 12 1 5 3
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 6 11 17 7 -- 1 5 6 9 11 13 9 17 7 5 1 13
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -10 18 -- 1 -10 1 1 2 2 3 3 4 2 5 4 5 5 18 4
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 2 19 -- 1 1 4 1 1 2 3 3 4 19 4 5 5
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 12 3 6 9 -- 12 1 1 2 2 4 2 4 3 4 6 5 4 9 2 5 4 5 2
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -6 8 0 9 -- -10 -6 5 5 -10 8 12 12 0 -5 9 -5 20 20 20 12 12 20
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 4 5 6 9 15 12 -- 1 2 3 2 1 20 4 5 7 6 7 8 18 9 10 3 15 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 8 18 19
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 0 16 -- 12 0 1 2 3 3 4 1 5 4 4 16 5 5 2 5 12 5 2 4 2
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 3 4 7 9 13 15 17 19 -- 1 3 5 4 7 9 11 13 11 15 17 19 5 1
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 16 -- 1 1 1 2 2 3 3 3 4 4 4 5 5 16 3 5 3
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 12 1 15 9 -- 12 1 15 5 2 9 2 4 4 5 5 4 2 5 4 2 2
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 1000 -- 1 1 2 2 2 3 3 3 1000 4 4 5 5 3 4 5
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 2 4 5 6 8 9 999 -- 1 2 3 1 4 5 7 6 7 8 18 10 9 10 3 12 14 16 18 19 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 19 999
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 -10 -- 1 -10 1 1 2 2 2 3 3 4 5 4 5 5 5 2 4 2 2 5
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -- 1 1 2 2 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 4 -- 1 1 1 2 2 3 3 5 4 5 5 5 3
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 12 6 9 -- 12 1 1 2 3 4 2 4 3 4 6 5 4 9 2 5 4 5 2 2
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 2 19 -- 1 1 4 1 1 2 3 3 4 19 4 5 5 5 1
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -10 18 -- 1 -10 1 1 2 2 4 4 2 5 4 5 5 18 4 4
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -30 -- -30 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 12 -10 -- 12 1 3 1 2 5 2 3 -10 4 4 5 4 2 4 4 2 2
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 12 -- 12 1 1 2 2 3 4 2 4 3 4 5 5 4 4 2 20 4 5 5 20
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 1 5 1000 7 9 11 13 15 19 -- 1 3 5 4 4 1000 3 7 9 11 13 15 19 3
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 0 1 3 5 7 9 11 10 19 -- 0 1 3 5 7 9 11 1000 13 10 1000 19 13 1000
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 8 5 -- 1 8 1 1 2 2 2 3 3 4 4 4 3 5 1
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 0 1 3 5 7 9 21 18 15 19 13 11 -- 0 1 3 5 7 9 21 18 15 19 13 11
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 6 11 3 15 -- 1 1 2 6 11 3 5 2 4 4 5 5 15 2 5 4 12 12 4
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -- 2 2 2 2 3 2 3 2 1 1 2
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 0 1 3 5 9 20 15 17 19 -9 -- 0 1 3 5 7 9 20 11 13 15 17 19 -9 13 7 11
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 1 -- 1
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 1 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 1 4 7 -- 1 2 3 2 4 3 5 5 6 6 7 8 8 8 9 9 9 9
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 3 4 0 -- -1 -2 3 4 -1 0 -2
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -- 1 -1 0 1 -1 0
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -- 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -- 1 2 2 1 4 4 4 4
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 11 -- 10 10 10 10 9 9 10 11 10
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 2 8 1 0 9 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 -- 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 7 3 -- 2 2 2 2 2 2 2 7 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 1 3 5 7 8 11 15 1000 -- 1 3 5 7 8 11 13 15 1000 13
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 1 2 6 7 8 10 15 16 1000 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 18
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -- 1 1 1 2 2 2 3 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 1 2 6 7 8 10 15 16 1000 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20 11
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 3 1 -- 2 2 2 3 2 2 2 1
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 11 -- 10 11 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 1 3 5 7 9 13 15 17 19 -- 1 3 5 7 9 13 15 17 19
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 -- 10 10 10 9 9 10 10 10
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 -- 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 1
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 0 -- 10 0 10 10 9 10 10 10 9
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 4 5 6 8 9 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 11 13 -- 10 11 10 13 10 10 10 10
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 1 3 5 7 9 11 13 15 19 -- 1 3 5 7 9 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 -- 1 1 2 2 2 3 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 12 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 0 9 8 5 -- 0 10 10 9 10 8 10 10 5 10
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 0 9 8 5 -- 0 10 10 9 10 8 10 10 5 10 10
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 6 7 8 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 1 2 6 7 8 10 15 16 17 19 0 -- 1 2 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 0 12
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 2 8 1 0 9 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 -10
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 1 3 7 8 11 15 1000 -- 1 3 7 8 11 13 15 1000 13
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 1 2 5 7 9 11 13 15 17 -- 1 2 5 7 9 11 13 15 17 19 19
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 13 -- 10 11 10 13 10 10 10 11
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 1 2 6 7 8 11 15 16 17 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 20
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 3 8 1 0 9 -30 -- -10 5 2 3 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 -10 2
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 1000 3 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 1 2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 11 -- 10 11 10 10 10
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 0 1 -- 2 2 2 2 2 2 2 0 1
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 6 7 8 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 6 7 8 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 9 -- 1 1 2 2 9 2 3 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 1 6 7 8 10 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 1 3 5 7 9 11 13 15 19 -- 1 3 5 18 7 9 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 4 5 6 8 9 15 14 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 15 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 4 5 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 6
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 2 8 1 0 9 7 -- -10 5 2 5 -10 8 12 12 1 -5 0 -5 9 -5 20 20 7 12
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 4 5 6 8 9 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 2
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 1000 0 3 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 0 2 2 2 2 3 2 2 1 2 2
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 6 7 8 10 14 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 18 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 0 9 -5 11 8 5 -- 0 10 10 9 -5 11 8 10 10 5 10 10 10
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 0 9 -- 10 0 10 10 9 10 10 10 10
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 18 1 -- 2 2 2 2 2 2 18 1
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 1 3 5 -5 7 9 11 13 15 19 -- 1 3 5 -5 7 9 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 1 2 6 7 8 10 15 16 1000 18 19 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 19 20
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 11 -- 10 11 10 10
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 -- 10 11 13 10 10 10 11 13
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 20 -- 20 10 10
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 4 5 8 9 -- 1 2 3 2 1 4 5 7 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 13 -- 10 11 10 13 10 10 10 11 10
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 1 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 0 6 -- 10 0 10 10 9 9 10 6 10 10
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 4 3 1 -- 2 2 4 3 2 2 2 1
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 13 -- 10 11 10 13 10 10 11 10 11 10
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 11 -- 10 10 10 11 10 10 10
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 3 5 -5 7 9 0 11 13 15 19 -- 3 5 -5 7 9 0 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 7 11 -- 7 10 10 10 10 9 9 10 11 10
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 1 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 11 -- 10 10 10 10 9 9 11 10 10
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 9 8 17 -- 0 10 10 9 10 8 10 10 17 0 10 10
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 0 -- 10 0 10 10 9 9 10 10 10
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 1 2 6 7 8 11 15 16 17 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 10 10 11 12 12 12 10 13 13 13 13 14 14 15 16 17 18 18 20
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 11 12 13 14 15 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 16 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 3
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 0 9 -- 10 0 10 10 9 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 0 9 15 -- 10 0 10 10 9 10 10 10 10 15 10 10
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 4 6 7 8 10 14 16 17 19 20 -- 1 1 3 3 4 3 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 18 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 9 -- 1 1 2 2 9 2 3 3 3 3 3 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 9 -- 10 11 9 13 10 10 10 11 13
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 4 6 7 8 14 16 17 19 20 -- 1 1 3 3 10 4 3 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 18 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 -10 -- 1 1 1 3 2 2 2 3 3 -10 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 1 3 5 7 8 11 -- 1 3 5 7 8 11 13 13
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 0 -- 10 0 10 10 9 9 10 10 10 10 9
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 0 -- 10 0 10 9 9 10 10 10 10 9 10
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 1 3 5 7 9 11 13 15 19 16 -- 1 3 5 18 7 9 11 13 15 18 19 16 18
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 13 -- 10 10 10 10 13 10
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 1 2
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 1 6 7 8 10 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 18
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 0 9 -5 11 8 5 -- 0 10 10 9 -5 11 8 10 10 5 10 10 10 10
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 9
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 0 15 -- 10 0 10 9 9 10 10 10 10 15 10 10
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 1 3 7 8 11 15 1000 10 -- 1 3 7 8 11 13 15 1000 10 13
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 2 8 1 0 9 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 -10
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 2 1001 8 1 0 9 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 -5 9 -5 20 20 -30 -10
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 1000 -- 1000 10 10 10 10 9 9 11 10 10 11 10
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 1 2 6 7 8 10 15 16 1000 18 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 20 20
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 1 2 6 7 8 10 16 1000 18 19 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 19 20 15
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 1 6 7 8 10 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 11 12 12 12 13 13 13 14 14 15 16 17 18 19 20 18
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 -- 10 10
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -30 9 8 17 -- 0 -30 10 9 10 8 10 10 17 0 10 10
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -- 10 10 10 10 9 9 11 10 11 10 11
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 1 3 7 9 13 15 16 19 -- 1 3 5 7 9 13 15 16 5 19
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 0 8 -- 0 10 9 10 9 8 10 10 5 10 10 5
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 0 15 -- 10 0 10 9 9 10 10 10 10 15 10 10 10
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 1 2 5 7 9 11 15 17 -- 1 2 5 13 7 9 11 13 15 17 19 19 13
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 3 1 -- 2 2 4 3 4 2 2 2 1
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 9 8 17 -- 0 10 10 9 10 8 10 10 17 0 10 10 10
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 1 3 7 8 11 15 1000 -- 1 3 7 8 11 13 10 15 1000 10 13 10 13
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 14 11 -- 14 10 11 10 10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 0 -- 10 0 10 9 9 10 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 1000 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 2 2 2 2 2 3 2 2 1 2
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 1 2 6 7 8 15 16 1000 18 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 20 20 10
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 6 11 12 13 14 15 16 17 18 19 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 4 5 7 8 9 10 11 12 13 14 15 16 17 18 19 20 20
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 0 11 6 -- 10 0 11 10 9 9 10 6 10 10
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 13 9 -- 10 11 10 13 10 9 10 11 10 10
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 11 6 -- 10 0 11 10 9 9 10 6 10 10 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 -10 -- 1 1 1 3 2 2 2 3 -10 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 1 7 8 10 11 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 6 12 12 12 13 13 13 14 14 15 16 17 18 19 20 18
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 1 3 5 -5 7 9 11 13 15 -- 1 3 5 -5 7 9 11 13 15 18 18
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 1 3 7 9 13 15 16 -30 19 -- 1 3 5 7 9 13 15 16 -30 5 19
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 2 4 5 6 8 9 15 14 -- 1 2 3 16 1 3 4 5 7 6 7 8 9 10 3 12 15 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 19 10 20 18 12
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 1 6 7 8 10 15 16 17 19 20 -- 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 9 -- 1 1 2 2 9 2 3 3 3 3 3 4 4 5 5 5 3 2
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 1 3 7 8 11 15 1000 13 -- 1 3 7 8 11 15 1000 13
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 1 3 5 7 8 10 15 1000 -- 1 3 5 7 8 10 13 15 1000 13
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 13 -- 10 11 10 13 11 10 10 11 10 11 10 10
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 1 2 6 7 10 15 16 17 19 20 -- 1 2 3 8 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 3 15 16 17 18 18 19 20 9
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 1000 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 2 2 2 2 2 3 2 2 1 2 2
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 14 16 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 0 -10 -- 0 10 10 9 -10 10 10 10 9
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 1 2 6 7 8 15 16 17 20 -- 1 2 3 3 3 11 4 4 5 5 5 5 6 7 8 9 9 9 9 10 10 11 12 12 12 13 14 13 13 14 14 15 16 17 18 18 20
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 18 2 7 8 1 0 9 -30 1000 -- 18 -10 5 2 7 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 1000 -10
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 2 8 1 9 20 10 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 10 -30 12 -10 0
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 1 6 -- 1 6 2 2 2 3 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 0 9 -- 10 0 10 10 9 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 1 3 5 7 12 11 13 15 19 -- 1 3 5 7 12 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 1 7 8 10 11 14 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 6 12 12 12 13 13 13 14 15 16 17 18 19 20 18 13
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 0 -- 10 0 10 9 10 10 10 10 10 9
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 3 5 -5 7 0 11 -30 13 15 19 -- 3 5 -5 7 9 0 11 -30 13 15 18 19 18 9
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 0 15 -- 10 0 9 9 10 10 10 10 15 10 10 10
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 2 7 8 1 9 -30 1000 -- -10 5 2 7 5 -10 8 12 12 1 0 -5 9 -5 0 20 20 -30 1000 -10
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 3 5 -5 7 9 20 11 13 15 19 -- 3 5 -5 7 9 0 20 11 13 15 18 19 0 18 18
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 4 5 6 8 9 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 2 7
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 2 -5 4 5 8 9 15 14 -- 1 6 2 -5 3 16 1 3 4 5 7 6 7 8 9 10 3 12 15 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 19 10 20 18 12 16 18
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 9 6 -- 1 9 6 2 2 2 3 3 3 4 4 4 5 5 5 1
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 14 16 18 19 20 7 10 20 16 18 12 12
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 1000 3 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 1 2 2
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 1 3 7 9 13 15 16 -30 6 -- 1 3 5 7 9 13 15 16 -30 5 6
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 2 4 5 6 8 15 14 -- 1 2 3 16 1 3 4 5 7 6 7 8 9 10 3 12 15 9 16 18 19 20 18 10 12 7 14 16 10 18 19 3 20 7 19 10 20 18 12
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 1 2 5 7 9 11 13 15 -5 -- 1 2 19 5 7 9 11 13 15 -5 19 19
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 1 3 5 7 9 11 13 15 19 -- 1 3 5 18 7 9 11 13 15 18 19 18 18
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 0 8 15 -- 10 0 10 9 8 9 10 10 10 10 15 10 10 10
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 1
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 1 6 9 -- 1 6 2 2 2 3 3 3 4 4 9 5 5 5
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 1 3 4 7 1001 13 15 16 -30 5 19 -- 1 3 4 7 1001 13 15 16 -30 5 19
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 1 2 6 7 8 10 16 1000 18 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 20 15
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -- 10 11 13 10 10 10 11 13 13
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 1 6 7 8 10 14 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 4 5 6 8 9 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 2 3
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 11 -- 10 11 10 10 10 10
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 13 1 -- 10 11 10 13 10 10 1 11 10 11 10 10
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 11 13 -- 10 11 10 13 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 1 3 7 9 15 16 -30 6 -- 1 3 5 7 13 9 13 15 16 -30 5 6
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 7 11 -- 7 10 10 10 10 9 9 10 11 10 9
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -30 11 9 8 17 -- 0 -30 11 10 9 10 8 10 10 17 0 10 10
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 0 9 -- 0 10 10 9 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 1 2 7 8 11 15 16 17 20 -- 1 6 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 20
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 0 8 -- 10 0 10 9 8 9 10 15 10 10 10 15 10 10 10
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 1000 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 2 2 2 2 2 3 2 2 1 2
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 1 7 10 11 15 16 17 19 20 -- 8 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 6 12 12 12 13 13 13 14 14 15 16 17 18 19 20 18
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 3 8 1 9 19 20 -30 2 -- -10 5 3 5 -10 8 12 12 1 -5 9 -5 19 20 -30 12 -10 2
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 6 -- 10 10 10 10 6 10
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 2 1001 8 1 0 9 20 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 -5 9 -5 20 -30 -10
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 1 5 -- 2 1 2 2 2 2 2 5 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 3 2 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 2 8 1 0 9 20 -4 14 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 -4 14 -30 12 -10
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 2 4 5 8 9 -- 1 2 3 1 4 5 7 6 7 8 9 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 6
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 1 2 6 7 8 15 16 1000 18 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 20 20 10 4
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 2 -10 8 1 0 -30 -- 5 2 5 -10 8 12 12 1 0 -5 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 9 -- 1 1 2 2 9 2 3 3 3 3 3 4 4 5 5 5 3 2 3 1
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 1 3 7 13 15 16 -30 19 -- 1 3 5 7 13 15 16 -30 5 19
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 4 9 11 12 13 14 15 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 10 1 2 3 16 5 5 6 7 8 10 11 12 13 14 15 16 17 18 19 20 3
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -4 -- 1 1 1 -4 2 2 2 3 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 9 -- 10 11 13 10 10 10 11 9 13
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 6 -- 1 6 2 2 2 3 3 3 4 4 4 5 5 5 1
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 2 4 5 6 8 9 15 14 -- 1 2 3 16 1 3 4 5 7 6 7 8 9 10 3 12 15 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 19 10 20 18 12 3
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 0 15 -- 10 0 9 9 10 10 10 10 15 10 10
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 11 12 -- 10 10 11 10 12 10
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 3 5 -5 7 0 6 11 -30 13 15 19 -- 3 5 -5 7 9 0 6 11 -30 13 15 18 19 18 9
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 1 2 6 7 8 10 16 1000 18 19 -- 1 2 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 19 20 15
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 999 3 8 1 9 19 20 -30 2 -- 999 5 3 5 -10 8 12 12 1 -5 9 -5 19 20 -30 12 -10 2
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 1 3 5 7 9 13 15 19 -- 1 3 5 18 7 9 11 11 13 15 18 19 18 18
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 9 8 11 -- 10 10 10 10 9 8 11 10 10
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 3 5 -5 7 9 20 11 13 16 19 15 -- 3 5 -5 7 9 0 20 11 13 16 18 19 0 15 18
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 2 4 5 8 9 19 -- 1 18 3 2 1 4 5 7 7 8 9 10 12 14 16 18 19 20 18 10 12 3 14 16 10 18 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 1 2 6 7 8 10 15 16 1000 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20 11 18
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 1 2 6 7 8 11 15 16 17 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 20 5
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -- 10 10 10 10 9 9 10 11 10 11
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 1 6 7 8 10 14 15 16 17 19 0 -- 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 15 16 17 18 18 19 0 12
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 7 10 6 -- 7 10 6
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 2 8 1 0 9 6 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 6 20 -30 12 -10
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 7 8 5 10 -- 7 8 5 10 6 6
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 1 2 6 7 8 10 15 16 1000 20 -- 1 2 19 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 3 5 -5 7 6 11 -30 15 19 -- 3 5 -5 7 9 0 6 11 -30 13 15 18 19 18 9 13 0
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 3 7 8 15 1000 -- 11 10 3 7 8 11 13 10 15 1000 10 13 10 13
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -4 1 3 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 -4 2 2 2 2 1 2 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 9 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 6 -- 1 9 6 2 2 2 3 3 3 4 4 5 5 5 1 9
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 2 7 8 1 9 -30 14 11 -- -10 5 2 7 5 -10 8 12 12 1 0 -5 9 -5 0 20 20 -30 14 -10 11 -10
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 14 -- 2 2 14 2 2 2 2
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 3 0 -- 3 10 0 10 9 9 10 10 10 10 9 10
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 7 11 -- 7 10 10 10 10 9 9 10 11 10 9 10 9
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 1 -30 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 -30 2 2 2 2 2 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 7 11 -- 7 10 10 10 10 9 9 10 11 10 9 10 9 10
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -30 9 8 17 -- 0 -30 10 9 10 8 10 10 17 0 10 10 10
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -4 6 -- 10 10 10 -4 6 10 10
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 6 7 8 10 15 16 17 19 20 -- 1 3 4 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 11 12 12 13 13 13 13 14 14 15 16 17 18 19 20 18 1
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 1 5 -- 2 1 2 2 2 2 2 5 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 3 2 2 3
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 6 7 8 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 4
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 1 3 5 7 8 10 15 1000 -- 1 3 5 7 8 13 10 13 15 1000 13
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 13 0 -- 10 11 10 13 10 10 0 10 11
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 13 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 9 -- 1 1 2 9 2 3 3 3 3 3 4 4 5 5 5 3 2 3
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 6 7 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 4 8
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 6 7 8 10 15 16 17 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 19
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 1 3 5 7 12 11 13 15 19 -- 1 3 5 7 12 11 13 15 18 19 18 18
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 2 4 5 8 9 -- 1 2 3 1 4 5 7 6 7 8 9 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 6 12
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 4 8 9 -- 1 2 3 2 1 3 4 6 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 2 7
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 14 16 18 19 20 7 10 20 16 18 12 12 20
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 0 -- 10 0 10 10 9 9 10 10
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 4 5 6 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 10 3 12 14 16 18 19 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 -- 10 10 11 10 12 10 10 12 11
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 4 5 6 8 9 1000 -- 1 2 3 2 1 3 4 5 7 6 7 8 9 10 3 12 14 16 18 19 20 18 10 1000 7 3 14 16 10 18 19 20 7 10 20 16 18 12
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 1 3 7 9 15 16 -30 6 -- 1 3 5 7 13 9 13 15 16 -30 5 6 5
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 1 2 6 7 8 11 15 16 17 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 10 10 11 12 12 12 10 13 13 13 13 14 14 15 16 17 18 18 20 13
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -4 -- 1 2 1 -4 2 2 2 3 3 3 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 3 5 -5 7 0 6 11 -30 8 13 15 19 -- 3 5 -5 7 9 0 6 11 -30 8 13 15 18 19 18 9
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 6 -- 10 10 10 6 10
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 2 8 1 0 9 7 -- -10 5 2 5 -10 8 12 12 1 -5 0 -5 9 -5 20 20 7 12 -10
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 1 2 6 7 8 10 15 16 17 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 19 9 9 9 9 10 11 11 12 12 12 13 12 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 1 5 999 -- 2 1 2 2 2 2 2 5 999 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 3 2 2 3
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 999 3 8 1 19 20 -30 2 -- 999 5 3 5 -10 8 12 12 1 -5 5 -5 19 20 -30 12 -10 2
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 1 7 8 10 11 14 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 13 18 6 12 12 12 13 13 13 14 15 16 17 18 19 20 18 13
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 0 -- 10 0 9 9 10 10 10 10 10 10
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 1000 -- 2 1 2 1000 2 2 2 2 2 2 2 2 2 2 2 2 2 2 3 2 2 2 2 1 2 2 3 2 2 1 2 2 3
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0 11 1001 -- 10 0 11 10 9 9 10 1001 10 10
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 7 8 5 10 6 -- 7 8 5 10 6
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 1 3 5 -5 7 9 11 15 19 -- 1 3 5 -5 7 9 11 13 15 18 19 18 13
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 1 7 8 10 11 14 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 18 6 12 12 12 13 13 13 14 15 16 17 18 19 20 18 13 5
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 2 1001 1 0 9 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 -5 9 -5 20 20 -30 -10 8
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 7 11 -- 7 10 10 10 10 9 9 9 10 11 10 9
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 3 5 7 9 13 15 19 20 -- 1 3 5 18 7 9 11 11 13 15 18 19 20 18 18 1
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 2 4 5 8 9 -- 1 2 3 1 4 5 7 6 7 8 9 12 14 16 18 19 20 10 12 7 3 14 16 10 18 19 20 7 6 10 20 16 18 12 6 12 20 7
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 1 5 -5 7 9 11 13 15 -- 1 3 5 -5 7 9 3 11 13 15 18 18 18 18
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 1 3 6 7 8 11 -- 1 3 6 7 8 11 13 13
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -- 10 10 10 11 9 9 10 11 10
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -- 10 11 10 13 10 10 10 11 10 13
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 1 2 5 7 9 11 15 -5 -- 1 2 19 5 7 9 11 13 15 -5 19 19 13
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 999 3 8 1 19 -6 20 -30 2 -- 999 5 3 5 -10 8 12 12 1 -5 5 -5 19 -6 20 -30 12 -10 2
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1 2 5 7 9 15 17 -- 1 2 5 13 7 9 11 13 15 17 19 19 13 11
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 4 5 8 9 -- 1 2 3 2 1 4 5 7 6 7 8 9 12 14 16 18 19 20 18 10 12 7 3 14 16 10 18 19 20 7 10 20 16 18 12 6 10 10
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -- 10 10 10 9 9 11 10 11 10 11
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 1 3 7 13 15 16 -30 -- 1 3 5 7 9 13 15 16 -30 5 6 9 6
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 1 3 7 13 15 16 -30 20 -- 1 3 5 7 13 15 16 -30 5 20
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 2 8 1 0 9 6 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 6 20 -30 12 -10 5
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 1 3 5 7 8 11 -- 1 3 5 7 8 11 13 13 13
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 4 5 6 8 9 -- 1 2 3 2 2 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 1 7 3 14 16 18 19 20 7 10 20 16 18 12 12
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 3 5 -5 7 9 20 11 15 19 -- 3 5 -5 7 9 0 20 11 13 15 18 19 0 18 18 13
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 -11 2 -10 8 1 -5 9 -30 -- -11 5 2 5 -10 8 12 12 1 0 0 -5 20 20 9 -30 12
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 3 1 -- 2 2 4 3 4 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 6 7 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 4 8
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 2 4 5 6 8 9 15 14 -- 1 2 3 16 1 3 4 5 7 6 7 8 9 10 3 12 15 16 18 19 20 18 10 12 7 14 16 10 18 19 20 7 19 10 20 18 12
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 1 2 6 7 8 10 15 17 19 20 -- 1 2 3 3 4 16 4 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 2 4 5 6 8 9 14 1001 -- 1 2 3 18 1 4 5 7 6 7 8 9 10 12 14 16 18 19 20 18 10 12 7 3 1001 18 16 18 19 20 7 10 20 16 18 12 12
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 1 7 8 10 11 14 15 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 6 7 8 9 9 9 9 10 11 18 6 12 12 12 13 13 13 16 14 15 16 17 18 19 20 18 13 12
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 12 -- 10 11 11 10 12 10
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 0 9 8 4 5 -- 0 10 10 9 10 8 4 10 10 5 10 10
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 3 7 8 11 15 1000 -- 1 3 7 8 11 13 10 15 1000 10 13 10 13 1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 3 5 -5 7 9 21 20 11 15 19 -- 3 5 -5 7 9 21 0 20 11 13 15 18 19 0 18 18 13
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 1 2 5 7 9 11 17 -- 1 2 5 13 7 9 11 13 17 19 19 13
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 1 7 8 1001 10 11 14 15 17 20 -- 1 3 3 3 3 4 4 5 5 5 6 7 8 9 9 1001 9 9 10 11 19 6 12 12 12 13 13 13 16 14 15 16 17 18 19 20 18 13 12
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 2 8 6 13 1 0 9 -30 -- -10 5 2 5 -10 8 6 13 12 12 1 0 -5 9 -5 20 20 -30
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 1 3 7 12 11 13 15 19 18 -- 1 3 5 7 12 11 13 15 19 18 5
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 2 4 5 9 -- 1 2 3 1 4 5 7 6 7 8 9 12 14 16 18 19 20 18 10 12 7 3 14 16 8 10 18 19 20 7 10 20 16 18 12 6
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 1 3 5 7 9 11 13 19 -- 1 3 5 18 7 9 11 13 15 18 19 18 15
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 1 3 5 7 9 11 13 15 -- 1 3 5 7 9 11 13 19 15 18 19 18
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 1 2 6 7 8 10 19 20 -- 1 2 3 3 4 16 4 5 15 5 5 6 7 8 9 9 9 9 10 11 17 11 12 12 13 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 11 -- 10 10 10 10 9 9 11 10 10 9
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 6 11 12 13 14 15 16 17 18 19 20 -- 1 2 3 4 5 6 7 8 9 9 10 1 2 3 4 5 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 7 11 -- 7 10 10 10 10 9 9 10 11 10 9 10 10 9 10 10
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 1 8 10 15 16 17 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 7 7 8 9 9 9 9 10 11 18 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 18
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 2 1001 8 1 0 9 -5 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 9 -5 20 20 -30 -10
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 3 5 -5 7 9 21 20 15 19 -- 3 5 -5 7 9 21 0 20 11 13 15 18 19 0 11 18 18 13
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 1 3 7 8 11 -- 1 13 3 5 7 8 11 13 13 13 5 5
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 1 2 21 6 7 8 10 15 16 1000 20 -- 1 2 19 3 3 3 4 4 21 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 0 19 -- 0 10 10 9 -10 10 10 19 10 9 -10
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 1 2 6 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 6 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 1 17 5 -5 7 9 11 13 15 19 -- 1 17 5 -5 7 9 11 13 15 18 19 18
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 13 999 -- 10 10 10 10 13 999 10
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -6 13 -- 0 10 -6 11 10 13 10 10 0 10 11
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 9 -- 10 10 10 10 10 9 10
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 6 -- 1 9 6 2 2 2 3 3 3 4 4 5 5 5 1 9 5 5
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 1 2 6 7 8 10 15 16 17 19 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 12 13 13 14 14 15 16 17 18 18 19 20 12 20
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 1 2 0 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 4 4 5 5 5 0 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 14 14 15 16 17 18 18 19 20 12
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 2 1001 8 0 9 -5 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 9 -5 20 20 -30 1 -10 -10
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1 3 7 13 15 16 19 -- 1 3 5 7 13 15 16 5 19
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 6 7 21 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 6 7 8 9 21 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 4 8 8
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 1 3 5 7 8 10 1000 -- 1 3 5 7 8 13 10 13 15 1000 13 15
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 1 -30 -- 2 1 2 2 2 2 2 2 3 2 2 2 2 2 2 -30 2 2 2 2 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 -10 -- 1 1 1 3 2 2 2 3 -10 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 9 -- 1 1 2 2 9 2 3 3 4 4 4 5 5 5
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 7 11 18 -- 7 10 10 10 10 9 9 9 10 11 18 10 9
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 7 8 10 15 16 17 19 20 -- 1 1 3 3 4 4 5 5 5 7 8 9 9 9 9 10 11 12 12 12 13 13 13 13 14 14 15 16 17 18 18 19 20 12 11 4
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 4 6 -- 10 0 4 10 9 9 10 6 10 10 0
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 18 2 7 0 9 -30 1000 -- 18 -10 5 2 7 5 -10 12 12 1 0 -5 9 -5 20 20 -30 1000 -10 1
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 1 3 5 7 9 13 15 19 -- 1 3 5 7 9 13 15 17 19 17
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 2 8 1 0 9 -30 -- -10 5 2 5 -10 8 12 12 1 0 -5 9 -5 20 20 -30 12 20
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 1 6 7 8 10 14 15 16 17 -11 19 20 -- 1 3 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 15 16 17 -11 18 18 19 20
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 1 2 6 7 8 10 15 16 17 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 18 13 13 14 14 15 16 17 18 18 19 20
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 1 2 6 7 10 11 16 1000 18 19 -- 1 2 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 8 11 20 12 12 12 13 13 13 13 14 14 15 16 1000 18 4 19 20 15
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 19 15 9 -- 10 10 10 10 19 10 15 9 10 10
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 1 3 5 -5 7 9 11 13 -- 1 3 5 -5 7 9 11 13 15 18 18 15
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 9 6 -- 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 6
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 1 2 7 8 10 15 16 1000 19 20 -- 1 2 3 3 3 4 4 5 5 5 5 6 7 8 9 9 9 9 10 11 11 12 12 12 13 13 13 13 14 14 15 16 1000 18 18 19 20 11 6
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 3 -- 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 2 2 2 2 2 2 2 3 2 2 1 2
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 1 3 7 12 11 13 15 20 18 -- 1 3 5 7 12 11 13 15 20 18 5
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 1000 -- 10 10 10 9 1000 9 11 10 11 10 11
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 1 3 13 9 11 15 19 -- 1 3 5 18 13 9 11 15 18 19 18 5
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 0 -- 10 0 10 9 10 10 10 10 10 9 9
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 4 9 -- 2 2 2 4 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 9 2 2 2
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 2 1001 8 1 0 9 20 7 -30 -- -10 5 2 5 1001 -10 8 12 12 1 0 -5 9 -5 20 7 -30 -10
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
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
echo OK
