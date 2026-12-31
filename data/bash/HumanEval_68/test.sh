source ./solution.sh

# check CASE [EXPECTED_ITEM...] -- [NODE...]
check() {
  local c=$1; shift
  local expected='' actual
  while [[ $1 != -- ]]; do
    expected+="${expected:+ }$1"
    shift
  done
  shift
  actual=$(pluck "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$actual" "$expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 1 -- 4 2 3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 2 1 -- 1 2 3
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 --
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 0 1 -- 5 0 3 0 4 2
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 0 3 -- 1 2 3 0 5 3
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 4 1 -- 5 4 8 4 8
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 6 1 -- 7 6 7 1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 -- 7 9 7 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -- 1 3 5 7 9
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 2 0 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 8 4 -- 7 15 12 21 8 13
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 2 0 -- 2 5 7 9 11
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 0 0 -- 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 0 3 -- 6 4 2 0 8 10
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 202 1 -- 101 202 303
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 0 3 -- 6 4 2 0 8 10 1 3 5 7 9 11
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 2 0 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 10 1 -- 5 10 15 20
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 2 0 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 2 0 -- 2 4 7 6 8
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 202 1 -- 101 202
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -- 1 3 5 9
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 10 1 -- 5 10 15 20 15
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 2 0 -- 2 5 7 9 20
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 0 3 -- 6 5 2 0 8 11 1 101 5 7 9 11
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 0 3 -- 6 4 2 0 8 10 1 3 5 7 9 11 2
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 0 3 -- 6 4 2 0 8 10 10
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 8 4 -- 7 15 12 21 8 14
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 2 2 -- 6 4 2 21 9 10 1 3 5 7 9 11 2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 10 2 -- 5 5 10 15
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 -- 1 3 5 9 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 0 3 -- 6 5 2 0 8 11 1 101 5 7 8 11
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 2 0 -- 2 4 7 6 8 8 8 8
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 2 0 -- 2 5 11 7 9 11 2
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 2 0 -- 2 4 4 8
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -- 101
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 10 1 -- 5 10 15 20 15 10
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 100 0 -- 100 101
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 2 0 -- 2 4 7 6 4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 2 0 -- 2 4 7 4
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 2 0 -- 2 5 7 11
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -- 1 303 5 7 9
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 10 1 -- 5 10 15 9 20 15 10
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 8 4 -- 7 15 12 21 8 13 7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 2 0 -- 2 4 6 4
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 0 4 -- 6 6 4 2 0 8 10
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 2 0 -- 2 5 11 7 9 11 2 9
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 10 1 -- 5 10 15 9 20 10
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 0 5 -- 202 6 4 2 9 0 8 10
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 8 5 -- 7 15 12 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 8 4 -- 7 15 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -- 1 303 5 7 9 5
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 0 3 -- 6 4 2 0 8 10 2 3 5 7 9 11 2
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 2 0 -- 2 5 11 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 2 0 -- 2 3 6 8
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 4 0 -- 4 6 8 8 8 8
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 2 0 -- 2 5 4 11 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 10 1 -- 5 10 16 9 20 10
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 2 0 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 8 5 -- 7 12 15 12 21 8 13 7
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 8 4 -- 7 15 12 21 8 13 7 15
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 20 2 -- 1 3 20 7 9
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 10 0 -- 10 15 20
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 2 1 -- 21 2 5 7 9 20 5
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -- 1 303 5 9
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 2 0 -- 2 4 7 5 8 8 8 8
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 2 0 -- 2 5 11 7 16 11 2 9 9 11
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 20 1 -- 101 20 202
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 8 5 -- 7 15 12 21 15 8 14
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 8 4 -- 7 12 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 304 1 -- 1 304 5 9
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 2 6 -- 5 4 11 7 9 11 2 9 9 4
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 2 5 -- 5 11 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 4 0 -- 4 6 8 8 8 304 8
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 2 5 -- 5 11 7 9 11 2 9 9 11
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 10 1 -- 5 10 9 20 10
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 2 0 -- 2 4 7 11 6 4
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 2 1 -- 6 2 2 21 9 10 1 3 5 7 9 11 2
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 2 0 -- 2 20 4 8
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 2 0 -- 2 4 7 6 8 6
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 10 1 -- 5 10 15 9 20 21 10
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 8 4 -- 12 15 12 21 8 14
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 10 0 -- 10 14 20 20
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 10 2 -- 5 100 10 15
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 2 0 -- 2 4 6 8 4
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 8 5 -- 202 7 12 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 0 3 -- 6 6 4 0 8 10 8
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 2 0 -- 2 5 11 7 9 2 9 9 5
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 2 0 -- 2 5 4 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 2 0 -- 2 3 6 4 2
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 2 0 -- 2 5 11 7 9 2 9 3 9 5
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 10 1 -- 5 10 5 10 15
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 0 3 -- 6 5 2 0 8 11 1 101 5 7 8 11 8
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 0 3 -- 6 4 2 0 8 10 6
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 0 2 -- 6 2 0 8 10 1 3 5 7 9 11 2
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 8 3 -- 12 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 0 3 -- 6 4 2 0 8 10 4 8
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 2 1 -- 21 2 5 7 20 5
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 2 0 -- 2 2 5 10 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 0 4 -- 7 6 15 2 0 8 10 8
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 2 1 -- 202 2 5 10 7 9 11 2 9 9
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 8 4 -- 7 1 21 13 8 13 7
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 10 1 -- 5 10 14 9 20 15 10
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 8 4 -- 1 303 5 7 8
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 10 0 -- 10 15
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 14 4 -- 7 15 21 7 14
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 2 0 -- 2 4 6 8 10
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 0 0 -- 0 1 2 5 7 9 10
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 0 0 -- 0 2 4 6 8 10 1 3 5 7 9
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 2 8 -- 10 9 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 0 63 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 -- 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 2 5 -- 1 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 2 0 -- 2 4 6 8 2
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 33 34 37 39 4 2
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -- 1 3 5 7 9 1
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 2 6 -- 31 1 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 0 0 -- 0 2 4 6 8 10 1 3 5 6 9 9
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 2 7 -- 10 9 8 8 5 4 3 2 1 8
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 2 0 -- 2 6 7 10
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 2 0 -- 2 4 6 8 2 3
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 -- 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 0 0 -- 0 3 3
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 2 1 -- 7 2 4 6 8 10
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 2 23 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 10000 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 2 22 -- 7 9 1 5 3 4 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 2 5 -- 1 1 1 1 1 2 2 27 2 2 2
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 39 39
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 2 22 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 2 0 -- 2 4 6 8 10 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 13 29 31 33 34 37 39 4 2
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 2 0 -- 2 2 4 6 8 10 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 1
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 2 0 -- 2 4 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -- 1 5 7 9 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 2 0 -- 2 6 15 10
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 0 0 -- 0 2 4 6 8 10 1 3 5 6 9 6 9
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 0 0 -- 0 2 4 6 8 10 1 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 0 64 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 4 1 -- 1 4 7 9 1 4
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 0 12 -- 7 9 1 5 10000 3 13 15 17 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 2 0 -- 2 2 4 6 8 7 10 2
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 2 0 -- 2 4 7 6 8 2 3
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 39 39
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 0 0 -- 0 2 4 6 8 10 1 3 5 33 7 9
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 0 0 -- 0 17 2 3 6 8 10 1 3 13 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 2 0 -- 2 6 8 2 39 2
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 2 22 -- 7 9 1 5 37 3 11 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 2 0 -- 2 2 4 5 8 10 2 2
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 2 21 -- 7 9 1 5 10000 3 11 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 2 2 -- 6 8 2 39 2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 2 0 -- 2 6 8 10
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 2 21 -- 7 9 1 5 10000 3 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 2 7 -- 31 8 1 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 2 22 -- 7 9 1 5 3 11 13 15 17 39 19 21 23 11 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 0 65 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -- 1 3 5 7 9 7
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 2 0 -- 2 6 10
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 37 39 4 2
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 2 21 -- 7 9 1 5 3 11 13 15 30 19 21 23 25 27 29 31 31 35 37 39 4 2 13
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 2 0 -- 2 4 4 8 2 3 30 2
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 2 1 -- 7 2 4 6 8 11 11
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2 8 -- 10 9 8 7 6 5 4 3 2 1 7 4
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 39 39 31
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 0 0 -- 0 2 4 6 8 10 1 5 6 9 9 6
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 23 25 27 29 31 9 35 39 39
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 2 6 -- 31 8 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 0 0 -- 0 7 2 4 6 8 10
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37 9
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39 7
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 0 0 -- 0 7 2 4 6 8 10 2
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 0 0 -- 0 7 2 4 6 8 10 2 4
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 2 0 -- 2 6 8 2 39 3 2
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 183 2 0 -- 2 4 7 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 2 21 -- 7 9 1 5 3 11 13 15 17 39 19 21 24 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 0 12 -- 7 9 1 5 10000 3 13 15 17 19 20 21 0 25 27 29 7 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 0 11 -- 7 9 1 5 10000 3 13 15 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 2 0 -- 2 6 8 2 6
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -- 1 5 7 1
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 30 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 2 8 -- 10 9 8 7 6 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 2 21 -- 7 9 1 25 3 11 12 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 0 0 -- 0 2 4 6 8 10 1 5 8 9 9 6 6
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 0 0 -- 0 2 4 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 39 39 9
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 2 21 -- 7 9 1 5 10000 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 2 0 -- 2 2 34 6 8 10 2
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 30 33 35 37 4 2
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 2 21 -- 7 9 1 25 3 11 12 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 29 25 27 4
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 2 8 -- 10 9 8 7 6 5 4 3 2 1 7 4 3
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 2 0 -- 2 6 8
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 201 0 0 -- 0 2 3 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 0 0 -- 0 7 2 4 6 4 8 10
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 2 20 -- 7 9 1 5 3 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 2 0 -- 2 2 4 10 8 10 2 2
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 0 65 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 0 0 -- 0 2 4 6 8 10 1 3 34 5 6 9 9
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 2 8 -- 10 9 8 6 5 4 19 3 2 1 7
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 2 8 -- 10 9 8 7 6 5 4 3 2 1 7
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 2 0 -- 2 2 4 8 10 2
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 0 11 -- 7 9 1 5 10000 3 13 15 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9 1
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 0 0 -- 0 3 5 8 9 7
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -- 1 5 7 1 1
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 4 1 -- 1 4 7 9 1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 23 25 27 29 31 9 35 39 34 39
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 2 22 -- 7 9 1 5 3 4 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 4
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 2 20 -- 7 9 1 5 3 11 13 15 17 19 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 2 0 -- 2 4 6 7 22 2
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 0 0 -- 0
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 2 0 -- 2 4 6 8 10 8
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 -- 1 11 5 7 9 1
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 0 0 -- 0 2 4 6 8 10 1 3 5 5 9 9
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 2 0 -- 2 6 8 2 39 2 2
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 2 7 -- 31 8 1 1 1 1 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 2 20 -- 7 1 5 3 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 2 0 -- 2 2 6 8 10 2
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 -- 3 3 3 3
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 8 2 -- 1 5 8 1 1 1
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 2 20 -- 7 9 1 3 4 13 15 19 21 23 25 27 29 9 31 33 35 37 39 4 2 4 7
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 2 7 -- 31 1 1 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 0 66 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 39 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 2 0 -- 2 6 8 10 6
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 2 23 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 31 33 35 37 39 4 2 9 3 5
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 2 7 -- 31 1 1 1 1 1 1 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 2 7 -- 10 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 2 0 -- 2 4 6 8 10 1 3 5 7 9
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 0 0 -- 0 7 2 3 4 6 8 10
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 0 0 -- 0 1 2 5 3 7 9 10 7
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 2 0 -- 2 4 5 10 2 2
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 2 25 -- 7 37 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 9
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 6 4 -- 1 3 8 7 6 9
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 2 21 -- 7 9 1 5 3 6 13 15 30 19 21 23 25 27 29 31 31 35 37 39 24 2 13 5
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 39 39 25
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 2 4 -- 9 8 7 6 2 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 0 0 -- 0 7 2 7 20 4 8 10
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 2 0 -- 2 4 6 8 10 10 2
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 2 0 -- 2 4 5 8 10 2 2
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 2 8 -- 31 8 1 1 1 1 39 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 0 0 -- 0 7 2 3 6 8 10 2
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 251 2 23 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 31 33 35 37 39 4 2 9 5
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 0 0 -- 0 7 2 4 4 8 10 8
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 39 39 31
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 25 27 29 31 9 35 34 39
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 31
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 0 0 -- 0 7 2 4 8 10 10 2 10
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 2 20 -- 7 9 1 5 10000 3 11 13 17 19 23 25 25 27 9 31 33 35 37 39 2 9 25
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 0 0 -- 0 17 2 3 6 8 10 38 1 3 13 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 2 23 -- 7 9 1 5 3 20 13 15 17 19 21 23 25 27 21 9 31 33 10000 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 0 0 -- 0 1 5 7 1 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -- 1 3 5 7 9 5
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 2 0 -- 2 1 5 7 12 9 1
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 0 0 -- 0 2 4 7 6 10 1 3 34 5 6 9 9
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37 19
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 0 4 -- 1 5 7 2 0 1
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 2 25 -- 7 37 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 30 33 35 37 4 2 3
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 2 6 -- 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 34 37 39 4 2
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 31 31
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 2 25 -- 7 37 9 1 5 9 10000 3 11 13 17 19 21 23 25 27 29 9 5 33 35 20 37 39 4 2 9 9 23 27
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 0 0 -- 0 2 3 6 8 10 31 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37 33
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 2 21 -- 7 9 1 5 3 4 13 17 19 21 23 25 27 29 9 31 33 35 36 39 4 2 21
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 34 37 39 4 2 1
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 2 0 -- 2 22 8 25 10
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 0 0 -- 0 2 4 6 8 10 3 17 9 11 13 20 15 17 19 21 23 25 18 27 29 31 9 35 39 34 39 17
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 -- 1 37 7 9 1
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 2 0 -- 2 4 1 6 8 10 8 1
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 2 5 -- 1 34 1 1 1 2 2 27 2 2 2
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 0 0 -- 0 2 4 6 8 10 1 5 6 9 9 6 9
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 2 9 -- 10 9 8 7 7 6 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 0 0 -- 0 7 2 4 6 8 10 8
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 2 26 -- 7 37 9 1 5 9 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 2 20 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 37 39 4 2 4
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 11 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 2 22 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 37 39 4 2 9 3
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3 25
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 2 0 -- 2 6 2 39 2 8
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 0 0 -- 0 17 2 3 6 8 1 3 13 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 2 0 -- 2 2 4 6 8 10 8 3 10
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 2 21 -- 7 9 1 5 10000 3 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9 35
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 2 0 -- 2 6 3 15 10
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 0 0 -- 0 1 5 1 7 1 1
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 0 0 -- 0 2 4 6 8 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 39 39 31 3 33
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 0 0 -- 0 3 38
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 23 25 27 31 9 34 39 34 39
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 2 10 -- 10 9 8 7 6 7 6 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 0 4 -- 1 5 7 2 0 1 1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 300 2 7 -- 31 1 1 1 1 1 1 2 2 2 1 2 1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 301 -- 1 3 5 31 7 9
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 2 21 -- 7 9 1 5 10000 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9 17
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 0 0 -- 0 27 2 38 6 10 1 5 6 9 9 6 9
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -- 1 3 5 7 5 9
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 0 0 -- 0 7 2 10 3 4 6 8 10
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 0 0 -- 0 17 2 3 6 9 8 1 3 13 7 9 11 13 15 17 19 21 23 25 27 29 36 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 0 0 -- 0 3 8 9 7 7
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 2 23 -- 7 9 1 5 3 4 13 15 17 19 21 23 25 27 29 9 31 33 35 8 37 39 4 2
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39 21
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 0 0 -- 0 2 6 8 10 1 3 5 36 5 9 9
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 2 0 -- 2 4 7 6 8 15 3
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 0 0 -- 0 1 2 5 3 7 9 10 7 10
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 0 11 -- 7 9 1 5 10000 3 13 15 20 20 21 0 25 27 29 9 35 37 39 4 2 9 1
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 0 1 -- 4 0 7 3 2 3 6 8 10 2
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 2 0 -- 2 6 8 2 39 2 5 2
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 0 0 -- 0 2 4 6 8 2 3 2 8
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 0 0 -- 0 2 4 6 8 2 3 2 2 6
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 2 5 -- 1 1 1 1 1 2 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 0 0 -- 0 17 2 3 6 8 10 38 1 3 13 7 9 11 38 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 2 26 -- 7 35 37 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 39 4 2
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 39 4 2 7
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 0 0 -- 0 3 9 9 7 7
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 2 21 -- 7 1 5 3 11 13 15 17 19 21 23 25 27 29 31 3 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 2 22 -- 7 9 1 5 3 11 13 15 17 19 38 21 23 25 27 29 9 30 33 35 37 4 2
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 2 5 -- 1 1 1 1 1 2 17 2 2 2 2
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 -- 1 3 5 7 9 1 7
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 2 24 -- 7 35 9 1 5 9 10001 3 11 13 15 17 19 21 23 27 29 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 2 8 -- 10 9 27 8 7 6 5 3 2 10001
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 2 18 -- 7 9 1 5 11 13 15 17 19 21 23 27 29 31 31 37 39 4 2 31 31 4
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 2 21 -- 7 9 1 5 3 11 13 15 17 30 19 21 24 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 2 1 -- 9 2 6 8 10
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 0 0 -- 0 34 2 4 6 8 10 1 5 6 9 9 6 9
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 0 0 -- 0 1 2 23 5 7 9 12 9
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 2 8 -- 10 8 7 6 5 4 3 7 2 1
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -- 17 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -- 1 3 5 7 5
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 4 20 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 31 31 34 37 39 4 35 1
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 2 24 -- 7 9 1 5 3 4 36 13 15 17 19 21 23 25 27 29 9 31 33 35 8 37 39 4 2
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 0 0 -- 0 9 2 4 6 8 2
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 2 23 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 31 33 35 37 39 4 2 9 3 5 10
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 2 22 -- 7 25 1 5 3 4 13 15 17 19 21 23 25 27 29 1 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 22 23 25 27 29 31 33 9 35 39 39
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -- 3 3
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 2 21 -- 7 9 1 5 10000 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9 17 17
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 4 20 -- 7 9 1 5 3 11 13 15 17 39 19 21 24 27 29 32 31 35 37 39 4 1
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 2 24 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 31 33 35 37 33 39 4 2 9 3 5 17
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 2 23 -- 7 9 1 5 10000 3 11 13 15 17 30 19 21 23 25 27 29 9 31 33 37 39 4 2 9 3
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 2 0 -- 2 22 8 25 10 25
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 2 21 -- 7 9 23 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 39 4 2 7 21
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 351 0 1 -- 1 0 20 3 20
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 2 20 -- 7 9 19 1 5 3 11 13 15 17 19 21 23 25 27 29 31 37 39 4 2 4
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 18 23 25 27 29 31 33 9 35 39 39 25
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 4 20 -- 7 9 1 5 3 11 13 15 17 39 19 21 24 27 29 32 31 35 37 39 4 1 21
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 2 0 -- 2 4 5 10 2 2 2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 2 24 -- 7 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 9
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 0 0 -- 0 7 2 3 4 6 1 8 10
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 0 0 -- 0 2 4 6 8 2 3 29 2
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 0 0 -- 0 2 4 6 8 19 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 2 25 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 13 31 33 40 35 37 39 4 2 9 3 5
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 8 2 -- 10001 22 8 25 10
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 2 8 -- 10 9 8 7 24 5 4 3 2 1 7 4
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 0 5 -- 1 2 5 7 2 0 1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 6 2 -- 1 3 6 5 7 9 7
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 0 0 -- 0 2 4 0 6 8 10 1 3 5 33 7 9
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 0 0 -- 0 2 4 5 6 8 10 1 3 5 5 9 9
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 2 23 -- 7 9 23 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 11 34 39 39 4 2 7 21
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 0 11 -- 7 9 1 5 10000 3 13 15 19 20 21 0 25 27 29 9 31 35 37 39 4 20 2 9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 2 0 -- 2 2 4 10 8 10 1 2
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 2 0 -- 2 2 9 4 6 8 7 10 2
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 0 0 -- 0 2 4 6 8 10 1 3 5 6 9 9 2
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 0 62 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 2 0 -- 2 22 8 25 22 10
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 0 0 -- 0 7 2 4 6 10 4 2
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 2 22 -- 7 9 1 5 3 11 8 13 15 17 19 21 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 2 0 -- 2 4 7 27 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -- 1 3 5 7 3 5 9
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 4 21 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 37 39 4
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 2 0 -- 2 6 15 10 6 6
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 21 23 25 27 32 31 33 9 35 9 39 39
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 2 8 -- 36 8 7 6 5 4 3 7 2 1
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 -- 3 3 3
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 2 0 -- 2 4 6 8 10 1 4 5 7 9
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 9 37 19
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 1 2
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 2 23 -- 7 9 5 10000 3 11 13 15 17 19 21 23 25 27 25 29 9 31 33 35 37 39 4 2 9 3
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 2 8 -- 10 9 8 6 33 4 19 3 2 1 7
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 2 23 -- 7 9 1 5 3 4 13 39 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 2 1 -- 10 2 6 8 2 39 2 2
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 2 6 -- 8 7 6 5 4 3 2 1 6
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 2 21 -- 7 9 1 5 10000 3 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9 35 2
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 2 22 -- 7 9 1 5 10000 3 10 13 15 17 19 23 10 25 25 27 9 31 33 35 37 39 2 9 17
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 9 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 30 33 35 37 4 2 23
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 0 6 -- 5 3 1 5 7 2 0 1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 0 0 -- 0 2 4 6 8 19 15 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 0 0 -- 0 17 2 3 6 8 10 1 3 13 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 19
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 2 0 -- 2 37 4 10 8 10 2 2 37
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 0 0 -- 0 7 2 3 4 8 10 2
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 2 6 -- 8 7 6 5 4 3 2 1 6 2 1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 401 0 0 -- 0 1 5 25 7 1 1
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 0 2 -- 7 9 0 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 2 20 -- 7 9 1 5 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 0 0 -- 0 7 2 3 1 6 8 10 2
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 0 64 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 2 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 24 1 10000 1 10000 0 1 10000
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 2 0 -- 2 22 8 23 25 10 25
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3 21
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3 21 21
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 0 0 -- 0 2 4 5 8 10 1 3 19 5 0 9 9
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 0 0 -- 0 2 4 6 8 10 1 3 10000 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 2 9 -- 10 9 8 7 6 5 4 4 3 2 1 7 4 3
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 4 1 -- 1 4 31 7 9
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -- 17 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 0 0 -- 0 2 4 6 8 10 1 3 5 9 9
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 0 5 -- 1 5 7 23 2 0 1 5 1
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 2 0 -- 2 4 4 8 2 3 2 2
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 0 0 -- 0 7 2 3 4 8 10 2 8
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 2 22 -- 7 9 23 5 4 11 13 15 17 14 19 21 22 31 25 27 29 31 33 34 39 4 2 7 21
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 2 20 -- 7 9 1 5 10000 3 11 13 15 17 19 23 25 25 27 9 33 35 37 39 2 9
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 2 0 -- 2 2 4 8 10 3 2
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 2 25 -- 7 37 9 1 5 9 10000 3 11 13 17 19 21 23 25 27 29 9 5 33 35 20 37 39 4 2 9 9 23 27 19
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 0 0 -- 0 2 4 5 6 8 10 3 5 5 9 9
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 0 13 -- 7 8 9 1 5 10000 3 13 15 17 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 0 1 -- 4 0 7 3 2 3 2 6 8 10 2
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 15 17 19 18 25 27 29 31 33 9 35 39 39 25
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 2 23 -- 7 9 1 5 3 4 36 13 15 17 19 21 23 25 27 29 9 31 35 8 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 2 0 -- 2 6 8 2 6 6
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 2 22 -- 7 1 5 3 11 37 13 15 17 19 21 23 25 27 29 31 3 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 2 20 -- 7 1 5 3 4 13 15 17 19 21 23 27 29 1 31 33 36 37 39 4 2 5
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 2 20 -- 7 9 23 5 3 11 13 15 17 19 21 22 25 27 29 31 33 34 39 4 2 7 21
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 2 3 -- 31 1 1 2 1 1 1 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 2 20 -- 7 9 23 5 3 11 13 15 17 19 21 22 25 27 29 31 34 34 39 4 2 7 21
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 -- 1 7 9 1 1
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 2 0 -- 2 5 8 10
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 0 1 -- 1 0 20 3 20 3
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 2 20 -- 7 9 23 5 3 11 13 15 17 19 21 22 25 27 29 31 34 34 39 4 2 7 21 39
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 0 0 -- 0 2 4 6 8 19 15 10 1 9 5 7 11 13 15 17 39 19 21 23 25 27 29 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 2 23 -- 7 9 1 5 10000 3 10 13 17 19 21 23 25 27 29 9 10 31 33 35 37 39 4 2 9 5
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 4 1 -- 1 4 7 31 1 4
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 -- 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 2 9 -- 10 9 1 8 7 6 5 4 3 2 1 7 4 3
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 2 10 -- 10 9 8 7 30 7 6 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 0 0 -- 0 7 2 4 6 4 8 10 2
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 2 0 -- 2 4 8 32 8
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 0 0 -- 0 1 5 25 7 1 1 1
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 2 25 -- 7 37 9 1 5 9 3 11 13 17 19 21 23 25 27 29 9 34 5 33 35 20 37 39 4 2 9 9 23 27
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 2 25 -- 7 37 9 1 5 9 3 11 13 17 19 21 23 25 27 29 9 34 5 33 35 20 37 39 4 2 9 23 27
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 0 1 -- 31 0 3 8 9 7 7
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 4 5 -- 10 9 8 6 33 4 19 3 1 7
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 2 0 -- 2 6 8 2 6 8
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 451 2 26 -- 7 35 37 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23 15
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 2 1 -- 9 2 4 7 6 9 8 2 3 2
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 0 65 -- 10000 1 10000 1 10000 1 10000 1 23 10000 1 10000 1 21 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 2 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 24 1 10000 1 10000 0 1 10000
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 2 20 -- 7 9 1 5 10000 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 2 9 17 17
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 0 1 -- 4 0 7 3 3 2 3 6 8 10 2
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 2 0 -- 2 2 4 6 15 7 10 2
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 0 65 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 2 21 -- 7 9 23 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 39 4 2 7 21 2 11
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 2 27 -- 7 37 9 1 5 9 9 10000 13 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 0 0 -- 0 2 4 6 8 10 1 3 34 5 6 9 0 9
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 0 66 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10001 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 10000 25 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 37 39 2 29
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 2 7 -- 31 8 1 1 1 1 1 2 2 2
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -- 3 31 3 3
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 2 3 -- 31 1 1 2 1 1 1 2 10001 2 2 1 2
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 2 7 -- 31 8 1 1 1 1 1 2 2 1 2 2
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 2 0 -- 2 22 8 25 8 10 22 10
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 2 0 -- 2 2 4 10 8 10 2 2 2
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 0 0 -- 0 2 6 8 10 1 5 12 5 9 9
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 2 0 -- 2 33 6 1 15 21 2
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 0 0 -- 0 7 2 10 3 4 8 10
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 2 21 -- 7 1 5 3 11 13 15 17 19 19 21 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 2 24 -- 7 9 1 5 3 13 4 36 13 15 17 19 21 23 25 27 29 9 31 35 8 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 2 0 -- 2 8 2
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -- 1 5 7 1 5
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 0 0 -- 0 2 4 6 8 19 15 10 1 9 5 7 11 13 15 17 39 19 21 23 27 29 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 2 0 -- 2 6 6 1 31 21 2
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 2 19 -- 7 9 1 5 3 13 17 19 21 23 25 27 29 9 31 35 38 39 4 2 9
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 -- 1 5 7
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 0 0 -- 0 2 4 6 34 8 10 1 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 37 39 39
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 2 22 -- 7 9 5 10000 3 11 13 14 19 21 23 25 27 25 29 9 31 33 35 37 39 4 2 9 3 14
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 2 23 -- 7 9 1 5 10000 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3 21 37
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 2 24 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 39 10000 35 37 39 4 2 31
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 2 0 -- 2 6 2 39 2 8 2
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 2 20 -- 7 9 19 1 5 3 11 13 15 17 19 37 23 25 27 29 31 37 39 4 2 4
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 8 2 -- 1 5 8 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 0 0 -- 0 7 2 10 3 4 6 10001 31 8 10
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 34 0 -- 34 1 11 5 7 9 1
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 2 26 -- 7 37 9 1 5 9 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23 2
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 22 0 -- 22 38 5 7 9 1
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -- 1 11 5 9 9 1
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 0 6 -- 1 1 5 7 23 2 0 1 5 1
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 2 27 -- 7 35 37 9 1 5 9 10000 3 11 13 40 13 15 17 19 21 23 25 27 29 9 5 35 37 39 4 2 9 9 23 15 23
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 0 0 -- 0 7 2 4 29 8 10 21 8 8
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 0 0 -- 0 2 4 6 8 19 15 10 1 9 5 7 11 11 15 17 39 19 21 23 25 27 29 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 23 25 27 31 9 34 35 34 39
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 0 0 -- 0 2 4 6 8 10 1 3 34 5 9 0 9
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 0 0 -- 0 17 2 3 6 8 1 3 13 7 9 11 1 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 2 22 -- 7 9 1 5 10000 3 11 13 15 17 19 21 25 27 29 9 31 33 35 37 39 4 2 9 3 21
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 0 0 -- 0 2 4 25 6 8 10 3 5 7 9 24 11 13 15 17 19 21 23 25 27 29 31 33 35 39 39 31 10
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 501 0 0 -- 0 7 2 4 6 10 2
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -- 1 7 9 7 1
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 4 2 -- 1 3 4 7 9 5 3
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 2 1 -- 13 2 6 8 3 2 39 2 2
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 2 23 -- 7 9 1 5 10000 3 10 13 34 15 17 19 23 25 10 25 27 9 31 33 35 37 39 2 9 10
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 2 22 -- 7 9 1 5 3 11 13 15 6 17 19 21 23 25 27 29 31 31 34 37 39 4 2 1
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 2 0 -- 2 37 4 10 8 10 2 2 37 10
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 2 0 -- 2 4 6 7 22 2 4
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 0 3 -- 1 5 7 0 1
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 0 0 -- 0 17 2 3 6 8 1 3 13 7 9 11 13 15 17 19 21 23 25 27 5 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 2 2 -- 17 3 2 3 3 3 3 5
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 2 8 -- 10 9 8 7 6 5 4 3 2 1 7 4 6
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 2 26 -- 7 37 9 1 5 9 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23 7
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 2 8 -- 36 8 7 6 5 4 31 7 2 1
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 0 1 -- 4 0 21 7 3 2 3 2 6 32 6 8 1 10 2
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 2 5 -- 1 1 1 1 1 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 0 0 -- 0 2 4 6 8 19 15 10 1 9 16 3 7 11 15 17 39 19 21 23 25 27 29 33 35 37 39 9 37 19 19
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 0 0 -- 0 2 4 6 8 10 1 5 6 10 9 6
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 -- 17 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 2 24 -- 7 9 1 5 3 4 36 13 15 17 19 21 23 25 27 29 9 31 35 8 5 37 39 4 2 29 36
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 2 0 -- 2 6 8 6
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 0 0 -- 0 7 2 10 3 4 6 10001 31 8 10 4
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 2 21 -- 7 9 1 5 10000 3 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9 35 2 35
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 0 0 -- 0 4 25 6 8 10 3 5 7 9 24 11 13 15 17 19 21 23 25 27 29 31 33 35 39 31 10
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 2 24 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 10 12 31 33 35 37 39 4 2 9 3 5
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 0 0 -- 0 3 3 3
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 2 26 -- 7 9 1 5 10000 3 11 13 17 19 21 23 25 27 29 9 7 10 13 31 33 40 35 37 39 4 2 2 9 3 5
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 6 6 -- 1 30 19 3 8 7 6 9
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 9 35 27 39 39
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 31 33 35 37 39 4 2 1 2 39 31
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 2 8 -- 10 9 9 8 8 5 4 3 2 1 8
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 2 0 -- 2 33 6 1 15 21 2 2
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 0 12 -- 7 9 1 5 10000 4 3 13 15 19 20 21 0 25 27 29 9 31 35 9 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 6 2 -- 1 5 6 9 1 7
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 2 23 -- 7 9 1 5 10000 3 10001 11 13 15 17 19 21 23 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 4 5 -- 10 9 8 6 33 4 19 1 7
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 2 25 -- 7 37 9 1 5 9 10000 3 11 13 15 17 19 21 23 25 27 29 9 5 33 35 37 39 4 2 9 9 23 10000
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 8 1 -- 22 8 25 10
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 2 1 -- 7 2 4 6 38 14
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 0 0 -- 0 3 2 4 6 8 10 3 17 9 11 13 20 15 17 19 21 23 25 18 27 29 31 9 35 39 34 39 17
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 0 4 -- 1 4 7 31 0 4
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 0 11 -- 7 9 1 5 10000 3 13 15 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9 10000
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 2 20 -- 7 9 23 5 3 11 13 15 17 19 22 31 25 27 29 31 33 34 39 4 2 7 21 3
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 2 22 -- 7 9 1 5 3 10001 13 14 15 17 19 21 23 11 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 2 0 -- 2 5 33 6 1 15 21 2 2 2
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 0 11 -- 7 9 1 5 10000 3 13 15 19 20 21 0 25 27 29 21 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 2 20 -- 7 9 1 5 10000 3 10 13 15 17 19 23 25 25 27 9 31 33 35 37 2 9 17
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 2 20 -- 7 9 23 5 3 11 13 15 17 19 21 22 25 27 29 31 33 34 39 4 2 7 21 25
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 2 20 -- 7 9 1 5 10000 3 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 0 0 -- 0 17 2 3 6 8 1 1 3 13 7 9 11 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 551 2 0 -- 2 6 2 39 2 2 2
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 2 4 -- 10 10000 6 8 2 39 2 2
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 2 0 -- 2 3 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 0 65 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10001 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 10000 25 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 0 1 -- 31 0 30 3 8 9 7 7 37
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 2 20 -- 7 9 1 5 3 11 13 15 17 19 21 25 27 29 31 31 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 2 0 -- 2 4 2 7 6 8 2 3 2
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 2 22 -- 7 9 1 5 3 11 13 15 17 19 21 23 25 27 29 9 30 33 35 37 4 4 2
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 4 4 -- 10 9 8 33 4 19 1 7
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 0 0 -- 0 2 6 8 10 1 5 6 10 9 6
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 4 2 -- 7 3 4 6 8
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 2 9 -- 10 9 8 7 6 11 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 2 1 -- 7 2 3 4 10 2
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 0 0 -- 0 2 4 6 8 19 15 10 1 9 16 3 16 7 11 15 17 39 19 21 23 25 27 29 33 35 37 39 9 37 19 19
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 0 0 -- 0 7 2 3 4 8 10 2 2
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 4 19 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 27 29 31 33 34 39 4
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 2 24 -- 7 9 1 5 3 4 36 13 15 17 19 16 21 25 27 29 9 31 33 35 8 37 39 4 2
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 2 22 -- 7 9 1 25 3 19 11 12 15 17 19 21 23 25 27 29 31 31 35 37 39 4 2 29
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 2 21 -- 7 9 1 5 3 11 13 15 17 19 23 25 27 29 9 31 33 37 37 39 4 2 1
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 2 0 -- 2 15 10
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -- 1 5 7 1 1 5
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 4 6 -- 10 9 8 6 32 33 4 19 1 7
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 2 0 -- 2 6 6 1 31 5 2
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 2 1 -- 8 2 8
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 2 0 -- 2 4 5 1 8 10 2 2
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 8 3 -- 1 7 1 8 1 1
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 2 22 -- 7 9 1 5 3 11 10 15 17 19 21 22 31 25 27 29 31 33 34 37 39 4 2 17
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 0 1 -- 37 0 20 3 20
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 2 0 -- 2 4 8 7 8 10
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 0 3 -- 1 21 7 0 1 0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 2 18 -- 7 9 1 5 11 13 15 17 19 21 23 26 29 31 31 37 39 4 2 31 31 4
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 2 0 -- 2 22 8 25 22 10 2
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 -- 1 3 5 31 7 9 1
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 0 0 -- 0 2 4 6 8 10 3 40 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 39 39 31
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 2 22 -- 7 9 1 5 10000 3 11 13 15 17 21 23 25 27 29 9 31 33 35 37 39 4 2 9 3 21 1 2
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 2 0 -- 2 27 22 9 25 8 10 22 10
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 2 0 -- 2 6 2 39 2 8 2 2
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 0 1 -- 10001 0 2 4 6 8 19 15 10 1 9 5 7 11 13 15 17 39 19 21 23 27 29 33 35 37 39 9 37 19 19 19
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 2 9 -- 10 29 8 7 6 11 5 4 3 2 1 7 4 7
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 2 9 -- 10 9 8 7 6 11 5 4 3 2 1 7 4 7 7
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 2 10 -- 10 9 8 7 6 5 3 4 4 3 2 1 7 4 3
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 2 2 -- 17 3 2 3 3 3 5
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 2 9 -- 10 9 8 7 4 11 5 4 3 2 7 1 7 4 7 7
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0 13 -- 7 8 9 1 5 10000 3 13 15 16 19 20 21 0 25 27 29 9 31 35 37 39 4 2 9
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 4 1 -- 1 4 7 9 1 4 4
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 2 0 -- 2 4 7 6 8 2 3 7
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 2 25 -- 7 37 9 1 5 9 9 10000 3 11 13 15 17 19 21 23 25 27 9 5 33 35 37 39 4 2 9 9 23
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 2 0 -- 2 4 5 8 17 2 2
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 2 20 -- 7 1 5 3 6 13 15 30 19 21 23 25 27 29 31 31 35 37 39 24 2 13 5
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 2 4 -- 9 8 7 6 2 5 4 3 2 35
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 601 2 21 -- 7 9 1 5 10000 3 11 13 15 17 19 23 25 25 27 9 31 33 35 37 39 2 9 35
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 2 8 -- 10 9 8 7 6 5 4 3 2 7 4 6
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -- 1 5 7 1 1 5 1
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 2 20 -- 7 9 23 5 5 11 13 15 17 19 21 22 25 27 29 31 34 34 39 4 2 7 21 39
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 10000 0 -- 10000 1 1 7 1 1
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 2 21 -- 7 9 1 5 3 11 13 15 17 19 21 22 31 25 27 29 31 33 34 39 4 2 7 3
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 2 22 -- 7 9 1 5 3 11 10 15 17 19 21 22 31 25 27 29 31 33 34 37 39 4 2 17 2
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 0 0 -- 0 2 3 6 11 2 3 29 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 0 0 -- 0 7 2 3 4 8 10 2 8 0
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 2 4 -- 9 8 7 6 2 5 4 3 2 35 4
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 0 0 -- 0 2 4 6 8 10 3 5 9 11 13 20 15 17 19 21 23 25 27 31 9 34 35 34 39 0
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 2 0 -- 2 4 6 8 10 1 4 5 7 9 4
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 0 0 -- 0 2 6 8 10 1 3 5 6 9 9
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 0 64 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 21 10000 27 1 10000 1 10001 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 10000 25 10000 1 10000 1 10000 10000 1 10000 1 10000 1 10000 1 10000 0 1 10000 10000
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 0 0 -- 0 17 2 3 6 8 10 38 22 1 4 13 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 2 0 -- 2
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -- 3
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -- 1
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 0 0 -- 0 0 0
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 -- 1 1 1
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 2 0 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 0 0 -- 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 0 10 -- 10 9 8 7 6 5 4 3 2 1 0
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -- 3 3 3 29 3
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 2 0 -- 2 6 4 6 8 10
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 -- 3 3 3 3 29
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 0 0 -- 0 8 4 6 8 10 1 5 7 9 0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 6 0 -- 6 3 5 7 9 5 7
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 2 9 -- 9 10 9 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 2 1 -- 1 2 6 3 5 7 9 5
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -- 1 39 3 5 7 9
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 2 5 -- 7 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -- 3 29 3 3 3 29 29
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 2 33 35 37 39 21
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -- 39 3 5 7 9
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 -- 39 3 5 9
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 0 0 -- 0 2 11 4 6 8 10 1 3 5 7 9
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 2 4 -- 7 9 1 5 2 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 4 2
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 4 1 -- 3 4 3 3 3
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 28 4 -- 29 3 3 29 28
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 0 0 -- 0 2 4 6 8 10 1 37 3 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 2 5 -- 1 1 1 1 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 0 0 -- 0 2 4 6 8 10 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 3 39
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 28 3 -- 29 3 29 28
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 0 0 -- 0 8 4 6 8 10 1 5 7 9 0 0
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 28 4 -- 17 3 3 29 28
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 0 0 -- 0 1 2 5 7 4 10
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 651 2 0 -- 2 4 8 10
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 0 0 -- 0 2 5 7 9 10
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 0 0 -- 0 2 4 6 8 10 1 37 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 0 0 -- 0 1 2 5 39 4 10
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 2 5 -- 1 1 1 1 1 2 2 2
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 4 1 -- 3 4 3 3
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 2 1 -- 39 2 5 9
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 39 0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 0 0 -- 0 1 2 5 7 9 27 10 2
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 -- 3 29 3 3 3 29
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 0 0 -- 0 2 4 6 8 10 1 37 3 5 7 9 11 13 10 17 19 21 23 25 8 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 21
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 0 0 -- 0 8 4 6 8 10 1 5 7 0
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 2 0 -- 2 1 3 5 7 6
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 38 3 -- 1 39 3 38 5 7 9
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 0 0 -- 0 8 4 8 6 8 10 1 5 7 9 0
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 2 1 -- 39 2 9
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 0 0 -- 0 2 4 37 8 10 1 37 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 28 4 -- 17 3 3 29 28 3
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -- 3 3 3 29 3 3
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 6 1 -- 5 6 5 7 9 5 7
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 0 8 -- 1 1 1 1 1 2 2 2 0 2 2
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -- 39 3 5 7 9 7
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 0 1 -- 6 0 1 5 39 4 10
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 6 1 -- 1 6 8 10
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 4 1 -- 3 4 5 3 3
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -- 1 39 11 5 7 9 9
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 10 1 -- 5 10 5 7 9 31 5 7 7
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 0 0 -- 0 2 4 6 8 10 1 5 7 9 11 13 15 11 17 19 21 23 25 27 29 2 33 35 37 21 1
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 0 0 -- 0 1 1 2 5 7 9 27 10 2 5
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 0 0 -- 0 1 0 5 7 4 7 10
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 0 0 -- 0 2 4 6 8 10 1 37 3 5 7 9 11 13 10 17 19 21 23 27 29 31 33 35 2 37 39 4
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 2 33 35 22 37 38 21
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 33
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 6 1 -- 1 6 25 10000
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 2 3 -- 1 32 1 2 5 7 9 27 10 2 5
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 0 0 -- 0 2 4 7 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -- 3 29 3 3 3 29 29 9
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 2 35 37 39 21
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 0 1 -- 1 0 3 5 7 9
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 2 8 -- 10 9 8 7 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 2 2 -- 10 22 2 4 8
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 2 0 -- 2 9 7 4 6 8 10
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 2 3 -- 1 32 1 2 5 7 9 27 5
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 11 25 27 29 31 33 35 37 39 2
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 2 0 -- 2 1 3 5 7 2 6
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 28 2 -- 29 3 28
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 0 0 -- 0 1 2 7 10
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 0 0 -- 0 2 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 21 23
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 4 3 -- 31 3 28 4 28 3
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 701 28 3 -- 30 3 29 28 30
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 2 1 -- 1 2 6 5 7 5
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 2 3 -- 1 32 1 2 6 5 7 27 10 2 5
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 2 5 -- 33 1 1 1 1 2 2 2
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 1
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 2 6 -- 22 31 3 28 4 28 2
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 0 0 -- 0 2 4 6 8 10 1 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 37 21 1
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 0 0 -- 0 1 2 5 39 4 10 10
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 0 0 -- 0 2 4 7 8 10 1 3 5 7 9 7 11 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 0 0 -- 0 2 4 6 8 10 1 3 5 7 10000 11 13 11 17 19 21 23 25 27 29 2 33 35 22 37 38 21
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 28 0 -- 28 3 28 3 28
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 -- 5 29 3 3 3 29 29
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 11 25 27 29 31 28 33 35 37 39 2
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -- 1 3 5 7 9 5 7
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 0 0 -- 0 2 4 6 21 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 0 0 -- 0 1 2 5 7 9 27 10 2 1
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 2 5 -- 33 13 1 1 1 2 2 2
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 6 1 -- 1 6 25 10000 25
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 0 0 -- 0 8 4 6 8 10 1 5 0 6
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 0 0 -- 0 9 2 6 7 9 10
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 0 0 -- 0 1 2 39 4 10 10
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 4 27 29 31 32 35 37 39
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 2 4 -- 1 1 1 1 2 2 2
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 0 0 -- 0 2 4 6 21 8 10 1 3 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 19 21 23 25 29 2 35 37 39 21
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 37 21 21
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 0 0 -- 0 2 4 6 21 8 8 10 1 3 5 7 9 11 13 15 11 17 19 5 21 23 25 27 29 31 33 35 37 39 23
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 22 37 21 21 21
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 28 5 -- 3 29 3 3 3 28 29 29 3
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 28 2 -- 29 3 28 29
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 10 0 -- 10 39 5 9
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 0 0 -- 0 1 2 29 7 4 10
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 37
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 10 1 -- 5 10 7 9 5 7 7
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 2 5 -- 1 1 1 1 1 2 2
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 0 0 -- 0 2 4 6 8 1 3 5 7 9 11 13 15 17 19 21 23 11 25 27 29 31 33 35 37 39 2
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 2 3 -- 1 32 1 2 6 38 5 7 27 10 2 5 27
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 0 0 -- 0 1 2 39 4 10
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 0 0 -- 0 2 4 6 8 10 1 37 5 25 7 9 11 13 10 17 19 21 23 25 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 19 21 23 25 27 29 2 35 37 39 21 39
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 0 1 -- 1 0 3 4 5 7 9
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 2 0 -- 2 3 5 7 2 37 6
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 0 0 -- 0 2 4 6 21 8 10 1 3 5 7 9 11 32 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 10 0 -- 10 5 9
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 6 4 -- 28 8 28 3 6 3
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 2 6 -- 1 1 1 1 1 10000 2 2
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 2 7 -- 3 31 3 4 28 4 28 2
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 4 0 -- 4 3 3
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 0 0 -- 0 2 4 7 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 29 25 27 29 31 33 13 35 37 39
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 0 0 -- 0 2 4 6 21 7 10 1 3 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 751 2 4 -- 1 1 1 1 2 2
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 10000 3 -- 1 25 13 10000 25
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 37 21 21 37
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 2 0 -- 2 6 5 7 5
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 4 4 -- 1 39 3 5 4 7 38 9 3
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 0 0 -- 0 2 4 6 8 10 7 1 3 5 7 10000 11 13 11 17 19 21 23 27 29 2 33 35 22 37 38 21
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 28 5 -- 17 3 32 3 29 28
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 -- 29 3 3 29
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 0 5 -- 2 6 4 6 8 0
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -- 3 5 3 3
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 0 3 -- 1 1 1 0 2 2
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 2 10 -- 9 10 39 9 8 7 6 5 4 3 2 1 5
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 2 0 -- 2 1 3 5 8 7 6
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 28 2 -- 29 3 28 29 29
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 28 3 -- 29 3 29 28 28
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 0 0 -- 0 2 4 6 1 10 1 3 5 7 9
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 0 0 -- 0 2 6 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 0 0 -- 0 2 4 6 8 10 1 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 37 21 1 35
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 0 0 -- 0 2 4 3 6 8 10 3 5 7 9 11 29 15 17 19 21 23 25 27 29 31 33 35 37 3 39
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 0 0 -- 0 4 6 21 8 8 10 1 3 5 7 9 11 13 15 11 17 19 5 21 23 25 27 28 31 33 35 37 39 23 15
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 26 2 -- 1 25 26 17 25 17
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 0 0 -- 0 2 4 3 6 8 10 3 5 7 9 11 29 15 18 19 21 23 27 29 31 33 35 37 15 3 39
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 0 0 -- 0 1 2 19 5 7 9 10
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 37 21 21 18 37
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 0 0 -- 0 9 2 6 7 18 9 10
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -- 3 29 3 3 29 29
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 10000 2 -- 1 25 10000 25
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 0 0 -- 0 2 4 6 8 10 1 37 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39 19
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0 0 -- 0 2 4 6 8 10 1 37 3 5 7 9 11 13 10 19 21 23 25 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 0 0 -- 0 2 5 7 9 39 10
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 1 13
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 2 0 -- 2 9 7 4 6 6 8 10 6 6
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 6 0 -- 6 8 10
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 0 0 -- 0 6 8 10
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 0 0 -- 0 2 4 7 8 10 1 3 5 7 9 7 11 11 13 15 19 21 23 25 27 29 31 35 37 39
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 2 4 -- 29 3 29 1 2 28
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 0 4 -- 2 6 4 8 0
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 0 0 -- 0 2 4 6 21 7 1 3 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 4 27 29 31 32 35 37 39 5
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -- 3 29 3 3 29
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 0 0 -- 0 2 4 6 21 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 26 29 31 33 35 37 9
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 0 0 -- 0 2 4 6 21 7 1 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 2 0 -- 2 7 4 6 8 10
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 0 3 -- 33 1 1 0 1 2 2 2
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 2 9 -- 9 10 9 8 7 6 5 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 -- 3 29 3 3 29 3 3
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 2 1 -- 1 2 6 5 7 9 5
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 2 4 -- 7 9 1 5 2 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 39 2
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 0 0 -- 0 2 4 7 8 10 1 3 5 7 9 7 11 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 801 2 0 -- 2 1 3 3 5 8 7 6 6
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 6 3 -- 28 28 3 6 3
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -- 3 29 3 3 29 29 9
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -- 39 3 5 9 5
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 6 0 -- 6 1 3 5 7 9 5
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 0 3 -- 33 1 1 0 11 1 2 2 2
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -- 3 29 3 3 29 29 29
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 0 1 -- 30 0 9 2 6 7 9 10 9
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -- 3 29 3 29 29 9
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 2 0 -- 2 1 3 5 8 7 6 3
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 0 0 -- 0 6 8 9
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 2 0 -- 2 7 4 6 8 19 10
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 0 0 -- 0 1 2 5 7 9
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 2 1 -- 1 2 6 6 7 5 6
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 28 5 -- 17 3 32 3 13 28 32
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 0 37 -- 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 1 10000 0
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -- 29 3 29
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 2 5 -- 1 1 1 1 1 2 1 2 2
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 0 0 -- 0 8 4 8 6 8 10 1 7 5 7 9 0 7
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 38 0 -- 38 35 1 31 25 10000
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 10 3 -- 1 25 13 10 25
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 -- 29 3 29 1
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 2 6 -- 1 1 1 1 28 1 2 2
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 2 1 -- 29 2 3 29
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 0 0 -- 0 1 1 2 5 7 9 27 10 2
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 0 8 -- 1 1 1 1 1 2 2 2 0 2 2 2
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 8 1 -- 39 8 9
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 0 0 -- 0 2 4 6 8 10 5 3 36 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 33
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 2 0 -- 2 4 8 10 4 4
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 23 15 11 17 19 21 23 25 27 29 2 33 35 22 37 38 21
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 6 4 -- 28 28 3 3 6 3
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 -- 3 3 3 3 29 29
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 0 1 -- 11 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 25 27 29 2 33 35 22 37 21 36 18 37 1
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 0 0 -- 0 2 4 6 8 10 1 16 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 37 21 21
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 0 0 -- 0 2 4 6 8 10 1 3 5 7 10000 11 13 11 17 10000 21 23 25 27 29 2 33 1 35 22 37 38 21
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 2 5 -- 1 1 1 28 1 2 2
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 0 1 -- 30 0 8 2 10 6 7 9 10 9 6
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 0 0 -- 0 6 8
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 4 2 -- 9 7 4 6 16 10
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 0 0 -- 0 6 8 9 9 9
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 2 0 -- 2 8 10 4
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 0 0 -- 0 2 4 6 8 1 3 5 7 9 11 13 29 11 17 19 21 23 25 27 29 31 32 35 37 39 21
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 0 0 -- 0 33 2 6 7 9 10
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 2 0 -- 2 3 29 3 3 3 28 29 29 3 3
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 2 1 -- 1 2 7 10 2
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 0 0 -- 0 33 1 1 11 1 2 2 2 11
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 8 4 -- 1 3 5 7 8
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 2 3 -- 3 5 3 2 3 5
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 2 0 -- 2 4 6 8 10 1 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 37 21 1
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 0 0 -- 0 2 4 6 8 10 1 3 5 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 39 0
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 851 2 6 -- 7 1 1 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 2 19 21 23 11 25 27 29 31 33 35 37 39 2
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 2 5 -- 22 31 3 28 28 2
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 1 31
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 0 2 -- 3 31 0 4 28 4 28
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 2 5 -- 33 13 1 1 1 2 27 2 2
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 0 2 -- 38 35 0 31 25 10000
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 28 2 -- 3 29 28
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 36 1 -- 38 36 1 31 25 10000
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 -- 39 9
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 0 0 -- 0 1 2 19 7 10 0
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 0 0 -- 0 2 5 7 9 27 10 2 1
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 0 0 -- 0 6 5 8 9
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 6 3 -- 28 28 3 6 5 3
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 0 0 -- 0 1 5 39 4 10 10
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 2 0 -- 2 1 3 5 7 2 6 2
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 0 0 -- 0 2 4 6 8 10 1 37 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 15 19
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 22 0 -- 22 3 29
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -- 3 3 29 3 3 29 29 29
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 6 0 -- 6 8 10 8
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 0 0 -- 0 2 4 6 21 7 1 3 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21 35
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -- 1 3 5 3 7 9 5
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 28 1 -- 29 28
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 0 0 -- 0 2 4 6 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 37
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 0 0 -- 0 2 4 37 8 10 1 37 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39 31
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 0 0 -- 0 10 1 5 39 4 10 10
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 0 0 -- 0 29 1 2 5 39 4 10
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 28 2 -- 23 3 28
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 6 1 -- 1 6 25 35 10000 25
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 16 6 -- 17 3 3 29 27 28 16 3
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 2 0 -- 2 9 7 5 6 8 10
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 0 0 -- 0 2 4 6 8 10 5 3 36 5 7 9 11 13 15 17 19 21 23 25 27 29 29 31 33 35 37 39 33
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 2 6 -- 1 1 1 1 1 1 2 1 2
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 6 5 -- 3 28 28 3 3 6
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 0 0 -- 0 33 1 1 11 1 2 2 2 0 11
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 0 3 -- 1 38 1 0 2 2
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 10 3 -- 1 25 14 10 25
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 2 19 21 23 11 25 27 29 31 33 35 37 39 2 3
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 2 4 -- 1 1 1 1 2 28 2
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 2 0 -- 2 3 8 3 4
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 2 9 -- 10 9 8 16 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 0 0 -- 0 2 3 6 8 10 1 5 7 9 11 13 15 11 17 21 37 23 25 27 29 2 33 35 37 21 1
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 6 3 -- 1 29 30 6 5 7 9 5
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 -- 3 3 3 29 29 29
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 0 0 -- 0 2 19 4 10 0
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 4 3 -- 3 3 3 4 3 29
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -- 39 39 9
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 21
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 6 3 -- 28 25 28 6 3 3
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 0 0 -- 0 2 4 6 20 8 10 1 3 5 7 9 11 13 17 19 21 23 11 25 27 29 31 28 33 35 37 39 2
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 901 0 3 -- 33 1 1 0 11 1 2 2
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 8 0 -- 8 9
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 23 25 27 29 2 33 35 22 37 21 21 8
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 0 0 -- 0 23 1 1 11 1 2 2 2 0 11
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 0 0 -- 0 2 4 37 19 8 10 1 37 5 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39 31
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 2 0 -- 2 10 9
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 4 1 -- 17 4 32 3 13 32
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 6 5 -- 3 28 28 3 3 6 6
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 0 1 -- 11 0 14 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 25 27 29 2 33 35 22 37 21 36 18 37 1
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 0 0 -- 0 2 4 6 21 7 1 3 5 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 0 3 -- 29 3 29 0 1 2 28
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 2 1 -- 1 2 6 3 5 7 6 5
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 18 4 -- 1 39 3 5 18 7 9
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 2 9 -- 10 9 8 7 1 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 0 0 -- 0 25 2 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 21 23
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 2 0 -- 2 1 3 6 7 2 6
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 2 0 -- 2 4 38 6 8 10
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -- 3 29 3 3 29 9 9
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 0 0 -- 0 2 38 4 6 21 7 1 3 5 7 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21 11 4
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 2 0 -- 2 3 8 7 6 3
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 0 0 -- 0 2 5 7 9 10 7
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 2 1 -- 39 2 2 5 9
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 -- 39 9 39
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 2 4 -- 1 1 1 1 2 1 31 2
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 28 0 -- 28 3 28 15 3
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 0 0 -- 0 2 4 6 20 8 10 1 3 5 7 9 11 13 17 19 21 23 11 25 27 29 31 28 33 35 37 39
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 2 10 -- 10 10 9 8 7 1 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 0 0 -- 0 1 2 39 10 10
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 0 0 -- 0 6 31 5 8 9
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 4 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 0 0 -- 0 2 4 6 21 7 1 3 5 9 4 11 13 15 11 17 19 21 23 25 27 29 31 35 37 39 29 21 5
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 -- 1 3 3 5 7 9
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 2 19 21 23 11 25 29 31 33 35 37 39 2 3
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 4 1 -- 3 4 3 3 3 3
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 0 0 -- 0 2 4 6 8 10 37 3 5 7 9 11 13 10 17 19 21 23 25 8 27 29 31 33 35 2 37 39 3
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 -- 3 29 3 3 29 3 29 3
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 2 4 -- 1 1 1 1 2 3 2
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 0 0 -- 0 2 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 32 35 37 39 21 9
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 2 1 -- 6 2 1 3 5 7 2 6
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 6 0 -- 6 5 9 8
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 2 1 -- 3 2 4 3 3 3 3
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 8 1 -- 7 8 10
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 0 8 -- 38 1 1 1 1 2 2 2 0 2 2
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 2 7 -- 1 1 1 16 1 1 10000 2 2
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 2 5 -- 1 3 1 32 1 2 6 5 7 27 2 5
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 4 1 -- 1 4 39 3 5 7 9 7
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 10 11 17 19 21 23 25 27 29 2 35 37 39 21
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 2 8 -- 10 9 8 16 6 5 4 3 2 1 7
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 2 4 -- 1 1 1 1 2 3 2 2
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 -- 1 3 5 7 7 9 5 7
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 951 2 7 -- 1 1 1 1 1 28 1 2 2 2
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 0 0 -- 0 5 5 8 9
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 2 4 -- 1 1 1 1 2 3 2 1 1
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 0 0 -- 0 4 4 6 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 2 5 -- 1 3 5 3 7 2 6 2 3
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 4 3 -- 3 3 3 4 3 29 29
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 -- 3 39 3
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 0 3 -- 1 1 1 0 1 28 1 2 2
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 4 1 -- 3 4 23 3 3
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 27
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 2 0 -- 2 8 16 10 4
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 2 6 -- 33 1 1 4 11 1 2 1 2
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 0 0 -- 0 2 4 6 21 7 1 3 5 7 9 4 11 13 15 11 19 21 23 25 27 29 31 35 37 39 29 21
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 0 2 -- 1 6 0 25 10000 25
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 0 0 -- 0 2 6 21 8 10 1 3 5 7 9 11 13 15 11 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 2 0 -- 2 6 6 7 5 7 7
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 0 0 -- 0 2 4 7 10 1 3 5 7 9 7 23 11 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 3
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 0 1 -- 11 0 2 4 6 8 10 1 3 5 7 9 11 13 15 11 17 21 25 27 29 2 33 35 22 12 37 21 36 18 37 1 8
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 0 0 -- 0 8 4 8 6 8 10 1 5 9 0 8 8
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 4 7 -- 9 10 9 8 7 6 5 4 3 1 17 1 5
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 6 5 -- 3 28 28 3 3 6 3
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 0 0 -- 0 1 0 5 7 4 7 10 0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 2 5 -- 33 1 1 1 1 2 2 39 2
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 2 2 -- 5 29 2 3 3 29 29
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 0 0 -- 0 2 5 6 8 10 0 37 3 6 5 7 9 11 13 10 17 19 21 23 25 8 27 29 31 33 35 2 37 39
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 2 2 -- 5 29 2 16 3 3 3 4 29 29
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 2 8 -- 10 9 8 16 6 5 3 3 2 1 7
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 2 4 -- 1 1 1 1 2 3 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 4 1 -- 3 4 23 3 3 3
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 0 0 -- 0 8 4 6 10 1 5 7 9 0 0 0
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 0 0 -- 0 2 4 6 8 10 1 3 5 7 9 11 13 1 15 11 17 19 21 23 25 27 29 2 33 35 22 37 38 21 8
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 2 1 -- 1 2 6 5 7 6
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 8 1 -- 7 8 10 7
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 2 5 -- 33 13 1 1 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 0 0 -- 0 6 5 8 9 0 6
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 2 0 -- 2 3 5 7 2 37 6 3
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 0 8 -- 1 1 1 1 1 2 2 2 0 2 2 0
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 -- 3 37 3 3 29 3 3
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 0 0 -- 0 6 8 9 0
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 0 0 -- 0 2 4 8 10 1 3 5 7 9 7 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 0 0 -- 0 2 19 19 10 0
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 2 1 -- 1 2 5 3 7 9 5 1
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 6 1 -- 29 6 3 29 5 7 9 5 7
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 0 0 -- 0 2 4 6 20 8 10 1 3 5 7 9 11 13 17 19 21 23 11 25 27 29 31 28 33 35 37 39 23
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 6 1 -- 1 6 10001 25 10000 25 10000
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 8 3 -- 3 29 3 8 3 29 29 29
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 0 0 -- 0 9 0 4 8 6 2 1 5 9 0 8 8
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 0 7 -- 8 4 6 8 10 1 5 0 6
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 30 5 -- 5 29 3 3 3 30
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
  check 1000 0 7 -- 8 4 6 8 10 1 5 0 6 6
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1001 0 1 -- 28 0 2 4 6 8 1 3 5 7 9 11 13 29 11 17 19 21 23 25 27 29 31 32 35 37 39 21
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 -- 37 3 29 3 3 3 29
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 0 0 -- 0 2 4 6 21 7 1 3 5 7 9 4 11 13 15 11 19 21 23 6 27 39 29 31 35 39 29 21 5
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 6 6 -- 3 28 28 3 3 21 6 3
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 0 0 -- 0 2 4 6 8 10 1 37 3 5 7 9 11 13 10 17 19 21 23 25 27 29 31 33 35 2 37 39 7
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 0 0 -- 0 4 6 21 8 8 10 1 3 5 7 9 11 30 15 11 17 19 5 21 23 25 27 28 31 33 35 37 39 23 15
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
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
hep_chunk_0020
echo OK
