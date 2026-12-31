source ./solution.sh

# check CASE [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local expected="$*" got status
  got=$(strange_sort_list "${args[@]}")
  status=$?
  if (( status != 0 )); then
    echo "case $c: exit status $status, got [$got], expected [$expected]"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    echo "case $c: got [$got], expected [$expected]"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 1 2 3 4 -- 1 4 2 3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 5 6 7 8 9 -- 5 9 6 8 7
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 1 2 3 4 5 -- 1 5 2 4 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 5 6 7 8 9 1 -- 1 9 5 8 6 7
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 5 5 5 5 -- 5 5 5 5
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 --
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 1 2 3 4 5 6 7 8 -- 1 8 2 7 3 6 4 5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0 2 2 2 5 5 -5 -5 -- -5 5 -5 5 0 2 2 2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 111111 -- 111111
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -5 0 5 10 -- -5 10 0 5
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 10 9 8 7 6 5 -- 5 10 6 9 7 8
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 2 4 6 8 10 12 -- 2 12 4 10 6 8
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 1 3 5 2 4 6 -- 1 6 2 5 3 4
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 100 200 300 150 75 35 10 -- 10 300 35 200 75 150 100
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 8 4 2 6 10 -- 2 10 4 8 6
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 2 1 4 3 6 5 -- 1 6 2 5 3 4
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 -1 0 1 2 3 4 -- -1 4 0 3 1 2
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 8 8 8 8 -- 8 8 8 8
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 1 -- 1
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 10 9 8 75 6 5 -- 5 75 6 10 8 9
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 -5 0 150 5 -- -5 150 0 5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 10 9 8 150 6 5 -- 5 150 6 10 8 9
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 -5 0 5 10 -5 -- -5 10 -5 5 0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 8 4 2 6 10 2 -- 2 10 2 8 4 6
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 0 5 10 -5 -- -5 10 0 5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 1 3 5 2 4 6 2 -- 1 6 2 5 2 4 3
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 100 151 200 300 150 75 35 10 -- 10 300 35 200 75 151 100 150
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 0 -- 0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -5 0 150 -- -5 150 0
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 -5 0 150 5 150 -- -5 150 0 150 5
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 4 10 9 75 5 5 -- 4 75 5 10 5 9
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 3 -- 3
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -5 0 5 151 -- -5 151 0 5
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -5 151 4 9 -5 -- -5 151 -5 9 4
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 2 4 6 8 1 10 12 -- 1 12 2 10 4 8 6
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -5 4 150 5 150 -- -5 150 4 150 5
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 100 200 300 150 75 35 10 300 -- 10 300 35 300 75 200 100 150
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -5 151 4 9 -5 151 -5 -5 -- -5 151 -5 151 -5 9 -5 4
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 10 9 8 10 150 6 5 -- 5 150 6 10 8 10 9
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -5 -1 0 5 10 75 -5 -- -5 75 -5 10 -1 5 0
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 -5 0 5 -- -5 5 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 8 4 2 6 10 2 2 -- 2 10 2 8 2 6 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 10 9 8 10 150 6 5 8 -- 5 150 6 10 8 10 8 9
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 2 1 4 3 6 5 5 -- 1 6 2 5 3 5 4
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -1 -1 1 2 3 4 -- -1 4 -1 3 1 2
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 200 300 150 75 35 10 300 -- 10 300 35 300 75 200 150
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -1 0 2 3 4 -- -1 4 0 3 2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 10 9 8 10 150 6 -- 6 150 8 10 9 10
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 8 8 8 -- 8 8 8
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 0 0 75 0 -- 0 75 0 0
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 200 300 150 35 100 -- 35 300 100 200 150
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 200 300 150 35 100 35 -- 35 300 35 200 100 150
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -5 0 150 12 150 -- -5 150 0 150 12
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 10 9 8 10 150 6 5 10 -- 5 150 6 10 8 10 9 10
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 10 9 8 10 149 3 5 10 -- 3 149 5 10 8 10 9 10
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 4 10 8 75 5 5 -- 4 75 5 10 5 8
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 8 8 8 9 8 -- 8 9 8 8 8
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 8 8 8 8 149 8 -- 8 149 8 8 8 8
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 200 300 200 35 100 -- 35 300 100 200 200
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 -1 3 0 2 1 2 3 4 -- -1 4 0 3 1 3 2 2
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -5 0 5 0 -- -5 5 0 0
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 4 -5 9 75 5 5 -- -5 75 4 9 5 5
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 0 5 9 10 -- 0 10 5 9
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -5 4 35 150 5 150 -- -5 150 4 150 5 35
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 7 3 -- 3 7
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 2 4 3 5 -- 2 5 3 4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 100 151 200 300 150 75 35 101 10 -- 10 300 35 200 75 151 100 150 101
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -5 1 5 0 -- -5 5 0 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 100 151 200 300 150 75 35 10 75 -- 10 300 35 200 75 151 75 150 100
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -5 -1 0 5 149 10 -5 -- -5 149 -5 10 -1 5 0
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 4 35 150 6 150 -- 4 150 6 150 35
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 -1 0 2 4 -- -1 4 0 2
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 4 3 -- 3 4
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 0 300 100 35 -- 0 300 35 100
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 1 4 4 5 4 -- 1 5 4 4 4
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 100 200 300 9 150 75 35 10 -- 9 300 10 200 35 150 75 100
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 100 151 200 300 150 75 35 10 99 75 35 -- 10 300 35 200 35 151 75 150 75 100 99
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -1 0 1 2 3 4 2 -- -1 4 0 3 1 2 2
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -5 0 5 10 -5 -5 -- -5 10 -5 5 -5 0
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 100 200 150 75 35 10 300 -- 10 300 35 200 75 150 100
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 8 8 149 8 8 -- 8 149 8 8 8
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 8 4 35 150 5 150 35 -- 4 150 5 150 8 35 35
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -1 200 3 -- -1 200 3
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 100 151 200 300 75 35 10 75 -- 10 300 35 200 75 151 75 100
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -5 149 0 150 5 -- -5 150 0 149 5
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -1 0 1 2 149 4 4 -- -1 149 0 4 1 4 2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -5 4 150 5 150 150 -- -5 150 4 150 5 150
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 8 4 35 150 5 149 35 35 5 -- 4 150 5 149 5 35 8 35 35
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 4 35 150 6 6 150 -- 4 150 6 150 6 35
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 4 35 150 6 150 150 35 -- 4 150 6 150 35 150 35
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 8 8 8 9 8 8 -- 8 9 8 8 8 8
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 150 8 4 35 150 5 149 35 35 5 150 -- 4 150 5 150 5 150 8 149 35 35 35
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 99 7 3 -- 3 99 7
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 -5 4 150 5 101 -- -5 150 4 101 5
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 100 200 300 150 75 35 301 10 75 -- 10 301 35 300 75 200 75 150 100
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 -5 0 5 -1 -- -5 5 -1 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 3 -1 0 3 -- -1 3 0 3
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 4 35 150 150 -- 4 150 35 150
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 -1 101 0 2 1 2 3 4 300 2 -- -1 300 0 101 1 4 2 3 2 2
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 8 4 35 150 149 35 35 5 -- 4 150 5 149 8 35 35 35
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 10 9 8 150 6 5 8 -- 5 150 6 10 8 9 8
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 11 9 8 7 6 5 9 -- 5 11 6 9 7 9 8
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -1 -1 1 2 3 4 1 -- -1 4 -1 3 1 2 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 4 35 5 6 150 150 35 -- 4 150 5 150 6 35 35
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 101 200 300 150 75 35 10 300 35 -- 10 300 35 300 35 200 75 150 101
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 100 8 8 8 8 -- 8 100 8 8 8
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 100 200 299 150 75 35 10 -- 10 299 35 200 75 150 100
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 5 10 15 20 25 30 -- 5 30 10 25 15 20
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 30 25 20 15 10 5 -- 5 30 10 25 15 20
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 10 -5 0 15 -10 -15 -- -15 15 -10 10 -5 0
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -15 -10 0 10 15 -5 -- -15 15 -10 10 -5 0
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 2 4 6 8 10 12 14 16 -- 2 16 4 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 2 16 4 14 6 12 8 10 -- 2 16 4 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 -10 0 10 20 30 40 50 60 70 80 -- -10 80 0 70 10 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -10 80 0 70 10 60 20 50 30 40 -- -10 80 0 70 10 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 3 2 1 4 7 6 5 -- 1 7 2 6 3 5 4
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 -1 0 -3 5 3 2 1 10 7 -- -3 10 -1 7 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 2 4 6 8 10 12 14 16 4 -- 2 16 4 14 4 12 6 10 8
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 50 -10 80 0 70 10 60 20 50 30 -- -10 80 0 70 10 60 20 50 30 50
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 30 25 21 15 10 5 -- 5 30 10 25 15 21
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 1 25 21 15 10 5 -- 1 25 5 21 10 15
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 0 25 21 15 80 5 -- 0 80 5 25 15 21
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -10 80 12 70 10 60 20 50 30 40 -- -10 80 10 70 12 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 7 2 16 4 14 6 12 8 10 -- 2 16 4 14 6 12 7 10 8
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -10 80 12 70 10 60 20 50 49 51 40 -- -10 80 10 70 12 60 20 51 40 50 49
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 5 10 14 21 25 30 -- 5 30 10 25 14 21
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 50 -10 80 0 70 10 60 20 50 30 30 -- -10 80 0 70 10 60 20 50 30 50 30
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 7 2 16 7 4 14 6 12 8 10 6 -- 2 16 4 14 6 12 6 10 7 8 7
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 -10 80 0 70 10 60 50 30 30 -- -10 80 0 70 10 60 30 50 30
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -10 79 80 12 70 10 60 20 50 30 40 -- -10 80 10 79 12 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 7 2 16 14 6 10 12 8 10 -- 2 16 6 14 7 12 8 10 10
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 1 25 21 15 10 5 10 -- 1 25 5 21 10 15 10
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -15 -10 0 10 15 -5 -5 -- -15 15 -10 10 -5 0 -5
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 -10 80 0 70 10 60 20 50 30 40 -10 -- -10 80 -10 70 0 60 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 10 -5 0 15 -10 -15 -15 -- -15 15 -15 10 -10 0 -5
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -15 -10 0 10 3 -5 -- -15 10 -10 3 -5 0
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -10 80 12 70 10 60 20 50 30 40 40 -- -10 80 10 70 12 60 20 50 30 40 40
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 7 16 14 6 9 12 8 10 -- 6 16 7 14 8 12 9 10
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 30 26 21 15 10 5 -- 5 30 10 26 15 21
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 30 25 21 15 10 5 21 -- 5 30 10 25 15 21 21
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -10 80 12 70 10 60 20 50 30 40 40 10 -- -10 80 10 70 10 60 12 50 20 40 30 40
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 7 2 16 7 4 14 6 8 10 6 -- 2 16 4 14 6 10 6 8 7 7
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 10 20 25 79 30 -- 10 79 20 30 25
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 30 25 21 15 10 5 21 25 -- 5 30 10 25 15 25 21 21
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 5 10 14 21 25 30 10 -- 5 30 10 25 10 21 14
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 7 2 16 7 4 14 6 10 6 -- 2 16 4 14 6 10 6 7 7
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 50 -10 80 0 70 10 60 21 50 30 0 -- -10 80 0 70 0 60 10 50 21 50 30
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 10 -5 0 15 -10 -15 -15 -5 -- -15 15 -15 10 -10 0 -5 -5
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 0 25 12 21 15 80 5 -- 0 80 5 25 12 21 15
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -1 0 -3 5 3 2 1 1 7 -- -3 7 -1 5 0 3 1 2 1
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 -10 80 12 14 70 10 60 9 20 50 30 30 40 40 40 -- -10 80 9 70 10 60 12 50 14 40 20 40 30 40 30
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 4 6 8 10 12 14 16 -- 4 16 6 14 8 12 10
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 30 25 21 15 10 5 21 21 -- 5 30 10 25 15 21 21 21
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 25 -10 80 0 70 10 60 50 30 30 80 30 -- -10 80 0 80 10 70 25 60 30 50 30 30
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 50 -10 80 0 70 9 60 20 50 30 30 -- -10 80 0 70 9 60 20 50 30 50 30
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 1 24 25 21 15 10 5 -- 1 25 5 24 10 21 15
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -10 80 0 70 10 60 20 50 30 40 60 -- -10 80 0 70 10 60 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 30 25 21 15 10 4 -- 4 30 10 25 15 21
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 6 6 -- 6 6
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -1 0 -3 5 3 2 1 10 7 -3 -- -3 10 -3 7 -1 5 0 3 1 2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 1 24 25 21 15 10 5 21 -- 1 25 5 24 10 21 15 21
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -10 80 0 70 10 60 20 50 30 40 -10 80 -- -10 80 -10 80 0 70 10 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -15 -10 0 10 15 -5 15 -- -15 15 -10 15 -5 10 0
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 -10 80 0 -1 10 51 20 50 30 40 -- -10 80 -1 51 0 50 10 40 20 30
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 25 80 0 70 10 60 50 30 30 80 30 -- 0 80 10 80 25 70 30 60 30 50 30
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -10 80 12 14 70 10 60 20 50 30 30 40 40 40 -- -10 80 10 70 12 60 14 50 20 40 30 40 30 40
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 69 50 -10 80 0 70 10 60 20 50 30 -- -10 80 0 70 10 69 20 60 30 50 50
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 10 -5 0 15 -16 -10 -15 -15 -5 -- -16 15 -15 10 -15 0 -10 -5 -5
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 7 2 7 4 14 6 12 8 10 6 10 -- 2 14 4 12 6 10 6 10 7 8 7
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 -10 80 0 70 10 -9 60 50 30 30 -- -10 80 -9 70 0 60 10 50 30 30
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 50 -10 80 0 70 10 60 21 50 30 0 21 -- -10 80 0 70 0 60 10 50 21 50 21 30
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 21 60 25 21 15 10 5 21 21 25 -- 5 60 10 25 15 25 21 21 21 21
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 30 25 21 15 10 5 21 21 25 -- 5 30 10 25 15 25 21 21 21
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 25 -10 80 0 70 10 60 50 30 30 80 60 30 -- -10 80 0 80 10 70 25 60 30 60 30 50 30
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 25 80 0 70 10 60 50 30 80 30 -- 0 80 10 80 25 70 30 60 30 50
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 25 -10 80 0 70 10 60 50 30 30 80 60 30 80 25 -- -10 80 0 80 10 80 25 70 25 60 30 60 30 50 30
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 30 25 40 20 15 10 5 21 21 -- 5 40 10 30 15 25 20 21 21
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 10 14 21 25 30 10 -- 10 30 10 25 14 21
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 -1 -3 5 3 2 1 10 7 -3 -- -3 10 -3 7 -1 5 1 3 2
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -10 80 12 14 70 10 60 9 20 50 30 30 6 40 40 -- -10 80 6 70 9 60 10 50 12 40 14 40 20 30 30
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 50 -10 80 0 70 10 60 20 50 30 0 21 -- -10 80 0 70 0 60 10 50 20 50 21 30
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 60 80 11 70 10 60 50 30 40 40 10 -- 10 80 10 70 11 60 30 60 40 50 40
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 50 80 70 9 60 20 50 30 30 -- 9 80 20 70 30 60 30 50 50
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 50 -10 80 0 70 10 60 20 50 30 21 -- -10 80 0 70 10 60 20 50 21 50 30
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -10 80 12 70 10 60 20 50 30 40 40 10 70 -- -10 80 10 70 10 70 12 60 20 50 30 40 40
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 30 25 21 10 4 -- 4 30 10 25 21
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -10 80 12 70 10 60 9 20 50 30 30 40 40 40 -- -10 80 9 70 10 60 12 50 20 40 30 40 30 40
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 21 60 9 25 21 15 10 5 21 21 25 -- 5 60 9 25 10 25 15 21 21 21 21
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -1 0 -3 5 3 2 8 1 7 -- -3 8 -1 7 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 -10 80 0 70 10 60 20 50 30 40 60 51 40 -- -10 80 0 70 10 60 20 60 30 51 40 50 40
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -1 0 -3 3 2 8 1 69 -- -3 69 -1 8 0 3 1 2
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 4 6 8 10 12 14 -- 4 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 7 2 16 4 14 12 8 10 -- 2 16 4 14 7 12 8 10
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 -10 80 0 70 10 60 20 50 30 41 -10 80 -- -10 80 -10 80 0 70 10 60 20 50 30 41
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -10 79 80 12 70 60 20 50 30 40 20 -- -10 80 12 79 20 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 69 3 50 -10 80 0 70 10 60 20 50 30 70 -- -10 80 0 70 3 70 10 69 20 60 30 50 50
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 25 -10 80 0 70 10 60 50 30 30 81 60 30 80 25 -- -10 81 0 80 10 80 25 70 25 60 30 60 30 50 30
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 -1 0 -3 5 3 2 1 10 7 -3 5 -- -3 10 -3 7 -1 5 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 1 -10 80 0 70 10 60 20 50 30 40 60 30 -- -10 80 0 70 1 60 10 60 20 50 30 40 30
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 50 -10 71 80 0 70 10 20 50 30 -- -10 80 0 71 10 70 20 50 30 50
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 -1 0 -3 5 3 4 2 60 10 7 -- -3 60 -1 10 0 7 2 5 3 4
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 5 10 20 25 30 -- 5 30 10 25 20
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 10 -5 0 15 -16 -10 -15 -15 15 -5 -- -16 15 -15 15 -15 10 -10 0 -5 -5
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 0 25 22 15 80 5 -- 0 80 5 25 15 22
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 1 -10 80 0 70 10 60 20 30 40 60 30 -- -10 80 0 70 1 60 10 60 20 40 30 30
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 50 -10 80 0 70 10 60 21 50 30 0 21 21 -- -10 80 0 70 0 60 10 50 21 50 21 30 21
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 30 25 40 20 41 10 5 21 21 -- 5 41 10 40 20 30 21 25 21
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 7 2 16 7 10 4 14 10 6 -- 2 16 4 14 6 10 7 10 7
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 -10 80 0 70 10 60 20 50 59 30 40 60 -- -10 80 0 70 10 60 20 60 30 59 40 50
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 80 0 10 60 20 50 30 39 40 -10 80 -- -10 80 0 80 10 60 20 50 30 40 39
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 7 2 16 7 4 14 6 10 6 7 -- 2 16 4 14 6 10 6 7 7 7
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 -1 0 -3 5 3 2 1 10 7 1 -- -3 10 -1 7 0 5 1 3 1 2
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 30 25 21 15 15 10 4 -- 4 30 10 25 15 21 15
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 10 -5 0 15 -10 -15 10 -- -15 15 -10 10 -5 10 0
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 1 -10 80 0 70 10 60 20 30 40 60 30 1 30 -- -10 80 0 70 1 60 1 60 10 40 20 30 30 30
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 50 -10 80 0 70 10 60 21 50 30 0 21 21 50 -- -10 80 0 70 0 60 10 50 21 50 21 50 21 30
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 21 29 25 21 15 10 16 -- 10 29 15 25 16 21 21
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 7 2 16 7 30 4 14 6 10 6 7 -- 2 30 4 16 6 14 6 10 7 7 7
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 49 -- 49
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 30 25 21 15 10 5 21 21 5 -- 5 30 5 25 10 21 15 21 21
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 5 10 14 21 25 30 10 10 -- 5 30 10 25 10 21 10 14
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 21 60 25 21 15 10 5 21 21 25 60 -- 5 60 10 60 15 25 21 25 21 21 21
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 7 1 16 14 6 10 12 8 10 -- 1 16 6 14 7 12 8 10 10
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 30 25 21 15 10 5 5 -- 5 30 5 25 10 21 15
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 1 16 14 6 10 12 8 10 -- 1 16 6 14 8 12 10 10
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 50 -10 80 0 70 5 10 60 21 50 26 30 0 7 -- -10 80 0 70 0 60 5 50 7 50 10 30 21 26
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 41 21 15 10 5 21 5 -- 5 41 5 21 10 21 15
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 80 0 70 10 60 21 50 30 0 21 21 50 -- 0 80 0 70 10 60 21 50 21 50 21 30
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 50 -10 80 0 70 10 60 21 50 30 0 8 21 -- -10 80 0 70 0 60 8 50 10 50 21 30 21
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 6 7 -- 6 7
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 7 3 16 14 12 8 10 -- 3 16 7 14 8 12 10
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -10 22 80 0 70 10 60 20 50 30 40 -10 80 -- -10 80 -10 80 0 70 10 60 20 50 22 40 30
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 12 20 25 79 30 -- 12 79 20 30 25
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -1 -3 5 3 2 1 81 10 7 -3 -3 -- -3 81 -3 10 -3 7 -1 5 1 3 2
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 10 21 25 70 -- 10 70 21 25
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 11 14 21 25 30 10 30 -- 10 30 11 30 14 25 21
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 30 25 21 15 10 5 21 60 5 -- 5 60 5 30 10 25 15 21 21
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 2 4 6 10 12 14 16 -- 2 16 4 14 6 12 10
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 -10 80 0 70 -9 10 60 20 50 30 40 -10 -- -10 80 -10 70 -9 60 0 50 10 40 20 30
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1 -10 80 0 70 10 60 80 30 40 60 30 -- -10 80 0 80 1 70 10 60 30 60 30 40
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 20 80 0 70 10 60 50 30 80 30 -- 0 80 10 80 20 70 30 60 30 50
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 50 -10 80 80 70 60 20 50 30 -- -10 80 20 80 30 70 50 60 50
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 9 80 12 70 10 60 20 50 40 40 10 -- 9 80 10 70 10 60 12 50 20 40 40
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 5 10 20 25 -- 5 25 10 20
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 30 25 21 15 10 5 21 29 21 -- 5 30 10 29 15 25 21 21 21
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 30 25 21 10 4 21 -- 4 30 10 25 21 21
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 1 26 21 15 10 5 10 21 21 -- 1 26 5 21 10 21 10 21 15
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 25 -10 80 0 70 10 60 50 30 30 80 30 80 0 0 -- -10 80 0 80 0 80 0 70 10 60 25 50 30 30 30
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 50 -10 80 0 70 10 60 21 50 30 0 50 -- -10 80 0 70 0 60 10 50 21 50 30 50
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -10 0 70 10 60 20 50 30 0 22 -- -10 70 0 60 0 50 10 30 20 22
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 30 25 21 69 15 51 5 30 -- 5 69 15 51 21 30 25 30
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 50 -10 80 0 70 10 60 21 50 30 0 21 50 -- -10 80 0 70 0 60 10 50 21 50 21 50 30
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 30 25 21 15 10 4 5 -- 4 30 5 25 10 21 15
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 50 -10 71 80 0 70 10 8 50 30 -- -10 80 0 71 8 70 10 50 30 50
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 5 5 10 14 22 25 30 10 -- 5 30 5 25 10 22 10 14
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 20 21 60 9 25 21 15 5 21 21 25 -- 5 60 9 25 15 25 20 21 21 21 21
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -10 22 80 0 70 10 60 20 50 30 40 -10 80 10 50 -- -10 80 -10 80 0 70 10 60 10 50 20 50 22 40 30
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 10 -5 0 15 -16 -15 -15 -5 -- -16 15 -15 10 -15 0 -5 -5
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 -10 79 12 -5 10 60 20 50 11 30 40 -- -10 79 -5 60 10 50 11 40 12 30 20
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 80 12 70 10 60 9 20 50 30 30 40 40 40 -- 9 80 10 70 12 60 20 50 30 40 30 40 40
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -10 80 13 70 10 60 20 49 51 40 -- -10 80 10 70 13 60 20 51 40 49
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 5 5 10 14 22 25 30 10 5 -- 5 30 5 25 5 22 10 14 10
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 70 30 25 21 15 10 5 5 -- 5 70 5 30 10 25 15 21
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 7 2 16 7 4 14 6 8 10 6 8 -- 2 16 4 14 6 10 6 8 7 8 7
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 7 2 7 4 6 12 8 10 6 10 -- 2 12 4 10 6 10 6 8 7 7
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 50 -10 80 0 70 10 60 21 50 0 50 80 -- -10 80 0 80 0 70 10 60 21 50 50 50
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 5 7 5 -- 5 7 5
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 50 -10 80 0 70 10 60 21 50 30 0 21 9 21 -- -10 80 0 70 0 60 9 50 10 50 21 30 21 21
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 -1 51 -3 5 3 2 1 10 7 -- -3 51 -1 10 1 7 2 5 3
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 30 10 21 24 70 -- 10 70 21 30 24
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 50 -10 -16 80 0 70 10 20 50 30 -- -16 80 -10 70 0 50 10 50 20 30
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 12 20 25 79 4 -- 4 79 12 25 20
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 50 -10 80 0 70 10 60 21 50 50 80 -- -10 80 0 80 10 70 21 60 50 50 50
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 50 -10 -16 80 0 70 11 20 30 80 -- -16 80 -10 80 0 70 11 50 20 30
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 -1 0 -3 5 3 2 1 10 1 7 -3 5 -- -3 10 -3 7 -1 5 0 5 1 3 1 2
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -1 -3 5 3 2 1 10 7 -4 -- -4 10 -3 7 -1 5 1 3 2
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -10 80 12 14 70 10 60 49 9 20 50 30 30 6 40 40 50 30 -- -10 80 6 70 9 60 10 50 12 50 14 49 20 40 30 40 30 30
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 7 2 16 7 30 4 14 6 10 29 6 7 -- 2 30 4 29 6 16 6 14 7 10 7 7
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 -15 -11 0 10 9 15 -5 15 -- -15 15 -11 15 -5 10 0 9
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 49 50 -10 80 81 0 70 10 60 20 50 30 0 60 -- -10 81 0 80 0 70 10 60 20 60 30 50 49 50
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 5 10 14 21 24 25 30 -- 5 30 10 25 14 24 21
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 25 80 0 70 10 60 50 30 30 80 30 30 -- 0 80 10 80 25 70 30 60 30 50 30 30
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 5 10 15 21 25 29 10 5 -- 5 29 5 25 10 21 10 15
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 30 25 21 15 10 4 5 30 -- 4 30 5 30 10 25 15 21
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 7 1 16 14 6 12 8 10 -- 1 16 6 14 7 12 8 10
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 50 -10 80 70 9 60 21 50 30 0 8 21 -- -10 80 0 70 8 60 9 50 21 50 21 30
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -1 -3 12 2 1 10 7 -3 -- -3 12 -3 10 -1 7 1 2
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 10 -5 0 15 -10 -15 10 -10 -- -15 15 -10 10 -10 10 -5 0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 5 10 14 21 25 31 10 -- 5 31 10 25 10 21 14
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 50 -10 80 0 70 10 60 21 50 30 0 21 50 70 -- -10 80 0 70 0 70 10 60 21 50 21 50 30 50
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 5 10 14 21 24 24 25 30 25 -- 5 30 10 25 14 25 21 24 24
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 12 21 25 79 4 -- 4 79 12 25 21
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 80 12 70 10 60 9 20 50 39 30 30 40 40 40 -- 9 80 10 70 12 60 20 50 30 40 30 40 39 40
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 -10 80 0 70 10 60 20 50 30 40 -10 -10 -- -10 80 -10 70 -10 60 0 50 10 40 20 30
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 5 7 10 20 25 7 -- 5 25 7 20 7 10
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 -10 79 12 10 60 20 50 11 30 40 -- -10 79 10 60 11 50 12 40 20 30
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 6 7 6 -- 6 7 6
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 50 -10 80 0 70 10 60 21 50 30 21 -- -10 80 0 70 10 60 21 50 21 50 30
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 50 -10 80 0 70 10 60 21 50 30 0 21 9 21 21 -- -10 80 0 70 0 60 9 50 10 50 21 30 21 21 21
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 -10 80 0 70 10 60 20 50 30 41 -10 80 41 -- -10 80 -10 80 0 70 10 60 20 50 30 41 41
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 69 39 3 50 -10 80 0 70 10 60 20 50 30 70 -- -10 80 0 70 3 70 10 69 20 60 30 50 39 50
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 30 26 21 15 10 5 21 -- 5 30 10 26 15 21 21
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 60 80 11 70 10 60 50 30 40 81 40 10 -- 10 81 10 80 11 70 30 60 40 60 40 50
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 70 30 25 21 13 10 5 5 21 -- 5 70 5 30 10 25 13 21 21
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 71 0 -3 5 3 2 1 10 7 -3 -- -3 71 -3 10 0 7 1 5 2 3
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 -10 80 0 70 -9 10 60 20 51 30 40 -10 -- -10 80 -10 70 -9 60 0 51 10 40 20 30
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 10 -5 0 15 -16 -15 -15 -5 -15 -- -16 15 -15 10 -15 0 -15 -5 -5
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 2 4 6 12 14 -4 16 -- -4 16 2 14 4 12 6
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 7 2 16 7 10 4 14 10 -- 2 16 4 14 7 10 7 10
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 25 80 0 10 60 50 30 30 80 30 -- 0 80 10 80 25 60 30 50 30 30
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 30 25 20 15 10 5 10 10 -- 5 30 10 25 10 20 10 15
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -10 80 30 0 70 10 60 20 50 30 40 70 -- -10 80 0 70 10 70 20 60 30 50 30 40
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 6 6 6 -- 6 6 6
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 7 2 16 14 6 12 8 15 2 -- 2 16 2 15 6 14 7 12 8
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 -10 80 0 -9 70 10 60 20 50 30 40 -- -10 80 -9 70 0 60 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 10 -5 0 15 -1 -15 -- -15 15 -5 10 -1 0
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 10 20 25 30 20 -- 10 30 20 25 20
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 5 10 14 21 25 4 30 -- 4 30 5 25 10 21 14
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 4 6 7 10 12 14 16 10 -- 4 16 6 14 7 12 10 10
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 2 4 6 8 10 12 14 16 4 12 -- 2 16 4 14 4 12 6 12 8 10
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 50 -10 80 70 60 20 50 30 -- -10 80 20 70 30 60 50 50
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 30 25 40 25 20 15 10 5 21 -- 5 40 10 30 15 25 20 25 21
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 5 10 10 14 21 25 -16 10 -- -16 25 5 21 10 14 10 10
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 69 50 -10 80 0 70 60 20 50 30 10 -- -10 80 0 70 10 69 20 60 30 50 50
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 50 -10 80 0 70 10 60 21 50 30 0 81 21 30 21 -- -10 81 0 80 0 70 10 60 21 50 21 50 21 30 30
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 10 -5 0 13 15 -1 -15 -- -15 15 -5 13 -1 10 0
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 21 60 25 21 9 15 10 5 21 21 25 -- 5 60 9 25 10 25 15 21 21 21 21
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 7 2 16 7 4 14 6 8 6 10 6 -- 2 16 4 14 6 10 6 8 6 7 7
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 20 80 70 10 60 50 30 80 30 -- 10 80 20 80 30 70 30 60 50
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 7 2 16 14 6 12 8 10 -- 2 16 6 14 7 12 8 10
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 7 14 6 9 12 8 10 -- 6 14 7 12 8 10 9
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -10 80 0 70 10 61 20 51 50 30 40 60 51 40 -- -10 80 0 70 10 61 20 60 30 51 40 51 40 50
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 60 80 11 70 10 60 50 30 40 39 10 -- 10 80 10 70 11 60 30 60 39 50 40
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 20 21 60 9 25 21 15 5 21 21 25 60 -- 5 60 9 60 15 25 20 25 21 21 21 21
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 50 -10 71 80 0 70 10 20 50 69 30 -- -10 80 0 71 10 70 20 69 30 50 50
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 7 3 16 12 8 10 10 -- 3 16 7 12 8 10 10
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -10 0 70 -9 10 60 20 51 30 40 -10 -- -10 70 -10 60 -9 51 0 40 10 30 20
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 6 -- 6
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 5 10 15 21 25 29 5 -- 5 29 5 25 10 21 15
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -1 4 0 -3 5 3 2 8 1 7 -- -3 8 -1 7 0 5 1 4 2 3
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -1 -3 5 40 3 2 1 10 7 -3 -- -3 40 -3 10 -1 7 1 5 2 3
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 30 25 20 15 10 5 10 10 15 -- 5 30 10 25 10 20 10 15 15
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 50 -10 80 59 70 60 20 50 30 -- -10 80 20 70 30 60 50 59 50
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -1 0 -3 5 3 6 2 1 10 7 1 -- -3 10 -1 7 0 6 1 5 1 3 2
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -10 80 12 70 10 60 20 50 30 40 40 10 70 80 -- -10 80 10 80 10 70 12 70 20 60 30 50 40 40
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 2 6 12 14 -4 16 -- -4 16 2 14 6 12
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -10 80 12 70 10 60 20 50 30 40 10 70 80 -- -10 80 10 80 10 70 12 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 30 10 21 24 70 21 -- 10 70 21 30 21 24
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 -10 80 12 70 10 60 20 50 30 -16 40 40 10 -- -16 80 -10 70 10 60 10 50 12 40 20 40 30
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 10 20 25 30 20 20 -- 10 30 20 25 20 20
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 30 22 25 21 15 10 4 -- 4 30 10 25 15 22 21
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -10 80 0 70 10 60 30 20 50 30 14 -- -10 80 0 70 10 60 14 50 20 30 30
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 25 22 15 80 5 -- 5 80 15 25 22
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 -10 80 13 70 10 60 20 49 51 40 40 -- -10 80 10 70 13 60 20 51 40 49 40
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 -10 80 0 81 70 -9 10 59 20 50 30 40 -10 10 -- -10 81 -10 80 -9 70 0 59 10 50 10 40 20 30
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 49 -10 80 81 0 70 10 60 20 50 30 0 60 -- -10 81 0 80 0 70 10 60 20 60 30 50 49
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 30 25 20 15 10 5 10 10 15 5 -- 5 30 5 25 10 20 10 15 10 15
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 4 6 8 10 12 14 16 14 -- 4 16 6 14 8 14 10 12
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 -3 6 3 2 10 7 -3 -- -3 10 -3 7 2 6 3
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 -10 79 80 12 70 10 60 20 50 30 40 -10 -- -10 80 -10 79 10 70 12 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 25 21 15 10 4 5 -- 4 25 5 21 10 15
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 1 -10 80 0 70 10 60 20 30 40 60 30 71 30 -- -10 80 0 71 1 70 10 60 20 60 30 40 30 30
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 50 -10 80 0 70 10 60 21 -10 50 30 0 8 21 -- -10 80 -10 70 0 60 0 50 8 50 10 30 21 21
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 25 24 8 15 80 5 -- 5 80 8 25 15 24
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 7 1 -5 14 6 12 12 8 10 8 -- -5 14 1 12 6 12 7 10 8 8
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 20 80 70 10 60 50 30 80 30 30 -- 10 80 20 80 30 70 30 60 30 50
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 10 25 21 15 10 4 5 30 10 -- 4 30 5 25 10 21 10 15 10
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 50 -10 80 0 70 10 60 21 -10 60 30 0 8 21 -- -10 80 -10 70 0 60 0 60 8 50 10 30 21 21
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 10 25 21 15 10 1 5 30 10 15 -- 1 30 5 25 10 21 10 15 10 15
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 7 2 16 14 6 10 12 8 10 10 -- 2 16 6 14 7 12 8 10 10 10
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 5 10 14 21 25 -11 30 30 10 10 10 -- -11 30 5 30 10 25 10 21 10 14 10
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 1 25 21 10 5 10 5 5 -- 1 25 5 21 5 10 5 10
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 60 9 25 21 15 10 71 5 21 21 -- 5 71 9 60 10 25 15 21 21 21
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 49 80 81 0 70 10 60 20 50 30 0 60 -- 0 81 0 80 10 70 20 60 30 60 49 50
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -15 0 10 15 -5 -- -15 15 -5 10 0
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 50 -10 80 0 70 10 60 21 50 30 21 21 -1 -- -10 80 -1 70 0 60 10 50 21 50 21 30 21
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 50 -10 80 0 70 10 60 21 50 30 21 21 -1 0 -- -10 80 -1 70 0 60 0 50 10 50 21 30 21 21
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 4 6 10 12 14 16 -- 4 16 6 14 10 12
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 50 22 -10 80 0 70 10 60 21 50 30 21 -1 0 -- -10 80 -1 70 0 60 0 50 10 50 21 30 21 22
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 10 21 25 71 -- 10 71 21 25
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 6 30 25 20 15 10 5 10 10 -- 5 30 6 25 10 20 10 15 10
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 -11 49 -11 -- -11 49 -11
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 1 -10 80 0 70 10 26 20 30 40 60 30 1 30 -- -10 80 0 70 1 60 1 40 10 30 20 30 26 30
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 60 80 11 70 10 60 50 30 40 10 -- 10 80 10 70 11 60 30 60 40 50
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 7 2 16 7 10 0 4 14 10 6 -- 0 16 2 14 4 10 6 10 7 7
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 49 80 81 0 70 10 60 20 30 50 30 0 60 -- 0 81 0 80 10 70 20 60 30 60 30 50 49
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 50 -10 80 0 70 5 10 60 61 50 26 30 0 7 -- -10 80 0 70 0 61 5 60 7 50 10 50 26 30
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 -10 80 12 70 10 60 20 50 30 40 60 -- -10 80 10 70 12 60 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 50 -10 80 0 70 10 60 21 80 50 30 0 81 21 30 21 -- -10 81 0 80 0 80 10 70 21 60 21 50 21 50 30 30
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 10 25 21 15 10 1 5 30 10 15 15 -- 1 30 5 25 10 21 10 15 10 15 15
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 7 2 16 14 6 11 12 8 10 -- 2 16 6 14 7 12 8 11 10
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 -1 -4 -15 0 10 15 -5 -- -15 15 -5 10 -4 0 -1
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 4 6 8 10 12 17 -- 4 17 6 12 8 10
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 30 61 -4 21 69 15 51 6 30 -- -4 69 6 61 15 51 21 30 30
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 30 10 21 24 70 10 -- 10 70 10 30 21 24
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 7 2 16 80 10 4 14 10 6 -- 2 80 4 16 6 14 7 10 10
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 16 14 12 6 9 12 8 10 6 -- 6 16 6 14 8 12 9 12 10
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 7 2 16 7 10 0 4 4 14 6 -- 0 16 2 14 4 10 4 7 6 7
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 49 50 -10 80 81 0 70 10 60 20 50 30 0 60 10 -- -10 81 0 80 0 70 10 60 10 60 20 50 30 50 49
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 9 25 21 15 10 1 30 10 15 15 -- 1 30 9 25 10 21 10 15 15 15
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 25 80 0 70 10 60 50 31 80 30 -- 0 80 10 80 25 70 30 60 31 50
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 10 -5 0 -16 -5 -15 -15 -5 -15 -- -16 10 -15 0 -15 -5 -15 -5 -5
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 50 -10 80 0 70 10 60 21 50 30 21 21 -1 50 -- -10 80 -1 70 0 60 10 50 21 50 21 50 21 30
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 50 -10 80 0 70 10 60 21 50 30 21 21 71 -1 0 30 -- -10 80 -1 71 0 70 0 60 10 50 21 50 21 30 21 30
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 7 2 16 14 6 11 12 8 10 2 -- 2 16 2 14 6 12 7 11 8 10
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -10 80 70 10 60 50 30 -- -10 80 10 70 30 60 50
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 50 80 80 70 60 80 29 50 30 -- 29 80 30 80 50 80 50 70 60
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 2 4 12 14 -4 16 -- -4 16 2 14 4 12
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 39 70 30 25 21 13 10 5 5 21 -- 5 70 5 39 10 30 13 25 21 21
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 14 30 25 15 10 4 15 -- 4 30 10 25 14 15 15
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 69 50 70 80 0 25 60 20 50 30 10 -- 0 80 10 70 20 69 25 60 30 50 50
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 7 2 16 7 71 30 4 14 6 10 29 6 7 30 71 -- 2 71 4 71 6 30 6 30 7 29 7 16 7 14 10
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 50 -10 80 80 70 60 20 30 70 -- -10 80 20 80 30 70 50 70 60
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 2 16 4 14 6 12 8 10 8 2 -- 2 16 2 14 4 12 6 10 8 8
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 7 2 16 7 10 4 10 -- 2 16 4 10 7 10 7
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -5 0 15 -10 -15 -15 -5 -- -15 15 -15 0 -10 -5 -5
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 1 -10 80 0 70 10 60 30 40 60 30 71 31 -- -10 80 0 71 1 70 10 60 30 60 30 40 31
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 25 -10 80 0 10 60 50 30 30 81 60 30 80 25 -- -10 81 0 80 10 80 25 60 25 60 30 50 30 30
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 10 -5 0 16 15 -16 -15 -15 -5 -- -16 16 -15 15 -15 10 -5 0 -5
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 30 25 40 20 15 10 5 21 59 21 59 -- 5 59 10 59 15 40 20 30 21 25 21
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 2 7 1 16 14 6 12 8 10 -- 1 16 2 14 6 12 7 10 8
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 49 50 80 81 0 70 60 20 50 30 0 60 10 -- 0 81 0 80 10 70 20 60 30 60 49 50 50
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 -11 12 20 25 0 30 -- -11 30 0 25 12 20
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 30 25 21 15 10 5 21 29 21 15 -- 5 30 10 29 15 25 15 21 21 21
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 10 -5 14 0 13 15 -1 -15 -- -15 15 -5 14 -1 13 0 10
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 10 -5 0 15 -16 -15 -15 -5 -5 -5 -- -16 15 -15 10 -15 0 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 5 4 10 14 21 25 4 30 -- 4 30 4 25 5 21 10 14
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 49 80 81 -1 70 10 60 20 50 30 0 60 -- -1 81 0 80 10 70 20 60 30 60 49 50
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 5 10 14 21 25 -11 30 30 10 10 10 10 5 -- -11 30 5 30 5 25 10 21 10 14 10 10 10
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 60 11 70 81 10 60 50 30 40 81 40 10 -- 10 81 10 81 11 70 30 60 40 60 40 50
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 50 -10 80 0 70 10 26 60 21 50 30 21 21 -1 0 -- -10 80 -1 70 0 60 0 50 10 50 21 30 21 26 21
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 12 21 25 79 22 4 -- 4 79 12 25 21 22
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 2 3 6 12 14 -4 16 -- -4 16 2 14 3 12 6
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 50 -10 80 0 13 70 10 60 20 50 30 21 -- -10 80 0 70 10 60 13 50 20 50 21 30
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 2 4 6 8 10 12 16 4 12 -- 2 16 4 12 4 12 6 10 8
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -1 0 -2 5 3 2 1 10 7 -- -2 10 -1 7 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 7 2 16 7 4 14 6 7 10 6 7 2 -- 2 16 2 14 4 10 6 7 6 7 7 7
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 5 6 6 -- 5 6 6
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 7 8 2 16 7 4 14 6 8 6 10 6 -- 2 16 4 14 6 10 6 8 6 8 7 7
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 5 10 14 21 25 30 10 10 10 -- 5 30 10 25 10 21 10 14 10
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 2 16 4 14 6 12 8 10 8 2 12 -- 2 16 2 14 4 12 6 12 8 10 8
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 -1 -3 5 40 3 2 1 10 7 -3 2 -- -3 40 -3 10 -1 7 1 5 2 3 2
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 69 3 50 39 -10 80 0 70 10 60 20 50 -11 30 70 -- -11 80 -10 70 0 70 3 69 10 60 20 50 30 50 39
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -2 70 30 25 21 -15 70 10 5 5 21 -- -15 70 -2 70 5 30 5 25 10 21 21
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 10 -5 0 15 -16 -10 -15 -15 15 -5 -5 -- -16 15 -15 15 -15 10 -10 0 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 30 25 21 15 10 5 21 21 30 -- 5 30 10 30 15 25 21 21 21
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 -10 80 12 29 10 60 20 50 30 40 40 10 -- -10 80 10 60 10 50 12 40 20 40 29 30
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -10 80 12 14 70 10 60 49 9 20 50 30 30 6 40 40 50 30 20 -- -10 80 6 70 9 60 10 50 12 50 14 49 20 40 20 40 30 30 30
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 -15 -10 10 15 -5 -5 -- -15 15 -10 10 -5 -5
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -15 0 10 16 -5 -- -15 16 -5 10 0
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -15 -10 10 15 -5 -- -15 15 -10 10 -5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 30 25 40 20 41 39 10 5 21 21 -- 5 41 10 40 20 39 21 30 21 25
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -1 -3 5 40 3 2 1 10 7 -3 2 2 -- -3 40 -3 10 -1 7 1 5 2 3 2 2
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 5 5 10 14 26 -5 30 10 -- -5 30 5 26 5 14 10 10
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -10 41 12 -5 10 60 20 50 11 30 40 -- -10 60 -5 50 10 41 11 40 12 30 20
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -10 80 12 14 70 10 60 49 9 50 30 30 6 40 40 50 30 30 -- -10 80 6 70 9 60 10 50 12 50 14 49 30 40 30 40 30 30
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 25 -10 80 0 70 10 60 50 30 80 30 -- -10 80 0 80 10 70 25 60 30 50 30
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 -10 80 12 -5 70 10 60 20 50 30 40 10 70 80 -- -10 80 -5 80 10 70 10 70 12 60 20 50 30 40
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 10 25 21 15 10 1 5 30 10 71 15 -- 1 71 5 30 10 25 10 21 10 15 15
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -1 0 22 5 3 2 1 10 7 41 2 -- -1 41 0 22 1 10 2 7 2 5 3
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 50 -10 80 0 70 60 21 50 0 50 80 -- -10 80 0 80 0 70 21 60 50 50 50
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -10 22 80 0 70 30 10 60 20 50 30 40 -10 80 -- -10 80 -10 80 0 70 10 60 20 50 22 40 30 30
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -5 0 15 31 -15 -15 -5 -- -15 31 -15 15 -5 0 -5
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 50 -10 71 80 0 70 10 8 30 0 -- -10 80 0 71 0 70 8 50 10 30
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 5 10 14 21 25 24 25 30 25 -- 5 30 10 25 14 25 21 25 24
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 10 -5 0 15 -16 -15 50 -5 -15 -- -16 50 -15 15 -15 10 -5 0 -5
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 -1 0 -3 5 3 2 1 31 10 7 -3 5 -- -3 31 -3 10 -1 7 0 5 1 5 2 3
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 30 25 61 15 10 5 21 25 5 -- 5 61 5 30 10 25 15 25 21
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 25 -10 80 0 70 10 60 50 30 30 81 5 60 30 80 25 60 -- -10 81 0 80 5 80 10 70 25 60 25 60 30 60 30 50 30
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 0 22 15 80 5 -- 0 80 5 22 15
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 10 -16 25 79 30 -- -16 79 10 30 25
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 9 -10 41 12 -5 10 60 20 50 11 30 40 -- -10 60 -5 50 9 41 10 40 11 30 12 20
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 25 22 80 5 -- 5 80 22 25
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 25 20 15 10 5 10 10 15 -- 5 25 10 20 10 15 10 15
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 -1 70 30 21 13 10 5 5 21 -- -1 70 5 30 5 21 10 21 13
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -5 0 13 20 -1 -15 -- -15 20 -5 13 -1 0
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 25 20 15 10 5 10 10 15 25 -- 5 25 10 25 10 20 10 15 15
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 7 8 2 16 7 4 14 6 8 6 10 6 7 -- 2 16 4 14 6 10 6 8 6 8 7 7 7
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 -10 79 80 12 70 10 60 20 50 30 40 -10 79 -- -10 80 -10 79 10 79 12 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 14 30 25 15 10 4 15 10 30 -- 4 30 10 30 10 25 14 15 15
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 -15 -10 0 10 -11 3 -5 -10 -- -15 10 -11 3 -10 0 -10 -5
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -10 80 30 0 70 10 60 20 50 29 30 40 70 -- -10 80 0 70 10 70 20 60 29 50 30 40 30
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 50 -10 80 3 0 70 10 60 21 50 30 0 21 9 21 -- -10 80 0 70 0 60 3 50 9 50 10 30 21 21 21
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 -10 80 12 70 60 20 50 49 51 40 -- -10 80 12 70 20 60 40 51 49 50
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 21 60 25 21 15 10 5 21 21 25 5 -- 5 60 5 25 10 25 15 21 21 21 21
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -1 0 3 2 8 1 69 -- -1 69 0 8 1 3 2
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 10 -5 0 15 -10 -15 10 -15 -- -15 15 -15 10 -10 10 -5 0
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 50 -10 71 50 0 70 10 20 24 50 30 10 -- -10 71 0 70 10 50 10 50 20 50 24 30
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 9 -10 41 12 -5 10 20 50 11 30 40 -- -10 50 -5 41 9 40 10 30 11 20 12
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -15 -10 0 10 15 15 -- -15 15 -10 15 0 10
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 30 25 21 15 10 6 21 29 21 -- 6 30 10 29 15 25 21 21 21
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 11 14 51 21 25 22 30 10 30 -- 10 51 11 30 14 30 21 25 22
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 1 -1 0 22 5 3 1 10 7 41 2 -- -1 41 0 22 1 10 1 7 2 5 3
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 81 0 9 70 10 60 50 30 80 30 -- 0 81 9 80 10 70 30 60 30 50
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 26 -10 80 0 70 10 60 50 30 30 80 30 80 0 -1 -- -10 80 -1 80 0 80 0 70 10 60 26 50 30 30 30
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -10 80 0 -9 79 10 60 20 50 30 40 -10 60 -- -10 80 -10 79 -9 60 0 60 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 50 -10 -16 80 0 70 11 20 80 12 -- -16 80 -10 80 0 70 11 50 12 20
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 7 8 2 16 7 4 14 6 8 6 10 5 6 -- 2 16 4 14 5 10 6 8 6 8 6 7 7
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 2 7 16 14 6 12 8 10 -- 2 16 6 14 7 12 8 10
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 -10 80 12 14 70 10 60 49 9 20 50 30 30 6 40 40 80 30 20 -10 -- -10 80 -10 80 6 70 9 60 10 50 12 49 14 40 20 40 20 30 30 30
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -1 -4 -16 0 10 15 -5 -- -16 15 -5 10 -4 0 -1
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 5 10 14 21 40 25 24 25 30 25 -- 5 40 10 30 14 25 21 25 24 25
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -10 80 12 70 10 60 20 50 30 -- -10 80 10 70 12 60 20 50 30
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -10 80 12 70 -9 10 60 20 50 30 40 40 10 10 -- -10 80 -9 70 10 60 10 50 10 40 12 40 20 30
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 4 6 8 10 12 17 4 -- 4 17 4 12 6 10 8
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 30 25 20 15 10 5 10 10 15 10 -- 5 30 10 25 10 20 10 15 10 15
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 26 -10 80 0 70 10 60 50 30 30 61 30 80 0 -1 -- -10 80 -1 80 0 70 0 61 10 60 26 50 30 30 30
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 0 70 30 21 13 10 5 5 21 -- 0 70 5 30 5 21 10 21 13
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 2 7 1 16 24 6 12 8 10 -- 1 24 2 16 6 12 7 10 8
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 30 25 21 15 10 5 21 29 21 15 -16 21 10 -- -16 30 5 29 10 25 10 21 15 21 15 21 21
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 2 4 6 12 14 -4 16 2 -- -4 16 2 14 2 12 4 6
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 50 -10 71 80 0 70 10 -16 50 30 -- -16 80 -10 71 0 70 10 50 30 50
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 50 -10 80 0 70 5 10 60 21 50 26 30 0 7 -10 -- -10 80 -10 70 0 60 0 50 5 50 7 30 10 26 21
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 1 10 5 3 1 10 7 41 2 -- 1 41 1 10 2 10 3 7 5
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 4 6 8 10 8 12 14 -- 4 14 6 12 8 10 8
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 49 50 -10 80 81 0 70 10 72 20 50 80 30 0 10 -- -10 81 0 80 0 80 10 72 10 70 20 50 30 50 49
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 50 -10 71 80 0 70 10 -16 8 50 30 -- -16 80 -10 71 0 70 8 50 10 50 30
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 0 0 -3 5 3 2 1 10 7 -- -3 10 0 7 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 7 2 7 4 21 12 8 10 6 10 -- 2 21 4 12 6 10 7 10 7 8
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 69 50 -10 80 0 70 60 40 71 20 50 30 10 -- -10 80 0 71 10 70 20 69 30 60 40 50 50
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 25 20 30 10 5 10 10 15 25 -- 5 30 10 25 10 25 10 20 15
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 30 25 21 15 10 5 10 21 21 -- 5 30 10 25 10 21 15 21 21
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 50 22 -10 80 0 70 10 22 60 21 50 30 21 -1 0 10 -- -10 80 -1 70 0 60 0 50 10 50 10 30 21 22 21 22
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 -1 4 0 -3 5 3 2 8 1 7 3 -- -3 8 -1 7 0 5 1 4 2 3 3
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 50 -10 80 0 70 80 10 60 21 50 30 0 50 80 -- -10 80 0 80 0 80 10 70 21 60 30 50 50 50
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 69 3 50 -10 80 0 70 10 60 20 50 -11 30 70 -- -11 80 -10 70 0 70 3 69 10 60 20 50 30 50
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 69 50 80 0 70 60 40 71 20 50 30 10 -- 0 80 10 71 20 70 30 69 40 60 50 50
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -10 80 12 70 10 60 20 50 30 40 -10 -- -10 80 -10 70 10 60 12 50 20 40 30
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 49 -10 80 81 0 10 60 20 50 30 0 60 -- -10 81 0 80 0 60 10 60 20 50 30 49
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 7 2 7 71 30 4 14 6 10 29 6 7 30 71 -- 2 71 4 71 6 30 6 30 7 29 7 14 7 10
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 -1 -4 -16 0 10 15 -- -16 15 -4 10 -1 0
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 50 -10 80 0 70 10 21 50 30 21 21 71 -1 0 30 30 -- -10 80 -1 71 0 70 0 50 10 50 21 30 21 30 21 30
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 22 25 21 15 10 4 -- 4 25 10 22 15 21
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 30 25 21 69 15 51 5 30 30 -- 5 69 15 51 21 30 25 30 30
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 50 -10 80 0 70 60 21 50 0 50 22 80 -- -10 80 0 80 0 70 21 60 22 50 50 50
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 8 -10 41 12 -5 10 60 20 50 11 30 41 40 -- -10 60 -5 50 8 41 10 41 11 40 12 30 20
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 30 25 21 15 10 5 21 21 21 -- 5 30 10 25 15 21 21 21 21
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 30 25 15 10 5 -- 5 30 10 25 15
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 25 21 -2 15 51 5 21 -- -2 51 5 25 15 21 21
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -10 80 -1 -1 10 51 20 30 40 80 -- -10 80 -1 80 -1 51 10 40 20 30
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -10 80 0 70 10 60 20 50 30 40 -10 -10 70 -- -10 80 -10 70 -10 70 0 60 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 25 21 15 10 5 60 21 21 5 -- 5 60 5 25 10 21 15 21 21
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -9 1 -10 80 0 70 10 60 20 30 40 60 30 -- -10 80 -9 70 0 60 1 60 10 40 20 30 30
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 30 25 30 21 15 10 4 -- 4 30 10 30 15 25 21
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 4 6 8 10 12 17 4 8 -- 4 17 4 12 6 10 8 8
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 2 4 6 8 10 16 4 12 -- 2 16 4 12 4 10 6 8
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -1 0 -3 2 10 3 6 2 1 10 7 1 -- -3 10 -1 10 0 7 1 6 1 3 2 2
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 30 25 30 25 21 15 15 10 4 -- 4 30 10 30 15 25 15 25 21
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 0 0 -3 5 3 3 -1 1 10 7 -- -3 10 -1 7 0 5 0 3 1 3
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 7 3 16 14 12 8 10 8 -- 3 16 7 14 8 12 8 10
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 7 1 -5 14 6 13 12 8 13 8 -- -5 14 1 13 6 13 7 12 8 8
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 50 -10 80 81 0 70 10 61 21 50 30 21 21 -1 0 -- -10 81 -1 80 0 70 0 61 10 50 21 50 21 30 21
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 5 10 14 21 25 -11 30 30 10 10 10 10 -- -11 30 5 30 10 25 10 21 10 14 10 10
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 16 -10 80 70 -4 10 60 50 30 50 -- -10 80 -4 70 10 60 16 50 30 50
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 16 -10 80 -4 10 60 50 1 30 50 -- -10 80 -4 60 1 50 10 50 16 30
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 50 -10 71 50 0 0 70 10 20 24 50 30 10 50 -- -10 71 0 70 0 50 10 50 10 50 20 50 24 30
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 -15 -10 0 60 15 15 -- -15 60 -10 15 0 15
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 5 5 10 14 26 24 -5 30 10 -- -5 30 5 26 5 24 10 14 10
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 30 25 40 25 20 15 10 5 21 20 25 -- 5 40 10 30 15 25 20 25 20 25 21
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -10 80 0 81 40 70 -9 10 59 20 40 50 30 40 -10 10 -- -10 81 -10 80 -9 70 0 59 10 50 10 40 20 40 30 40
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -1 -3 12 2 1 10 7 -2 -3 -- -3 12 -3 10 -2 7 -1 2 1
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 -1 0 -3 5 3 2 1 10 7 -3 10 -- -3 10 -3 10 -1 7 0 5 1 3 2
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 7 2 16 7 4 14 6 8 10 -2 -- -2 16 2 14 4 10 6 8 7 7
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 7 14 9 12 8 10 -- 7 14 8 12 9 10
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 10 -5 0 15 -16 -10 -15 -15 -5 -5 -- -16 15 -15 10 -15 0 -10 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 -10 26 0 10 20 40 50 60 70 80 10 -- -10 80 0 70 10 60 10 50 20 40 26
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 -1 70 30 21 13 10 5 5 21 5 -- -1 70 5 30 5 21 5 21 10 13
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 9 25 21 15 10 1 30 15 -- 1 30 9 25 10 21 15 15
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 30 25 40 20 15 10 5 21 59 21 59 25 21 -- 5 59 10 59 15 40 20 30 21 25 21 25 21
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 7 2 7 10 14 10 6 -- 2 14 6 10 7 10 7
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 30 25 40 6 20 15 10 5 21 -- 5 40 6 30 10 25 15 21 20
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -1 0 -3 5 3 2 1 11 2 7 -- -3 11 -1 7 0 5 1 3 2 2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 -1 6 -3 5 3 2 1 81 10 7 -3 -3 -- -3 81 -3 10 -3 7 -1 6 1 5 2 3
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 -1 -3 5 3 2 1 10 7 1 -- -3 10 -1 7 1 5 1 3 2
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -10 80 0 70 10 60 20 50 30 71 11 41 -10 80 -- -10 80 -10 80 0 71 10 70 11 60 20 50 30 41
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 50 -10 80 0 70 10 60 20 50 30 10 -- -10 80 0 70 10 60 10 50 20 50 30
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 -1 0 -3 5 3 2 1 10 7 1 0 -- -3 10 -1 7 0 5 0 3 1 2 1
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 9 80 12 70 10 60 20 50 40 9 40 10 -- 9 80 9 70 10 60 10 50 12 40 20 40
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 20 21 60 9 25 21 15 5 21 25 60 60 -- 5 60 9 60 15 60 20 25 21 25 21 21
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 30 25 21 15 10 5 21 29 21 15 21 5 -- 5 30 5 29 10 25 15 21 15 21 21 21
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 30 25 21 15 59 10 5 21 29 21 15 -16 21 10 -- -16 59 5 30 10 29 10 25 15 21 15 21 21 21
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 60 80 11 70 10 60 50 30 40 10 60 -- 10 80 10 70 11 60 30 60 40 60 50
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 10 -16 25 79 26 30 25 -- -16 79 10 30 25 26 25
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 20 80 10 60 50 30 80 30 30 30 -- 10 80 20 80 30 60 30 50 30 30
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 50 -10 51 80 70 60 61 20 50 30 0 21 -- -10 80 0 70 20 61 21 60 30 51 50 50
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 69 70 80 0 25 4 20 50 30 10 -- 0 80 4 70 10 69 20 50 25 30
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 6 49 6 -- 6 49 6
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 50 -10 80 1 0 70 10 60 21 50 30 0 8 21 -- -10 80 0 70 0 60 1 50 8 50 10 30 21 21
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 50 80 9 60 20 50 30 30 -- 9 80 20 60 30 50 30 50
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -1 0 -3 5 3 2 1 70 10 7 -3 10 -- -3 70 -3 10 -1 10 0 7 1 5 2 3
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 5 10 14 21 25 31 6 10 -- 5 31 6 25 10 21 10 14
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 6 7 2 16 7 4 14 6 12 8 10 6 -- 2 16 4 14 6 12 6 10 6 8 7 7
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 50 -10 80 0 70 10 60 20 50 30 20 -- -10 80 0 70 10 60 20 50 20 50 30
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 50 -10 80 0 70 22 10 60 21 50 30 0 21 50 10 -- -10 80 0 70 0 60 10 50 10 50 21 50 21 30 22
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 10 20 25 79 -3 -- -3 79 10 25 20
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 20 21 60 9 25 61 21 15 5 21 21 25 60 21 -- 5 61 9 60 15 60 20 25 21 25 21 21 21 21
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 -10 80 0 -9 70 10 60 20 41 30 40 -- -10 80 -9 70 0 60 10 41 20 40 30
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 1 -10 80 0 70 10 26 20 30 40 60 30 1 30 80 -- -10 80 0 80 1 70 1 60 10 40 20 30 26 30 30
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 80 12 70 10 60 9 20 50 30 30 40 41 40 40 -- 9 80 10 70 12 60 20 50 30 41 30 40 40 40
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 6 8 10 12 17 -- 6 17 8 12 10
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 5 20 25 30 -- 5 30 20 25
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 10 14 21 25 30 10 14 -- 10 30 10 25 14 21 14
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -10 80 0 70 10 60 20 50 30 40 -10 -10 70 40 -- -10 80 -10 70 -10 70 0 60 10 50 20 40 30 40
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 5 5 5 5 5 5 5 5 5 5 5 5 5 -- 5 5 5 5 5 5 5 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 0 0 0 0 0 1 1 1 1 1 -- 0 1 0 1 0 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 5 5 5 5 5 5 5 5 5 5 5 5 4 -- 4 5 5 5 5 5 5 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 1 2 3 4 5 6 7 1 2 3 4 5 6 7 -- 1 7 1 7 2 6 2 6 3 5 3 5 4 4
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 7 6 5 4 3 2 1 7 6 5 4 3 2 1 -- 1 7 1 7 2 6 2 6 3 5 3 5 4 4
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 2 2 2 2 2 2 2 2 2 2 -- 2 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 1 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 10000000000 0 -10000000000 -- -10000000000 10000000000 0
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 -1 0 -3 3 2 1 7 3 -- -3 7 -1 3 0 3 1 2
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -5 0 15 -10 -15 -- -15 15 -10 0 -5
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 5 10 14 20 25 -10 -- -10 25 5 20 10 14
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 -5 0 15 -1 -15 -- -15 15 -5 0 -1
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 2 16 4 15 14 6 12 8 20 10 6 -- 2 20 4 16 6 15 6 14 8 12 10
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -15 -10 0 10 15 -5 10 -- -15 15 -10 10 -5 10 0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 10 0 15 -10 -15 -- -15 15 -10 10 0
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 30 25 20 15 10 7 5 7 -- 5 30 7 25 7 20 10 15
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 10 0 15 -10 1 -15 -- -15 15 -10 10 0 1
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 5 2 1 4 7 6 5 8 4 -- 1 8 2 7 4 6 4 5 5
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -5 0 15 -1 -15 -6 -5 -- -15 15 -6 0 -5 -1 -5
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 3 10 1 4 7 6 5 4 -- 1 10 3 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -1 0 -3 3 2 1 10 7 -- -3 10 -1 7 0 3 1 2
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -1 0 -3 3 2 1 10 7 7 -- -3 10 -1 7 0 7 1 3 2
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -1 0 -3 2 1 10 7 7 -- -3 10 -1 7 0 7 1 2
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -5 0 15 -1 -15 -6 -5 -15 -2 -5 -- -15 15 -15 0 -6 -1 -5 -2 -5 -5
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 -10 80 0 70 60 20 50 30 40 -- -10 80 0 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -5 15 -1 -15 -6 -5 -- -15 15 -6 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 3 2 1 4 7 6 5 3 -- 1 7 2 6 3 5 3 4
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 -5 0 10 15 -1 -15 -- -15 15 -5 10 -1 0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 3 10 1 4 7 -1 6 5 4 -- -1 10 1 7 3 6 4 5 4
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 16 4 14 6 12 8 10 6 -- 4 16 6 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -9 80 0 70 60 20 50 30 40 -- -9 80 0 70 20 60 30 50 40
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -1 0 -3 3 2 1 7 7 -- -3 7 -1 7 0 3 1 2
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -10 0 10 20 30 40 50 70 80 -- -10 80 0 70 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 -1 3 0 -3 3 2 1 7 3 1 -- -3 7 -1 3 0 3 1 3 1 2
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -5 0 15 -1 -15 -1 -- -15 15 -5 0 -1 -1
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 10 0 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 0 -10
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 5 14 80 20 25 -10 25 -- -10 80 5 25 14 25 20
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 30 25 20 15 10 6 -- 6 30 10 25 15 20
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 4 6 8 10 12 14 3 16 -- 3 16 4 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 10 0 50 -10 -15 -15 -15 -- -15 50 -15 10 -15 0 -10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -15 -10 0 10 15 10 -- -15 15 -10 10 0 10
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 -1 3 0 -3 3 2 2 1 7 3 1 -- -3 7 -1 3 0 3 1 3 1 2 2
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -1 3 0 -3 2 1 7 3 1 0 -3 -- -3 7 -3 3 -1 3 0 2 0 1 1
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -1 0 -2 -3 3 2 1 7 3 -- -3 7 -2 3 -1 3 0 2 1
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -1 20 0 -3 3 2 1 10 7 7 2 -- -3 20 -1 10 0 7 1 7 2 3 2
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 4 6 9 10 12 14 3 16 4 16 -- 3 16 4 16 4 14 6 12 9 10
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 -1 0 -3 3 2 10 7 -- -3 10 -1 7 0 3 2
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 -15 -10 0 10 15 -5 70 -- -15 70 -10 15 -5 10 0
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 0 -3 3 2 10 7 -- -3 10 0 7 2 3
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -9 80 0 9 70 8 20 50 30 40 -- -9 80 0 70 8 50 9 40 20 30
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 0 -3 3 1 10 7 -- -3 10 0 7 1 3
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -1 0 -3 3 2 1 20 3 1 -- -3 20 -1 3 0 3 1 2 1
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -5 15 -1 -15 15 -5 -- -15 15 -5 15 -5 -1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 2 4 6 8 10 12 14 16 8 -- 2 16 4 14 6 12 8 10 8
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 12 81 5 14 80 20 25 -10 -- -10 81 5 80 12 25 14 20
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -1 0 -3 3 2 1 7 80 -- -3 80 -1 7 0 3 1 2
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -15 -10 0 0 10 15 10 -- -15 15 -10 10 0 10 0
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 2 16 4 14 12 8 10 -- 2 16 4 14 8 12 10
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 2 4 6 8 10 12 14 16 8 8 -- 2 16 4 14 6 12 8 10 8 8
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -10 0 10 20 30 40 50 70 80 80 -- -10 80 0 80 10 70 20 50 30 40
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -5 0 15 -1 -15 -6 -5 -15 -2 -5 0 -- -15 15 -15 0 -6 0 -5 -1 -5 -2 -5
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -10 80 0 70 10 60 20 30 40 -- -10 80 0 70 10 60 20 40 30
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 3 -5 1 4 7 6 5 4 -- -5 7 1 6 3 5 4 4
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 -10 80 0 70 60 20 50 30 30 40 -- -10 80 0 70 20 60 30 50 30 40
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 25 20 15 10 -- 10 25 15 20
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 -1 0 -3 3 -10 2 1 20 3 1 -- -10 20 -3 3 -1 3 0 2 1 1
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 9 -5 0 15 -10 -5 -5 -- -10 15 -5 9 -5 0 -5
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 10 50 0 15 -10 -15 -15 -15 -- -15 50 -15 15 -15 10 -10 0
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -5 0 15 16 -1 -14 -1 0 -- -14 16 -5 15 -1 0 -1 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 -1 0 -3 3 2 1 10 7 7 7 -- -3 10 -1 7 0 7 1 7 2 3
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 0 10 0 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 0 -10 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -10 10 20 30 40 50 70 80 80 -- -10 80 10 80 20 70 30 50 40
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 25 20 15 10 6 -- 6 25 10 20 15
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 3 2 1 4 7 5 3 -- 1 7 2 5 3 4 3
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -5 0 15 -1 -15 -6 -5 -15 -2 -5 -3 0 -- -15 15 -15 0 -6 0 -5 -1 -5 -2 -5 -3
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 30 25 20 15 9 5 -- 5 30 9 25 15 20
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -1 3 0 -3 3 10 2 1 7 3 -- -3 10 -1 7 0 3 1 3 2 3
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 16 14 6 12 8 10 6 -- 6 16 6 14 8 12 10
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 2 4 6 8 10 12 14 16 8 6 -- 2 16 4 14 6 12 6 10 8 8
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 10 0 -3 4 2 1 20 3 1 3 -- -3 20 0 10 1 4 1 3 2 3
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -1 0 -3 3 2 1 10 7 1 -- -3 10 -1 7 0 3 1 2 1
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 9 -5 1 15 -10 -5 -5 -- -10 15 -5 9 -5 1 -5
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 -5 0 15 -15 -1 -- -15 15 -5 0 -1
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -10 80 0 70 60 50 30 40 -- -10 80 0 70 30 60 40 50
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -1 0 -3 3 2 1 20 3 -- -3 20 -1 3 0 3 1 2
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 9 -5 50 2 15 -10 -5 -5 -- -10 50 -5 15 -5 9 -5 2
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -5 0 15 -6 -1 -15 -6 -5 -15 -2 -5 -15 -15 -- -15 15 -15 0 -15 -1 -15 -2 -6 -5 -6 -5 -5
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 10 50 0 15 -10 -15 -15 -15 -15 -- -15 50 -15 15 -15 10 -15 0 -10
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -5 15 -1 -15 -6 -- -15 15 -6 -1 -5
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -10 80 0 40 0 70 60 50 30 40 -- -10 80 0 70 0 60 30 50 40 40
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 10 -5 -10 15 -10 -15 -- -15 15 -10 10 -10 -5
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -5 0 15 20 -15 -6 -5 -15 -2 -5 -3 0 -- -15 20 -15 15 -6 0 -5 0 -5 -2 -5 -3
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 -1 0 -3 3 2 1 7 7 -1 -1 -1 -- -3 7 -1 7 -1 3 -1 2 -1 1 0
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 2 4 6 8 8 10 12 14 16 8 -- 2 16 4 14 6 12 8 10 8 8
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 2 4 6 8 10 12 14 16 8 8 16 -- 2 16 4 16 6 14 8 12 8 10 8
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 4 6 8 10 12 14 16 8 8 16 16 -- 4 16 6 16 8 16 8 14 8 12 10
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 3 10 1 4 7 6 5 4 3 -- 1 10 3 7 3 6 4 5 4
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 12 81 14 80 20 25 -10 14 -- -10 81 12 80 14 25 14 20
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 10 50 0 15 -10 -15 -15 -15 -15 50 -- -15 50 -15 50 -15 15 -15 10 -10 0
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -9 80 0 9 70 8 20 50 30 40 30 -- -9 80 0 70 8 50 9 40 20 30 30
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -5 0 15 20 -15 -6 -1 -5 -15 -2 -5 -3 0 -- -15 20 -15 15 -6 0 -5 0 -5 -1 -5 -2 -3
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 -1 0 -3 3 2 1 10 7 8 7 7 -- -3 10 -1 8 0 7 1 7 2 7 3
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 30 25 15 9 5 -- 5 30 9 25 15
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 3 10 -5 4 7 6 5 4 -- -5 10 3 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 0 -6 2 10 7 -- -6 10 0 7 2
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 -15 -10 0 8 15 -5 10 15 -- -15 15 -10 15 -5 10 0 8
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 3 1 4 7 6 5 4 -- 1 7 3 6 4 5 4
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 -1 0 -4 3 2 10 7 -3 -- -4 10 -3 7 -1 3 0 2
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 0 -3 3 -6 10 7 -3 -- -6 10 -3 7 -3 3 0
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 4 5 9 10 12 14 3 16 4 16 -- 3 16 4 16 4 14 5 12 9 10
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 30 25 20 14 10 7 5 7 -- 5 30 7 25 7 20 10 14
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -5 -10 0 10 15 -1 -15 10 -- -15 15 -10 10 -5 10 -1 0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 9 -5 0 15 -10 -5 -5 9 -- -10 15 -5 9 -5 9 -5 0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 2 16 4 14 8 10 -- 2 16 4 14 8 10
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 3 10 -5 4 7 6 5 5 4 -- -5 10 3 7 4 6 4 5 5
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 -1 0 -3 5 3 2 1 10 6 7 -- -3 10 -1 7 0 6 1 5 2 3
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -1 0 -3 3 2 1 20 8 80 80 -- -3 80 -1 80 0 20 1 8 2 3
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 16 4 -15 14 12 8 10 -- -15 16 4 14 8 12 10
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 2 4 6 8 10 12 14 16 8 8 14 -- 2 16 4 14 6 14 8 12 8 10 8
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 2 16 4 14 12 8 10 14 -- 2 16 4 14 8 14 10 12
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 12 82 5 14 80 20 25 -10 -- -10 82 5 80 12 25 14 20
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 16 4 25 20 6 12 8 10 6 -- 4 25 6 20 6 16 8 12 10
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -1 0 -3 3 2 4 1 7 3 -- -3 7 -1 4 0 3 1 3 2
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 0 3 1 10 7 -- 0 10 1 7 3
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 -5 0 15 20 14 -6 -1 -5 -15 -2 -5 -3 0 -- -15 20 -6 15 -5 14 -5 0 -5 0 -3 -1 -2
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 10 0 -3 4 5 1 20 3 1 -- -3 20 0 10 1 5 1 4 3
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -11 10 20 30 39 50 70 80 80 80 -- -11 80 10 80 20 80 30 70 39 50
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 30 25 20 15 10 7 5 7 30 -- 5 30 7 30 7 25 10 20 15
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -5 3 10 1 4 7 6 5 4 3 -- -5 10 1 7 3 6 3 5 4 4
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 -1 0 -3 2 1 7 7 -2 -1 -1 -- -3 7 -2 7 -1 2 -1 1 -1 0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 -1 0 -3 3 2 1 7 80 -1 0 -1 -- -3 80 -1 7 -1 3 -1 2 0 1 0
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 12 0 14 80 20 -10 25 -10 14 -- -10 80 -10 25 0 20 12 14 14
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 50 15 -1 -15 -6 -1 -- -15 50 -6 15 -1 -1
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 9 -5 1 15 -10 -5 -5 9 1 -- -10 15 -5 9 -5 9 -5 1 1
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -1 1 3 0 -3 3 2 2 1 7 3 1 0 3 0 -- -3 7 -1 3 0 3 0 3 0 3 1 2 1 2 1
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 9 -5 50 2 15 -10 -5 -5 -5 9 -- -10 50 -5 15 -5 9 -5 9 -5 2
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -5 0 15 -1 -15 -6 -5 -15 -2 -2 0 -- -15 15 -15 0 -6 0 -5 -1 -5 -2 -2
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 25 20 15 10 4 -- 4 25 10 20 15
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 0 -3 40 3 20 -6 10 7 -3 -- -6 40 -3 20 -3 10 0 7 3
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 5 10 14 20 25 -- 5 25 10 20 14
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 10 0 15 -10 -15 -10 -- -15 15 -10 10 -10 0
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 -1 0 -3 3 2 1 7 -- -3 7 -1 3 0 2 1
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 -10 0 0 10 15 80 10 -- -10 80 0 15 0 10 10
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -5 -10 0 10 15 -1 10 -- -10 15 -5 10 -1 10 0
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 5 10 15 82 25 30 -- 5 82 10 30 15 25
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 9 -5 1 15 -10 -5 -5 9 1 -10 -- -10 15 -10 9 -5 9 -5 1 -5 1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 9 -5 50 2 -10 -5 50 -5 -5 9 -- -10 50 -5 50 -5 9 -5 9 -5 2
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 10 -5 1 15 -10 -5 -5 -- -10 15 -5 10 -5 1 -5
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 -1 0 -14 3 2 1 7 7 -1 -1 -1 -- -14 7 -1 7 -1 3 -1 2 -1 1 0
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 10 0 -2 4 2 1 20 3 1 3 -- -2 20 0 10 1 4 1 3 2 3
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -1 0 0 -3 3 2 4 1 7 3 20 -- -3 20 -1 7 0 4 0 3 1 3 2
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 2 4 6 8 10 12 14 16 8 8 1 14 -- 1 16 2 14 4 14 6 12 8 10 8 8
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 2 16 4 14 12 8 14 10 14 -- 2 16 4 14 8 14 10 14 12
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 10 0 -15 50 -10 -15 -15 -15 -15 -- -15 50 -15 10 -15 0 -15 -10 -15
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 10 -5 1 15 -10 -5 -5 -5 10 -- -10 15 -5 10 -5 10 -5 1 -5
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 3 2 1 4 7 6 2 5 -- 1 7 2 6 2 5 3 4
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 10 50 0 15 -10 -15 -2 -15 -15 -15 -- -15 50 -15 15 -15 10 -15 0 -10 -2
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -10 -1 80 0 70 10 60 20 50 30 40 -- -10 80 -1 70 0 60 10 50 20 40 30
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 2 16 4 50 14 40 12 8 10 9 4 -- 2 50 4 40 4 16 8 14 9 12 10
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 4 5 10 10 12 14 3 16 4 16 -- 3 16 4 16 4 14 5 12 10 10
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -1 0 -3 3 60 2 1 20 1 -- -3 60 -1 20 0 3 1 2 1
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 12 82 5 14 80 20 25 -10 82 -- -10 82 5 82 12 80 14 25 20
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 2 4 6 8 10 12 14 25 8 8 16 -- 2 25 4 16 6 14 8 12 8 10 8
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -5 0 15 -1 -15 -6 -5 -15 -2 -5 15 -6 -- -15 15 -15 15 -6 0 -6 -1 -5 -2 -5 -5
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -1 20 -3 3 2 1 10 7 7 2 -- -3 20 -1 10 1 7 2 7 2 3
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 -10 0 10 -3 30 40 50 70 80 80 -- -10 80 -3 80 0 70 10 50 30 40
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 30 7 50 0 15 -10 -15 -2 -15 -15 -- -15 50 -15 30 -15 15 -10 7 -2 0
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 12 81 5 14 80 20 25 -10 12 -- -10 81 5 80 12 25 12 20 14
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 -15 -10 0 10 15 -5 70 15 -- -15 70 -10 15 -5 15 0 10
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -1 6 -3 2 1 10 7 7 -- -3 10 -1 7 1 7 2 6
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -15 0 10 0 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 0 -15 0 -10
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 -10 80 0 70 59 60 20 50 30 40 -- -10 80 0 70 20 60 30 59 40 50
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -5 14 -10 0 10 15 -1 10 -- -10 15 -5 14 -1 10 0 10
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 3 10 1 4 7 -1 6 5 -3 -- -3 10 -1 7 1 6 3 5 4
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -15 0 10 0 15 -10 -15 -1 -15 -15 -15 -- -15 15 -15 10 -15 0 -15 0 -15 -1 -10
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 9 -5 1 15 -10 -10 -5 8 -5 9 1 -10 -- -10 15 -10 9 -10 9 -5 8 -5 1 -5 1
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 12 81 82 5 14 80 20 25 82 -- 5 82 12 82 14 81 20 80 25
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 10 0 15 4 82 -10 -- -10 82 0 15 4 10
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 5 10 14 20 25 -10 14 -- -10 25 5 20 10 14 14
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 2 16 4 14 12 8 14 16 -- 2 16 4 16 8 14 12 14
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 -1 0 -3 3 2 1 7 7 7 -- -3 7 -1 7 0 7 1 3 2
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -10 80 0 70 59 60 20 50 30 39 -- -10 80 0 70 20 60 30 59 39 50
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -5 -10 0 10 15 -9 -1 -15 10 -- -15 15 -10 10 -9 10 -5 0 -1
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -1 0 0 25 -3 3 2 4 1 7 3 20 -- -3 25 -1 20 0 7 0 4 1 3 2 3
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 16 4 25 20 6 12 8 6 -- 4 25 6 20 6 16 8 12
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 5 10 15 20 25 30 20 -- 5 30 10 25 15 20 20
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 3 10 1 4 3 7 5 4 3 5 -- 1 10 3 7 3 5 3 5 4 4
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -1 0 -14 3 2 1 7 7 -1 80 -- -14 80 -1 7 -1 7 0 3 1 2
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 -15 -10 0 10 15 -5 0 -- -15 15 -10 10 -5 0 0
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 12 81 5 14 80 20 25 -10 81 -- -10 81 5 81 12 80 14 25 20
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 10 16 0 15 -10 -15 -2 -15 -15 -- -15 16 -15 15 -15 10 -10 0 -2
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 30 -10 0 10 20 30 40 50 70 80 -- -10 80 0 70 10 50 20 40 30 30
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 2 16 4 14 6 8 10 -- 2 16 4 14 6 10 8
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -9 0 70 60 20 50 30 40 -10 50 -- -10 70 -9 60 0 50 20 50 30 40
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 2 16 4 14 -1 6 12 10 -- -1 16 2 14 4 12 6 10
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 0 3 1 10 7 3 3 -- 0 10 1 7 3 3 3
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 2 16 4 14 12 10 -- 2 16 4 14 10 12
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 -15 0 10 0 15 -10 -15 -15 -15 0 -- -15 15 -15 10 -15 0 -15 0 -10 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 9 -5 0 70 -10 -5 -5 9 -5 -- -10 70 -5 9 -5 9 -5 0 -5
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 -5 0 15 20 -15 -6 -1 -5 -15 -2 -5 -3 0 -15 -- -15 20 -15 15 -15 0 -6 0 -5 -1 -5 -2 -5 -3
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 2 16 4 14 12 -5 10 2 14 -- -5 16 2 14 2 14 4 12 10
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 2 5 10 15 20 25 30 -- 2 30 5 25 10 20 15
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 3 10 1 4 3 5 4 3 5 5 -- 1 10 3 5 3 5 3 5 4 4
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 0 10 0 -15 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 0 -15 0 -10
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -5 2 -10 0 10 15 -9 -1 -15 10 -- -15 15 -10 10 -9 10 -5 2 -1 0
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 10 -15 0 10 1 0 15 -10 -15 -1 -15 -15 -15 -- -15 15 -15 10 -15 10 -15 1 -15 0 -10 0 -1
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -1 0 -3 3 2 1 10 7 1 7 3 -- -3 10 -1 7 0 7 1 3 1 3 2
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 0 -3 3 60 2 1 20 1 20 -- -3 60 0 20 1 20 1 3 2
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -1 0 -14 3 2 1 7 7 -1 -1 -14 -1 -- -14 7 -14 7 -1 3 -1 2 -1 1 -1 0
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 10 1 4 7 -1 6 5 4 -- -1 10 1 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -10 10 20 30 40 50 70 80 80 30 -- -10 80 10 80 20 70 30 50 30 40
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 -1 3 0 -3 2 1 7 3 1 0 -3 0 -- -3 7 -3 3 -1 3 0 2 0 1 0 1
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 3 20 1 4 7 6 5 4 -- 1 20 3 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 10 -5 1 -9 -5 -5 -5 10 -- -9 10 -5 10 -5 1 -5 -5
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 16 2 16 4 15 14 6 12 8 20 10 6 -- 2 20 4 16 6 16 6 15 8 14 10 12
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 -1 3 0 -3 3 10 1 7 3 -- -3 10 -1 7 0 3 1 3 3
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 30 25 15 9 5 9 -- 5 30 9 25 9 15
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 10 50 1 16 -10 -15 -15 -15 -- -15 50 -15 16 -15 10 -10 1
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -1 3 0 -3 2 1 7 -6 3 1 0 -3 -- -6 7 -3 3 -3 3 -1 2 0 1 0 1
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 2 4 6 10 12 14 16 8 -- 2 16 4 14 6 12 8 10
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 6 10 0 -2 4 2 1 20 3 15 1 3 -- -2 20 0 15 1 10 1 6 2 4 3 3
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 10 -5 1 -9 -5 -8 -5 -5 10 -- -9 10 -8 10 -5 1 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 10 16 0 15 -10 -14 -2 -15 -15 -- -15 16 -15 15 -14 10 -10 0 -2
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 10 8 0 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 8 -10 0
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 16 4 25 -1 6 12 8 6 -- -1 25 4 16 6 12 6 8
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -1 0 -14 3 50 1 7 7 -1 80 -- -14 80 -1 50 -1 7 0 7 1 3
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 5 2 -4 1 4 7 6 5 -2 8 4 -- -4 8 -2 7 1 6 2 5 4 5 4
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 -10 2 -3 1 4 7 6 5 -2 8 4 4 5 -- -10 8 -3 7 -2 6 1 5 2 5 4 4 4
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 -1 3 0 -3 3 10 1 7 3 1 -- -3 10 -1 7 0 3 1 3 1 3
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 -5 15 -1 15 -- -5 15 -1 15
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 30 20 15 10 7 5 11 7 30 11 -- 5 30 7 30 7 20 10 15 11 11
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 0 -3 40 3 20 -6 10 7 -3 -3 -- -6 40 -3 20 -3 10 -3 7 0 3
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 12 81 5 14 20 25 -10 -- -10 81 5 25 12 20 14
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 9 -5 50 2 15 -10 -5 -5 -5 9 15 -- -10 50 -5 15 -5 15 -5 9 -5 9 2
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 49 -10 0 10 30 40 50 70 80 80 -- -10 80 0 80 10 70 30 50 40 49
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 2 16 4 12 -5 10 2 14 -- -5 16 2 14 2 12 4 10
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 2 20 1 4 7 6 5 4 -- 1 20 2 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -1 1 3 0 -3 3 2 2 1 7 3 1 0 3 0 -3 -- -3 7 -3 3 -1 3 0 3 0 3 0 2 1 2 1 1
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 10 15 -10 -15 -15 -15 -- -15 15 -15 10 -15 -10
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 9 -5 50 2 15 -10 -5 -5 -5 -- -10 50 -5 15 -5 9 -5 2 -5
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 -10 0 10 15 -1 -15 -5 -- -15 15 -10 10 -5 0 -1
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 -5 2 -10 0 10 15 -1 -15 10 -- -15 15 -10 10 -5 10 -1 2 0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 3 1 6 4 7 6 5 4 -- 1 7 3 6 4 6 4 5
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 -1 0 50 4 0 -3 10 3 2 4 1 7 3 20 3 -- -3 50 -1 20 0 10 0 7 1 4 2 4 3 3 3
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 9 -5 -11 15 -10 -5 -6 -5 -- -11 15 -10 9 -6 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 16 2 16 4 15 14 6 12 8 20 10 30 6 -- 2 30 4 20 6 16 6 16 8 15 10 14 12
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 -1 0 -3 2 1 10 7 7 2 -- -3 10 -1 7 0 7 1 2 2
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 2 16 4 6 12 8 10 -- 2 16 4 12 6 10 8
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 30 25 -14 15 9 5 -- -14 30 5 25 9 15
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -5 0 15 20 -15 -9 -1 -5 -15 -2 -5 5 -3 0 -- -15 20 -15 15 -9 5 -5 0 -5 0 -5 -1 -3 -2
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 -5 0 15 -1 -15 -6 -5 -15 -- -15 15 -15 0 -6 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -1 0 -14 3 50 1 7 7 -1 80 0 -- -14 80 -1 50 -1 7 0 7 0 3 1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 10 -5 0 15 -10 -15 15 -- -15 15 -10 15 -5 10 0
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 10 8 0 15 -10 -15 -15 -- -15 15 -15 10 -10 8 0
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 16 4 25 20 6 12 8 5 12 -- 4 25 5 20 6 16 8 12 12
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 30 -10 0 10 20 30 40 50 70 80 50 -- -10 80 0 70 10 50 20 50 30 40 30
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 9 -5 1 15 -10 -6 -5 -5 -- -10 15 -6 9 -5 1 -5 -5
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 3 10 4 7 6 5 4 3 -- 3 10 3 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 -9 80 0 70 60 20 50 30 39 -- -9 80 0 70 20 60 30 50 39
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 10 0 15 4 82 -- 0 82 4 15 10
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 12 81 5 14 80 20 25 -10 81 25 -- -10 81 5 81 12 80 14 25 20 25
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 10 16 0 15 -10 -15 -2 -15 -15 -15 15 -- -15 16 -15 15 -15 15 -15 10 -10 0 -2
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 10 50 0 15 -10 -15 -15 -15 50 -- -15 50 -15 50 -15 15 -10 10 0
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 9 -5 0 -1 15 -10 -5 -5 9 -- -10 15 -5 9 -5 9 -5 0 -1
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -1 0 -3 3 2 1 20 8 80 80 0 -- -3 80 -1 80 0 20 0 8 1 3 2
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 2 4 6 8 10 12 16 8 8 1 14 -- 1 16 2 14 4 12 6 10 8 8 8
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 2 4 -2 8 10 12 14 16 8 8 14 -- -2 16 2 14 4 14 8 12 8 10 8
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 -1 0 -3 5 3 2 1 10 25 6 7 -- -3 25 -1 10 0 7 1 6 2 5 3
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 9 -5 50 2 15 -10 -5 -5 16 9 -- -10 50 -5 16 -5 15 -5 9 2 9
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 40 10 -15 0 10 15 -5 -- -15 40 -5 15 0 10 10
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -10 80 0 70 10 60 30 40 -- -10 80 0 70 10 60 30 40
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 -1 3 0 -3 3 10 1 7 3 1 1 -- -3 10 -1 7 0 3 1 3 1 3 1
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -15 1 -10 0 10 15 -5 -- -15 15 -10 10 -5 1 0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 10 0 -3 4 2 1 20 1 3 -- -3 20 0 10 1 4 1 3 2
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 0 -3 3 60 2 1 20 0 1 20 -- -3 60 0 20 0 20 1 3 1 2
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 -1 3 0 -3 3 3 10 1 7 3 1 1 -- -3 10 -1 7 0 3 1 3 1 3 1 3
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 11 4 7 6 5 4 3 -- 3 11 4 7 4 6 5
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 10 0 15 -10 -15 25 -- -15 25 -10 15 0 10
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 -5 15 16 -1 -14 -1 0 -- -14 16 -5 15 -1 0 -1
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -1 0 -3 3 2 1 20 80 8 80 80 8 -- -3 80 -1 80 0 80 1 20 2 8 3 8
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 30 21 25 20 15 10 6 20 -- 6 30 10 25 15 21 20 20
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -10 80 0 71 10 30 40 -- -10 80 0 71 10 40 30
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 -5 0 -2 -1 -15 -- -15 0 -5 -1 -2
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 4 5 9 10 12 14 3 11 16 4 16 16 -- 3 16 4 16 4 16 5 14 9 12 10 11
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 2 16 3 14 8 10 14 -- 2 16 3 14 8 14 10
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 -10 80 0 70 59 60 20 50 30 39 0 -- -10 80 0 70 0 60 20 59 30 50 39
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 0 3 10 7 -- 0 10 3 7
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 -1 1 3 0 -2 3 2 2 1 7 3 1 0 3 0 -- -2 7 -1 3 0 3 0 3 0 3 1 2 1 2 1
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 9 -5 2 -10 -5 -5 -5 9 15 9 -- -10 15 -5 9 -5 9 -5 9 -5 2
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 12 81 14 80 20 25 -10 14 14 14 -- -10 81 12 80 14 25 14 20 14 14
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 2 4 3 6 8 10 12 14 16 8 8 14 14 14 -- 2 16 3 14 4 14 6 14 8 14 8 12 8 10
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 30 -10 0 10 19 30 40 50 70 80 50 -- -10 80 0 70 10 50 19 50 30 40 30
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 3 2 1 4 7 5 3 7 -- 1 7 2 7 3 5 3 4
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 11 -4 15 -10 -15 15 -- -15 15 -10 15 -4 11
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 2 16 4 14 12 -5 10 2 14 2 -- -5 16 2 14 2 14 2 12 4 10
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 0 -3 40 81 3 20 -6 10 7 -3 -- -6 81 -3 40 -3 20 0 10 3 7
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 10 -5 16 0 15 -10 -15 15 -- -15 16 -10 15 -5 15 0 10
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 10 0 -3 4 5 1 20 3 1 -3 -- -3 20 -3 10 0 5 1 4 1 3
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 3 1 4 7 6 5 4 7 -- 1 7 3 7 4 6 4 5
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 9 -5 0 70 -10 39 -5 -5 9 -5 -- -10 70 -5 39 -5 9 -5 9 -5 0
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 -1 0 -3 2 10 7 7 2 -- -3 10 -1 7 0 7 2 2
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 16 9 4 25 -1 6 9 12 8 6 -- -1 25 4 16 6 12 6 9 8 9
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -1 0 50 4 0 10 3 2 4 1 7 3 20 3 50 -- -1 50 0 50 0 20 1 10 2 7 3 4 3 4 3
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -1 3 0 -3 2 59 1 7 3 25 0 -3 -- -3 59 -3 25 -1 7 0 3 0 3 1 2
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -1 0 -3 3 2 1 7 80 -1 12 0 -1 -- -3 80 -1 12 -1 7 -1 3 0 2 0 1
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 81 30 25 15 9 5 9 -- 5 81 9 30 9 25 15
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 -1 3 2 0 -3 3 3 -8 1 7 3 1 1 -- -8 7 -3 3 -1 3 0 3 1 3 1 2 1
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 3 2 4 7 6 5 -- 2 7 3 6 4 5
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 2 -1 0 -3 3 2 1 7 -- -3 7 -1 3 0 2 1 2
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -5 0 14 20 14 -6 -5 -15 -2 -5 -3 0 -- -15 20 -6 14 -5 14 -5 0 -5 0 -3 -2
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 5 10 15 6 20 25 30 20 -- 5 30 6 25 10 20 15 20
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 2 4 6 8 71 2 16 8 8 1 14 -- 1 71 2 16 2 14 4 8 6 8 8
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 80 -1 70 10 60 20 30 40 -- -1 80 10 70 20 60 30 40
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 25 20 30 15 10 4 4 -- 4 30 4 25 10 20 15
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 9 -5 0 70 -10 39 -5 -5 9 -5 9 -- -10 70 -5 39 -5 9 -5 9 -5 9 0
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -1 0 -3 3 -10 2 1 20 3 1 -10 -- -10 20 -10 3 -3 3 -1 2 0 1 1
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 2 15 14 -1 6 12 10 14 -- -1 15 2 14 6 14 10 12
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 10 50 0 15 -10 -15 -2 -15 -15 -- -15 50 -15 15 -15 10 -10 0 -2
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 10 21 16 0 15 -10 -14 -2 -15 -15 16 -- -15 21 -15 16 -14 16 -10 15 -2 10 0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 -1 0 -3 3 2 1 7 3 0 -- -3 7 -1 3 0 3 0 2 1
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 30 25 20 15 10 7 7 30 -- 7 30 7 30 10 25 15 20
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 12 81 14 80 20 25 -10 14 14 14 25 -- -10 81 12 80 14 25 14 25 14 20 14
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 -10 80 0 59 60 20 50 30 40 20 -- -10 80 0 60 20 59 20 50 30 40
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 2 16 4 14 12 -8 -5 10 2 14 -- -8 16 -5 14 2 14 2 12 4 10
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 4 6 8 10 12 59 16 8 8 16 16 -- 4 59 6 16 8 16 8 16 8 12 10
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 2 16 4 14 12 8 8 10 14 -- 2 16 4 14 8 14 8 12 10
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 16 2 16 4 15 14 6 12 8 20 10 6 4 -- 2 20 4 16 4 16 6 15 6 14 8 12 10
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 0 -3 3 2 10 7 7 -- -3 10 0 7 2 7 3
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 11 -15 40 -10 0 10 15 10 -- -15 40 -10 15 0 11 10 10
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 31 -10 80 0 70 60 20 50 30 30 40 -- -10 80 0 70 20 60 30 50 30 40 31
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 3 10 -5 4 -9 7 6 5 4 -- -9 10 -5 7 3 6 4 5 4
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 -1 14 0 -3 3 10 1 7 3 1 -- -3 14 -1 10 0 7 1 3 1 3
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 -1 0 -3 3 1 10 7 8 8 7 -- -3 10 -1 8 0 8 1 7 3 7
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 3 1 10 7 3 3 -- 1 10 3 7 3 3
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 17 4 6 12 8 10 6 -- 4 17 6 12 6 10 8
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 6 10 0 -2 4 2 1 20 3 15 3 -- -2 20 0 15 1 10 2 6 3 4 3
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 30 21 25 20 15 10 -8 21 20 19 -- -8 30 10 25 15 21 19 21 20 20
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 -1 0 -14 3 11 1 7 7 -1 -1 -1 -- -14 11 -1 7 -1 7 -1 3 -1 1 0
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -5 0 15 -1 17 -6 -5 -11 -15 -2 -5 -- -15 17 -11 15 -6 0 -5 -1 -5 -2 -5
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 10 50 0 15 -10 -15 21 -15 -15 -15 50 -- -15 50 -15 50 -15 21 -15 15 -10 10 0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 -1 0 -3 -8 3 2 20 79 8 80 80 0 -- -8 80 -3 80 -1 79 0 20 0 8 2 3
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 16 4 14 12 8 14 10 14 10 -- 4 16 8 14 10 14 10 14 12
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 3 11 4 10 6 5 4 3 -- 3 11 3 10 4 6 4 5
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 9 -5 0 -10 -10 39 -5 -5 9 -5 -- -10 39 -10 9 -5 9 -5 0 -5 -5
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 2 16 4 14 11 8 14 16 -- 2 16 4 16 8 14 11 14
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 10 50 0 15 -10 -15 -15 -15 50 50 -- -15 50 -15 50 -15 50 -10 15 0 10
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 6 0 15 -1 -15 -- -15 15 -1 6 0
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 16 2 16 4 14 6 12 8 20 10 30 6 -- 2 30 4 20 6 16 6 16 8 14 10 12
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 10 0 40 -15 50 -10 -15 -15 -15 -15 -15 -- -15 50 -15 40 -15 10 -15 0 -15 -10 -15
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 -1 0 -3 10 7 7 2 -- -3 10 -1 7 0 7 2
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 -5 0 -2 -1 -15 -1 -- -15 0 -5 -1 -2 -1
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 -1 0 -2 3 2 1 7 3 -- -2 7 -1 3 0 3 1 2
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 3 10 -5 4 7 6 5 5 4 5 -- -5 10 3 7 4 6 4 5 5 5
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 49 -10 10 -3 0 10 30 40 50 70 80 80 -- -10 80 -3 80 0 70 10 50 10 49 30 40
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 -1 0 31 3 2 1 7 3 -- -1 31 0 7 1 3 2 3
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 12 -15 81 82 5 14 80 20 25 82 -- -15 82 5 82 12 81 14 80 20 25
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 30 25 20 9 15 10 5 -- 5 30 9 25 10 20 15
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 10 1 15 -10 -5 -5 -5 10 -- -10 15 -5 10 -5 10 -5 1
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 3 10 1 4 3 5 4 3 17 5 5 5 -- 1 17 3 10 3 5 3 5 4 5 4 5
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 -1 8 0 -3 2 1 10 7 7 -- -3 10 -1 8 0 7 1 7 2
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 2 4 6 10 12 14 16 9 -- 2 16 4 14 6 12 9 10
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 -5 0 15 -11 8 -15 -6 -5 50 -2 -5 -- -15 50 -11 15 -6 8 -5 0 -5 -2 -5
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 49 -10 0 10 15 10 -- -10 49 0 15 10 10
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 10 0 -3 4 5 20 3 1 -3 -- -3 20 -3 10 0 5 1 4 3
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 -1 1 3 0 -3 3 1 2 1 7 3 1 -11 3 0 -3 -- -11 7 -3 3 -3 3 -1 3 0 3 0 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 4 5 10 10 12 3 16 4 16 -- 3 16 4 16 4 12 5 10 10
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 -5 0 15 -1 -15 -6 -15 -- -15 15 -15 0 -6 -1 -5
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 -1 0 -3 -2 3 -2 2 2 20 80 8 80 80 8 -- -3 80 -2 80 -2 80 -1 20 0 8 2 8 2 3
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 -15 -10 9 15 10 -- -15 15 -10 10 9
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 -9 80 0 9 70 8 20 50 30 40 40 -- -9 80 0 70 8 50 9 40 20 40 30
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 81 39 1 10 7 -- 1 81 7 39 10
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 6 0 15 0 -15 0 0 -- -15 15 0 6 0 0 0
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 10 20 30 39 50 70 80 80 80 -- 10 80 20 80 30 80 39 70 50
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 25 20 30 15 25 10 4 4 -- 4 30 4 25 10 25 15 20
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 10 0 -3 4 2 0 20 1 -1 3 4 -- -3 20 -1 10 0 4 0 4 1 3 2
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 39 1 7 10 7 -- 1 39 7 10 7
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 3 4 7 6 5 3 -- 3 7 3 6 4 5
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 -15 10 0 15 -15 -15 -15 0 -- -15 15 -15 10 -15 0 -15 0
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 -1 0 -3 3 2 1 20 8 80 80 0 1 -- -3 80 -1 80 0 20 0 8 1 3 1 2
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 -1 10 -5 4 -9 59 6 5 4 -- -9 59 -5 10 -1 6 4 5 4
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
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
