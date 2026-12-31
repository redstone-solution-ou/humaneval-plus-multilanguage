source ./solution.sh

# check CASE EXPECTED THRESHOLD [NUMBER...]
# EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  below_threshold "$@"
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: got $got, expected $expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 true 100 1 2 4 10
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 5 1 20 4 10
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 21 1 20 4 10
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true 22 1 20 4 10
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 true 11 1 8 4 10
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 false 10 1 8 4 10
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 true 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 true 10 1 3 5 7
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 true 0 -1 -2 -3 -4
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false 7 2 4 6 8
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true 5
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 false 4 1 2 3 4
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 false -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 false 0 1 2 4 10
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 false 6 1 4 7 10
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true 5 3.5 2.2 1.1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 false 4 1 3 4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false -2 1 4 7 10
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false 6 1 4 -4 7 10
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 false 4 1 2 3 -1 4
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 10 1 3 5 7 5
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false 6 4 -4 7 10
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false -1 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false 6 1 4 7 10 7
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false -1 -4 -3 -2 4 -4
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 true 5 1 2 3 -1 4
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 true 11 1 3 5 7
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 true 10 1 4 7 9
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 false 4 1 2 -4 4
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 true 5 1 0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true 0 -1 -2 -4
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 true 4 1 0
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 true 10 1 3 7 5
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false 4 1 2 3 -1 4 4
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false 5 1 3 10 4
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false 6 3 1 4 7 10 7
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 true 5 1.1 3.5 2.2 1.1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false -1 -4 -3 4 -4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 true 10 1 4 7 9 1
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false 5 1 4 7 10 7
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false 3 3.5 2.6445924145352944 2.2 1.1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false 0 0 -1 -2 -4
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false -3 1 3 7 5
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false 1 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false -4 -1 -2 -4
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 true 3 1 0 0
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false -1 1 3 7 5
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false -2 4 -4 7 10
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false 6 1 4 7 9
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false 0 7 -2 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false -4 1 0 0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false -4 3.5 2.2 1.1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false -1 -4 -3 -2 4
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false 1 1 2 3 4
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false 7 4 -4 7 10
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 true 8 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false 4 1 2 5 3 4
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false -2 -1 8 -2 -4 8
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 true 8 1 3 7 5
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false -5 -1 -2 -4
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false 6 2 4 6 8
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false -1 -3 -2 4
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 true 11 1 4 7 9 1
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 true 10 1 4 7 9 9
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false -4 -2 -4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 true 10 1 5 7
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 false 7 4 -4 7 10 -4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false 2 1 3 4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false 1 1 -3 2 3 4
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false 7 6 4 -4 7 10
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 true 5 3.5 2.2 3.5
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false 4 1 2 -5 -4 4
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 true 9 1 3 7 5
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false -5 -2 -4
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false 4 1 4 7 10 7
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 true 5 1 0 0
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false -3 1 3 7 11
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false -2 -1 8 -2 8
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 false 2 1 0 2 0 0
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false -1 -3 -3 -2 4
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 true 5 3.5 3.5 2.2 3.5 3.5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false 6 4 -4 -2 7 10
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 true 3 1 0 2 0 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 true 5 1 2 3 -1 4 4
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 9 1 3 7 5 3
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false -3 1 8 7 5
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 true 0 -2 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false 0 -3 -2 4 4 -2
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false 4 -1 1 2 3 -1 4 4
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 true 11 3 5 7
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false 0 -4 -3 -2 4
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true 8 -3 -2 4
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 true 4 0 1 0
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 true 11 1 2 -5 -4 4
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false 1 -4 -3 -2 4 -2
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false 6 3 1 1 4 7 10 7
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 true 4 1 1 1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 true 9 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false 15 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false 100 100 -200 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 true 2000 1000 500 250 125 62.5 31.25
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 true 10000001 10000000 9000000 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false 0 100 200 300 0.1 0.2 0.3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true 0
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 true 10000001 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true 10000001 2000000 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 true -1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 true 10000001 10000000 9000000 8000001 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 true 1
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false 20 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false 125 1000 500 250 125 62.5 31.25
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 false 1 100 -200 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 true 500 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false 100 100 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 true 10000001 10000000 9000000 8000000 7000000 6000000 -200 10000000
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 false 14 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 true 8000001 100 -200 -400 500 -600
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 true 501 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 true 10000001 2000000 10000000 9000000 10 8000000 7000000 6000000 2000000 7000000
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 true 10 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 true 10000001 2000000 10000000 9000000 10 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 true 7000000
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 true 10 5.5 6.2 7.9 8.1 6.2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false 10000001 10000000 9000000 10000001 10 8000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 true 10 5.5 6.2 7.9 8.1 6.2 6.2
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false 1 62.5 16.953176162073675 2.9851560365316985
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 true 10000001 2000000 8000001 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false -1 100 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 true 10000002 10000000 9000000 8000000 7000000 6000000 -200 10000000
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 true 500 0.1 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true 100 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 true 10000002 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false 125 10000000 9000000 8000001 8000000 7000000 6000000 2000000 7000000
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 true 10000002 2000000 10000000 9000000 10 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 true 8000002 100 -200 -400 500 -600
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 true 10 5.5 6.2 7.9 8.565673083320917
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 true 499 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false 15 10 20 21 -30 40 -50
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 true 8000000 100 2000000 300 500 -600
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false 10000000 2000000 10000000 9000000 10 200 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 true 1999 1000 500 250 125 62.5 31.25
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 true 10 5.5 6.2 8.565673083320917
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false 10 10000000 9000000 10000001 10 8000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 false 100 100 250 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 true 10 5.5 6.2 7.9 8.1 5.6573184258702085 6.2
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 true 10000000 5.5 6.2 7.9 6.287047990560678 8.1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false 1 62.5 16.953176162073675 2.9851560365316985 16.953176162073675
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 true 10000003 2000000 10000000 9000000 10 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 true 10000001 2000000 10000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 false 15 10 20 1 40 -50
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 true 10000001 2000000 8000001 10000000 9000000 10 8000000 7000000 2000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 true 10000001 2000000 8000001 10000000 9000000 10 8000000 7000000 2000000 6000000 2000000 2000000
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 true 1000
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 false 499 2000000 8000001 1000 10000000 9000000 10 8000000 2000000 6000000 2000000 2000000
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false 14 10 20 -30 40 499
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 true 9 5.5 7.9 8.1
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 true -2
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false 19 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 false 1999 100 250 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 true 2000 1000 500 126 250 125 62.5 31.25 31.25 500
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 true 10 7.468707181862638 5.5 6.2 7.9 8.565673083320917
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false -50 2000000 10000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 false 10 10000000 9000000 10000001 10 8000000 6000000 2000000 10000001
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 false 13 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 false 1 100 -200 300 -400 500
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true 10 5.5 6.2 8.565673083320917 6.2
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 true 1001
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false 8000002 10000000 9000000 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false 14 10 20 21 -30 40 -50
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 false 0 100 200 300 0.1 0.2
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 false 0 10000000 9000000 10000001 10 8000000 6000000 2000000 10000001
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 true 9000000 100 200 300 0.1 0.2
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 true 8000000 -200 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 false 100 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 true 11 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 false 1 16.953176162073675 2.9851560365316985
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 false 1 100 -200 300 -400 500 300
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 false 100 -200 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 true 499 10 20 -30 40 -50 20
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false 19 10 20 -30 40 20 -50
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true 9 5.5 2.8 6.2 8.1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true 500 0.1 5.5 7.9 8.1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 false 1 100 -200 300 -400 500 499 -600
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 true 499 10 20 1 40 9 -50 -50
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 false 9 100 -200 300 0 500 300
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false -51 2000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 false 100 -200 300 -400 -600 300
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 true 8000001 5.5 6.2 7.9 8.1 6.2 6.2
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 false 8000001 10000000 9000000 10000001 10 8000000 6000000 2000000 10000001
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 true 7000001 5.5 2.8 6.2 8.1
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 false 100 -200 300 8000000 -400 -600 300
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true 13 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 true 2000000 1000 500 250 125 6.635714530100879 62.5 31.25
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 false 1998 100 250 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 false 100 10000000 9000000 1998 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 false -2 100 2000000 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 true 10 5.5 6.2 7.9 8.1 5.6573184258702085 6.2 7.9
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 true 2000000 1.5 1000 500 250 125 6.635714530100879 62.5 31.25
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false 10000000 2000000 10000000 9000000 10 8000000 7000000 6000000 1001 2000000 7000000
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false 125 10000000 8000002 9000000 8000001 8000000 7000000 6000000 2000000 7000000
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 true 500 10 20 1 40 9 -50 -50
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 false -199 2000000 10000000 9000000 10 8000000 6000000 2000 8000000
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 false 1001 -200 300 8000000 -400 -600 300
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 true 10000001 2000000 10000000 9000000 8000000 6000000 2000000 8000000 8000000
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 false 200 2000000 10000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 true 10000001 100 -200 300 -400 500 499 -600
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 false 10 10 20 21 300 -30 40 -50 10
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 false 10 100 -200 -400 500 -600
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 true 10 9.263975784000001 5.5 6.2 8.565673083320917 6.2
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 true 10000001 5.5 2.8 6.2 8.1
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false 9999999 2000000 10000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 true 10000001 2000000 10000000 9000000 10 8000000 6000000 2000000 8000000 2000000
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 false -1 100 200 300 0.1 0.2 0.3 0.2
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 true 10 5.5 6.2 3.18463343128131 7.9 8.1 5.6573184258702085 6.2
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 true 8000001 100 -400 499 -600
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 true 10000001 8000001 10000000 9000000 10 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 false 7000001 2000000 10000000 9000000 10 8000000 6000000 2000 8000000
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false 40 10 -400 20 -30 40 499
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 true 10000001 8000001 9999998 10000000 9000000 10 9999999 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 true 10 5.5 2.1549458848411773 6.2 7.9
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true 9 5.5 2.1549458848411773 6.2 7.9
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 true 10000001 10000000 9000000 8000000 6000000 -200 10000000
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false 12 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 false -200 10000000 9000000 8000001 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 false 100 10000000 9000000 1998 8000000 7000000 6000000 2000000 6000000
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 true 9000000 100 300 0.1 0.2
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 true 11 5.5 6.2 7.9 5.5
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 true 2000001 1000 500 250 125 6.635714530100879 62.5 31.25
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 false 499 9 20 2000 40 -50
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 true 7000001 10 20 21 -30 40 -50
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 false 8000000 -200 10 20 -30 40 8000000 -50
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 true 10000002 2000000 8000001 10000000 9000000 10 8000000 7000000 2000000 6000000 2000000 2000000
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 false 9 100 -200 0 500 300
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 false 19 100 -200 300 -400 500 -600 500
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 false 8000000 100 2000000 10000002 500 8000002
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 false 10000000 2000000 10000000 9000000 10 8000000 7000000 6000000 2000000 7000000
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 true 7000001 5.5 2.8 8.1
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 true 999
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 false 125 -200 300 8000000 -400 -600 300 300
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 true 10 5.5 6.2 8.462009039856612 8.565673083320917
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false 9999998 2000000 8000001 1000 10000000 8000001 10 8000000 2000000 6000000 2000000 2000000
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 true 10 5.5 6.2 7.9 8.1 8.855464118192813 5.6573184258702085 6.2
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 false 10000000 2000000 10000000 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 false 20 8000001 9999998 10000000 9000000 10 9999999 8000000 7000000 6000000 2000000 9999998
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 false 125 10000000 9000000 8000001 8000000 7000000 6000001 2000000 7000000
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 false 15 10 20 1000 -30 40 -50
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 false 13 10 20 -30 0 40 -50
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 false -50 2000000 10000000 9000000 8000000 6000001 2000000 8000000
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 false 10000000 2000000 10000000 10 200 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 true 10000002 100 -200 300 9999998 -400 500 499 -600
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 false -2 2000000 10000000 9000000 -30 10 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 true 6000000 100 -200 -400 500
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 true 10000001 2000000 8000001 10000000 9000000 10 8000000 7000000 2000000 6000000 10 2000000 2000000
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 false 40 100 -200 -400 500 -600
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 true 10000000 5.5 6.2 7.9 6.287047990560678 7.938381848412779 8.1 7.9
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 false 13 10 6000001 -30 40 -50
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 true 9999999 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 true 126 10 20 -30 40 -50 20
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 true 10000001 10000000 9000000 8000001 8000000 7000000 6000000 2000001
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 true 10000001 5.5 6.2 7.9 8.1 8.855464118192813 5.6573184258702085 11.869088428731756 6.2
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 false 8000001 100 9999999 -400 19
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 false 20 8000001 1000 9999998 10000000 9000000 10 9999999 8000000 7000000 6000000 2000000 9999998
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 true 2000
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 false 125 2000000 10000000 9000000 8000000 6000000 2000000 7999999
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 true 9000000 -200 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 true 8000000 -200 10 -200 11 -30 40 -50
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 true 9999999 5.5 2.1549458848411773 6.2 7.9
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 false 126 10 20 -30 40 500 20
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 false 99 10000000 9000000 8000000 7000000 6000000 2000000 6000000
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 true 9999999 2.194922883433771 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 false -1 1 0 1 0 0 0 1 0 1 0
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 false 499 1000 500 250 125 6.635714530100879 62.5 31.25 31.25
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 true 10000001 2000000 501 10000000 9000000 8000000 6000000 2000000 8000000 8000000
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 false 12 10 20 14 40 -50
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 false 12 10 20 -30 40 -50 -50
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 false 8000002 10000000 9000000 10000001 10 8000000 6000000 2000000 10000001
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 false 1 5.5 6.2 7.9 8.1 6.2 6.2
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 false 200 2000000 10000000 9000000 8000000 6000000 2000000 7999999
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false 12 100 -200 300 -400 500
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 true 1001 0.1
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 true 9000000 100 -200 300 -400 500 499 -600
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 false 499 1000 500 250 125 6.635714530100879 62.5 31.25 31.25 100
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 false 10000001 2000000 10000001 9000000 8000000 6000000 2000000 8000000
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 false 2000 2000000 10000002 8000002
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 true 10 5.5 6.2 7.934953681964755 8.1 5.6573184258702085 6.2
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 false -61 10 20 -30 40 -50 -50
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 false 9999999 2000000 10000000 9000000 8000000 6000000 8000000
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 false -1 100 2000000 300 -400 500
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 false 14 10 20 -30 40 499 -30
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 true 2000001 5.5 2.8 6.2 8.1
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 false 13 100 2000 -200 0 500 300
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 false -51 2000000 9000000 8000000 6000000 2000001 8000000
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 false 8000001 100 9999999 -400
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 true 10000001 8000001 9999998 9000000 10 9999999 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 false 1 100 -200 300 -400 500 -600 300
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 false -52 2000000 9000000 8000000 6000000 2000001 8000000
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false 10000000 2000000 10000000 200 7000000 -30 6000000 2000000
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 true 13 5.5 6.2 7.9 8.565673083320917
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 true 8000001 6.2 7.9 8.1 6.2 6.2
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 false 10 10000000 9000000 10000001 10 8000000 6000000 2000000 10000001 10000000
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false 200 2000000 10000000 9000000 8000000 6000000 2000000 7999999 2000000
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 false -400 10000000 9000000 10000001 9 8000000 6000000 10000001
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 false 10 10 20 21 300 -30 40 11 10
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 false 13 10 20 -30 -50 40
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 false -30 5.5 2.1549458848411773 6.2 7.9
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 false 100 -200 300 8000000 -400 -600 300 -200
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 false 10 10000000 9000000 10000001 2000001 10 8000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 false -1 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 true 499 9 20 40 -50
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 false 100 -200 300 8000000 -600 300
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false 8000000 100 9999999 -400 19
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 true 9999998 2.194922883433771 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 true 125 5.5 2.194922883433771 6.2 8.1
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 true 8000000 100 1999999 2000000 300 500 -600
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 false 16 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 false 5 5
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 false 5 10
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 true 5 4
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 false 5 5 5 5
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 true 5 1 2 3 4
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 false 5 10 20 30
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 false 0 -5 10 -3 1
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 true 5 0 0 0 0
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 false -6 -5 -4 -3
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 false 2000 10000000 9000000 8000000 7000000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 true 6000000 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 true 6000000 100 200 300 0.1 0.2 0.3
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 true 6000000 10 20 -30 40 -50 20
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 false 2000 10000000 9000000 8000000 2000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 true 300 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 true 300 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false 40 100 200 300 0.1 0.2 0.3
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 false -200 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 true 8000000 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 true 300 5.5 6.2 7.9
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false 0 100 200 300 0.1 0.2 0.3 0.2
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 true 300 5.5 6.2 7.9 7.9
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 true 300 6.2 7.9 7.9
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 true 10000001 10000000 9000000 8000000 2000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 false 0 100 200 300 0.1 0.2 0.3 0.2 100
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 true 2000 100 -200 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 false -201 6.2 7.9
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 true 2000 1000 500 250 125 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true 2000 1000 0.7 500 250 125 62.5 31.25
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 false -200 6.4133956835438735 7.9
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 true 6000000 10 20 15 40 -50 20
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 true 1000 7.9 7.9 7.9
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false 9 10 20 -30 40 -50 20
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 false 0 100 200 300 0.06967522411157957 0.2 0.3 0.2 100
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 true 8000000 1000 500 250 125 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 true 6000000 10 20 -30 -51 40 -50 20
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 true 300 5.766499924540022 7.9 7.9
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 true 300 5.5 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 true 6000000 10 20 -51 40 -50 20
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 true 301 5.5 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false 40 100 200 300 0.1 0.2 0.3 0.2
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 false 2000 10000000 9000000 8000000 2000 6000000 500 2000000
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 true 6000000 10 20 -51 40 -50 200 20
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 true 302 5.5 6.2212876393256 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 true 2001 1000 500 250 125 62.5 30.807804019985152 500
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 true 2000 1000 500 250 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 true 300 5.5 5.50048632089892 7.9 7.9
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 true 2000 1000 500 250 62.5 30.807804019985152 62.5
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 true 300 5.5 6.2 8.8519061638015
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 true 300 5.5 5.50048632089892 7.9
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 false -200 5.5 7.9
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 false 2000 10000000 9000000 8000000 2000 6000000 100 8000000
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 false -199 5.5 7.9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 false 9 100 200 300 0.1 0.2 0.3 0.2 100
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 false -200 1000 500 250 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 true 2000 500 250 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 true 300 6.576799211228067 5.5 5.50048632089892 6.2212876393256 7.9 7.9
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 true 302 100 200 300 0.1 0.2 0.3
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 true 250 6.2 7.9
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 true 300 6.576799211228067 5.5 5.50048632089892 6.2212876393256 7.9
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 true 6000000 10 20 -30 39 40 -50
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 true 2001 5.5 7.9
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 true 301 5.871122108907659 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false -200 5.5 6.2212876393256 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 true 302 10 20 -30 39 40 -50
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false 2000 1000 500 250 6000000 62.5 31.25
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 false 10000000 10000000 9000000 8000000 2000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true 300 5.5 5.50048632089892 0.5 7.9 7.9
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 true 299 6.2 7.9
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 true 2001 1000 500 250 125 30.807804019985152 500
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 false -399 10 20 -30 -51 40 -50 20
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 false 15 10000000 9000000 8000000 2000 6000000 500 2000000
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 true 300 5.5 6.6284378542197375 5.50048632089892 7.9 7.9
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 true 300 6.990844960737688 5.5 6.2 7.9 8.1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 false -201 6.2
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 false 0 100 200 0.1 0.2 0.3 0.2
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 true 300 5.5 6.38359489632532 8.8519061638015
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 true 299 6.2 7.9 7.9
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 true 300 1.430414675639685 6.2 7.9 0.32055210364227493
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false 1 100 200 300 0.2 0.3
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 true 1000 7.9 7.9 7.9 7.9
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 true 15 5.5 6.878384299672373 7.9
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 false 0 30 97 90 -200 59
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false 0 30 97 90 59
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 true 299 5.5 6.6284378542197375 5.50048632089892 7.9 7.9
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 true 7999999 1000 500 250 125 62.5 30.807804019985152
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 false -201 6.2 7.9 6.2
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 true 2000 1000 500 250 62.5 62.534685136963134 30.807804019985152 62.5
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 false -50 10000000 9000000 8000000 2000 6000000 100 8000000
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 true 8000000 6.110733640513043 5.5 6.2
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 true 6000000 10 20 -51 40 -50 20 40
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 true 6000001 10 20 -51 40 -50 20 -51
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 false 8 100 200 300 0.1 0.2 0.3 0.2 100
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 true 1000 2.5 7.9 7.9 7.9
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 false 200 1000 500 250 62.5 30.807804019985152 62.5
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false 302 -400 100 -200 300 -400 500 -600 -600
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 false 0 100 200 300 0.06967522411157957 0.2 0.3 0.2 100 0.2
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 true 10000001 10000000 9000000 8000000 2000 6000000 100 8000000
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 true 301 5.871122108907659 6.2 7.9
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 true 1000 7.9 7.9 7.9 7.9 7.9
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 false -199 6.576799211228067 5.5 1.5311576847949309 5.50048632089892 6.2212876393256 7.9 7.9
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 true 2000 3.284373826304595 1000 500 250 62.5 30.807804019985152 500
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 true 1000 7.9 7.9 7.9 7.9 -0.28791951724548404 -0.28791951724548404
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false 0 0.2 62.5 -63.579573934400166 0.5 98.82739614126038 -0.28791951724548404 -50.78504214587984 58.062454697705476 55.110190228263775 10.520189946545017
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 true 59 10 20 -30 40 -50
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 true 2000 1000 500 250 62.5 30.807804019985152 -50.78504214587984 62.5
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 false 1999 10000001 -200 300 -400 500 -600
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 true 300 5.5 6.2
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 true 10000001 10000000 9000000 7999999 2000 6000000 2000000
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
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
echo OK
