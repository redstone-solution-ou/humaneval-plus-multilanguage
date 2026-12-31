source ./solution.sh

# check CASE EXPECTED NUM...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(min_sub_array_sum "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 1 2 3 4 1 2 4
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 -6 -1 -2 -3
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 -14 -1 -2 -3 2 -10
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 -9999999999999999 -9999999999999999
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 0 0 10 20 1000000
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 -6 -1 -2 -3 10 -5
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 -6 100 -1 -2 -3 10 -5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 3 10 11 13 8 3 4
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -33 100 -33 32 -1 0 -2
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -10 -10
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 7 7
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 -1 1 -1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 -5 2 4 -1 3 5 -4 1 -2
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 -12 4 -4 -5 -3 5 -1 6
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 -10 -10 5 3 -2 0 4 -8
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -5 2 1 -3 4 -1 2 1 -5 4
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 -25 -2 -5 -8 -3 -1 -2 -4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 -5 3 2 -5 4 1 -3 2 -2 5
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 -10 1 2 -3 -4 7 -6 8 -10
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 -10 -1 -2 -3 -4
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 -7 -2 3 -1 -4 6 -7 8 -5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -100 -10 -15 -20 -25 -30
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 -8 -2 -1 -4 6 -7 8 -5
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 -9 -2 -1 -4 6 -7 8 -4 -5
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 -13 -5 4 -4 -5 -3 5 -1 6
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -16 1 2 -3 -4 7 -6 8 -10 -6
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -16 -2 1 -4 6 -7 -4 -5
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -7 -2 3 -1 -4 -2 6 8 -5 8
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -16 -2 1 -4 6 -7 -4 -5 1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 -19 -2 -5 -8 -3 -1 5 -4
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 -5 3 2 -5 4 2 -3 2 -2 5
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -5 3 2 -5 4 2 -3 2 5
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -10 -10 4 5 3 -2 0 4 -8
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -23 -5 -8 -3 -1 -2 -4 6 -1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 -16 -2 1 2 6 -7 -3 -5 1 -2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -28 -2 -5 -8 -3 -1 -2 -4 -3
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -12 -5 4 -3 -5 -3 5 -1 6
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -7 -2 -1 -4 6 7 -7 8 -6
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -19 -2 1 -4 6 -7 -4 -5 1 -4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -10 1 2 -3 7 -6 8 -10
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 -22 -5 -8 -3 -2 -4 6 -1
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -7 -2 3 -1 -4 6 8 -5 -2
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 -18 -6 -5 4 -3 -5 -3 5 -1 6
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 -6 1 2 7 -6 8
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -5 -5 2 4 -1 3 3 5 -4 1 -2
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -5 1 -3 4 -1 2 1 -5 4
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -7 -2 -1 -4 8 -5 -2 6
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -12 -3 -2 -3 -4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 -18 -2 -5 8 -8 -3 -1 -2 0 -4
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 -20 -2 -5 8 -8 -3 -1 -2 -2 -4
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -24 -2 1 -4 -7 -4 -5 1 -4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -17 -8 -3 -2 -4 6 -1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -5 3 2 -5 4 2 -3 2 -1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -12 -5 -1 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -6 1 2 -6 8
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -14 -5 -1 -2 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 -21 -5 -8 -3 -2 -3 6 -1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -9 -5 -1 3 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 -5 3 2 -5 4 1 -3 1 -2 5
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 -16 -2 1 -4 6 -7 0 -4 -5 1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -6 2 1 -3 -1 2 1 -5 5
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -38 -2 -5 -8 -3 -1 -2 -4 -10 -3
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -38 -5 4 -4 -5 -3 5 -30 6
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -20 -15 2 -3 -4 7 8 -10
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -16 -5 -4 -1 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 -19 -2 1 -4 6 -10 0 -4 -5 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 -6 -2 3 -4 -2 6 8 -5 9 -1
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -7 -3 -4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -21 -2 1 -4 6 -7 2 -4 -5 1 -4 -4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -20 -2 1 2 6 -7 -4 -3 -5 1 -2 2
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 -8 -3 -2 -3 4 -4
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 -5 3 2 -5 4 2 -3 2 5 4
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 -24 -5 -8 -3 -1 -2 -4 -1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -6 2 1 -3 -1 2 1 -5 5 -1
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -8 2 1 2 -3 -1 1 -5 5
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -12 -5 -1 -2 -4 6 9 -1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -8 -6 6 5 3 -2 0 4 -8
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -34 -5 4 -30 -3 5 -1 6
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -20 -8 -3 -2 -4 6 -1 -8
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -20 -2 1 2 6 -7 -4 -3 -5 1 -2 2 1
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -40 -2 -4 6 -7 -25 -5 1 -4
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -8 -6 6 5 3 -2 -3 0 4 3 -8
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -10 1 2 -3 7 -6 8 -10 1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -29 -2 -5 -8 -3 -1 -2 -4 -4
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -21 -5 -8 -3 -2 -3 6 -3 -1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -20 0 -3 -2 -4 6 -1 -8 -8
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -22 1 2 -3 -4 7 -6 8 -10 -6 -6
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -8 -2 -1 -4 6 -7 8 -5 -2
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 -16 0 -7 -2 -3 -4
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 -16 1 -4 6 -7 -4 -5
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -38 -3 -5 -8 -3 -2 -4 -10 -3
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 -9 5 -1 -2 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -4 2 4 -1 3 5 -4 1 5 -2
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 -5 3 2 -5 3 2 -3 2 -1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -8 2 1 2 -3 -1 1 -5 5 5
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 -6 -2 3 -4 -2 6 8 -5 9 -1 -2
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 -25 -15 2 -3 -4 7 8 -10 -10 2
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -7 -2 3 -1 -4 6 8 -5 -2 3
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 -12 -5 -1 -2 -4 6 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 -5 2 -5 4 -1 3 5 -4 1 -2
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 -35 -3 -5 -8 -3 -2 -4 -10
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -8 -2 3 -4 6 -5 9 -6 -2 3
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -5 3 2 -5 4 0 1 -3 2 -2 5
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 -28 -3 -5 -8 -3 -2 -4 -3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -30 -7 -8 -3 -2 -4 6 -1 -8 -3
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -7 -2 3 -2 -4 6 -7 8 -5
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 -10 1 3 2 -3 7 -6 8 -10 1 1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -15 -1 -5 -1 -2 -2 -4 6 -1 -1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 -16 -5 -4 -1 -2 -4 6 -1 -1 -4
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 -16 -5 -4 -1 -2 -4 6 -3 -1 -1
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -12 -2 3 -2 -4 6 -7 8 -5 -7
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -20 -5 2 4 -1 3 3 5 -15 -4 1 -2
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -8 1 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 -90 -10 20 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -9 -1 2 -3 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 -100 10 -20 30 -40 50 -60 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -10 1 -2 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -55 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -100 10 -20 30 -40 50 -60 70 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 -149 -39 10 -20 30 -40 50 -60 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 -101 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 100
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 -13 -8 -1 2 -3 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 -141 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 9 -50 100 50
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -100 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 -40 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 2 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -39
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -151 -100 50 -50 100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -51 100
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -100151 -100 -10 -50 100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 -8 1 -2 3 -4 5 -6 7 -8 9 4 1 2 -1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -151 -100 50 -50 100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -13 -1 -8 2 -3 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -110 1 -2 3 -4 5 -6 7 -100 -9 9 -10
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -184 -100 50 -50 100 50 -50 100 -100 -50 100 -3 -100 50 -50 70 -100 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 -19 -1 -8 2 -3 4 -5 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 -8 1 -2 3 -4 5 -6 7 -8 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 -100211 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -14 1 -2 3 -4 5 -6 7 -8 9 -10 -4
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -11 1 -1 1 -1 -1 1 -1 1 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 -2 1 -2 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 -155 -39 10 -20 30 -40 50 -60 -80 4 90 -100
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 -8 1 -2 3 -4 5 -6 7 -8 9 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -9 -1 2 -3 4 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 -101 1 -1 1 -1 1 -1 1 -100 -1 1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 -101 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 100 100
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -8 1 -2 3 -4 5 -6 7 -8 9 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -20 1 -2 3 -4 5 -6 7 -8 9 -10 -10
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 -10 1 -2 3 -4 5 -6 7 -8 9 -10 7
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -8 1 -2 3 -5 5 -6 7 -8 9 4 2 2 70 -1
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 -7 1 -2 3 -4 5 -6 7 -6 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 -101 1 -1 1 -1 1 -1 1 -100 -1 1 0 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -51 100 50
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 -8 1 -2 -4 5 -6 8 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -3 1 -2 1 -1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -102 -100 50 -50 100 -100 50 -50 100 -100 49 -50 100 -100 50 -50 100 -100 50 -51 100
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -208 1 -2 3 -4 5 -6 -99 7 -100 -9 9 -10 7
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 -8 1 -2 3 -4 5 -6 7 -8 9 -3 2 -1
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -51
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 -8 -1 -2 3 -4 5 -6 7 -8 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 -1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -100158 -100 50 -50 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 -96 1 -2 3 -4 5 -6 7 -90 -6 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -101 1 -1 1 -1 1 -1 1 -100 -1 1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 -8 1 -2 3 -4 6 5 -6 7 -8 9 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -100 10 -20 30 -40 50 1 70 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 -17 1 -2 3 -4 5 -6 -8 9 -2 -10
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -30 1 -2 3 -4 5 -6 7 -8 9 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 -96 8 -2 3 -4 5 -6 7 -90 -6 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -14 1 -2 3 -4 4 5 -6 7 -8 9 -10 -4
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 -8 100000 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 -12 1 -2 -4 -6 8 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 -100211 -100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 -32 1 -2 3 -30 5 -6 7 -8 9 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -9 -1 -8 2 4 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 -51 100 50
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -2 1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -8 1 -2 3 -4 5 -6 7 -8 9 10 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -53 -10 -9 -8 -7 -6 -5 -4 -3 -1
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 -100361 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -200000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 -300000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 -151 -100 50 -50 100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -17 3 -2 3 -4 5 -6 -8 9 -2 -10
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -20 -1 -8 2 -3 4 -5 6 5 -4 -7 -8 8 -9 10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 -28 1 -2 3 -4 5 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 -100211 -100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 -20 1 -2 3 -4 5 -6 7 -8 9 -10 -10 3
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -300000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 49999 50000 -100000 100000 -50000 100 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 -9 -1 -8 2 4 4 -5 6 -7 8 -9 0 10
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 -100101 -100 -10 -50 100 50 -50 100 -100 -50 100 99 -100 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100 50
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 -10 -8 -1 2 -3 4 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 -208 2 -2 3 -4 5 -6 -99 7 -100 -9 9 -10 7
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -100141 -100 -10 -50 100 50 -50 -100 -50 100 20 -50 100 -100 -100000 50 -51 101 50
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -41 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 2 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -39 -1
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 1 -1 1 -1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 -17 1 -2 3 9 -4 5 -6 -8 9 -2 -10
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -8 1 -2 3 -4 6 5 -6 2 7 -8 9 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 -299999 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -99999 -100000 -100000
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 -150107 -100 50 -50 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50000 -7
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -38 -10 -9 8 -7 -6 -5 -4 -3 -1 -1
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 -33 -1 -20 -5 2 4 -5 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 -120 10 -20 30 -40 50 -60 70 -80 60 -100
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 -300000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 30 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -8 1 -2 3 -4 5 -6 7 4 -8 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 -100262 -100 -10 -50 100 50 -50 -100 -50 99 -100 -50 100 -100 -100000 50 -51 100 50 -50
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 -101 1 -1 1 -1 1 -1 1 -100 -1 1 0 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 1
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -8 1 -2 3 -4 5 -6 7 -8 9 4 1 6 1 -1 -6
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 -62 -10 -9 -8 -7 -6 -5 -7 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 -32 1 3 -30 5 -6 7 -8 9 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 -151 -100 50 8 -50 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -51 100
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 -100001 70 -2 -4 5 -100000 8 -8 9 4 2 -1
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 -8 1 -2 3 -4 5 -6 7 -8 9 -3 2 -1 5
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 -101 1 -1 1 -1 1 -1 1 -100 -1 1 2 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -13 -1 -8 2 -3 4 -5 6 -7 8 -9 10 8
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -203 -100 50 -50 100 -100 50 -101 -50 100 -100 49 -50 100 -100 50 -50 100 -100 50 -51 100
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -100101 -100 -10 -50 100 50 -50 100 -100 -50 100 60 99 -100 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 60
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 -8 1 -2 3 5 -6 7 -8 9 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -8 1 -2 3 -4 5 -6 7 4 -8 9 1 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -100192 -100 -10 -50 100 50 -50 -100 -50 100 20 -50 100 -51 -100 -100000 50 -51 101 50
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 -14 1 -2 3 -4 4 5 -6 7 -8 9 -10 -4 1 7
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 -150 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -42 1 1 -2 1 -1 1 -1 1 -1 1 -1 -40 1 -1 1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 -6 1 -2 1 -1 -3 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 -101 1 -2 1 -1 1 -99 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 -8 -1 -2 3 -4 5 -6 7 -8 4 4 1 6 2 -1 -6 7
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 -11 -1 -8 2 -3 4 -5 6 49 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 -100251 -100 49 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -154 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -200090 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 -90 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 -100241 -100 -10 -50 100 50 -50 -100 -50 20 -50 100 -100 -100000 50 -51 101 50
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 -20 1 -2 3 -4 5 -6 7 -8 0 9 -10 -10
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 -21 -3 -2 3 -4 5 50 7 -8 -3 -10
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 -100211 -100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 50
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 1 -1 1 -1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 -14 1 -2 3 -4 4 5 -6 7 -8 10 9 -10 -4
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -7 1 -1 1 -1 0 1 -1 1 -1 -6 1 -1 1 -1 1 1 -1 30 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 -8 1 -2 3 -4 5 -6 7 -8 9 4 1 6 1 -6
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 -100211 -100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -100212 -100 -10 -51 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -2 1 -1 -1 1 -1 1 -1 1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -50008 1 -2 3 -4 5 -6 7 -50000 -8 9 10 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 -300000 100000 -50000 50000 -100000 100000 -50000 50001 100000 -50000 50000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -8 1 -2 3 -4 5 -6 7 -8 9 -3 2 -1 5 -3
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 -100101 -100 -10 -50 100 50 -50 100 -100 -50 100 99 -100 50 -50 100 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 -8 1 -2 3 -5 5 -6 7 5 -8 9 4 2 2 70 -1 5
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 -20 1 -2 3 -4 4 5 -6 7 49 10 9 -10 -4 -6
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -8 1 -2 3 -4 5 -6 7 -8 9 10 4 1 2 70 -1 9
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 -150211 -100 -50000 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 50
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 -100158 -100 50 99 -50 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -150 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 -50 100 100
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 -96 1 -2 3 -4 5 -6 7 -90 -6 9 4 1 6 2 -7 -1 -6
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 -101 2 -2 1 -1 1 -99 -1 1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 -153 1 -1 1 -1 1 -1 1 -100 -1 2 -50 1 -1 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 -28 1 -2 -3 3 -4 5 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -13 1 -1 1 -1 -1 -2 1 -1 1 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -50018 -3 -2 3 -4 5 50 7 -8 -50000 -10 50 7
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 -8 1 0 3 -4 5 -6 7 -8 9 -3 2 -1 5 -3
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 -8 1 -2 3 -4 5 -7 7 -8 9 -3 2 -1 -4
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 -154 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 0 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 -43 1 1 -2 1 -1 1 -1 1 -1 -1 -40 1 -1 1
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 -400000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 49999 50000 -100000 100000 -50000 100 50000 -100000 100000 -50000 50000 -100000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 -11 1 99 1 -1 -1 1 -1 1 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 -50008 1 -2 3 -4 5 -6 7 -50000 -8 9 10 4 1 2 70 -1 7
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 -150 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 -44 -10 -9 8 -7 -6 -5 -4 -3 -1 -6 -1
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -100 10 -20 30 -40 50 1 70 -80 60 90 -100 10
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 -15 3 -2 3 -4 5 -6 -8 -1 9 -2 4 -10
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 -100101 -100 -10 -50 100 50 -50 100 -100 100 99 -100 50 -50 100 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 -104 1 -1 1 -1 1 -1 1 -100 -1 1 1 -1 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -1 -1 1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 -100 -39 10 -20 30 -40 50 -80 4 90 -100
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 -141 -100 50 -50 100 -100 50 -50 100 -99 50 -50 100 -100 50 100 -100 9 -50 50001 100 50
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 -14 -1 -8 2 -3 4 -5 6 -7 8 -1 -9 10 8
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 -130 10 -20 30 -40 50 69 -80 60 -100 90 -100 60
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 -100201 100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 -100260 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 30 -51 100 50 -50
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 -20 1 -2 3 -4 5 -6 7 -8 9 -10 -10 5
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 -200160 -100 -10 -99999 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 -20 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -10
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 -8 1 -2 -4 5 -6 7 -8 9 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 2 -1 1 1
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 -100101 -100 -10 -50 100 50 -50 100 -100 -50 -99 100 60 99 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 -300009 100000 -50000 50000 -100000 -9 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -10 1 -2 3 -4 6 5 -6 2 7 -8 9 4 -10 2 70 -1
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 -150 1 0 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 -20 1 -2 3 -4 4 5 2 7 49 10 9 -10 -4 -6
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -100207 -100 50 99 -50 -99 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -100162 -100 -10 -50 100 50 -50 49 -100 -50 100 -100 50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 -50018 -3 -2 3 -4 5 50 7 -8 -50000 -10 7
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -100262 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -52 100 50
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -8 1 -2 3 6 5 -6 7 -8 9 -3 2 -1 5
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 -100201 -100 -10 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 -53 1 -1 1 -1 0 1 -1 1 -1 -6 1 40 -1 1 -1 1 1 -1 30 -1 -51 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 -37 -10 1 -2 3 -4 5 -6 6 -8 -1 9 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 -12 1 -2 3 9 -4 5 -6 9 -2 -10
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -2 1 -1 1 -1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 -139 -100 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 -260 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 99 50 -51 100 -50
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 -8 1 -2 3 5 -6 7 -8 9 4 4 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 -141 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 9 -50 100 50 100 50
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -30 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 -208 1 -2 3 -4 5 -6 -99 7 -100 -9 9 -10
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 -21 -3 -2 3 -4 4 50 7 -8 -3 -10
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 -100211 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 -8 1 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1 -1
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 -12 1 -2 3 9 -4 5 9 -2 -10
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 -220 10 -20 30 -40 50 69 -80 60 -100 -100 60
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 -10 -1 -8 2 30 4 4 -5 6 -7 8 -1 -9 10
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -9 -1 -8 2 4 4 -5 6 -7 8 -9 10 4
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -3 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 -101 1 -1 1 -1 1 -1 1 -100 -1 1 2 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 -141 50 -50 100 -100 50 -50 100 -99 50 -50 100 -100 50 100 -100 9 -50 50001 100 50
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 -16 3 -2 3 -4 5 -6 -8 -2 9 -2 4 -10 9
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -14 1 -2 -8 1 -1 -3 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -1 -1 1 -1 1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 -13 -1 -8 2 -3 4 -5 6 -7 8 -9 10 -1
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -8 1 -2 3 -4 5 -7 7 -8 9 -3 2 -1 6 -4
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -27 -1 -8 2 -7 -3 4 -5 6 5 -4 -7 -8 8 -9 10
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 -100 -39 10 -20 30 -40 50 -60 4 90 -100
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -300000 100000 -50000 50000 -100000 100000 -50000 50001 100000 -50000 50000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -20 0 -2 3 -4 4 5 -6 7 49 10 9 -10 -4 -6
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 -22 -1 -8 -9 2 -3 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -34 1 -2 3 -4 5 -6 7 -8 9 -10 -10 -10 -4 7
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 -17 1 99 1 -1 1 -1 1 -7 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 -3 1 -2 1 -1 1 -1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 -20 0 -2 3 -4 4 5 -6 7 49 10 9 -10 -4 -6 4
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 -10 1 -2 -2 3 -4 5 -6 7 -8 9 -10 7 -2 7 7
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -19 -1 -8 2 -3 4 -5 6 5 -4 -7 -8 8 10 8
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -100151 -100 -10 -50 100 50 -50 100 -100 -50 101 99 -100 100 50 -50 100 -100 -100000 50 -51 100 -100 -50
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 -208 1 50001 -2 3 -4 5 -6 -99 7 -100 -9 9 -10
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 -8 -1 -2 -4 5 -6 7 1 4 4 1 6 2 -1 -6 7
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -2 1 -2 1 -1 1 -1 1 -1 1 -1 20 1 -1
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -121 1 -1 1 -1 1 -20 -1 1 -100 -1 1 0 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -33 1 -2 -3 3 0 -7 -4 5 -6 7 -8 10 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 -10 1 50001 -2 3 -4 5 -6 7 -8 9 -10 7 -2 7
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 30 -1 1 -1 1 -1 1 1 -1 1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -96 1 -2 3 -4 5 -6 7 -90 -6 2 9 4 1 6 2 -7 -1 -6
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 -50011 1 -2 3 -4 -6 7 -50000 -8 9 10 4 1 2 70 -1 7
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 -53 -10 -9 8 -7 -6 -5 -4 -3 -1 -6 -1 -9
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 -14 1 -2 -8 0 1 -1 -3 -1 1 -1 1 -1 1 -1 1 -1 2 1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 -154 1 -1 1 1 -1 1 -100 -1 1 -50 1 -1 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 -139 -100 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -50
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 -20 0 -2 3 -4 4 5 -6 7 99 10 9 -10 -4 -6 4
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 -34 1 -2 -3 3 0 -7 -4 5 -6 6 -8 10 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 -171 1 -1 1 -1 1 -1 -20 -100 -1 1 -50 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 -100260 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 30 -51 100 50 -50 -100
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 -43 1 1 -2 1 -1 1 -1 1 -1 -1 -40 1 1 1
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 -44 1 -2 3 -4 5 -6 -3 -8 9 -10 -10 -8 -8
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 -9 1 -1 1 -1 1 9 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -8 1 1
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -185 1 -1 1 -1 -99 0 1 -1 1 -1 -6 1 -2 1 -1 1 1 -80 30 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -300000 100000 -50000 50000 -100001 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 50000 -100000 100000 -50000 50000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -110 10 -20 30 -40 50 1 70 -80 60 90 -100 10 -20
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 -100202 100 -10 -50 100 50 -50 -100 100 -100 49 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -50
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -20 0 -2 3 -4 4 5 -6 7 49 10 9 -10 -4 -6 10
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 -151 1 -1 1 -1 1 -1 1 -100 -1 -50 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 -14 1 -2 3 -4 4 5 -6 7 -8 9 -10 -4 3
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 -100221 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -40 -100000 50 30 -51 100 50 -50 -100 -50
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 -50011 1 -2 3 -4 -6 7 -50000 -8 9 10 70 4 1 2 70 -1 7
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 -100262 -100 -10 -50 100 50 -50 -100 -50 99 -100 -50 100 -100 -100000 50 -51 100 50 -50 -50
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 -1 -1 1 -1 1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 -11 1 -2 3 -4 -6 7 -8 9 4 4 1 6 5 2 -1 -6
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 -7 1 -2 3 5 -6 7 9 4 4 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 -13 -3 -2 3 -4 4 50 7 -8 50 -3 -10
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 -50018 -3 -2 3 -4 -4 5 50 7 -8 -50000 -10 7
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 -103 1 -2 3 -4 5 -6 7 -90 -7 -6 9 4 1 6 2 -7 -1 -6 -6
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 -17 3 -2 3 -4 5 -6 -8 -1 -2 4
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 -110 10 -20 30 -40 50 1 70 -80 60 90 -100 10 -20 70
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 -4 1 -1 1 -1 -1 -2 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 -100012 -3 -2 -4 4 50 7 -8 50 -3 -10 -99999
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 -37 1 -2 3 -9 -4 -1 5 -6 7 -8 9 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 -151 -100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 100 100 -100
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 -8 1 -2 3 -5 5 -6 7 5 -8 9 4 2 70 -1 5 -2
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 -100101 -100 -10 -50 100 50 -50 100 -100 -50 100 -100 50 -50 100000 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 -100101 -100 -10 -50 100 50 -50 100 -100 100 99 -100 50 -50 100 9 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 -53 1 -1 1 -1 0 1 -1 1 -1 -6 1 40 1 -1 1 1 -1 30 -1 -51 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -6 1 -2 3 -5 5 -6 7 5 9 4 2 2 70 -1 5
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 -10 -8 -1 2 -3 4 6 -7 8 -9
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 -100307 -100 50 20 99 -50 -99 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7 -100
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 -1 -1 1 -1 1 -1 1 -1 0 1 0 -1 0 1 -1 1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 2 1 -1
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -96 1 -2 3 -4 5 -6 7 -90 -6 2 9 4 1 6 2 -7 -1 -6 6
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 -12 1 -2 3 9 101 5 -6 9 -2 -10
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -100 1 1 -1 1 -99 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 -100 10 -20 -40 50 -60 70 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 -100202 -10 -50 100 50 -50 -100 100 -100 49 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -20 1 -2 3 -4 4 -6 7 49 10 9 -10 -4 -6
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 -54 -10 -9 -8 -7 -6 -5 -4 -3 -1 -1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 -101 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 100 50 100
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -1 1 -1 1 -1 1 9 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -200009 100000 -50000 50000 -100000 -9 -50000 50000 -100000 100000 -50000 50000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -200260 -100 -10 -99999 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 -100
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -100152 -10 -50 100 50 -50 -100 101 100 -100 49 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 -500000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 49999 50000 -100000 100000 -50000 100 50000 -100000 -50000 50000 -100000 -100000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 -199 1 -2 3 -4 5 -6 -99 7 -100 9 -10 7
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 -2 -1 1 -2 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 -100201 100 -50 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 -20 0 -2 3 -4 4 -5 5 -6 7 49 99 9 -10 -4 -6 4
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 -80 -20 30 -40 50 1 70 -80 50 90 10 -20
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 30 -1 1 -1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 -39 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 30 -1 1 -1 1 -1 1 1 -39 1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 -100 10 -20 30 -40 50 1 101 70 -80 3 90 -100 50
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 -2 1 -1 -1 1 -1 1 -1 1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 -100261 50 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 -51 100 50
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -139 -100 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 -29 -3 -2 3 -4 60 5 50 7 -8 -3 -10 -8
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 -184 1 -1 1 -1 -99 0 1 1 -1 -6 1 -2 1 -1 1 1 -80 30 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 0 1 1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 -39 1 -2 3 -30 5 -6 -8 9 4 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 -7 1 -2 3 5 -6 7 9 4 4 -7 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -8 1 -2 3 -6 7 -8 9 4 4 1 6 7 2 -1 -6
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -12 99 1 -1 -1 1 -1 1 -9 -1 -1
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 -8 1 -2 3 -5 5 -6 7 -8 9 4 2 2 70 -1 5 -5
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 -18 1 -2 3 -9 -4 -1 5 -6 7 -8 9 -10 20 -10 2 -10
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 -250090 100000 -50000 50000 -100000 100000 -50000 50000 -100000 99999 100000 -50000 -90 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 -100161 -100 -10 -50 100 50 -50 -50 100 -100 50 -50 100 -100 -100000 -51 100 50 100
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 -100131 -100 50 -50 100 50 -99999 -50 100 -100 -50 100 -2 -100 50 -50 70 -100 50 100 -100
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 -2 1 -1 -1 1 1 -1 1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 -62 -10 -9 -8 -7 -6 -5 -4 -3 -1 -9
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -150 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 50 -50 100 -100 -50 100 100
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 -102 1 -2 3 -4 5 -6 -90 -6 9 4 1 6 2 -7 -1 -6
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 -100101 -100 -10 -50 100 50 -50 100 -50 100 -100 50 -50 100000 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 -26 1 -2 -4 5 -6 -8 9 -10 -10 5
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -110 10 -20 30 -40 50 1 70 -80 60 90 -100 10 -20 70 70
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 -8 100000 -2 3 7 5 -6 8 90 -8 9 4 -3 2 -1 9
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -150 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 50001 -1
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -53 1 -1 1 -1 0 1 -1 1 -1 -6 1 40 1 -1 1 1 -1 30 -1 -51 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 -101 -100 50 -50 101 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 80 100
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -284 -100 50 -50 100 50 -50 100 -100 -50 100 -3 -100 50 -50 70 -100 50 -51 100 -100 -100
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 -15 1 -1 1 -1 -1 -2 1 -1 1 -9 -1 1 -1 -2
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -40 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 1 -1 1 -1 -39 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -100 -39 10 -20 30 50 -60 -3 90 -100
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 -100311 -100 -10 -50 100 50 -50 -100 -50 100 -100 -100 50 100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 1 -1 1 -1 1 30 -1 1 1 -1 1 -1 1 -1 1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -208 1 50001 -2 3 -4 5 -6 -99 7 -100 -9 9 -10 50001
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -180 1 -2 3 -4 5 -6 7 -90 -6 2 9 4 1 6 2 -101 -1 -6
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 -12 1 -2 3 -4 5 9 -2 -10
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -100 10 -20 30 -40 50 70 -7 60 90 -100 10
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -9 -1 2 -3 4 -6 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -150 1 -1 1 -1 1 -1 1 -100 -1 1 -50 1 -1 0 50001 -1
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -18 -3 -2 3 -4 5 50 7 -8 -10 7
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -100157 -100 50 -50 100 -100 -100000 -50 101 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 -8 1 -2 3 -4 5 -7 7 -8 9 -3 2 -1 6 -4 1
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 -100211 -100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 100
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 -3 -1 1 1 -1 1 -1 1 -1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -17 1 99 1 -1 100 -1 1 -7 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 -149987 -80 1 -2 3 -4 5 -6 7 -50000 -8 9 10 4 1 2 70 -99999 7
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 -8 100000 -2 3 -4 5 -6 7 -8 9 4 -3 -1 4
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 -11 -1 -8 2 4 -5 6 5 -4 -7 8 10 8
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 -50022 -3 -2 3 -4 5 50 7 -8 -50000 -4 -10 7 -3
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 -100251 -100 9 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 -50
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -41 1 -1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 30 -1 1 -1 1 -1 1 1 -39 -2 1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 -100 10 -20 30 -40 1 70 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 -169 -30 -100 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 -2 -1 1 -1 1 -1 1 -1 0 1 -1 1 1 -1 1 -1 1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 -20 3 -4 5 -6 7 -8 0 9 -10 -10
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 -100 10 -20 30 -40 11 50 -60 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -100 99 -1 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100 -100
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 -40 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 2 1 -1 30 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 -39
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 -61 -1 1 -1 1 -1 1 -1 0 1 -1 1 1 -1 1 -1 1 30 -1 1 1 -1 1 -1 -60 1 -1 1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -9 -1 -8 2 4 4 -5 6 -7 8 8 -9 0 10
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -150 -100 50 -50 100 -100 50 -50 100 -100 -50 100 -100 50 -50 100 -50 100 100
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 -100 -1 -2 -4 5 -6 7 1 -100 4 4 1 6 2 -1 -6 7
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 -20 1 -2 3 -4 4 -6 7 49 10 9 -10 -4 -6 49
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 -10 1 -2 -2 3 5 -6 7 -8 9 -10 7 -2 7 7
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -13 1 -2 3 -4 5 -6 7 -8 9 4 1 6 1 -7 -6
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -203 0 -1 1 -1 1 -1 1 -100 -1 2 -50 1 -1 -3 -1 -50
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -11 -3 -2 3 -4 4 50 7 -8 7 -10
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 -110 10 -20 30 -40 50 1 -80 60 90 -100 10 -20 70 70
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 -101 1 -1 1 -1 1 -1 1 -50 -1 1 -50 1 -1 0 1 -1 -1
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 -80 -20 30 -40 50 1 70 -80 50 90 10 3 -20
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -5 1 -2 1 -1 1 -1 -1 1 -1 1 -1 -2
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -3 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 -1 -1 1 -1 1 -1 1 -1 1 60 1
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 -250 -100 50 -100 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 -50 100 100
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 -17 3 -2 3 -4 5 -6 -8 -1 -2 4 4
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 -100 61 10 -20 30 -40 50 70 -7 60 90 -100 10
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -50000 1 69 3 -4 6 5 -6 2 7 -8 9 4 1 2 70 -50000
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 -64 -10 -9 -8 -9 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -100201 100 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100 100 -51
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -2 1 -1 1 -1 1 -1 1 -1 1 -1 -1 1 -1 1 -1 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -100002 1 -2 1 -1 -1 1 -1 -99999 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 -11 -1 -8 2 -3 4 -5 6 5 -4 -7 69 -8 8 -9 10 10
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 -8 1 -2 3 -4 6 5 -6 7 -8 9 4 1 2 70 -1 -1
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 -260 10 -20 30 -40 50 69 -80 60 -100 -100 60 -100
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 -132 -39 -2 3 -4 5 -6 7 -90 -6 9 4 1 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 -12 1 -1 -1 -1 1 -1 1 -9 -1 1 -1
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 -100151 -10 -50 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 -26 1 -2 3 -4 5 -6 7 -8 0 9 -10 -10 -6
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 -2 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 49999 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 -100101 -100 -10 -50 100 50 -50 100 -100 100 99 -100 50 -50 100 -100 -100000 50 -51 100 -100 100
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 -100364 -100 50 99 -50 -99 100 -100 -100000 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 -7 -100 -50 -7
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 -20 1 -2 3 -4 5 -6 7 -8 9 -10 -10 5 -2
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -100152 -101 -10 100 50 -50 49 -100 -50 100 -100 50 100 -100 -100000 -51 100 100 100
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -205 1 -2 3 -4 5 -6 -99 -100 9 7
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 -2 -1 1 -1 1 -1 1 -1 0 1 -2 1 -1 1 1 30 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -17 99999 3 -2 3 -4 5 -6 -8 9 -2 -10
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 -9 -1 2 -3 4 4 -6 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 -100144 -10 -50 100 50 -50 -100 100 -100 7 50 -50 100 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 -11 -1 -8 2 -3 4 6 5 -4 -7 69 -8 8 -9 10 10 10
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -13 99 1 -1 -1 1 -1 0 -9 -1 -1
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 -42 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 2 1 -1 30 -1 1 -1 1 -1 -1 1 -1 1 -1 1 -1 -39 -1
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -17 1 -2 3 -4 4 5 -6 7 -8 9 -10 -4 1 -4 7
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -97 1 -1 1 -1 0 -90 1 -1 1 -1 -6 1 40 1 -1 1 1 -1 30 -1 -60 -1 1 -1 1 1 -1 1 -1 1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 -150 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 -50 100 100
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 -2 -1 1 -1 1 -1 1 -1 1 -1 -1 100000 1 -1 1 0 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 -11 1 -2 3 -4 -6 7 -8 9 4 49999 1 6 5 2 -1 -6
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 -8 40 -2 3 -5 5 -6 7 5 -8 9 4 2 70 -1 5 -2
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -18 -1 -8 2 -3 4 -5 -7 8 -8 10
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -14 1 -2 3 50001 4 5 -6 7 -8 9 -10 -4 1 7
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -139 -100 -39 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 100 100
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 -171 1 -1 1 -1 1 -1 -20 -100 -1 1 -50 1 -1 1 -1 0 1
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 -3 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 9 -1 1 -1 30 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -250000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 -100000 100000 -50000 50000 -100000 -100000 50000
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 -9 -1 -8 2 4 4 -5 6 -7 8 -9 9 4
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -100 10 -20 30 -40 50 -60 70 11 -80 60 90 -100
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -70 1 -2 -51 -9 -4 -1 5 -6 7 -8 9 -10 20 -10 2 -10
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -41 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 1 -1 1 -1 -40 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 -28 2 -2 3 -4 5 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -11 -8 -1 2 -3 4 -5 3 6 8 -9 10
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -2 1 -1 0 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -8 -1 -2 -4 5 -6 7 1 4 4 1 6 2 -1 -6 7 5
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 -101 1 -1 1 -1 1 -1 1 -100 -1 60 1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -100101 -99 -10 -50 100 50 -50 100 -100 -50 100 60 99 -100 50 -50 100 -100 -100000 50 -51 100
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 -20 0 -2 3 -4 4 5 -6 7 49 10 9 -10 -4 -6 9
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 -4 1 -2 1 -1 -1 1 -1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 -31 1 -2 -3 3 -4 5 -4 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 -150261 -100 -50000 -10 -50 100 50 -50 -100 -100 50 100 -100 -100000 -51 100 50
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 -100201 -10 100 50 -50 -100 100 -100 50 -50 100 -100 -100000 -51 100 -100
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 -11 -1 -8 2 4 -5 6 5 -4 -7 8 10 8 -1
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 -28 2 -2 3 1 5 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 -7 1 -2 3 -4 5 -6 7 -6 9 4 1 6 2 -1 -6 9
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 -19 -1 -8 2 4 -5 6 5 -4 -7 -8 8 10 8
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 3 50 -50 100
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -253 -100 50 -50 100 -100 50 -101 -50 100 -100 49 -50 100 -100 50 -50 100 -100 -51 100
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -100 10 -20 30 30 -39 50 1 70 -80 60 90 -100 10
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 -8 1 -2 3 -4 6 5 -6 2 7 -8 9 1 4 1 2 70 -1
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 -100361 -100 -10 -50 100 50 -50 -100 -50 100 -100 50 -50 100 -100 -100000 -51 -100
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 -250010 100000 -50000 50000 -100000 -9 -50000 50000 -100000 100000 -50000 -50001 50000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 -201 -100 50 3 100 -100 50 -101 -50 100 49 -50 100 -100 50 -50 100 -100 4 -51 100
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 -3 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 -20 1 -2 3 -4 5 -5 7 -8 9 -10 -10 50000 5 3
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 -100312 -100 -10 -50 100 50 -50 49 -100 -50 100 -100 -100 -100000 -51 100
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 -100372 -100 -10 -60 -50 100 50 -50 -100 -100 99 -100 -50 100 -100 -100000 50 -51 100 -50
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 -50 1 -2 3 -4 5 -6 -3 -8 9 -10 -10 -8 -8 -6
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 -100 10 -20 30 -40 50 -60 70 11 -80 60 90 -100 90
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -22 1 -2 3 -4 4 5 -6 -8 9 -10 -4 1 -4 7
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 -8 1 3 -4 5 -7 7 -8 9 -3 2 -1 -4
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 -103 1 1 -2 1 -1 1 -1 1 -1 -1 -60 -40 1 -1 1
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -150361 -100 -10 -50 100 50 -50 -50000 -100 -50 100 -100 50 -50 100 -100 -100000 -51 -100 100
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 -40 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 -8 100000 -2 3 7 5 8 90 -8 9 4 -3 2 -1 9
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -10 1 -2 3 -4 6 5 -6 2 7 -8 9 4 -10 2 69 -1
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 -13 1 -1 -1 -1 1 -1 1 -9 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 -101 1 -1 1 -1 1 -1 1 -100 -1 0 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -77 1 -2 3 -4 -70 4 5 -6 7 -8 9 -10 -4 1 7
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 -100101 -100 -10 -50 100 50 -50 100 -100 -50 -99 100 60 99 50 -50 100 -100 -100000 50 -51 100 99
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 -100351 -100 -10 -50 100 -90 -50 -100 100 -100 50 -50 100 -100 -100000 -51 101 100 100
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 -1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 50 -1 1 -1 1 -1 1 2 -1 1 1
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 -100121 -100 -10 -50 100 50 -50 100 -100 80 -99 99 -100 50 -50 100 -100 -100000 50 -51 100 -100
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 -1 -1 1 -1 1 1 -1 0 1 -1 1 -1 1 -1 1 -1 30 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 -14 -1 -8 2 4 -5 6 5 -4 -10 8 10 8 -1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 -28 11 2 -2 3 1 5 -6 7 -8 9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -206 1 -2 3 -4 5 -7 -99 -100 9 7
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -8 1 -2 3 100 5 -6 7 -8 9 -3 2 20 -1 5 -3 -2
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 -100101 -100 -10 -50 50 -50 100 -100 -50 -99 100 60 99 50 -50 100 -100 -100000 50 -51 100 99
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 -10 1 -2 3 -4 5 -6 7 4 -8 9 -10
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -9 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -8 -1 30 -1 1 -1 50 -1 1 -1 1 -1 1 2 -1 1 1
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -8 1 -2 3 -5 5 -6 7 5 -8 9 4 2 70 -1 5 -2 -2
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 -32 1 1 -2 1 -30 -1 1 -1 2 -1 -1 1 1 1
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 -120 10 -20 30 -40 50 -60 -4 70 -80 60 -100
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 -150361 -100 -100 -50000 -10 -50 100 50 -50 -100 -100 50 100 -100 -100000 -51 100 50
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -23 -1 -8 2 -3 4 -5 6 5 -4 -4 -7 -8 8 10 8
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -203 0 -1 1 -1 1 1 -100 -1 2 -50 1 -1 -3 -1 -50
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 -12 1 99 1 -1 1 -1 1 -9 -1 1 -2 -1
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 -100151 101 -100 -10 -50 100 50 49 -100 -50 100 -100 50 100 -100 -100000 -51 100 -10
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 -151 49 -100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -51 100 100 -100
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -11 1 -1 50000 -1 1 -1 1 -9 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -8 1 9 -2 3 5 -6 7 -8 9 4 4 6 2 -6
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -200010 100000 -50000 50000 -100000 -9 -50000 50000 -100000 100000 -50000 -50001 50000 99999 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 -100101 -100 -10 -50 100 50 -50 100 -50 100 -100 50 -50 100000 100 -100 -100000 50 -51 100 -50
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 -63 -10 -9 -8 -7 -6 -5 -7 -4 -3 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 -8 1 -2 3 -5 5 -6 7 -8 9 4 2 2 70 -1 2
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 -100 -39 10 -19 30 -40 50 -80 4 90 -100
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 -13 -1 -8 2 -3 4 -7 8 -8 10
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -100261 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -100 -100000 50 -51 100 -20 50
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 -100271 -100 -10 -50 100 50 -50 -100 -50 100 -100 -50 100 -40 -100000 50 30 -51 100 50 -50 -100 -50 -50
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -16 -8 -1 2 -3 4 6 -7 -9
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 -10 1 -2 3 9 -4 5 -6 9 -10
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 -48 1 -2 -4 -9 5 -6 7 -8 9 -10 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -169 -30 -100 -39 50 100 -100 50 -50 100 -100 -50 100 -100 50 -50 100 -100 50 -50 100 100 -39 50
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -13 -1 -5 2 4 -5 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -100250 -100 50 -50 100 50 -99999 -50 100 -100 -19 -2 -100 50 -50 70 -100 50 100 -100 -100
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -87 1 -2 3 5 -6 7 9 4 4 -7 -80 6 2 -1 -6
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 -140 10 -20 -40 50 -60 70 -80 60 90 -100 -40
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 0 0
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -1 1 -1 0
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 -2 1 -1 -1
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -1 1 -1 2
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -2 1 -2 1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -3 1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 -2 1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 -2 1 -1 -1 2
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 -8 1 3 -4 5 -6 7 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 -100056 -10 -9 -8 -7 -6 -5 -100000 -4 -3 -2 -2
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -100 10 -20 30 -40 50 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -64 -10 -9 -8 -7 -6 -5 -4 -3 -9 -2 -1
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -100 -10 -30 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 -2 1 -1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -99 -10 -30 -30 40 -50 60 -70 81 -90 100
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 -157 -10 -9 -7 -6 -5 -3 -9 -100 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -2 1 -1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 -88 1 -2 3 -4 5 -80 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -90 -8 -9 20 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -65 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -9 -1 2 -3 4 -5 6 -7 8 -9 10 -7
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0 1
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -90 -9 -10 -30 -30 40 -50 60 81 -90 100
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -8 1 -2 3 -4 4 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 -90 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 -50100 100 -10 -30 -50000 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -90 -9 20 -30 40 -50 60 -70 80 -90 100 -30 -30
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -72 1 -1 1 -1 1 -1 1 1 -1 1 0 1 -1 90 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -1 1 -1 1 1 -1 1 -1 1 -1 2 -1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -100000 100000 -50000 50000 -100000 100000 -50000 50000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 -73 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -10 -8
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -15 1 -6 -3 -4 5 -6 7 -8 9 4 8 -2 2
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -164 -10 -9 -7 -6 -5 -3 -9 -100 -2 -1 -5 -7
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 -8 -3 1 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -8 1 -2 3 -4 5 -6 7 -8 4 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -100 -100 50 -50 100 -100 50 2 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -2 1 -1 1 -1 1 -1 1 -1 1 -1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -90 -10 20 -30 40 -50 60 5 80 -90 100 80 80
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 -100 50 -50 100 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 -8 1 -4 5 -6 7 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 -90 -10 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 0 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -66 -10 -9 -8 -6 -5 -4 -3 -2 -8 -1 -10
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 -90 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100 20
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -1 1 0 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -100 50 -50 100 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 -11 -2 3 -4 5 -6 7 -8 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 -30 1 -30 1 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -149 -4 -10 -30 40 -50 60 -70 -70 80 -89 100
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 -2 1 -1 1 -1 1 -1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -90 -9 -9 20 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 -1 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 -9 -1 2 4 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 -100 10 -20 30 -40 3 50 -60 70 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -8 1 -4 30 5 -6 7 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 -50129 -10 -29 -30 -50000 -30 40 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 -119 -10 -9 -8 -7 -5 -60 -3 -9 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -8 -3 1 -2 3 -4 5 -6 7 -8 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -100065 -10 -9 -8 -7 -6 -5 -100000 -4 -3 -2 -2 -9
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -20 1 1 -1 1 -1 1 -1 1 -20 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -11 -2 3 -4 50000 5 -6 7 -8 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 -150010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 -10 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -100 10 -20 30 -40 50 70 -80 90 -100 50
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -66 -10 -9 -8 -7 -6 -5 -4 -3 -9 -2 -2 -1
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -47 -10 -9 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -71 1 -70 -1 1 1 -1 1 -1 1 -1 2 -1
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 -100 10 10 -20 30 -40 50 -60 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 -125 3 -8 -9 -8 -7 -5 -60 -3 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 -110 -10 -30 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -1 1 -1 1 1 -1 1 -1 1 7 2 -1
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 1 -1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 -76 -7 -10 -9 -8 -7 -6 -5 -4 -9 -2 -1 -8
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 -9 -1 2 -3 4 -5 6 -7 8 -9 10 -7 10
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -33 1 -29 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -90 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100 80 20 -50
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 -2 -1 1 -1 1 -1 1 -1 1 -1 1 -1 0 -1 1 -1
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 -90 -10 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 -1 100000 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 -101 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 49 -50 100 -100 50 -50 100 100
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 -63 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -8
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 -90 -8 -9 20 -30 21 40 -50 80 80 -90 100 20 80
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 -8 -4 6 5 -6 7 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 -71 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -8 -8
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -2 1 -1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -1 1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -65 -10 -9 -8 -1 -7 -6 -5 -4 -3 -2 -1 -9
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -90 -9 -10 -30 -30 40 -50 0 60 81 -90 100
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 -111 10 -20 30 -40 3 50 -60 70 -21 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 -50128 -10 -28 -30 -50000 -30 40 -50 60 -70 80 -90
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -16 -1 2 -3 4 -5 6 -7 8 -7 -9 10 -7
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 -8 -3 2 1 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 -63 1 -30 -29 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 -14 -2 -3 -4 50000 5 -6 7 -8 -3 2 -1 4 -8
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 -77 -10 -9 -8 -7 -6 -5 -4 -3 -9 -2 -2 -1 -6 -5
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 -8 -3 1 -2 3 -4 5 -6 7 -8 4 -3 2 -1 -1
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -3 1 30 1 -1 1 -1 -1 0 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 -100 30 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 49 -50 100
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -2 1 -1 1 -1 -1 1 1 -1 1 -1 1 -1 90 0 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -1 100000 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -2 2 1 -1 1 1 -1 1 -1 1 -1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 6 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 -29 1 -29 3 4 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 -100010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -10 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 -156 -10 -9 -7 -6 -5 -3 -9 -100 -1 -1 -5
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 -90 -8 -9 20 -30 40 -50 -9 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -167 -10 -10 -9 -7 -6 -5 -3 -9 -100 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 -10 1 50 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -14 -3 1 -2 3 5 -6 -8 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -250000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 -188 -9 -10 -30 -30 40 -90 -50 0 81 -90 100
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -14 1 -2 3 -4 4 -6 7 -8 4 -3 2 -1 -8
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 -150010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -10 100000 -50000 50000 -100000 -50000
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 -33 1 -1 1 -1 1 -1 -1 1 -1 1 -1 -30 -1
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 -55 -10 -9 -8 -1 -7 -6 -5 -4 -3 -2 100000 -1 -9
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -14 -2 3 -4 5 -6 7 -8 -3 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 -70 -8 -9 20 -30 40 -50 60 -70 80 100
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -4 0 -1 1 1 -2 -1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -100 -10 -9 -8 -7 -6 -5 -4 -3 -29 -2 -1 -8 -8
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 -71 1 -70 -1 1 1 0 -1 1 -1 0 -1 2 -1
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 -90 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100 100
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 -2 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 0 -1 1 -1
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -46 -10 -9 -8 -1 -7 -6 -5 49 -3 50000 -2 100000 -1 -9
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -90 20 -30 40 -50 -9 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -11 60 3 -4 50000 5 -6 7 -8 -3 2 -1 60
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 -90 -30 -9 20 -30 40 -50 80 -70 80 -90 100 20
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 -51 -10 -9 -7 -6 -5 -3 -9 6 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 -188 -9 -10 -30 40 -90 -50 0 81 -90 -30
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 -100 10 -20 30 50 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -2 1 -1 1 1 -1 0 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -7 -1 2 -3 4 -5 6 -7 8 10 -7
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -12 -2 3 -4 50000 5 -6 7 -8 -3 2 -1 4 -6
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -1 1 0 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -20 1 1 -1 1 1 -1 1 -20 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 -50160 -9 -9 20 -30 40 -50 60 -70 -50000 -90 100 40
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -199 50 -50 100 -100 -99 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -200010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -10 100000 -50000 50000 -100000 -50000 -50000
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 -180 -10 -30 -30 40 -50 60 -70 -90 100 -10
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -34 1 -1 1 -1 1 -1 -1 1 -1 1 -1 -30 -1 -1
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 -100154 -10 -89 -9 -8 -7 -6 -5 -100000 -4 -3 -2 -2 -9
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 -162 -10 -9 -8 -7 -6 -5 -4 -99 -3 -2 -1 -8
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -61 -3 2 1 -2 3 -4 -50 -6 7 -8 9 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -22 -1 2 -3 4 -5 6 -7 8 -7 -9 10 -7 -9
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 -72 1 -1 1 -1 1 -1 1 1 -1 1 -30 1 -1 90 0 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -101 30 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -101 50 49 -50 100
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -65 3 -8 -9 -8 -7 -5 -3 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -100 10 -20 30 -40 3 50 21 70 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 -209 10 -20 30 -40 50 70 -80 -29 -100
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 -100 10 -20 30 -40 3 50 -60 70 -80 90 10 -100
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -126 3 -8 -9 -9 -7 -5 -60 -3 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 -3 1 -1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 0 -1 1 -1 1 -1 1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -199 50 -50 100 -100 -99 50 100 -100 50 -50 100 -100 50 -50 100 50 -50 100
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 -60 -10 -2 -8 -7 -6 -5 -4 -3 -9 -2 -1 -2 -1
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -72 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 0 1 -1 1 -1 -70 -1 1 -1 1 1 -1 1 -1 1 -1 1 0 1 1 -1
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -80 10 -20 30 -40 50 -60 70 -80 90 10
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -123 3 -8 -9 -9 -7 -5 -60 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 -2 1 -1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 -9 -1 2 -3 4 -5 6 -7 8 -9 10 8
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -3 1 0 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 -2 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -1 100000 1 -1 1 -1 1 -1 1 2 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 -100 2 -1 0 1 1 -1 1 -100 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 -8 -3 1 -2 3 -4 5 -6 7 -8 9 4 -3 2 -1 9
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 -73 -10 -9 -8 -7 -6 -5 -4 -3 -2 -8 -1 -10
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -6 1 -1 1 1 -1 1 -1 1 -6 2 -1
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -3 -1 -1 1 -1 0 1 -1 1 -1 1 -1 1 -1 0 -1 1 -1
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -114 3 -8 -9 -7 -5 -60 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 -163 -10 -9 -7 -6 -5 -9 -9 -100 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 50
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -45 -10 -8 -7 -6 -5 -4 -3 -2 50 -1 -8
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 -20 1 1 -1 1 -1 1 -1 1 49 -20 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 -90 -8 -9 20 -30 40 -50 60 80 -70 80 -90 100 -50
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 -8 1 -2 3 5 -6 7 -8 4 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -8 1 -2 3 3 -4 4 -6 7 -8 9 4 -3 2 3 -1
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -13 -1 2 -3 4 -6 -5 6 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 -8 -3 1 -2 3 -4 5 -6 7 -8 5 2 -1
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -46 -10 -9 -7 -6 -5 -4 -3 -2 50 -1 -8
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -90 -10 50 -30 -5 40 -50 60 -70 81 -90 100
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -70 -8 -9 20 40 -50 60 -70 80 100
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 -121 -100 50 -21 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 50
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -101 1 -1 1 1 -1 0 -99 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -166 -10 -10 -9 -7 -6 -5 -3 -9 -100 -2 -1 -4
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -90 -9 20 -30 40 -50 60 -70 80 -90 100 -30 -30 -30
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 -56 -10 -9 -7 -6 -5 -4 -3 -9 -2 -1
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -197 -10 -30 -50 60 -70 -7 -90 100
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 -100 10 -20 30 -40 50 70 -79 90 -100 50
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -88 1 2 2 5 -80 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 -8 -4 6 5 -6 6 -8 9 4 -2 2 -4
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -100 50 -50 100 -100 50 100 -100 50 -50 100 50 -50 49 100 -100 50 -50
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -93 1 -1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 -89 -1 1 -1 0 -1 1 -1 1 -1 1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 -71 -70 -1 1 0 -1 1 -1 1 -1 2 -1
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -6 -3 1 -2 5 -6 4 -3 2 -1 -1
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 -46 -10 -9 -7 -6 -5 -4 -3 -2 50 -1 9 9
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 -2 1 -1 1 1 -1 1 -1 1 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 -6 1 -1 1 1 -1 1 -1 1 -6 2 -1 -1
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -90 -8 -9 -30 40 -50 60 80 -70 80 -90 100 100
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -100163 -10 -89 -9 -8 -7 -6 -5 -100000 -4 -3 -2 -2 -9 -9
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 -121 -100 50 -21 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 51
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 -124 3 -8 -9 -8 -7 -5 -60 -3 -2 -1 -5 -8 -8
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 -4 -1 1 -1 0 1 -1 1 -1 1 -1 -2 1 -1 0 -1 1 -1
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 -14 1 3 -4 5 -6 7 -6 -8 9 4 -2 2 5
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -100 10 -20 30 -40 50 70 -80 90 -100 50 50
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 -197 -10 -30 -50 60 -70 -7 -90 100 -70
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 -225 -10 -9 -7 -6 -5 -3 -70 -100 -2 -1 -5 -7
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 -70 -8 -9 20 40 -50 60 -70 80 100 -9
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 -100 50 -50 100 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 99 50
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 -100 1 -1 1 -1 1 -1 1 1 -1 1 0 -99 -1 90 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 -1 1
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 -2 1 -1 1 1 -1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -8 100000 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 90 0 1 -7 -1 1 -1 1 0 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 -50001 1 1 -1 1 -50000 -1 1 -1 1 0 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 -120 -10 -9 -7 -6 -3 -70 -2 -1 -5 -7
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 -100 1 -1 -1 1 -1 1 1 -1 1 0 -99 -1 90 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 -1 1
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 -150010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 50000 100000 -50000 -10 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 -83 -1 1 -1 0 1 -1 1 -1 1 -1 -2 1 -1 0 -1 1 -79 -1
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 -250021 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -21 -100000 100000 -50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 -16 -1 2 -3 4 -5 6 -7 8 -7 -9 10 -7 4 10
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 -112 10 -20 30 -21 -40 50 -60 70 -21 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 -8 1 -4 30 5 -6 7 -8 9 4 -2 50
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 -14 1 -2 3 -4 4 100 7 -8 4 -3 2 -1 -8
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 -162 10 -20 30 -21 -40 -60 70 -21 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -70 -8 20 40 -50 60 -70 80 100
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 -50092 100 -10 -30 -50000 -30 40 -50 60 -70 -2 80 39 -90 100 100
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -24 1 1 -1 1 -1 1 -1 1 -20 1 -1 1 -1 -4 1 -1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 -216 3 -8 -9 -9 -7 -5 -90 -60 -3 -9 -2 -1 -5 -8
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 -154 -10 -9 -8 -7 -6 -5 -4 -99 -3 -2 -1 30 -8
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 -16 60 3 -4 5 -6 7 -5 -8 -3 2 -1 60
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 -50060 -10 -9 -7 -7 -6 -5 -4 -50000 -2 -2 -8
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 -177 -10 -9 -7 -6 -5 -9 -9 -100 -2 -1 -5 -5 -9
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 -9 -1 2 4 -5 6 39 -7 8 -9 10
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 -71 1 0 -70 -1 1 1 0 1 -1 100000 -1 2 -1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 -269 -10 -30 -30 40 -50 60 -70 -89 -90 100 -10
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 -101 30 -100 50 -50 100 -100 50 100 -100 50 -50 100 51 -100 50 -50 100 -101 50 49 -50 100 30
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 -2 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 -70 -1 2 -3 4 -5 6 -7 8 -9 10 -70
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 -90 20 -30 40 -9 60 -70 80 -90 100 100
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -73 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 -70 -1 1 -1 -1 1 -1 1 -1 1 0 1
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 -15 1 -6 -3 -4 5 -6 7 -8 9 4 8 -2 2 -6
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -90 -10 50 -30 -5 40 -50 60 50 -70 81 -90 100
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 -37 -10 -9 -7 -6 -5 5 -3 -2 50 -1 -8
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 -8 1 -2 3 -4 5 -6 7 -8 4 -3 2 4
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -210 3 49 -9 -9 -7 -5 -90 -60 -3 -9 -2 -1 -7 -8
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -58 -1 2 -3 4 -5 6 -50 8 -7 -9 10 -7
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 -8 1 -4 30 5 -6 7 -8 9 4 -2 50 1
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0 -1 1
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 -197 -10 -30 -50 60 -70 -7 -90 100 100
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 -93 1 -1 -1 1 -1 1 -1 1 1 2 -1 1 -1 1 -1 90 -1 -89 -1 1 -1 0 -1 1 -1 1 -1 1 -1 -1 1 1
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 -100 10 -20 30 70 -78 90 -100 50
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 -79 -70 -1 1 0 -1 -8 1 -1 1 -1 2 -1
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 -8 -3 1 -2 3 -4 5 -6 7 -8 9 4 -3 -1
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 -2 1 -1 1 -1 -1 1 1 -1 1 -1 1 -1 90 0 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0 0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -90 20 -30 40 -9 60 -70 39 80 -90 100 100 -90
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 -5 -1 0 -1 0 1 -1 1 -1 1 -1 -2 1 -1 0 -1 1 -1
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -10 -3 1 -2 -4 5 -6 7 -8 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 -78 100000 1 -1 1 -2 -1 1 -1 1 -1 1 -1 1 -1 90 0 1 -7 -1 -70 1 -1 1 0 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 -1 100000 1 -1 1 1 -1 1 2 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 -8 1 -4 30 5 100000 -6 7 -8 9 4 -2 50
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 -106 -1 2 -3 4 -5 6 -7 -90 -9 10
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 -50092 100 -10 -30 -50000 -30 40 -50 60 -70 -2 80 39 100 100
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 -200010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -10 100000 -50000 50000 -100000 -50000 -50000 50000
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 -90 -8 -9 20 -30 40 -50 60 80 -9 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 -100 10 -20 30 1 70 -78 90 -100 50
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 -20 1 -1 1 1 -1 1 -20 1 -1 21 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 -158 -10 -9 -7 -6 -5 -9 -9 -100 -2 -1
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 -27 -9 -7 -6 -5 5 -2 50 -1 -8
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 -4 1 -1 1 -1 1 -1 -1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -109 -10 -9 -8 -7 -5 -60 -3 1 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 -2 1 -1 -1 1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 -100 10 -4 -20 30 -40 50 70 -80 90 -100 50
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 -70 -8 -9 40 -50 60 -70 100 -50
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 -15 1 -6 -3 -4 5 -6 7 -8 9 4 8 -2 2 9
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 -16 -1 2 4 -5 6 -7 8 -7 -9 10 -7 4 10 2
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 -2 1 -1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 -100 -20 30 50 70 -80 90 -100
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -78 100000 1 -1 1 -2 -1 1 -1 1 -1 1 -1 1 -1 90 0 1 -7 -1 -70 1 -1 1 100000 0 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -320 -100 50 -21 -50 100 -100 50 -50 -99 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 50
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -1 100000 1 -1 1 99 -1 1 2 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 -250000 100000 -50000 50000 100000 -50000 50000 -100000 100000 -50000 50 50000 -100000 100000 -50000 50000 -100000 100000 -50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 -200013 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 -10 100000 -3 -50000 50000 -100000 -50000 -50000
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 -20 1 1 -1 1 1 -1 1 -20 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 -76 -10 -9 -8 -6 -5 -4 -3 -2 -1 -10 -8 -10
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -8 1 -2 3 5 -6 7 -8 4 -3 2 -1 4 -2 4
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 -209 10 -20 30 -40 50 70 -80 -29 -100 50 -29
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 -9 -1 2 -3 4 -5 6 -7 8 -9 10 -7 10 2
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 -174 1 -1 1 -1 1 -1 1 1 -1 1 0 1 -1 90 0 1 -1 1 -1 -70 -1 -101 -1 1 -1 1 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 -20 1 1 1 -1 1 -20 1 -1 21 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 -9 -1 2 -3 4 -5 6 -7 8 -9 10 6 4
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -5 1 1 -1 1 -1 1 -1 1 1 -1 1 -1 -4 1 -1
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 -70 -10 50 -30 -5 40 -50 60 -70 81 -2 100
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 -159 -10 -9 -7 -6 -5 -3 -9 -100 -2 -1 -7
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 -68 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -10 -3
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 -199 50 -50 100 -100 -99 50 100 -100 50 -50 100 -100 50 -50 100 50 -50 100 -100
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 -80 10 -20 30 50 -60 70 -80 90 10
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 -135 3 -8 -9 -8 -7 -5 -60 -3 -9 -2 -1 -5 -8 -5 -5
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 -1 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 -2 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 -1 1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 -9 -1 2 -3 4 -5 6 -7 8 -9 10 -7 10 2 10
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 -50168 -9 -9 20 -30 40 -50 60 -70 -8 -50000 -90 100 40 -8
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 -150 40 50 -30 -5 40 60 -70 -71 81 -90 100
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 -57 -1 2 4 -50 -5 6 -7 8 -9 10 -7 10 2
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 -149 -10 -30 40 -50 60 -70 -70 80 -89 60
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 -132 100 -10 -30 -30 -50 60 -70 -2 80 39 100 100 -30
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 -100030 10 -101 -20 30 1 70 -100000 90 -100 50
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 -11 60 3 -4 50000 5 -6 7 -8 -3 2 -1 60 2
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 -3 -1 1 -1 1 -1 1 -1 1 -1 1 -1 0 -1 0 -1
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 -90 -9 -9 20 -30 40 -50 60 -70 80 -90 100 -30
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -112 10 -20 30 -21 -40 50 -60 70 -21 -80 90 -100 10 10
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 -78 100000 -1 1 -2 -1 1 -1 1 -1 1 -1 1 -1 90 0 1 -7 -1 -70 1 -1 1 0 1 -1 2 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 -17 1 50 3 -4 -10 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -106 -8 -49 -9 -30 40 -50 60 80 -70 80 -90 100 100
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 -100 30 -100 50 -50 100 -100 50 -50 100 -100 80 50 -50 100 -100 50 -50 100 -100 50 49 -50 100
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 -100 50 -50 100 -100 50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 99 50 -50
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 -8 1 -3 -4 5 1 -6 7 -8 9 4 -2 2 9
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 -120 -8 -9 40 -50 60 -70 -50
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 -14 -4 6 5 -6 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 -250000 100000 -50000 50000 100000 -50000 50000 -100000 100000 -50000 50 50000 -100000 50000 100000 -50000 50000 -100000 100000 -50000 -100000 -100000
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 -46 -10 -9 -7 -6 -5 -4 -3 -2 50 -1 -8 -6
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 -1 1 -1 21 1 -1 1 -1 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 -79 -70 -1 1 0 -1 -8 1 -1 1 -1 2 -1 -1
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 -74 1 -1 1 -1 1 -1 1 1 -1 1 -1 1 -1 90 0 0 1 -1 1 -1 -70 -1 1 -1 1 -1 1 -2 -1 1 -1 1 0 1 1 -1
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 -20 1 -1 1 1 -1 1 -20 1 -1 21 10 -1 1 -1
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 -7 -1 2 -3 4 -5 6 -7 10 -7
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 -8 1 30 5 -6 7 -8 9 4 -2 50
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 -43 1 -29 3 -4 5 -6 7 -8 9 -10 -10
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 -91 1 -1 -1 1 -1 1 -1 1 1 2 -1 1 -1 1 -1 90 -1 -89 0 1 -1 0 0 1 -1 1 -1 1 -1 -1 1 1
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 -153 10 -20 -21 -40 50 -60 70 -21 -21 -80 90 -100 10
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 -2 1 -1 1 1 -1 -1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 -10 2 1 -1 1 1 -1 -8 1 -1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 -34 -10 -9 -8 -1 -1 -5 49 -3 50000 -9 -2 100000 -1 -9
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 -70 -8 20 -30 40 -50 60 -70 80 100
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 -201 10 -20 30 -21 -39 50 -60 70 -21 -80 90 -100 10 -100
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 -2 1 -1 1 -1 1 -1 1 -1 1 2 -1 1 -1 1 -1 1 -1 1 -1 1 -1 1 81 1 -1 1 -1 1 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 -199 50 -50 100 -100 -99 50 100 -100 50 -50 100 -100 50 -50 100 50 -50 100 50
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 -9 1 -1 1 -1 1 -1 1 0 -1 -7 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 -11 60 3 -4 50000 5 -6 7 -8 -3 2 -1 60 2 -6
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 -165 -10 -10 -9 -7 -6 -5 -3 -8 -100 -2 -1 -4
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 -1 1 -1 1 0 -1 1 1 -1 1 -1 1 -1 90 0 1 1 -1 1 -1 1 -1 1 -1 1 -1 1 -1 89 1 0
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 -10 1 -2 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 -99773 100 -10 -30 -50000 -30 40 -50 60 -70 -2 80 39 100 100 -50000
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 -8 -4 6 5 -6 7 -8 9 4 -2 2 -6
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 -195 -1 2 -71 4 -5 6 -50 8 -7 -9 -71 10 -7
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 -50 -8 101 -8 20 40 -50 60 80 100 -9
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 -90 -30 -9 20 -30 40 -50 80 80 -90 100 20
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 -142 3 -8 -9 -9 -7 -5 -60 -3 -9 -2 -1 -5 -8 3 -9 -2 -8
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 -107 89 -10 -9 -7 -6 -3 -70 -2 49 -5 -7
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 -8 100000 1 -1 1 -1 1 -1 1 -1 1 -1 1 -2 -1 90 0 1 -7 -1 1 -1 1 0 1 -1 2 -1 1 -1 1 -1 0 100000
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 -113 -10 -9 -8 -7 -5 -60 -3 -9 -2 30 -5
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 -39 1 1 -1 1 -1 1 -1 1 -20 1 -1 -19 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 -79 -10 -9 -8 -7 -6 -5 -4 -3 -2 -8 -1 -10 -6
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 -180 10 -20 30 -40 3 50 -60 70 -80 -100 10
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 -100 20 -30 -50 60 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 -9 -1 2 80 -3 4 -5 6 -7 8 -9 10 8 -7
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 -50056 -10 -9 -7 -7 -6 -5 -50000 -2 -2 -8
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 -150 -10 -10 -6 -5 -3 -9 -100 -2 -1 -4
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 -183 3 -8 -9 -9 -7 -5 -60 -9 -2 -1 -5 -8 -60
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 -99 -10 -30 -30 40 -50 60 -70 81 -90
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 -90 20 -50 60 -70 80 -90 100 20
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 -20 1 1 -1 1 -1 1 -1 1 49 -20 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 -201 10 -20 30 -21 -39 50 70 -21 -80 90 -100 10 -100 90
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 -16 -1 2 80 -3 4 -5 6 -7 8 -9 10 8 -7 -9
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 -8 1 -4 6 -6 7 -8 9 4 -2 2
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 -80 10 -20 30 50 70 -80 90 90
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 -8 -3 21 1 -2 3 5 -6 7 -8 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 -16 60 3 -4 5 -6 7 -5 -8 -3 2 -1 60 -6 3
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 -100 10 -20 30 -40 3 50 21 70 -80 89 -100 10
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 -100 10 -20 30 50 70 90 -100
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 -8 -3 1 -2 3 -4 5 -6 7 -8 5 2 -1 -1
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 -150 -100 50 -50 100 -100 50 -50 100 -100 50 -50 100 -100 50 -50 -50 100 -100 50 -50 100 50
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 -159 -10 -10 -9 -7 -6 -5 -3 -9 -100 7 -1 -5
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 -90 -8 -9 20 -30 40 -9 60 89 -70 80 -90 100
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 -49 1 -1 1 1 -1 80 1 -1 1 -49 2 -1
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 -2 21 -1 1 1 -1 0 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 -15 -3 21 1 -2 3 5 -8 -6 7 -8 4 -3 2 -1
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 -185 3 -8 -9 -8 -7 -5 -60 -3 -9 -2 -1 -5 -8 -60
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 -90 20 -31 40 -9 60 -70 80 -90 100 100 -90
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 -14 -2 6 -4 5 -6 7 -8 -3 -3 2 -1 4
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 -90 20 -8 -10 20 -30 40 -50 60 80 -70 80 -90 100 80 20 -50
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
  check 1009 -150010 100000 -50000 50000 -100000 100000 -50000 50000 -100000 50000 100000 -50000 -10 -100000 100000 -50000 50000 -100000 100000 -50000 50000 -100000 100000
  [ $? -eq 0 ] && echo "ok 1009 HEP_OK_TOKEN"
  check 1010 -50096 -40 -10 -9 -7 -7 -6 -5 -50000 -2 -2 -8
  [ $? -eq 0 ] && echo "ok 1010 HEP_OK_TOKEN"
  check 1011 -111 10 -20 30 -21 -40 50 -60 50000 70 -21 -80 90 -100 10 10
  [ $? -eq 0 ] && echo "ok 1011 HEP_OK_TOKEN"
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
