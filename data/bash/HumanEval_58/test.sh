source ./solution.sh

# check CASE [L1_ITEM...] -- [L2_ITEM...] -- [EXPECTED_ITEM...]
check() {
  local c=$1; shift
  local -a args=()
  local seps=0 expected="" got status
  while (( $# )); do
    if [[ $1 == -- ]] && (( seps++ )); then
      shift
      break
    fi
    args+=("$1")
    shift
  done
  if (( $# )); then
    expected=$(printf '%s\n' "$@")
  fi
  got=$(common "${args[@]}")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %d with output %q, expected %q\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 1 4 3 34 653 2 5 -- 5 7 1 5 9 653 121 -- 1 5 653
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 5 3 2 8 -- 3 2 -- 2 3
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 4 3 2 8 -- 3 2 4 -- 2 3 4
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 4 3 2 8 -- --
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 1 2 3 -- 1 2 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 -- 1 2 3 --
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 1 2 3 -- --
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 -- --
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 1 1 2 2 3 3 -- 2 2 3 3 4 4 -- 2 3
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 1 5 10 -- 5 7 8 -- 5
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 1 2 3 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 1 1 2 3 3 3 4 -- 1 3 5 6 -- 1 3
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 1 2 3 4 -- 1 2 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 1 2 3 4 -- --
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 15 1 2 3 -- 1 2 3 4 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 1 2 -- 1 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 1 9 2 1 2 -- 1 9 2 1 2 -- 1 2 9
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 1 2 3 4 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 1 3 -- 1 3 -- 1 3
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 1 2 3 -- 1 5 3 4 -- 1 3
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 2 2 3 3 4 4 -- 2 2 3 3 4 4 -- 2 3 4
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 1 2 3 -- 0 1 0 0 -- 1
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 1 2 3 4 5 -- 6 7 8 9 9 --
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 1 5 3 -- 5 7 8 -- 5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 1 2 3 4 5 -- 1 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -50 59 -37 5 -- -50 59 -37 5 -- -50 -37 5 59
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 1 9 2 2 1 2 -- 1 9 2 2 1 2 -- 1 2 9
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 29 1 3 9 5 6 -- 1 3 9 5 6 -- 1 3 5 6 9
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 5 1 2 3 4 -- 5 1 2 3 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 1 2 3 -- 1 2 3 5 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -50 59 3 5 -- -50 59 3 5 -- -50 3 5 59
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 1 2 2 3 5 3 1 1 -- 1 2 2 3 5 3 1 1 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 9 2 2 1 2 -- 9 2 2 1 2 -- 1 2 9
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 1 5 3 4 -- 1 5 3 4 -- 1 3 4 5
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 1 2 2 3 5 3 1 -- 1 2 2 3 5 3 1 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 6 9 8 7 8 -- 6 9 8 7 8 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 1 2 59 3 4 -- 1 2 59 3 4 -- 1 2 3 4 59
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 1 2 3 4 4 5 4 -- 1 2 3 4 4 5 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 1 5 10 -- 10 5 7 8 -- 5 10
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -50 59 3 5 3 -- -50 59 3 5 3 -- -50 3 5 59
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 5 1 1 2 3 4 -- 5 1 1 2 3 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 5 1 2 3 4 4 -- 5 1 2 3 4 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 1 1 2 3 4 2 -- 1 1 2 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 46 1 4 10 10 -- 1 4 10 10 -- 1 4 10
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 6 8 7 8 -- 6 8 7 8 -- 6 7 8
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 1 9 2 1 2 2 -- 1 9 2 1 2 2 -- 1 2 9
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 6 9 8 7 7 3 8 9 -- 6 9 8 7 7 3 8 9 -- 3 6 7 8 9
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
  check 50 6 9 8 7 8 8 -- 6 9 8 7 8 8 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 1 4 10 1 -- 1 4 10 1 -- 1 4 10
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 1 59 5 4 -- 1 59 5 4 -- 1 4 5 59
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 53 1 4 3 10 1 -- 1 4 3 10 1 -- 1 3 4 10
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 7 4 10 -- 7 4 10 -- 4 7 10
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 1 3 1 -- 1 3 1 -- 1 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 9 2 1 2 2 -- 9 2 1 2 2 -- 1 2 9
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 1 10 10 -- 1 10 10 -- 1 10
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 1 5 59 3 -- 5 7 -- 5
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 1 11 -- 10 5 7 8 --
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 1 2 3 -- 1 2 3 2 4 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 1 59 2 3 5 3 1 -- 1 59 2 3 5 3 1 -- 1 2 3 5 59
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 1 5 -- 10 5 6 7 8 -- 5
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 0 2 3 4 3 4 -- 0 2 3 4 3 4 -- 0 2 3 4
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 1 4 10 10 4 -- 1 4 10 10 4 -- 1 4 10
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 0 1 -- 0 1 -- 0 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 0 10 10 -- 0 10 10 -- 0 10
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 1 3 2 3 4 4 5 4 3 -- 1 3 2 3 4 4 5 4 3 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 1 5 2 3 -- 1 5 2 3 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 1 10 9 5 6 -- 1 10 9 5 6 -- 1 5 6 9 10
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 7 9 -- 7 9 -- 7 9
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 1 5 2 59 3 -- --
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 1 0 0 0 1 0 0 1 0 1 0 -- 1 0 0 0 1 0 0 1 0 1 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 1 10 5 -- 1 10 5 -- 1 5 10
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 1 1 2 3 4 0 3 3 4 -- 1 3 5 6 -- 1 3
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 76 1 0 0 0 1 0 0 1 0 1 0 0 -- 1 0 0 0 1 0 0 1 0 1 0 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -- 1 2 3 3 --
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -50 59 -37 5 59 -- -50 59 -37 5 59 -- -50 -37 5 59
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 3 5 1 3 2 3 8 1 4 -- 3 5 1 3 2 3 8 1 4 -- 1 2 3 4 5 8
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 81 1 2 2 3 5 3 1 2 -- 1 2 2 3 5 3 1 2 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 59 -37 5 59 59 -- 59 -37 5 59 59 -- -37 5 59
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 1 0 0 0 1 0 0 1 0 0 0 -- 1 0 0 0 1 0 0 1 0 0 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 1 -- 1 -- 1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -51 59 -52 59 -37 5 -- -51 59 -52 59 -37 5 -- -52 -51 -37 5 59
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 87 1 2 3 4 3 4 -- 1 2 3 4 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 1 0 0 0 0 1 0 0 1 0 0 0 -- 1 0 0 0 0 1 0 0 1 0 0 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 1 2 2 3 5 3 59 3 1 2 -- 1 2 2 3 5 3 59 3 1 2 -- 1 2 3 5 59
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 1 10 10 10 10 -- 1 10 10 10 10 -- 1 10
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 3 1 9 2 2 1 2 2 -- 3 1 9 2 2 1 2 2 -- 1 2 3 9
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 1 5 0 -- 1 5 0 -- 0 1 5
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 7 3 9 5 6 5 -- 7 3 9 5 6 5 -- 3 5 6 7 9
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 1 0 0 0 1 0 0 1 0 0 0 0 -- 1 0 0 0 1 0 0 1 0 0 0 0 -- 0 1
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 1 2 3 -- 1 2 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 1 10 5 11 6 -- 1 10 5 11 6 -- 1 5 6 10 11
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 1 9 6 6 -- 1 9 6 6 -- 1 6 9
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 2 2 1 59 3 4 -- 2 2 1 59 3 4 -- 1 2 3 4 59
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 1 3 4 -- 1 3 4 -- 1 3 4
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
  check 100 1 11 -- 1 11 -- 1 11
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 0 -51 10 -- 0 -51 10 -- -51 0 10
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 1 4 9 9 -- 1 4 9 9 -- 1 4 9
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 10 5 11 6 -- 10 5 11 6 -- 5 6 10 11
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 1 2 3 4 5 -- 6 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 1 2 3 4 5 -- 5 4 3 2 1 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 106 1 1 1 2 2 2 3 3 3 -- 9 8 7 6 5 --
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 1 1 1 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 1 2 3 -- 3 4 5 -- 3
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 1 2 3 4 -- 4 5 6 7 -- 4
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 1 2 3 4 5 6 7 8 9 -- 10 11 12 --
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -- 1 2 3 4 --
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 6 8 8 9 10 -- 6 8 8 9 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 6 9 8 8 9 10 -- 6 9 8 8 9 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 6 7 8 9 10 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 1 3 1 1 2 2 2 3 3 -- 9 8 7 6 5 --
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 1 2 3 4 -- 4 5 6 7 7 -- 4
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 1 2 3 4 -- 4 5 7 6 7 7 -- 4
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 9 8 7 6 5 -- 1 1 1 2 2 2 3 3 3 --
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 1 2 2 4 -- 1 2 2 4 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 1 2 3 -- 4 5 6 7 --
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 10 3 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 4 5 -- 4 5 -- 4 5
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 1 3 1 1 2 2 2 3 3 -- 1 3 1 1 2 2 2 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 1 2 3 5 6 4 8 9 -- 1 2 3 5 6 4 8 9 -- 1 2 3 4 5 6 8 9
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 1 2 3 4 5 6 7 1 8 9 -- 1 11 5 5 -- 1 5
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 9 8 7 6 5 -- 9 8 7 6 5 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 1 2 4 3 -- 1 2 4 3 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 1 2 3 4 5 6 5 7 8 9 -- 10 11 12 --
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 1 1 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 9 8 9 7 6 5 -- 9 8 9 7 6 5 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 1 2 3 2 4 -- 1 2 3 2 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 1 2 3 4 2 1 -- 1 2 3 4 2 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1 2 3 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 2 3 9 4 5 2 -- 2 3 9 4 5 2 -- 2 3 4 5 9
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 8 2 3 4 4 -- 8 2 3 4 4 -- 2 3 4 8
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 6 8 9 10 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 9 6 8 9 10 -- 9 6 8 9 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 1 11 5 5 5 -- 1 11 5 5 5 -- 1 5 11
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 1 2 3 2 -- 1 2 3 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 1 1 1 1 2 2 2 -- 1 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 1 5 2 3 6 8 9 -- 1 5 2 3 6 8 9 -- 1 2 3 5 6 8 9
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 1 2 3 6 8 9 -- 1 2 3 6 8 9 -- 1 2 3 6 8 9
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 1 2 3 4 5 6 7 1 8 9 -- 1 11 5 -- 1 5
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 2 2 3 9 4 5 4 -- 2 2 3 9 4 5 4 -- 2 3 4 5 9
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 1 2 3 6 9 2 -- 1 2 3 6 9 2 -- 1 2 3 6 9
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 9 8 7 6 5 5 -- 9 8 7 6 5 5 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 7 8 9 10 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 9 9 9 7 7 10 6 -- 9 9 9 7 7 10 6 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 1 2 6 3 4 5 3 -- 1 2 6 3 4 5 3 -- 1 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 1 11 5 5 -- 1 11 5 5 -- 1 5 11
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 10 10 3 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 153 2 2 4 -- 2 2 4 -- 2 4
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 1 2 3 2 -- 4 5 6 7 4 --
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 6 7 8 9 10 7 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 8 8 9 10 -- 8 8 9 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 157 1 2 4 4 5 6 5 7 8 9 -- 10 11 12 --
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 7 7 8 9 10 -- 7 7 8 9 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 1 1 3 2 2 -- 1 1 3 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 8 2 3 4 4 3 -- 8 2 3 4 4 3 -- 2 3 4 8
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 7 8 9 10 -- 7 8 9 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 1 1 2 4 -- 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 4 -- 4 -- 4
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 1 1 2 1 1 2 2 2 2 -- 1 1 2 1 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 1 1 2 2 2 -- 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 1 2 3 4 3 -- 1 2 3 4 3 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 1 1 1 2 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 1 2 3 8 4 5 4 -- 1 2 3 8 4 5 4 -- 1 2 3 4 5 8
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 10 3 12 12 -- 10 3 12 12 -- 3 10 12
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 1 2 3 -- 4 5 --
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2 10 2 6 4 4 -- 2 10 2 6 4 4 -- 2 4 6 10
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 1 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 2 2 8 -- 2 2 8 -- 2 8
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 8 9 10 -- 8 9 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 8 7 8 9 9 10 10 -- 8 7 8 9 9 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 11 1 1 1 2 -- 11 1 1 1 2 -- 1 2 11
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 1 7 3 2 2 -- 1 7 3 2 2 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 1 11 5 6 5 5 -- 1 11 5 6 5 5 -- 1 5 6 11
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 8 9 9 10 9 -- 8 9 9 10 9 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 3 1 1 1 2 2 2 3 3 3 -- 9 8 7 6 --
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 6 7 8 9 10 7 -- 1 1 3 4 5 4 --
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 4 10 11 12 -- 4 10 11 12 -- 4 10 11 12
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 1 1 2 11 4 -- 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 7 8 9 10 10 -- 7 8 9 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 1 1 1 2 2 -- 1 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 1 2 3 4 11 5 -- 1 2 3 4 11 5 -- 1 2 3 4 5 11
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 10 3 10 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 10 3 10 3 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 8 9 1 10 10 9 10 -- 8 9 1 10 10 9 10 -- 1 8 9 10
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 7 8 9 10 10 10 -- 7 8 9 10 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 9 9 8 7 7 10 6 -- 9 9 8 7 7 10 6 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 6 1 2 3 4 5 8 6 5 7 8 -- 10 11 12 12 --
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 1 1 11 4 -- 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 8 9 9 10 9 10 -- 8 9 9 10 9 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 2 2 5 -- 2 2 5 -- 2 5
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 -45 34 -- 35 --
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 1 1 1 2 2 2 2 3 3 3 2 -- 1 1 1 2 2 2 2 3 3 3 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 1 2 3 6 9 2 1 -- 1 2 3 6 9 2 1 -- 1 2 3 6 9
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 1 2 2 2 2 -- 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 6 7 8 9 10 7 -- 1 1 4 5 4 --
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 10 3 -- 3 4 5 -- 3
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 2 9 4 4 -- 2 9 4 4 -- 2 4 9
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 8 9 7 6 5 7 7 -- 8 9 7 6 5 7 7 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 1 12 5 3 4 3 -- 1 12 5 3 4 3 -- 1 3 4 5 12
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 1 2 3 4 -- 4 5 6 -- 4
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 4 10 12 -- 4 10 12 -- 4 10 12
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 207 12 3 -- 3 4 5 3 5 -- 3
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 9 9 8 7 10 6 -- 9 9 8 7 10 6 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 9 7 7 6 5 5 -- 9 7 7 6 5 5 -- 5 6 7 9
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 1 2 3 4 4 2 2 -- 1 2 3 4 4 2 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 8 9 7 6 5 3 7 -- 8 9 7 6 5 3 7 -- 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 1 1 11 4 -- 7 8 9 --
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 1 2 3 8 4 5 -- 1 2 3 8 4 5 -- 1 2 3 4 5 8
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 7 9 9 9 7 7 10 6 -- 7 9 9 9 7 7 10 6 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 8 9 10 10 9 -- 8 9 10 10 9 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 217 8 9 1 10 10 9 10 9 -- 8 9 1 10 10 9 10 9 -- 1 8 9 10
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 12 3 -- 12 3 -- 3 12
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 0 35 3 -- 0 35 3 -- 0 3 35
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 1 1 2 1 0 4 1 2 2 2 2 1 -- 1 1 2 1 0 4 1 2 2 2 2 1 -- 0 1 2 4
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 222 8 9 9 -- 8 9 9 -- 8 9
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 2 2 3 6 9 2 1 -- 2 2 3 6 9 2 1 -- 1 2 3 6 9
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 1 2 3 4 5 6 7 8 9 1 -- 1 2 3 4 5 6 7 8 9 1 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 1 2 3 9 2 -- 1 2 3 9 2 -- 1 2 3 9
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 1 1 2 1 1 2 2 2 2 1 -- 1 1 2 1 1 2 2 2 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 1 1 2 2 2 -- 1 1 1 2 2 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 0 36 3 -- 0 36 3 -- 0 3 36
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 11 1 2 3 12 10 8 9 -- 11 1 2 3 12 10 8 9 -- 1 2 3 8 9 10 11 12
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 6 9 8 8 10 -- 6 9 8 8 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 8 8 9 3 10 -- 8 8 9 3 10 -- 3 8 9 10
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 1 1 4 -- 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 3 12 12 -- 3 12 12 -- 3 12
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 1 2 4 2 1 -- 1 2 4 2 1 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 35 2 6 10 4 5 3 -- 35 2 6 10 4 5 3 -- 2 3 4 5 6 10 35
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 1 3 2 2 2 4 -- 1 3 2 2 2 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 1 2 3 4 2 1 1 -- 1 2 3 4 2 1 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 7 9 10 9 7 -- 7 9 10 9 7 -- 7 9 10
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 7 7 8 9 10 10 -- 7 7 8 9 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 8 8 8 10 -- 8 8 8 10 -- 8 10
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 1 1 1 2 2 2 3 5 3 3 -- 9 8 7 6 5 -- 5
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 8 2 3 4 4 9 3 -- 8 2 3 4 4 9 3 -- 2 3 4 8 9
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 9 9 8 7 6 10 9 -- 9 9 8 7 6 10 9 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 1 1 3 2 2 2 4 -- 1 1 3 2 2 2 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 1 2 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 8 7 9 9 9 7 7 9 6 -- 8 7 9 9 9 7 7 9 6 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 1 2 3 6 9 2 1 1 -- 1 2 3 6 9 2 1 1 -- 1 2 3 6 9
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 1 1 1 2 2 2 2 -- 1 1 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 2 -- 2 -- 2
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 4 12 3 4 -- 4 12 3 4 -- 3 4 12
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 1 2 3 2 4 4 -- 1 2 3 2 4 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 8 7 9 9 8 9 7 7 9 6 -- 8 7 9 9 8 9 7 7 9 6 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 1 1 2 1 0 1 2 2 2 2 1 2 -- 1 1 2 1 0 1 2 2 2 2 1 2 -- 0 1 2
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 34 -45 12 34 -- 34 -45 12 34 -- -45 12 34
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 1 2 2 -- 1 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -1 3 -- -1 3 -- -1 3
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 7 8 9 10 10 10 10 -- 7 8 9 10 10 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 1 2 3 2 8 12 -- 1 2 3 2 8 12 -- 1 2 3 8 12
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 259 1 3 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 10 10 -45 3 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 4 12 12 -- 4 12 12 -- 4 12
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 34 1 2 2 4 -- 34 1 2 2 4 -- 1 2 4 34
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 3 4 5 -- 3 4 5 -- 3 4 5
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 1 4 1 2 2 2 2 -- 1 4 1 2 2 2 2 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 34 -45 12 34 12 -- 34 -45 12 34 12 -- -45 12 34
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 1 1 1 2 2 2 3 2 3 3 3 2 -- 1 1 1 2 2 2 3 2 3 3 3 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 9 7 7 7 1 5 -- 9 7 7 7 1 5 -- 1 5 7 9
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 35 -- 35 -- 35
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 3 2 3 12 12 -- 3 2 3 12 12 -- 2 3 12
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 7 8 9 10 10 10 9 -- 7 8 9 10 10 10 9 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 4 10 12 10 -- 4 10 12 10 -- 4 10 12
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 5 4 8 11 12 10 -- 5 4 8 11 12 10 -- 4 5 8 10 11 12
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 6 12 7 8 9 10 7 -- 6 12 7 8 9 10 7 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 35 1 2 4 2 1 4 -- 35 1 2 4 2 1 4 -- 1 2 4 35
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 276 10 12 -- 10 12 -- 10 12
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 1 1 2 2 2 0 2 -- 1 1 2 2 2 0 2 -- 0 1 2
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 1 1 7 2 2 0 2 2 -- 1 1 7 2 2 0 2 2 -- 0 1 2 7
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 6 7 8 9 10 7 -- 6 7 8 9 10 7 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 8 9 9 9 10 -- 8 9 9 9 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 9 6 8 9 10 6 -- 9 6 8 9 10 6 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 7 8 9 10 10 9 -- 7 8 9 10 10 9 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 1 2 6 3 4 34 3 -- 1 2 6 3 4 34 3 -- 1 2 3 4 6 34
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 5 2 2 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 6 9 8 10 8 -- 6 9 8 10 8 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 2 2 5 5 -- 2 2 5 5 -- 2 5
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 9 9 9 7 7 10 6 7 -- 9 9 9 7 7 10 6 7 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 1 2 0 3 4 2 1 1 -- 1 2 0 3 4 2 1 1 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 9 9 9 8 7 6 10 9 -- 9 9 9 8 7 6 10 9 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 4 1 2 -- 4 1 2 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 1 7 3 2 2 7 -- 1 7 3 2 2 7 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 9 6 9 8 10 8 -- 9 6 9 8 10 8 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 9 6 8 9 10 6 10 -- 9 6 8 9 10 6 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 9 6 9 8 8 -- 9 6 9 8 8 -- 6 8 9
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 9 6 8 9 10 6 9 -- 9 6 8 9 10 6 9 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 1 2 3 11 3 -- 1 2 3 11 3 -- 1 2 3 11
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 1 8 2 3 4 2 1 -- 1 8 2 3 4 2 1 -- 1 2 3 4 8
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 1 2 36 3 6 9 2 1 1 -- 1 2 36 3 6 9 2 1 1 -- 1 2 3 6 9 36
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 7 8 9 10 8 8 -- 7 8 9 10 8 8 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 300 1 2 3 4 5 6 7 8 -- 1 2 3 4 5 6 7 8 -- 1 2 3 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 3 2 12 3 12 12 -- 3 2 12 3 12 12 -- 2 3 12
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 9 6 36 9 10 6 9 9 -- 9 6 36 9 10 6 9 9 -- 6 9 10 36
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 4 3 3 1 1 1 2 2 2 3 3 3 2 -- 4 3 3 1 1 1 2 2 2 3 3 3 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 8 7 9 9 9 7 7 10 9 6 -- 8 7 9 9 9 7 7 10 9 6 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 1 1 3 4 5 4 -- 6 7 8 9 10 7 7 7 --
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 34 1 2 2 4 4 -- 34 1 2 2 4 4 -- 1 2 4 34
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 4 12 2 4 -- 4 12 2 4 -- 2 4 12
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 1 2 3 -- 5 --
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 1 1 7 2 1 2 0 2 2 0 -- 1 1 7 2 1 2 0 2 2 0 -- 0 1 2 7
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 310 2 2 -- 2 2 -- 2
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 6 1 2 3 4 5 8 6 5 7 8 8 -- 10 11 12 12 --
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 5 4 12 2 4 -- 5 4 12 2 4 -- 2 4 5 12
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 2 1 1 2 2 2 3 2 3 3 3 2 2 -- 2 1 1 2 2 2 3 2 3 3 3 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 5 4 9 8 11 12 10 -- 5 4 9 8 11 12 10 -- 4 5 8 9 10 11 12
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 1 1 1 2 2 2 7 1 1 -- 1 1 1 2 2 2 7 1 1 -- 1 2 7
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 8 8 9 0 10 -- 8 8 9 0 10 -- 0 8 9 10
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 1 3 2 2 2 -- 1 3 2 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 1 2 3 36 11 5 -- 1 2 3 36 11 5 -- 1 2 3 5 11 36
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 8 7 9 9 9 7 10 9 6 10 -- 8 7 9 9 9 7 10 9 6 10 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 10 7 -45 7 6 1 5 -- 10 7 -45 7 6 1 5 -- -45 1 5 6 7 10
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 6 9 9 9 10 8 -- 6 9 9 9 10 8 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 6 7 8 9 10 7 -- 2 1 1 4 5 4 --
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 1 2 1 -- 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 1 1 1 2 -- 1 1 1 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 2 1 1 2 2 2 3 3 3 3 2 2 -- 2 1 1 2 2 2 3 3 3 3 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 13 12 3 -- 13 12 3 -- 3 12 13
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 1 1 2 1 1 2 2 2 2 1 2 1 -- 1 1 2 1 1 2 2 2 2 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 1 2 4 4 5 6 5 7 8 9 -- 1 2 4 4 5 6 5 7 8 9 -- 1 2 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 330 -1 2 -- -1 2 -- -1 2
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 9 8 6 9 8 8 -- 9 8 6 9 8 8 -- 6 8 9
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 7 9 10 9 6 7 -- 7 9 10 9 6 7 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 334 1 1 1 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 1 2 3 7 2 1 1 -- 1 2 3 7 2 1 1 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 1 1 2 2 2 3 3 -- 1 1 2 2 2 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 1 1 1 2 2 2 3 3 3 1 -- 9 8 7 6 5 --
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 8 2 3 4 3 -- 8 2 3 4 3 -- 2 3 4 8
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 8 9 9 9 10 10 10 -- 8 9 9 9 10 10 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 7 6 12 7 8 9 0 7 -- 7 6 12 7 8 9 0 7 -- 0 6 7 8 9 12
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 1 1 4 -- 7 8 9 --
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 1 5 2 3 4 5 -- 1 5 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 1 2 3 34 4 5 6 7 8 9 -- 1 2 3 34 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 34
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 9 8 9 10 6 9 9 9 -- 9 8 9 10 6 9 9 9 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 1 1 3 4 2 5 -- 1 1 3 4 2 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 8 8 9 7 0 10 -- 8 8 9 7 0 10 -- 0 7 8 9 10
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 4 1 -- 4 1 -- 1 4
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 1 2 3 4 6 7 8 9 1 1 -- 1 2 3 4 6 7 8 9 1 1 -- 1 2 3 4 6 7 8 9
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 1 12 1 -- 1 12 1 -- 1 12
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 1 8 3 2 -- 3 5 6 7 4 -- 3
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 1 2 3 4 5 -- 6 2 7 8 9 -- 2
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 1 2 3 4 5 6 7 8 9 -- 1 11 5 -- 1 5
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 1 1 1 7 2 2 0 2 2 -- 1 1 1 7 2 2 0 2 2 -- 0 1 2 7
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 1 2 3 9 2 9 -- 1 2 3 9 2 9 -- 1 2 3 9
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 6 7 8 10 7 -- 6 7 8 10 7 -- 6 7 8 10
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 4 5 6 7 4 -- 4 5 6 7 4 -- 4 5 6 7
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 69 8 35 10 36 8 1 2 -- 69 8 35 10 36 8 1 2 -- 1 2 8 10 35 36 69
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 1 2 3 7 4 5 3 6 7 8 3 -- 1 2 3 7 4 5 3 6 7 8 3 -- 1 2 3 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 8 10 -- 8 10 -- 8 10
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 1 35 12 12 -- 1 35 12 12 -- 1 12 35
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 13 2 5 5 5 -- 13 2 5 5 5 -- 2 5 13
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 362 1 3 4 5 6 7 8 9 -- 1 10 5 -- 1 5
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 1 8 3 2 -- 3 5 6 7 4 3 -- 3
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 1 1 8 2 -- 1 1 8 2 -- 1 2 8
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 1 6 5 3 4 3 -- 1 6 5 3 4 3 -- 1 3 4 5 6
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 1 2 3 4 5 -- 6 7 8 9 8 --
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 1 7 3 2 -- 3 6 7 5 4 -- 3 7
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 1 1 3 2 9 2 2 4 -- 1 1 3 2 9 2 2 4 -- 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 9 6 9 8 8 9 -- 9 6 9 8 8 9 -- 6 8 9
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 1 4 -- 7 8 9 --
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 8 3 -- 3 5 6 7 4 -- 3
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 1 2 -1 -- 5 5 --
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 1 2 -45 4 -- 4 5 8 6 6 -- 4
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 1 1 2 3 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 8 9 8 7 6 5 -- 8 9 8 7 6 5 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 1 1 10 4 -- 8 9 10 8 -- 10
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 1 2 3 8 4 4 -- 1 2 3 8 4 4 -- 1 2 3 4 8
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 1 2 6 -45 4 -- 4 5 8 6 6 5 -- 4 6
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 8 7 36 9 9 7 7 9 6 -- 8 7 36 9 9 7 7 9 6 -- 6 7 8 9 36
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 8 1 10 10 9 10 -- 8 1 10 10 9 10 -- 1 8 9 10
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 12 3 4 -- 12 3 4 -- 3 4 12
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 9 9 8 8 7 6 10 9 -- 9 9 8 8 7 6 10 9 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 1 12 5 5 3 5 -- 1 12 5 5 3 5 -- 1 3 5 12
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 1 2 -45 4 -- 34 4 5 8 6 6 -- 4
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 10 3 10 3 -- 3 4 5 -- 3
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 7 6 12 7 9 0 7 -- 7 6 12 7 9 0 7 -- 0 6 7 9 12
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 1 2 4 5 6 5 7 8 9 -- 10 11 13 --
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 8 2 2 -- 8 2 2 -- 2 8
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 8 9 9 10 10 10 10 -- 8 9 9 10 10 10 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 1 1 2 2 2 3 3 3 -- 1 1 2 2 2 3 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 1 2 3 4 -- 12 5 6 7 5 --
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 5 8 11 12 10 -- 5 8 11 12 10 -- 5 8 10 11 12
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 7 9 7 7 6 1 5 -- 7 9 7 7 6 1 5 -- 1 5 6 7 9
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 2 3 11 9 4 5 2 -- 2 3 11 9 4 5 2 -- 2 3 4 5 9 11
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 5 7 7 6 6 8 -- 5 7 7 6 6 8 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 2 3 34 4 5 6 7 9 9 7 -- 2 3 34 4 5 6 7 9 9 7 -- 2 3 4 5 6 7 9 34
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 1 3 2 2 -- 1 1 1 2 1 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 8 9 10 7 8 -- 8 9 10 7 8 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 1 1 2 2 -- 1 1 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 1 7 2 2 0 2 2 -- 1 7 2 2 0 2 2 -- 0 1 2 7
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 9 1 3 2 4 2 -- 9 1 3 2 4 2 -- 1 2 3 4 9
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 4 1 4 -- 4 1 4 -- 1 4
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 34 1 2 3 4 4 -- 34 1 2 3 4 4 -- 1 2 3 4 34
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 2 2 3 4 -- 2 2 3 4 -- 2 3 4
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 6 9 8 11 10 8 -- 6 9 8 11 10 8 -- 6 8 9 10 11
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 9 6 8 10 9 10 -- 9 6 8 10 9 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 6 8 8 9 -- 6 8 8 9 -- 6 8 9
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 3 5 6 7 4 -- 3 5 6 7 4 -- 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 10 10 3 10 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 1 3 2 2 2 2 -- 1 3 2 2 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 9 6 8 10 10 6 10 -- 9 6 8 10 10 6 10 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 412 5 4 12 4 4 -- 5 4 12 4 4 -- 4 5 12
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 1 2 3 8 4 -- 1 2 3 8 4 -- 1 2 3 4 8
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 1 1 11 4 -- 7 8 9 7 10 --
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 6 9 9 34 9 10 8 9 9 -- 6 9 9 34 9 10 8 9 9 -- 6 8 9 10 34
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 8 9 7 6 5 7 7 6 -- 8 9 7 6 5 7 7 6 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 4 3 3 1 1 1 2 2 3 3 3 2 -- 4 3 3 1 1 1 2 2 3 3 3 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 -- 1 2 3 13 4 1 --
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 8 9 10 6 10 9 9 -- 8 9 10 6 10 9 9 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 421 1 1 3 4 5 4 -- 6 7 8 9 10 7 7 7 8 --
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 9 9 7 7 10 6 7 -- 9 9 7 7 10 6 7 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 6 7 8 9 -- 6 7 8 9 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 0 3 2 2 5 -- 0 3 2 2 5 -- 0 2 3 5
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 8 8 9 -- 8 8 9 -- 8 9
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 1 2 3 2 4 4 2 -- 1 2 3 2 4 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 1 8 2 -- 1 8 2 -- 1 2 8
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 7 6 6 12 7 8 9 0 7 -- 7 6 6 12 7 8 9 0 7 -- 0 6 7 8 9 12
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 9 3 9 2 9 9 -- 9 3 9 2 9 9 -- 2 3 9
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 1 4 1 2 2 2 2 1 -- 1 4 1 2 2 2 2 1 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 36 -- 36 -- 36
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 4 2 3 3 1 1 2 2 2 3 3 3 2 1 -- 4 2 3 3 1 1 2 2 2 3 3 3 2 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 8 9 7 6 8 5 7 7 -- 8 9 7 6 8 5 7 7 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 1 1 11 4 1 -- 7 8 9 --
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 10 3 3 -- 10 3 3 -- 3 10
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 8 6 8 9 10 6 9 -- 8 6 8 9 10 6 9 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 6 4 5 5 -- 6 4 5 5 -- 4 5 6
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 6 7 8 9 10 7 -- 2 1 1 4 2 5 4 --
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 4 7 11 12 10 8 -- 4 7 11 12 10 8 -- 4 7 8 10 11 12
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 1 70 2 3 2 4 4 2 -- 1 70 2 3 2 4 4 2 -- 1 2 3 4 70
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 8 6 7 8 9 10 7 -- 2 1 1 4 5 4 --
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 1 2 3 5 6 8 9 2 -- 1 2 3 5 6 8 9 2 -- 1 2 3 5 6 8 9
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 1 3 4 2 -- 1 3 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 1 3 2 4 -- 1 3 2 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 8 69 10 7 8 -- 8 69 10 7 8 -- 7 8 10 69
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 8 2 3 2 -- 8 2 3 2 -- 2 3 8
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 448 1 1 2 2 2 3 -- 1 1 2 2 2 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 1 6 2 3 8 4 4 -- 1 6 2 3 8 4 4 -- 1 2 3 4 6 8
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 8 8 9 2 10 -- 8 8 9 2 10 -- 2 8 9 10
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 1 2 3 -- 3 4 35 5 -- 3
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 1 1 1 2 7 2 2 -- 1 1 1 2 7 2 2 -- 1 2 7
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 6 -1 7 8 9 -- 6 -1 7 8 9 -- -1 6 7 8 9
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 1 1 1 2 2 2 3 3 3 1 -- 9 8 7 7 6 5 --
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 3 4 5 3 3 -- 3 4 5 3 3 -- 3 4 5
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 1 3 3 36 11 5 -- 1 3 3 36 11 5 -- 1 3 5 11 36
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 4 12 12 12 -- 4 12 12 12 -- 4 12
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 34 4 1 4 -- 34 4 1 4 -- 1 4 34
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 1 1 2 9 2 2 4 -- 1 1 2 9 2 2 4 -- 1 2 4 9
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 10 3 -- 4 5 3 5 -- 3
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 1 3 2 2 2 2 1 -- 1 3 2 2 2 2 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 1 2 4 4 1 6 5 13 13 7 8 9 4 -- 1 2 4 4 1 6 5 13 13 7 8 9 4 -- 1 2 4 5 6 7 8 9 13
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 34 12 -- 34 12 -- 12 34
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 464 1 6 2 3 8 4 4 4 -- 1 6 2 3 8 4 4 4 -- 1 2 3 4 6 8
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 1 2 3 34 4 6 6 8 9 -- 1 2 3 34 4 6 6 8 9 -- 1 2 3 4 6 8 9 34
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 36 2 3 3 1 1 2 2 2 3 3 3 2 1 -- 36 2 3 3 1 1 2 2 2 3 3 3 2 1 -- 1 2 3 36
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 1 3 4 9 6 7 8 9 4 -- 1 3 4 9 6 7 8 9 4 -- 1 3 4 6 7 8 9
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 3 1 1 1 2 2 2 3 4 3 -- 9 8 7 6 --
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 9 8 9 7 7 10 6 -- 9 8 9 7 7 10 6 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 6 7 8 10 35 -- 6 7 8 10 35 -- 6 7 8 10 35
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 472 6 7 8 9 10 7 9 -- 2 1 1 4 5 4 --
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 11 1 1 2 -- 11 1 1 2 -- 1 2 11
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 3 4 5 3 3 4 -- 3 4 5 3 3 4 -- 3 4 5
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 2 3 2 3 -- 2 3 2 3 -- 2 3
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 3 2 12 3 12 -- 3 2 12 3 12 -- 2 3 12
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 35 5 7 8 7 6 6 8 -- 35 5 7 8 7 6 6 8 -- 5 6 7 8 35
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 12 12 3 -- 12 12 3 -- 3 12
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 1 2 4 -- 1 2 4 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 3 4 5 3 -- 3 4 5 3 -- 3 4 5
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 8 9 -45 10 9 -- 8 9 -45 10 9 -- -45 8 9 10
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 5 4 8 8 8 11 12 10 12 -- 5 4 8 8 8 11 12 10 12 -- 4 5 8 10 11 12
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 11 8 1 10 10 9 10 -- 11 8 1 10 10 9 10 -- 1 8 9 10 11
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1 2 1 1 -- 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 3 5 5 3 -- 3 5 5 3 -- 3 5
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 7 9 9 -- 7 9 9 -- 7 9
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 1 1 10 4 10 -- 8 9 10 8 -- 10
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 8 9 10 8 9 -- 8 9 10 8 9 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 9 8 9 10 6 9 9 9 6 -- 9 8 9 10 6 9 9 9 6 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 6 4 1 4 -- 6 4 1 4 -- 1 4 6
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 6 6 1 2 3 4 5 8 6 5 7 8 -- 6 6 1 2 3 4 5 8 6 5 7 8 -- 1 2 3 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 8 9 8 3 6 5 3 -- 8 9 8 3 6 5 3 -- 3 5 6 8 9
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 1 1 3 4 5 1 -- 1 1 3 4 5 1 -- 1 3 4 5
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 10 2 3 -- 3 4 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 3 1 4 -- 7 8 9 --
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 2 10 2 6 4 4 6 -- 2 10 2 6 4 4 6 -- 2 4 6 10
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 9 8 9 9 9 -- 9 8 9 9 9 -- 8 9
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 8 9 7 6 8 5 7 7 5 6 -- 8 9 7 6 8 5 7 7 5 6 -- 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 34 1 4 1 4 -- 34 1 4 1 4 -- 1 4 34
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 1 2 3 7 2 1 1 2 -- 1 2 3 7 2 1 1 2 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 10 3 1 3 10 -- 10 3 1 3 10 -- 1 3 10
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 8 2 3 4 9 3 -- 8 2 3 4 9 3 -- 2 3 4 8 9
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 1 2 3 4 -- 4 6 7 7 -- 4
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 9 6 8 9 10 6 10 6 -- 9 6 8 9 10 6 10 6 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 9 9 8 7 7 11 6 -- 9 9 8 7 7 11 6 -- 6 7 8 9 11
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 9 6 36 9 9 10 6 9 9 -- 9 6 36 9 9 10 6 9 9 -- 6 9 10 36
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 70 6 7 36 9 10 -- 70 6 7 36 9 10 -- 6 7 9 10 36 70
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 8 8 9 9 7 10 10 -- 8 8 9 9 7 10 10 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 4 0 -- 4 0 -- 0 4
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 1 2 6 3 4 5 3 2 -- 1 2 6 3 4 5 3 2 -- 1 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 1 2 -45 4 -- 1 2 -45 4 -- -45 1 2 4
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 1 4 1 2 2 2 2 2 -- 1 4 1 2 2 2 2 2 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 8 9 9 35 9 10 -- 8 9 9 35 9 10 -- 8 9 10 35
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 5 6 7 4 -- 5 6 7 4 -- 4 5 6 7
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 515 7 10 8 6 7 6 -- 7 10 8 6 7 6 -- 6 7 8 10
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 1 4 1 5 2 1 2 -- 1 4 1 5 2 1 2 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 6 7 8 9 7 10 7 9 8 -- 6 7 8 9 7 10 7 9 8 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 2 3 4 5 -- 2 3 4 5 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 8 9 7 5 7 9 -- 8 9 7 5 7 9 -- 5 7 8 9
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 521 1 2 3 2 4 1 -- 1 2 3 2 4 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 1 7 3 2 -- 3 6 7 69 5 4 6 -- 3 7
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 9 6 9 8 9 -- 9 6 9 8 9 -- 6 8 9
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 2 1 1 4 2 5 4 -- 2 1 1 4 2 5 4 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 1 2 3 -45 4 5 6 7 8 8 -- 10 11 10 12 --
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 1 2 1 7 2 2 0 2 2 2 -- 1 2 1 7 2 2 0 2 2 2 -- 0 1 2 7
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 9 8 9 10 10 -- 9 8 9 10 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 1 70 2 3 2 4 4 1 -- 1 70 2 3 2 4 4 1 -- 1 2 3 4 70
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 9 6 8 9 8 10 8 9 9 -- 9 6 8 9 8 10 8 9 9 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 2 1 1 4 2 5 4 4 -- 2 1 1 4 2 5 4 4 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 10 10 3 10 -- 3 35 5 3 -- 3
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 8 4 5 3 -- 8 4 5 3 -- 3 4 5 8
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 1 1 8 2 8 -- 1 1 8 2 8 -- 1 2 8
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 34 1 2 -- 34 1 2 -- 1 2 34
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 1 12 5 1 1 2 -- 1 12 5 1 1 2 -- 1 2 5 12
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 537 7 6 6 12 7 8 9 0 0 7 -- 7 6 6 12 7 8 9 0 0 7 -- 0 6 7 8 9 12
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 7 9 9 10 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 1 7 3 2 2 7 1 -- 1 7 3 2 2 7 1 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 1 1 11 4 2 5 -- 1 1 11 4 2 5 -- 1 2 4 5 11
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 12 1 1 2 -- 12 1 1 2 -- 1 2 12
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 1 3 2 2 2 2 1 3 -- 1 3 2 2 2 2 1 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 1 1 2 35 0 11 9 4 1 2 2 2 2 1 -- 1 1 2 35 0 11 9 4 1 2 2 2 2 1 -- 0 1 2 4 9 11 35
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 9 9 9 7 7 10 6 9 -- 9 9 9 7 7 10 6 9 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 2 10 3 6 4 4 -- 2 10 3 6 4 4 -- 2 3 4 6 10
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 1 36 2 11 5 5 -- 1 36 2 11 5 5 -- 1 2 5 11 36
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 6 1 2 3 4 5 8 6 5 7 8 8 -- 10 11 12 --
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 549 1 1 1 2 2 2 2 1 -- 1 1 1 2 2 2 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 3 5 6 -- 3 5 6 -- 3 5 6
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 1 1 3 35 5 1 -- 1 1 3 35 5 1 -- 1 3 5 35
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 1 1 11 4 4 -- 7 8 9 7 10 --
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 10 8 9 10 9 -- 10 8 9 10 9 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 8 10 35 6 -- 8 10 35 6 -- 6 8 10 35
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 8 7 9 3 9 8 9 7 7 9 6 -- 8 7 9 3 9 8 9 7 7 9 6 -- 3 6 7 8 9
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 3 4 7 5 -- 3 4 7 5 -- 3 4 5 7
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 2 7 6 6 12 7 8 9 0 7 -- 2 7 6 6 12 7 8 9 0 7 -- 0 2 6 7 8 9 12
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 8 9 9 9 10 10 -- 8 9 9 9 10 10 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 3 5 6 5 -- 3 5 6 5 -- 3 5 6
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 7 7 7 6 1 5 -- 7 7 7 6 1 5 -- 1 5 6 7
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 7 8 9 10 7 7 -- 7 8 9 10 7 7 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 1 2 6 4 3 -- 1 2 6 4 3 -- 1 2 3 4 6
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 8 9 10 9 -- 8 9 10 9 -- 8 9 10
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 2 1 1 2 2 2 2 3 3 3 2 2 1 -- 2 1 1 2 2 2 2 3 3 3 2 2 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 1 4 1 5 2 1 2 1 -- 1 4 1 5 2 1 2 1 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 2 1 1 4 2 6 5 4 4 -- 2 1 1 4 2 6 5 4 4 -- 1 2 4 5 6
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 1 2 3 2 4 5 4 -- 1 2 3 2 4 5 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 568 8 2 8 2 -- 8 2 8 2 -- 2 8
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 1 2 0 3 4 -- 1 2 0 3 4 -- 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 9 2 3 6 9 9 2 1 -- 9 2 3 6 9 9 2 1 -- 1 2 3 6 9
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 36 2 3 3 2 1 1 2 2 2 3 3 3 2 1 -- 36 2 3 3 2 1 1 2 2 2 3 3 3 2 1 -- 1 2 3 36
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 1 3 1 1 2 2 2 3 3 3 3 -- 1 3 1 1 2 2 2 3 3 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 8 1 2 -45 4 -- 8 1 2 -45 4 -- -45 1 2 4 8
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 8 12 8 8 4 -- 8 12 8 8 4 -- 4 8 12
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 1 5 2 10 3 10 6 8 9 -- 1 5 2 10 3 10 6 8 9 -- 1 2 3 5 6 8 9 10
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 1 2 4 4 4 -- 1 2 4 4 4 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 8 9 1 10 69 10 9 10 -- 8 9 1 10 69 10 9 10 -- 1 8 9 10 69
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 11 8 8 9 10 -- 11 8 8 9 10 -- 8 9 10 11
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 10 10 -45 3 -- 10 10 -45 3 -- -45 3 10
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 1 2 3 4 5 6 7 1 8 9 -- 11 5 5 -- 5
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 1 35 -- 1 35 -- 1 35
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 1 2 3 4 5 6 7 1 8 9 -- 11 5 5 5 -- 5
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 6 9 8 8 3 9 -- 6 9 8 8 3 9 -- 3 6 8 9
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 2 3 -- 3 4 -- 3
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 69 8 3 10 36 8 1 2 -- 69 8 3 10 36 8 1 2 -- 1 2 3 8 10 36 69
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 7 7 6 7 6 1 35 5 6 -- 7 7 6 7 6 1 35 5 6 -- 1 5 6 7 35
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 6 7 8 9 10 7 9 -- 1 1 3 4 5 --
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 1 2 3 5 8 9 2 -- 1 2 3 5 8 9 2 -- 1 2 3 5 8 9
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 1 2 5 4 11 -- 1 2 5 4 11 -- 1 2 4 5 11
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 8 2 3 4 4 9 8 -- 8 2 3 4 4 9 8 -- 2 3 4 8 9
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 1 2 3 -- 3 2 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 1 2 3 4 -- 5 6 7 8 --
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 1 -- --
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 -- 1 --
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 1 2 3 -- 4 5 6 --
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 1 2 3 3 3 -- 2 2 3 3 4 -- 2 3
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 1 2 1 4 5 5 -- 6 7 8 9 10 10 --
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 1 2 3 4 4 2 -- 1 2 3 4 4 2 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 1 2 3 4 5 6 7 8 9 5 -- 10 11 12 --
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 1 1 1 2 2 2 3 3 3 -- 1 1 1 2 2 2 3 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 602 1 10 3 4 5 -- 6 7 8 9 9 --
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 1 1 1 2 2 1 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 9 99 -- 1 2 3 4 --
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 1 1 1 2 2 2 3 3 3 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 9 8 7 4 6 5 -- 9 8 7 4 6 5 -- 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 1 1 1 2 2 2 3 3 3 1 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 9 8 7 6 10 5 -- 9 8 7 6 10 5 -- 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 1 1 1 2 2 2 3 3 3 1 -- 9 8 7 6 10 12 --
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 1 1 1 2 2 2 3 3 1 -- 1 1 1 2 2 2 3 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 4 5 6 7 -- 4 5 6 7 -- 4 5 6 7
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 5 4 3 2 3 -- 5 4 3 2 3 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 1 2 3 4 5 -- 6 7 5 8 9 10 -- 5
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 1 4 4 5 -- 1 4 4 5 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 1 1 1 2 2 2 3 3 3 -- 9 8 7 6 5 8 --
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 1 2 3 4 5 6 7 8 9 -- 10 12 --
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -- -46 --
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 1 2 3 4 5 -- 6 5 8 9 10 8 -- 5
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 619 1 2 3 4 5 6 7 7 8 9 5 -- 1 2 3 4 5 6 7 7 8 9 5 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 1 2 5 3 5 -- 1 2 5 3 5 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 1 2 5 3 8 -- 1 2 5 3 8 -- 1 2 3 5 8
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 1 1 1 2 2 2 3 3 3 1 -- 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 1 1 1 2 2 2 3 3 3 1 -- 8 7 6 11 5 --
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 625 1 1 2 1 2 2 1 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 1 2 5 3 4 5 -- 1 2 5 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 1 2 3 4 5 6 7 8 9 5 -- 10 11 12 12 --
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 1 2 3 4 5 6 11 7 8 9 -- 1 2 3 4 5 6 11 7 8 9 -- 1 2 3 4 5 6 7 8 9 11
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 1 2 3 5 -- 1 2 3 5 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 5 4 3 2 1 -- 1 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 1 2 3 4 5 6 7 7 8 9 5 5 -- 1 2 3 4 5 6 7 7 8 9 5 5 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 8 1 1 1 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 1 2 3 4 5 6 7 7 8 9 5 3 7 -- 1 2 3 4 5 6 7 7 8 9 5 3 7 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 1 1 4 5 5 -- 6 7 8 9 10 10 --
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 5 1 2 3 12 3 -- 5 1 2 3 12 3 -- 1 2 3 5 12
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 1 2 2 3 4 5 -- 6 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 8 7 2 5 10 5 -- 8 7 2 5 10 5 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 1 -- 1 -- 1
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 1 2 3 4 5 6 7 8 9 3 5 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 1 1 1 1 2 2 3 3 3 -- 1 1 1 1 2 2 3 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 1 10 2 3 4 4 2 -- 1 10 2 3 4 4 2 -- 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 1 5 -- -46 --
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 6 7 7 9 8 12 9 10 -- 6 7 7 9 8 12 9 10 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 1 2 3 4 5 6 7 0 8 9 3 5 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 1 12 3 6 -- 1 12 3 6 -- 1 3 6 12
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 1 1 2 2 2 3 3 3 1 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 1 2 1 4 5 5 -- 6 7 8 10 10 --
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 1 2 99 2 3 4 5 6 7 8 9 -- 1 2 99 2 3 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 99
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 1 2 3 1 -- 1 2 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 3 4 -- 3 4 -- 3 4
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 1 6 2 3 4 5 5 -- 1 6 2 3 4 5 5 -- 1 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 1 2 2 3 4 5 1 -- 6 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 6 7 5 10 8 9 10 -- 6 7 5 10 8 9 10 -- 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 1 2 3 4 5 6 11 4 7 8 9 3 7 -- 1 2 3 4 5 6 11 4 7 8 9 3 7 -- 1 2 3 4 5 6 7 8 9 11
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 5 4 3 0 2 3 -- 5 4 3 0 2 3 -- 0 2 3 4 5
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 1 2 3 4 5 6 7 8 9 3 5 4 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 658 1 2 4 4 -- 1 2 4 4 -- 1 2 4
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 6 7 5 10 8 9 8 6 -- 6 7 5 10 8 9 8 6 -- 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 1 2 6 3 4 5 -- 6 5 8 9 10 8 -- 5 6
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 1 2 3 4 5 4 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 6 7 8 9 6 -- 6 7 8 9 6 -- 6 7 8 9
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 1 2 1 3 5 5 5 5 -- 7 8 10 --
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 1 2 1 3 5 5 5 5 -- 7 8 10 8 --
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 1 2 5 3 2 5 -- 1 2 5 3 2 5 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 1 2 3 5 6 7 8 9 3 5 4 -- 1 2 3 5 6 7 8 9 3 5 4 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 8 7 2 5 10 5 10 -- 8 7 2 5 10 5 10 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 3 1 2 3 4 3 5 -- 5 4 3 2 1 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 1 2 3 3 4 5 -- 5 7 8 9 9 -- 5
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 1 4 4 12 5 -- 1 4 4 12 5 -- 1 4 5 12
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 671 1 2 6 3 4 5 -- 1 2 6 3 4 5 -- 1 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 6 7 8 9 10 10 -- 6 7 8 9 10 10 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 6 7 8 9 9 9 10 10 -- 6 7 8 9 9 9 10 10 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 1 2 1 4 5 5 -- 6 7 8 9 10 10 9 --
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 1 1 1 2 2 2 3 3 3 -- 11 8 7 6 5 8 --
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 5 4 3 0 2 2 -- 5 4 3 0 2 2 -- 0 2 3 4 5
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 1 1 1 2 1 2 2 3 3 3 1 2 -- 1 1 1 2 1 2 2 3 3 3 1 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 9 8 0 6 10 12 -- 1 1 1 2 2 2 3 3 3 1 --
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 8 7 2 10 5 10 10 11 -- 8 7 2 10 5 10 10 11 -- 2 5 7 8 10 11
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 1 1 1 2 2 2 3 3 3 -- 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 5 4 3 2 3 2 3 -- 5 4 3 2 3 2 3 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 1 1 3 5 5 5 5 -- 12 7 8 10 --
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 5 6 4 3 0 2 3 -- 5 6 4 3 0 2 3 -- 0 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 1 2 2 3 4 5 1 2 -- 6 7 8 9 10 --
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 1 2 3 4 5 6 7 8 9 3 5 -- 10 12 12 12 --
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 4 4 -- 4 4 -- 4
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 1 2 3 4 5 6 7 8 9 3 5 -- 10 12 12 12 10 --
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 6 7 8 9 9 9 10 10 10 -- 6 7 8 9 9 9 10 10 10 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 1 2 3 11 5 6 7 8 9 3 5 -- 10 12 12 12 10 --
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 4 5 6 8 7 -- 4 5 6 8 7 -- 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 1 2 3 4 5 6 11 4 7 8 6 8 3 7 -- 1 2 3 4 5 6 11 4 7 8 6 8 3 7 -- 1 2 3 4 5 6 7 8 11
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 6 8 11 9 10 -- 6 8 11 9 10 -- 6 8 9 10 11
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 3 5 6 7 -- 3 5 6 7 -- 3 5 6 7
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 0 2 3 4 5 -- 5 4 3 2 1 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 6 7 8 6 -46 9 9 10 10 -- 6 7 8 6 -46 9 9 10 10 -- -46 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 1 2 4 5 6 7 7 8 9 5 3 7 -- 1 2 4 5 6 7 7 8 9 5 3 7 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 1 2 3 -- 3 4 -- 3
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 8 7 2 5 5 10 -- 8 7 2 5 5 10 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 5 1 12 3 6 -- 5 1 12 3 6 -- 1 3 5 6 12
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 6 2 1 4 5 5 -- 6 2 1 4 5 5 -- 1 2 4 5 6
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 1 1 4 5 6 7 7 8 5 3 7 -- 1 1 4 5 6 7 7 8 5 3 7 -- 1 3 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 6 2 1 4 5 -- 6 2 1 4 5 -- 1 2 4 5 6
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 1 1 2 2 2 3 3 3 1 -- 9 8 7 10 5 --
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 5 4 3 2 1 -- 4 1 2 3 9 7 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 4 3 2 1 -- 4 3 2 1 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 4 3 2 -- 4 3 2 -- 2 3 4
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 1 1 2 1 2 2 1 -- 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 1 3 5 3 -- 4 5 6 7 6 -- 5
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 1 1 4 5 5 -- 6 10 8 9 10 10 6 --
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 1 2 3 4 -- 0 5 6 7 --
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 7 1 2 1 3 5 5 5 5 -- 7 8 10 11 -- 7
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 6 7 5 10 8 10 -- 6 7 5 10 8 10 -- 5 6 7 8 10
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -46 9 8 7 6 10 5 -- -46 9 8 7 6 10 5 -- -46 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -- -46 -46 --
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 9 8 7 6 6 10 5 9 -- 9 8 7 6 6 10 5 9 -- 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 1 10 3 4 4 5 -- 6 7 8 9 9 --
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 1 1 2 1 2 8 2 1 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 1 1 2 2 2 3 3 3 1 2 -- 9 8 7 10 5 --
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 1 4 4 5 4 -- 1 4 4 5 4 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 1 1 1 2 2 3 2 3 3 3 -- 1 1 1 2 2 3 2 3 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 721 1 1 2 1 3 3 3 1 -- 1 1 2 1 3 3 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 1 1 2 2 2 3 3 3 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 1 2 5 3 8 5 -- 1 2 5 3 8 5 -- 1 2 3 5 8
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 1 1 1 2 1 -- 1 1 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 4 3 5 3 6 8 10 -- 4 3 5 3 6 8 10 -- 3 4 5 6 8 10
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 1 2 3 4 5 5 -- 5 4 3 2 1 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 1 2 99 2 3 5 4 5 6 7 8 9 -- 1 2 99 2 3 5 4 5 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 99
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 3 1 4 4 12 5 -- 3 1 4 4 12 5 -- 1 3 4 5 12
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 1 2 1 3 0 5 5 5 5 1 -- 1 2 1 3 0 5 5 5 5 1 -- 0 1 2 3 5
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 6 7 10 8 9 10 10 -- 6 7 10 8 9 10 10 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 1 1 1 5 5 -- 10 8 9 10 10 6 --
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 1 2 3 5 6 7 0 8 9 3 5 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 2 5 3 5 -- 2 5 3 5 -- 2 3 5
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 1 8 5 12 5 8 -- 1 8 5 12 5 8 -- 1 5 8 12
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 7 10 8 9 9 -- 7 10 8 9 9 -- 7 8 9 10
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 0 8 7 4 6 5 -- 0 8 7 4 6 5 -- 0 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 5 4 3 2 1 2 -- 5 4 3 2 1 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 1 2 3 4 5 6 8 7 8 9 9 3 5 4 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 10 8 9 10 10 6 -- 10 8 9 10 10 6 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 1 10 3 4 5 3 -- 1 10 3 4 5 3 -- 1 3 4 5 10
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 1 2 3 1 3 5 -- 6 7 5 8 9 10 -- 5
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 1 0 2 2 2 2 -- 1 0 2 2 2 2 -- 0 1 2
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 -46 4 0 4 -- -46 4 0 4 -- -46 0 4
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 1 4 4 5 5 -- 1 4 4 5 5 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 1 2 1 3 5 5 5 5 -- 8 10 --
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 5 4 5 5 -- 5 4 5 5 -- 4 5
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 1 2 3 -- 3 4 3 -- 3
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 1 2 5 3 6 5 -- 1 2 5 3 6 5 -- 1 2 3 5 6
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 1 1 2 1 -- 1 1 2 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 1 10 3 4 4 5 -- 5 7 8 9 9 -- 5
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 10 12 12 12 10 -- 10 12 12 12 10 -- 10 12
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 1 1 1 -46 2 2 2 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 8 1 12 2 4 4 -- 8 1 12 2 4 4 -- 1 2 4 8 12
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 1 12 3 9 -- 1 12 3 9 -- 1 3 9 12
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 9 7 6 5 -- 9 7 6 5 -- 5 6 7 9
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 1 2 1 3 3 5 5 5 -- 1 2 1 3 3 5 5 5 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 5 1 12 3 -- 5 1 12 3 -- 1 3 5 12
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 1 1 1 2 2 3 3 3 1 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 1 2 99 2 3 5 4 5 6 7 8 9 6 -- 1 2 99 2 3 5 4 5 6 7 8 9 6 -- 1 2 3 4 5 6 7 8 9 99
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 1 2 5 3 7 5 6 -- 1 2 5 3 7 5 6 -- 1 2 3 5 6 7
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 9 8 7 6 10 12 -- 9 8 7 6 10 12 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 1 2 6 3 4 99 -- 6 5 8 9 10 8 -- 6
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 1 1 1 2 2 2 3 4 6 -- 1 1 1 2 2 2 3 4 6 -- 1 2 3 4 6
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -46 1 4 4 5 5 -- -46 1 4 4 5 5 -- -46 1 4 5
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1 2 3 5 6 7 0 8 9 3 5 -- 10 12 12 12 --
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 1 2 1 2 4 5 5 -- 6 7 8 -46 10 10 9 --
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 5 6 4 3 -46 0 2 3 -46 -- 5 6 4 3 -46 0 2 3 -46 -- -46 0 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 9 8 0 6 6 10 5 9 -- 9 8 0 6 6 10 5 9 -- 0 5 6 8 9 10
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 5 1 12 6 3 -- 5 1 12 6 3 -- 1 3 5 6 12
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 772 9 8 7 10 6 -- 9 8 7 10 6 -- 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 773 7 7 2 5 5 10 -- 7 7 2 5 5 10 -- 2 5 7 10
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 12 12 -- 12 12 -- 12
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 7 1 2 1 3 5 5 5 5 -- 8 99 7 8 10 9 11 9 -- 7
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 1 2 3 5 6 7 0 8 9 3 5 9 -- 1 2 3 5 6 7 0 8 9 3 5 9 -- 0 1 2 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 1 2 1 -46 4 3 5 5 -- 1 2 1 -46 4 3 5 5 -- -46 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 9 8 7 10 12 -- 1 1 2 2 2 3 3 3 1 --
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 5 6 4 3 -46 0 2 3 2 -- 5 6 4 3 -46 0 2 3 2 -- -46 0 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 12 12 12 12 -- 12 12 12 12 -- 12
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 1 2 5 3 7 5 6 2 -- 1 2 5 3 7 5 6 2 -- 1 2 3 5 6 7
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 12 3 6 -- 12 3 6 -- 3 6 12
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 5 -46 3 2 3 2 3 -- 5 -46 3 2 3 2 3 -- -46 2 3 5
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 7 7 2 5 5 10 2 -- 7 7 2 5 5 10 2 -- 2 5 7 10
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 1 10 3 4 4 5 3 1 -- 6 7 8 9 9 --
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 9 -46 7 6 10 12 -- 9 -46 7 6 10 12 -- -46 6 7 9 10 12
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 6 7 10 9 10 10 10 -- 6 7 10 9 10 10 10 -- 6 7 9 10
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 1 4 4 5 1 -- 1 4 4 5 1 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 8 7 2 10 5 10 -- 8 7 2 10 5 10 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 5 4 5 5 5 -- 5 4 5 5 5 -- 4 5
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 1 1 2 2 2 3 3 3 -- 9 8 7 6 6 10 5 --
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 1 2 9 4 4 4 -- 1 2 9 4 4 4 -- 1 2 4 9
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1 3 5 3 -- 4 1 5 6 7 6 -- 1 5
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 1 11 5 -- 1 11 5 -- 1 5 11
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 6 7 9 8 12 9 10 -- 6 7 9 8 12 9 10 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 6 6 4 3 0 2 -- 6 6 4 3 0 2 -- 0 2 3 4 6
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 1 1 2 7 2 3 3 3 1 2 -- 1 1 2 7 2 3 3 3 1 2 -- 1 2 3 7
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 3 4 5 3 5 -- 3 4 5 3 5 -- 3 4 5
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 1 1 2 1 8 2 2 1 2 -- 1 1 2 1 8 2 2 1 2 -- 1 2 8
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 1 1 1 2 1 2 2 3 3 3 2 2 -- 1 1 1 2 1 2 2 3 3 3 2 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 0 2 3 4 5 -- 5 4 3 2 1 1 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 9 0 6 4 6 10 5 9 0 -- 9 0 6 4 6 10 5 9 0 -- 0 4 5 6 9 10
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 1 3 3 4 5 6 7 8 9 -- 10 11 12 10 --
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 9 8 5 12 5 8 -- 9 8 5 12 5 8 -- 5 8 9 12
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 1 10 2 3 4 4 1 3 -- 1 10 2 3 4 4 1 3 -- 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 0 2 4 5 -- 5 4 3 2 1 -- 2 4 5
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 1 2 1 5 5 -- 6 7 8 10 10 --
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 1 1 2 2 2 3 3 3 1 2 -- 1 1 2 2 2 3 3 3 1 2 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 3 1 4 4 12 5 12 -- 3 1 4 4 12 5 12 -- 1 3 4 5 12
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 1 2 3 5 6 7 7 8 9 5 -- 1 2 3 5 6 7 7 8 9 5 -- 1 2 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 9 0 7 6 4 6 10 5 0 -- 9 0 7 6 4 6 10 5 0 -- 0 4 5 6 7 9 10
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -47 -46 -46 -- --
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 8 1 4 4 12 5 -- 8 1 4 4 12 5 -- 1 4 5 8 12
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 1 2 1 4 5 5 -- 1 2 1 4 5 5 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 1 1 1 2 1 3 2 2 3 3 3 2 99 2 -- 1 1 1 2 1 3 2 2 3 3 3 2 99 2 -- 1 2 3 99
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 7 7 2 5 5 10 4 2 -- 7 7 2 5 5 10 4 2 -- 2 4 5 7 10
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 12 7 8 8 9 9 -- 12 7 8 8 9 9 -- 7 8 9 12
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 819 6 2 1 4 5 5 5 -- 6 2 1 4 5 5 5 -- 1 2 4 5 6
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 12 13 3 6 -- 12 13 3 6 -- 3 6 12 13
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 12 7 8 8 9 -- 12 7 8 8 9 -- 7 8 9 12
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 1 2 3 4 5 6 2 7 8 9 -- 1 2 3 4 5 6 2 7 8 9 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 2 2 5 3 2 5 -- 2 2 5 3 2 5 -- 2 3 5
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 824 3 1 4 4 12 5 4 -- 3 1 4 4 12 5 4 -- 1 3 4 5 12
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 6 7 9 8 12 9 10 8 9 -- 6 7 9 8 12 9 10 8 9 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 8 0 6 10 12 -- 1 1 1 2 2 3 3 3 1 --
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 1 4 -- 1 4 -- 1 4
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 1 2 6 1 3 4 99 -- 1 2 6 1 3 4 99 -- 1 2 3 4 6 99
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 1 1 1 -46 2 2 2 -- 1 1 1 -46 2 2 2 -- -46 1 2
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 1 2 99 2 4 5 6 7 8 9 -- 1 2 99 2 4 5 6 7 8 9 -- 1 2 4 5 6 7 8 9 99
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 6 6 4 3 2 0 2 -- 6 6 4 3 2 0 2 -- 0 2 3 4 6
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 1 1 0 1 1 0 0 0 -- --
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 9 -46 7 6 1 12 6 -- 9 -46 7 6 1 12 6 -- -46 1 6 7 9 12
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 6 7 8 13 8 9 10 10 -- 6 7 8 13 8 9 10 10 -- 6 7 8 9 10 13
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 1 1 2 2 2 3 3 3 1 -- 9 8 2 6 10 5 -- 2
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 5 4 3 13 2 5 1 -- 5 4 3 13 2 5 1 -- 1 2 3 4 5 13
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 1 2 5 3 2 5 3 3 -- 1 2 5 3 2 5 3 3 -- 1 2 3 5
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 9 8 7 4 6 5 8 -- 9 8 7 4 6 5 8 -- 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1 2 3 2 2 -- 3 4 5 -- 3
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 5 4 3 2 3 2 3 2 3 -- 5 4 3 2 3 2 3 2 3 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 1 1 1 2 2 2 3 3 1 1 -- 1 1 1 2 2 2 3 3 1 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 5 4 5 6 5 5 -- 5 4 5 6 5 5 -- 4 5 6
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 1 2 6 3 4 9 -- 1 2 6 3 4 9 -- 1 2 3 4 6 9
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 1 2 3 4 5 12 6 7 8 9 -- 1 2 3 4 5 12 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 12
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 8 1 3 4 12 5 -- 8 1 3 4 12 5 -- 1 3 4 5 8 12
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 5 4 3 2 1 -- 1 2 4 4 5 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 1 2 3 4 5 6 11 4 7 8 6 8 3 7 1 6 -- 1 2 3 4 5 6 11 4 7 8 6 8 3 7 1 6 -- 1 2 3 4 5 6 7 8 11
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 7 8 10 11 -- 7 8 10 11 -- 7 8 10 11
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 1 1 1 2 1 3 2 2 3 3 2 99 2 1 2 -- 1 1 1 2 1 3 2 2 3 3 2 99 2 1 2 -- 1 2 3 99
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 6 4 7 8 9 9 9 10 10 10 -- 6 4 7 8 9 9 9 10 10 10 -- 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 -46 4 -1 0 4 -- -46 4 -1 0 4 -- -46 -1 0 4
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -47 8 7 10 12 -- 1 1 2 2 2 3 3 3 1 --
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 5 5 5 5 -- 5 5 5 5 -- 5
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 7 7 2 5 10 5 -- 7 7 2 5 10 5 -- 2 5 7 10
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 1 4 4 5 11 5 -- 1 4 4 5 11 5 -- 1 4 5 11
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 1 1 2 2 2 2 -- 1 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 6 12 -- 6 12 -- 6 12
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 6 5 8 9 10 10 -- 6 5 8 9 10 10 -- 5 6 8 9 10
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 0 5 6 7 7 7 7 -- 1 2 3 4 --
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 6 8 9 8 12 9 10 -- 6 8 9 8 12 9 10 -- 6 8 9 10 12
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 8 7 2 5 10 5 10 8 -- 8 7 2 5 10 5 10 8 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 3 -1 -- 3 -1 -- -1 3
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 1 2 3 4 10 5 12 6 7 8 9 -- 1 2 3 4 10 5 12 6 7 8 9 -- 1 2 3 4 5 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 8 7 2 9 5 10 -- 8 7 2 9 5 10 -- 2 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 7 -1 7 2 5 5 10 2 -- 7 -1 7 2 5 5 10 2 -- -1 2 5 7 10
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 1 2 3 4 6 7 8 9 3 5 4 -- 1 2 3 4 6 7 8 9 3 5 4 -- 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 10 12 12 12 -- 10 12 12 12 -- 10 12
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 5 4 3 2 1 -- 1 2 4 5 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 1 1 1 2 2 2 2 -- 1 1 1 -46 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 99 1 4 4 5 4 -- 99 1 4 4 5 4 -- 1 4 5 99
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 1 2 6 3 4 99 -- 6 5 6 9 10 8 -- 6
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 8 1 1 1 2 2 2 2 -- 1 1 6 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 1 2 3 4 5 6 7 7 8 9 -- 10 12 --
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 874 1 2 3 3 5 6 7 0 8 9 3 5 6 -- 1 2 3 3 5 6 7 0 8 9 3 5 6 -- 0 1 2 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 10 11 12 11 -- 10 11 12 11 -- 10 11 12
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 5 4 5 6 5 5 5 -- 5 4 5 6 5 5 5 -- 4 5 6
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 5 4 3 13 2 5 1 13 -- 5 4 3 13 2 5 1 13 -- 1 2 3 4 5 13
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 1 -46 12 3 -46 -- 1 -46 12 3 -46 -- -46 1 3 12
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 1 1 4 5 6 7 7 5 3 7 -- 1 1 4 5 6 7 7 5 3 7 -- 1 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 1 10 3 4 4 2 -- 1 10 3 4 4 2 -- 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 1 2 3 11 5 6 7 8 9 3 5 2 -- 10 12 12 12 10 --
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 1 2 9 9 4 4 4 9 -- 1 2 9 9 4 4 4 9 -- 1 2 4 9
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 1 2 2 3 4 5 1 2 -- 1 2 2 3 4 5 1 2 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 12 99 7 8 8 0 9 -- 12 99 7 8 8 0 9 -- 0 7 8 9 12 99
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 886 9 0 7 6 4 6 5 0 6 -- 9 0 7 6 4 6 5 0 6 -- 0 4 5 6 7 9
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 1 3 3 4 5 6 7 8 9 3 5 -- 10 12 12 --
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 1 2 1 5 5 -- 11 6 7 8 10 10 --
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 1 10 3 4 4 2 4 -- 1 10 3 4 4 2 4 -- 1 2 3 4 10
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 5 13 1 6 12 3 -- 5 13 1 6 12 3 -- 1 3 5 6 12 13
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 1 1 2 2 2 3 3 3 1 2 3 -- 1 1 2 2 2 3 3 3 1 2 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 1 2 6 3 4 5 -- 3 6 5 8 9 10 8 -- 3 5 6
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 7 8 0 6 6 10 5 9 -- 7 8 0 6 6 10 5 9 -- 0 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 12 5 4 5 5 -- 12 5 4 5 5 -- 4 5 12
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 -46 1 4 4 5 5 1 1 -- -46 1 4 4 5 5 1 1 -- -46 1 4 5
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 9 0 6 4 6 10 5 9 0 10 -- 9 0 6 4 6 10 5 9 0 10 -- 0 4 5 6 9 10
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 1 2 3 5 6 7 1 8 9 3 5 9 -- 1 2 3 5 6 7 1 8 9 3 5 9 -- 1 2 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 899 0 2 3 4 5 5 -- 5 4 3 2 1 -- 2 3 4 5
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 901 1 1 1 2 1 3 8 2 3 3 3 2 99 2 -- 1 1 1 2 1 3 8 2 3 3 3 2 99 2 -- 1 2 3 8 99
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 1 12 2 3 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 1 1 2 2 2 4 3 3 1 -- 9 8 7 6 10 5 --
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 2 5 3 2 11 5 -- 2 5 3 2 11 5 -- 2 3 5 11
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 8 2 9 5 10 -- 8 2 9 5 10 -- 2 5 8 9 10
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 6 6 5 5 -- 6 6 5 5 -- 5 6
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 0 3 4 -- 0 3 4 -- 0 3 4
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 10 8 5 10 10 6 -- 10 8 5 10 10 6 -- 5 6 8 10
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 5 6 8 6 4 4 2 0 2 -- 5 6 8 6 4 4 2 0 2 -- 0 2 4 5 6 8
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 6 10 8 9 10 10 6 -- 6 10 8 9 10 10 6 -- 6 8 9 10
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 26 -2 -- --
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 1 1 3 5 5 5 5 1 1 -- 1 1 3 5 5 5 5 1 1 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 1 1 1 2 2 2 3 3 -- 1 1 1 2 2 2 3 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 1 1 1 2 2 2 -- 1 1 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 9 8 7 6 10 11 12 -- 9 8 7 6 10 11 12 -- 6 7 8 9 10 11 12
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 4 -1 3 9 7 4 -- 4 -1 3 9 7 4 -- -1 3 4 7 9
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 1 1 5 5 -- 6 8 8 10 10 --
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 9 0 6 4 6 5 10 5 9 0 10 -- 9 0 6 4 6 5 10 5 9 0 10 -- 0 4 5 6 9 10
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 8 7 2 10 7 5 10 -- 8 7 2 10 7 5 10 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 8 -46 7 6 10 12 -- 8 -46 7 6 10 12 -- -46 6 7 8 10 12
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 1 1 -46 2 2 2 -- 1 1 -46 2 2 2 -- -46 1 2
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 9 8 7 10 5 -- 9 8 7 10 5 -- 5 7 8 9 10
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 0 4 0 -- 0 4 0 -- 0 4
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 4 4 5 -- 4 4 5 -- 4 5
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 8 1 1 1 2 2 2 2 -- 1 1 7 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 1 1 -3 2 2 2 3 3 1 2 -- 1 1 -3 2 2 2 3 3 1 2 -- -3 1 2 3
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 927 1 13 2 5 3 8 -- 1 13 2 5 3 8 -- 1 2 3 5 8 13
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 7 2 5 3 2 5 -- 7 2 5 3 2 5 -- 2 3 5 7
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 1 2 2 4 5 -- 1 2 2 4 5 -- 1 2 4 5
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 1 2 5 7 5 -1 -- 1 2 5 7 5 -1 -- -1 1 2 5 7
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 9 5 8 7 6 10 5 -- 1 1 1 2 2 3 3 3 -2 --
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 0 2 3 4 4 2 -- 0 2 3 4 4 2 -- 0 2 3 4
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 1 2 6 3 4 5 2 -- 3 5 8 9 10 8 -- 3 5
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 5 4 3 4 2 1 -- 5 4 3 4 2 1 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 1 1 2 2 2 3 3 3 1 -- 1 1 2 2 2 3 3 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 10 8 9 2 10 6 -- 10 8 9 2 10 6 -- 2 6 8 9 10
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 1 12 3 1 -- 1 12 3 1 -- 1 3 12
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 1 2 99 2 4 5 1 6 7 8 -- 1 2 99 2 4 5 1 6 7 8 -- 1 2 4 5 6 7 8 99
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 7 8 10 8 -- 7 8 10 8 -- 7 8 10
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 1 1 2 2 2 3 -2 3 3 1 2 3 -- 1 1 2 2 2 3 -2 3 3 1 2 3 -- -2 1 2 3
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -47 4 4 5 4 4 -- -47 4 4 5 4 4 -- -47 4 5
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 1 3 3 4 5 6 7 8 9 3 5 -- 10 12 12 12 --
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 7 10 8 10 11 -- 7 10 8 10 11 -- 7 8 10 11
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 1 1 2 2 2 2 -- 1 1 1 2 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 1 13 7 2 5 8 5 -- 1 13 7 2 5 8 5 -- 1 2 5 7 8 13
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 9 0 6 4 6 10 5 9 0 6 -- 9 0 6 4 6 10 5 9 0 6 -- 0 4 5 6 9 10
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 1 -3 3 4 5 6 7 7 8 9 -- 10 12 --
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 1 3 4 5 4 -- 1 3 4 5 4 -- 1 3 4 5
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 5 4 3 4 2 1 4 -- 5 4 3 4 2 1 4 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 -- 1 2 3 4 1 --
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 1 4 4 5 4 1 -- 1 4 4 5 4 1 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 12 2 99 2 3 5 4 5 6 7 8 9 -- 12 2 99 2 3 5 4 5 6 7 8 9 -- 2 3 4 5 6 7 8 9 12 99
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 5 4 5 6 8 7 -- 5 4 5 6 8 7 -- 4 5 6 7 8
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 1 2 99 2 4 5 6 8 7 8 9 6 -- 1 2 99 2 4 5 6 8 7 8 9 6 -- 1 2 4 5 6 7 8 9 99
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 1 2 3 1 -- 3 4 -- 3
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 1 2 3 11 5 7 8 9 3 5 2 2 -- 1 2 3 11 5 7 8 9 3 5 2 2 -- 1 2 3 5 7 8 9 11
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 8 7 2 5 10 5 10 10 -- 8 7 2 5 10 5 10 10 -- 2 5 7 8 10
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 -3 6 -- -3 6 -- -3 6
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 0 4 3 13 2 5 1 13 13 -- 0 4 3 13 2 5 1 13 13 -- 0 1 2 3 4 5 13
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 2 3 7 -- 2 3 7 -- 2 3 7
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 6 4 7 8 10 9 9 10 10 10 -- 6 4 7 8 10 9 9 10 10 10 -- 4 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 0 6 4 6 10 9 0 6 -- 0 6 4 6 10 9 0 6 -- 0 4 6 9 10
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 3 4 1 -- 3 4 1 -- 1 3 4
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 965 1 2 13 4 5 6 1 -- 1 2 13 4 5 6 1 -- 1 2 4 5 6 13
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 1 1 2 1 2 8 2 1 2 1 -- 1 1 1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 1 1 2 2 2 3 2 3 3 1 -- 1 1 2 2 2 3 2 3 3 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 1 11 5 11 5 11 -- 1 11 5 11 5 11 -- 1 5 11
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 -87 -50 26 -83 -1 -- -46 --
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 3 2 3 2 5 -- 3 2 3 2 5 -- 2 3 5
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 1 2 1 4 -83 5 -- 6 7 8 10 10 --
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 2 1 2 1 1 -- 2 1 2 1 1 -- 1 2
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 1 10 3 4 4 11 2 4 -- 1 10 3 4 4 11 2 4 -- 1 2 3 4 10 11
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 3 4 6 5 5 -- 3 4 6 5 5 -- 3 4 5 6
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 9 8 9 7 6 10 12 -- 9 8 9 7 6 10 12 -- 6 7 8 9 10 12
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 1 2 1 4 -83 5 -- 1 2 1 4 -83 5 -- -83 1 2 4 5
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 1 2 3 1 3 5 5 5 5 -- 8 12 10 --
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 978 11 1 2 3 4 5 6 11 4 7 8 6 8 3 7 6 -- 11 1 2 3 4 5 6 11 4 7 8 6 8 3 7 6 -- 1 2 3 4 5 6 7 8 11
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 6 5 8 -87 9 10 8 -- 6 5 8 -87 9 10 8 -- -87 5 6 8 9 10
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 10 8 10 11 11 8 -- 10 8 10 11 11 8 -- 8 10 11
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 1 3 3 5 6 7 8 9 -- 10 11 10 --
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 -- 1 1 0 1 1 0 0 0 --
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 2 3 4 5 -- 6 7 8 9 --
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 1 3 9 9 4 4 4 9 -- 1 3 9 9 4 4 4 9 -- 1 3 4 9
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 99 2 3 -50 1 -- 99 2 3 -50 1 -- -50 1 2 3 99
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 1 1 2 1 2 2 1 -- 1 1 1 -1 2 2 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 1 1 1 2 2 3 3 3 1 2 3 -- 1 1 1 2 2 3 3 3 1 2 3 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 5 5 9 6 8 8 -- 5 5 9 6 8 8 -- 5 6 8 9
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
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
hep_chunk_0019
echo OK
