source ./solution.sh

# Usage: check CASE DELIMITER [NUMBER...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local expected='' actual status
  if (( $# > 0 )); then
    expected=$(printf '%s\n' "$@")
  fi
  actual=$(intersperse "${args[@]}")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got [%s], expected [%s]\n' \
      "$c" "$status" "${actual//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' \
      "$c" "${actual//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 7 --
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 8 5 6 3 2 -- 5 8 6 8 3 8 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 2 2 2 2 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 0 1 2 3 -- 1 0 2 0 3
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 1 2 4 6 8 -- 2 1 4 1 6 1 8
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 7 9 9 9 9 9 9 -- 9 7 9 7 9 7 9 7 9 7 9
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 5 10 -- 10
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 2 5 7 -- 5 2 7
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 4 1 3 5 7 -- 1 4 3 4 5 4 7
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 1 2 3 -- 2 1 3
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 0 5 10 15 -- 5 0 10 0 15
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 7 0 0 0 -- 0 7 0 7 0
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 3 1 9 5 6 -- 1 3 9 3 5 3 6
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 0 2 3 -- 2 0 3
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 8 0 0 0 -- 0 8 0 8 0
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 0 1 2 3 2 -- 1 0 2 0 3 0 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 2 7 -- 7
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 1 3 -- 3
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 3 5 7 -- 5 3 7
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 5 5 7 -- 5 5 7
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 2 --
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 7 9 9 9 9 9 9 9 -- 9 7 9 7 9 7 9 7 9 7 9 7 9
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 15 5 7 -- 5 15 7
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 0 3 -- 3
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 3 1 9 5 6 5 -- 1 3 9 3 5 3 6 3 5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 1 2 2 -- 2 1 2
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 7 0 0 0 -1 -- 0 7 0 7 0 7 -1
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 15 7 9 -- 7 15 9
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 0 2 3 2 -46 -- 2 0 3 0 2 0 -46
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 1 --
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 7 3 -- 3
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 0 1 1 1 1 1 1 -- 1 0 1 0 1 0 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -8 -2 5 10 -5 2 -- -2 -8 5 -8 10 -8 -5 -8 2
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 0 3 6 2 5 1 9 -- 3 0 6 0 2 0 5 0 1 0 9
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 -1 7 3 6 8 4 2 1 -- 7 -1 3 -1 6 -1 8 -1 4 -1 2 -1 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 4 4 1 2 3 -- 4 4 1 4 2 4 3
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 4 1 2 3 4 -- 1 4 2 4 3 4 4
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 4 4 -- 4
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -4 -1 -2 -3 -- -1 -4 -2 -4 -3
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 10000 1 2 3 4 -- 1 10000 2 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 8 --
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 10000 3 4 -- 3 10000 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 -8 3 4 -- 3 -8 4
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 1 3 6 2 5 1 9 -- 3 1 6 1 2 1 5 1 1 1 9
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -7 -2 5 10 -5 2 -- -2 -7 5 -7 10 -7 -5 -7 2
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -1 3 6 2 3 5 1 -- 3 -1 6 -1 2 -1 3 -1 5 -1 1
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -5 1 1 1 1 1 1 -- 1 -5 1 -5 1 -5 1 -5 1 -5 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -5 4 -- 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 10000 1 3 4 -- 1 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 10000 2 3 4 -- 2 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -8 -2 3 4 -- -2 -8 3 -8 4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 5 -2 5 10 -5 2 5 -- -2 5 5 5 10 5 -5 5 2 5 5
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -5 4 4 -- 4 -5 4
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 6 1 3 4 1 -- 1 6 3 6 4 6 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 6 1 2 3 4 -- 1 6 2 6 3 6 4
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 0 3 6 5 1 9 -- 3 0 6 0 5 0 1 0 9
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 -7 -2 2 5 10 -5 2 -- -2 -7 2 -7 5 -7 10 -7 -5 -7 2
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -5 7 1 1 1 1 1 1 -- 7 -5 1 -5 1 -5 1 -5 1 -5 1 -5 1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 9 3 7 5 1 9 -- 3 9 7 9 5 9 1 9 9
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 9 1 2 3 4 -- 1 9 2 9 3 9 4
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -8 3 2 4 -- 3 -8 2 -8 4
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 5 2 3 4 -- 2 5 3 5 4
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -5 7 1 1 1 1 1 -- 7 -5 1 -5 1 -5 1 -5 1 -5 1
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 9 3 7 5 6 1 9 -- 3 9 7 9 5 9 6 9 1 9 9
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 10001 2 3 4 -- 2 10001 3 10001 4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 -8 -2 2 4 4 -- -2 -8 2 -8 4 -8 4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 -4 4 4 -- 4 -4 4
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -3 7 1 1 1 1 1 1 -- 7 -3 1 -3 1 -3 1 -3 1 -3 1 -3 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 5 3 3 4 -- 3 5 3 5 4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 1 3 7 2 1 9 -- 3 1 7 1 2 1 1 1 9
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 7 6 3 7 5 1 9 3 -- 6 7 3 7 7 7 5 7 1 7 9 7 3
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 9999 1 2 3 4 -- 1 9999 2 9999 3 9999 4
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 9 3 7 5 7 9 -- 3 9 7 9 5 9 7 9 9
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 7 6 3 7 7 1 9 3 -- 6 7 3 7 7 7 7 7 1 7 9 7 3
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -5 --
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 10000 1 1 1 1 1 1 1 -- 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 1 3 -4 6 5 1 9 -- 3 1 -4 1 6 1 5 1 1 1 9
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 10 7 3 6 8 4 2 1 -- 7 10 3 10 6 10 8 10 4 10 2 10 1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 2 -2 7 2 1 9 -- -2 2 7 2 2 2 1 2 9
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 8 5 15 63 2 -2 5 9 100 5 -9 -- 5 8 15 8 63 8 2 8 -2 8 5 8 9 8 100 8 5 8 -9
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 6 1 2 4 4 -- 1 6 2 6 4 6 4
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -5 3 4 -- 3 -5 4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 0 3 6 5 1 9 6 1 -- 3 0 6 0 5 0 1 0 9 0 6 0 1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -5 7 1 1 1 1 1 7 -- 7 -5 1 -5 1 -5 1 -5 1 -5 1 -5 7
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -6 1 1 1 1 1 1 -- 1 -6 1 -6 1 -6 1 -6 1 -6 1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -4 7 1 1 1 1 1 1 -- 7 -4 1 -4 1 -4 1 -4 1 -4 1 -4 1
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 2 -2 7 2 1 -1 -- -2 2 7 2 2 2 1 2 -1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 10001 3 6 5 1 9 6 1 -- 3 10001 6 10001 5 10001 1 10001 9 10001 6 10001 1
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 1 -4 -4 6 5 1 9 -- -4 1 -4 1 6 1 5 1 1 1 9
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 4 -6 4 -- -6 4 4
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 2 -4 -4 6 5 1 9 -- -4 2 -4 2 6 2 5 2 1 2 9
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 10000 3 63 3 -- 3 10000 63 10000 3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 10000 3 63 3 3 -- 3 10000 63 10000 3 10000 3
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 63 4 -- 4
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 0 3 6 5 1 9 1 -- 3 0 6 0 5 0 1 0 9 0 1
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 2 4 1 2 3 2 -- 4 2 1 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 -7 -2 2 4 4 -- -2 -7 2 -7 4 -7 4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 10 7 3 6 8 4 2 2 -- 7 10 3 10 6 10 8 10 4 10 2 10 2
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 8 5 15 63 2 -2 5 9 100 5 -9 100 -- 5 8 15 8 63 8 2 8 -2 8 5 8 9 8 100 8 5 8 -9 8 100
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 9 15 63 2 -2 5 -93 100 5 -9 -- 15 9 63 9 2 9 -2 9 5 9 -93 9 100 9 5 9 -9
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 -4 7 1 1 1 1 2 -- 7 -4 1 -4 1 -4 1 -4 1 -4 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -5 4 4 4 -- 4 -5 4 -5 4
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 4 --
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 8 4 -- 4
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 6 9 3 -- 9 6 3
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 5 5 5 -- 5 5 5
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 4 1 1 2 2 3 3 -- 1 4 1 4 2 4 2 4 3 4 3
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 3 2 3 3 2 -- 2 3 3 3 3 3 2
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 0 --
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 2 5 -- 5
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 1 2 3 4 -- 2 1 3 1 4
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 5 5 6 7 8 -- 5 5 6 5 7 5 8
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 3 1 2 4 4 -- 1 3 2 3 4 3 4
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 0 1 2 3 4 1 -- 1 0 2 0 3 0 4 0 1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 2 1 2 4 4 -- 1 2 2 2 4 2 4
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -1 7 3 6 8 4 2 1 3 -- 7 -1 3 -1 6 -1 8 -1 4 -1 2 -1 1 -1 3
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 4 4 1 1 2 3 -- 4 4 1 4 1 4 2 4 3
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 0 3 6 2 5 1 -- 3 0 6 0 2 0 5 0 1
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -3 -1 1 -2 -3 -- -1 -3 1 -3 -2 -3 -3
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 4 1 2 3 -- 1 4 2 4 3
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 7 4 1 2 3 3 -- 4 7 1 7 2 7 3 7 3
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -8 10 -2 5 10 -5 2 10 -- 10 -8 -2 -8 5 -8 10 -8 -5 -8 2 -8 10
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 0 1 1 1 1 1 -- 1 0 1 0 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 4 4 4 -- 4 4 4
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 6 4 1 2 3 -- 4 6 1 6 2 6 3
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 -2 1 1 4 4 -- 1 -2 1 -2 4 -2 4
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 3 4 1 2 3 3 4 -- 4 3 1 3 2 3 3 3 3 3 4
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 2 -1 -2 -3 -- -1 2 -2 2 -3
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 10000 4 1 2 3 3 4 -- 4 10000 1 10000 2 10000 3 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 10000 3 1 2 3 4 -- 3 10000 1 10000 2 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 3 3 4 4 4 -- 3 3 4 3 4 3 4
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 2 -1 -2 -3 -3 -- -1 2 -2 2 -3 2 -3
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 10000 3 2 3 4 -- 3 10000 2 10000 3 10000 4
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 3 -48 4 1 2 3 -- -48 3 4 3 1 3 2 3 3
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -48 3 -8 3 4 -- 3 -48 -8 -48 3 -48 4
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 10000 4 1 2 3 3 -5 -- 4 10000 1 10000 2 10000 3 10000 3 10000 -5
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 5 -22 1 2 18 -- -22 5 1 5 2 5 18
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -1 7 3 6 8 4 2 1 3 4 -- 7 -1 3 -1 6 -1 8 -1 4 -1 2 -1 1 -1 3 -1 4
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 -1 1 2 4 -- 1 -1 2 -1 4
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 9 4 -- 4
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 2 1 2 4 4 1 -- 1 2 2 2 4 2 4 2 1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 0 1 2 4 -- 1 0 2 0 4
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 4 4 4 4 -- 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 0 1 2 -- 1 0 2
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 0 1 1 2 3 -- 1 0 1 0 2 0 3
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 -48 3 -8 4 4 -- 3 -48 -8 -48 4 -48 4
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 4 2 3 4 -- 2 4 3 4 4
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 19 3 2 3 4 3 -- 3 19 2 19 3 19 4 19 3
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -9 10 -2 5 10 -5 2 10 -- 10 -9 -2 -9 5 -9 10 -9 -5 -9 2 -9 10
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 10000 -1 1 -2 -2 -3 -- -1 10000 1 10000 -2 10000 -2 10000 -3
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 5 -22 1 2 18 1 -- -22 5 1 5 2 5 18 5 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 -48 3 -8 3 4 -8 -- 3 -48 -8 -48 3 -48 4 -48 -8
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 5 -22 1 2 -52 -- -22 5 1 5 2 5 -52
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 0 1 2 4 4 -- 1 0 2 0 4 0 4
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 0 1 2 -9 4 4 -- 1 0 2 0 -9 0 4 0 4
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 0 1 1 1 2 1 -- 1 0 1 0 1 0 2 0 1
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
