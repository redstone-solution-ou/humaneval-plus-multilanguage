source ./solution.sh

# check CASE SUM PRODUCT [INTEGER...]
check() {
  local c=$1; shift
  local want="$1 $2"; shift 2
  local got
  got=$(sum_product "$@")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got "%s", expected "%s"\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 0 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 3 1 1 1 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 100 0 100 0
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 15 105 3 5 7
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 10 10 10
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 30 3840 2 4 6 8 10
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 15 0 0 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0 -36 -1 1 -2 2 -3 3
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 41 30030 2 3 5 7 11 13
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 63 32768 1 2 4 8 16 32
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 15 120 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 30 1024 2 4 8 16
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 -6 -6 -1 -2 -3
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 150 12000000 10 20 30 40 50
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -4 3 -1 -3
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 2 0 -1 1 0 2 -3 3
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 50 65536 2 4 8 16 16 4
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 15 0 0 1 2 3 4 5 0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 -1 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 49 78078 2 3 13 7 11 13
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 24 0 3 3 5 13 0
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 19 480 1 2 3 4 5 4
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 16 0 3 3 5 0 5
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 51 156156 2 3 13 7 11 13 2
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 100 240000 10 20 30 40
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 149 11760000 10 20 30 40 49
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 38 0 3 3 5 13 0 14
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 25 880 1 2 4 5 11 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 45 136500 2 3 5 7 10 13 5
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 100 0 10 20 30 40 0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 150 1800000 30 30 40 50
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 87 83886080 2 4 8 16 16 4 16 16 5
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 16 0 0 0 0 0 0 16
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 25 585 3 3 5 13 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 90 2621440 2 4 8 16 16 4 40
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -5 6 -2 -3
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 7 0 0 1 2 4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 124 614656 2 49 8 16 49
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 95 1275274 2 13 7 11 13 49
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 34 4096 2 4 8 16 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 139 1176000 20 30 40 49
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 42 32340 2 3 5 7 11 14
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 19 0 0 1 2 3 4 5 4
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -3 -36 -1 -3 4 -3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 60 900 30 30
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -6 9 -3 -3
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 127 2548000 13 20 5 40 49
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 116 76832 2 49 16 49
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 61 60480 3 3 5 32 1 14 3
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 86 -83886080 2 4 8 16 16 4 16 16 5 -1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 14 64 2 4 8
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 61 16384 1 4 8 16 32
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 107 127400 13 5 40 49
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 37 6468 2 3 7 11 14
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 188 57624000 20 30 40 49 49
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 90 -335544320 2 4 8 16 16 4 16 16 5 -1 4
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 55 624624 2 4 13 7 11 13 2 3
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 108 -10737418240 2 4 8 16 16 4 16 16 5 -1 2 4 16
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -1 24 2 -2 2 -3
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 111 20404384 2 13 7 11 13 49 16
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 106 -5368709120 2 4 8 16 16 4 16 16 5 -1 4 16
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 119 6553600 1 4 8 16 32 8 50
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 90 -335544320 2 4 8 16 4 16 16 5 -1 4 16
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 12 0 0 1 2 4 5 0
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 52 156156 2 3 13 7 11 13 2 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 89 1966080 2 4 8 16 16 3 40
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 52 131072 4 8 16 16 4 4
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 71 5242880 2 4 8 16 16 4 16 5
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 13 0 0 1 3 4 5
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 13 0 0 2 3 4 5 0 -1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 156 6242600 13 5 40 49 49
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 17 270 1 2 3 3 5 3
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 111 -53687091200 2 4 8 1 16 4 16 16 5 -1 2 4 16 10 8
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -3 2 -1 -2
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 1 48 2 -2 2 -3 2
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 50 262144 2 4 8 16 4 8 8
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 62 62370 3 3 5 33 1 14 3
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 17 0 1 2 3 4 5 2 0 0
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 165 0 2 49 0 16 49 49 0
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 31 8448 1 2 4 4 11 2 4 3
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 116 -171798691840 2 4 8 16 16 4 16 16 5 -1 2 4 16 4 4
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 118 -343597383680 2 4 8 16 16 4 16 16 5 -1 2 4 16 4 4 2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 5 0 0 2 3
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 15 0 0 0 0 0 0 16 -1
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 4 0 0 0 0 0 0 1 1 1 1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 44 40950 3 3 5 13 1 5 14
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 125 -92274688000 2 4 8 16 4 16 16 5 -1 4 20 20 11
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 46 9248 2 8 17 2 17
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 53 2048 1 4 16 32
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 24 0 3 3 5 13 0 0
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -3 -48 2 -2 2 -3 -2
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 4 0 0 0 0 0 0 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 51 0 3 3 5 13 0 14 13
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 76 491520 2 8 16 16 4 30
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 47 161700 2 3 5 7 11 14 5
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 88 1419600 3 5 13 14 13 40
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 -3 -3 -3
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 5 0 0 1 2 4 -2
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -3 0 0 -3
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 3 0 1 0 2 -3 3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 59 8192 1 2 8 16 32
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -2 0 2 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 66 36000 1 2 3 10 20 30
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 7 0 0 2 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 0 -1 1 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 23 0 6 1 0 4 7 3 2
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -4 -1000 -2 5 -10 5 -2
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 2 0 2 10 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 60 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 12 0 2 10 -5 3 0 -8 10
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 69 0 2 10 -5 30 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 16 0 0 8 0 0 0 0 0 8
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 76 360000 1 2 3 10 20 30 10
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 1 0 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 2 0 1 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 5 0 2 10 3 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -1 0 3 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 21 0 20 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 67 0 10 -5 30 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 -6 0 1 1 -8 0 0 0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -4 0 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 22 0 20 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 3 0 0 0 0 0 3 0 0 0
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 5 0 -10 0 10 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 1 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 8 0 -10 0 10 5 8 -5
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -11 -17280 4 -6 -8 9 -10
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 0 -2 1 -1 1 1 -2 1 -1
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 61 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 2 0 0 0 0 1 0 1 0
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 69 108000 1 2 3 10 3 20 30
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 62 0 10 30 0 -8 30
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -14 0 1 1 -8 -8 0 0 0
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 2 0 0 0 1 0 1 0
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 2 0 0 0 1 0 1 0 0
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 17 0 -10 0 10 5 9 8 -5
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 32 0 8 -10 0 10 5 8 -5 8 8
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -14 0 1 1 -8 -8 0 0 0 0
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -23 0 -9 4 -10 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 20 0 20 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 16 0 0 8 0 0 0 0 8
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 57 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 2 0 1 1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 27 0 -10 0 10 -1 8 10 10
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -5 0 2 3 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 57 0 10 -5 30 -10 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 15 0 0 8 0 -1 0 0 0 8
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 8 0 1 0 2 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -24 0 -9 4 -11 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 4 0 -10 0 9 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 24 0 8 -10 0 10 5 -5 8 8
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -4 0 2 -9 10 3 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 72 324000 1 2 3 10 3 20 30 3
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 9 0 2 10 -5 0 -8 10
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 1 -2000 -2 5 -10 10 -2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 47 -10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 70 0 2 10 -5 30 0 -8 31 10 0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 59 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 22 0 20 0 0 2 0
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 34 0 2 10 -5 30 0 -8 10 -5
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -8 0 -6 2 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 -1 0 0 0 0 1 -2 0 0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 5 0 -10 0 9 1 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 64 0 2 5 -5 30 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 38 0 0 0 0 7 31 0
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 0 1 1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 61 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 28 0 20 0 0 0 8 0
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 0 0 2 -9 4 10 3 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 3 0 2 -9 4 10 3 -5 3 0 -8 3
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 1 0 1 1 0 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 19 0 6 1 0 7 3 2
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 97 0 10 -5 30 0 30 -8 30 10
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 -35 0 -10 -9 4 -11 -6 0 8 -11
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 90 0 10 -5 30 -10 0 -8 11 30 10 30 -8
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 64 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 2 0 0 0 0 1 0 1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 62 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 -8 0 2 -9 10 -4 3 -5 3 0 -8
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 19 0 -1 20 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 -2 0 -6 -4 8 4 -6 0 8 -10 4
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 18 180000 -10 1 10 5 9 8 -5
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 11 0 2 10 -6 3 0 -8 10
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -10 0 2 -9 10 2 -4 3 -5 3 0 -8 -4
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 5 0 -6 -4 7 4 -6 0 8 -10 4 8 0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -6 0 1 1 -8 0 0 0 0
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 7 0 -10 0 10 -1 8 10 -10
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 60 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 59 55800000 31 -10 1 10 5 9 8 -5 10
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 8 0 6 1 0 -4 3 2
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -18 0 -9 4 -10 -6 5 0 8 -10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 3 0 0 2 5 8 -3 -6 -3
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 52 0 2 10 30 0 3 -8 10 -5 10 0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 62 14400 1 8 3 20 30
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -13 0 -9 3 -5 3 0 -8 3
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 62 0 10 2 10 30 0 3 -8 10 -5 10 0
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 75 0 10 -5 30 0 30 10
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 -29 0 -9 4 -10 -6 0 8 -10 -6
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 -8 0 -9 3 -5 0 3
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 1 -2 2 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 56 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -9 0 1 1 0 0 0 -11 0
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -1 -7200 2 10 -5 3 -3 -8
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 21 0 20 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 1 0 1 1 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 5 -54000 -10 9 1 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 37 0 10 -5 30 0 -8 10
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 -1 4000 -2 5 -10 10 -2 -2
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 25 0 0 9 8 0 0 0 0 8
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 -9 0 -2 5 -10 0 -2
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 84 54000 1 3 20 30 30
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 -3 0 -6 -4 8 3 -6 0 8 -10 4
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 69 0 1 0 8 30 30
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 1 1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -27 0 -9 3 -5 -11 0 -8 3
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 9 -72000 2 10 -5 3 -3 -8 10
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 3 0 -10 0 7 0 2 2 2
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 13 -900000 -10 1 10 5 9 8 -5 -5
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 68 108000 2 3 10 3 20 30
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 36 0 9 10 -5 -10 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 9 0 2 10 2 -4 3 -5 3 0 -8 -4 10
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 10 0 6 1 0 -4 2 3 2
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 30 0 0 -1 1 -1 30 1
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 -18 0 -6 2 4 -6 0 8 -10 -10
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 8 0 8 0 0 0 0
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 64 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 10 0 20 0 0 -10 0 0
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 11 5760000 2 10 -5 3 -3 -8 -8 10 10
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 72 324000 1 2 3 3 10 3 20 30
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 61 0 10 -5 30 0 -8 -6 30 10
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 14 99000000 -10 1 10 5 9 8 -5 11 -5 -10
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 39 0 0 1 10 20 0 8 10 -10
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 55 -120 1 1 1 1 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 11 0 20 0 0 0 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -10 0 1 1 -1 0 0 -11 0
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 60 0 2 10 -5 30 0 -8 31 0
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 81 0 10 -5 30 0 -8 -6 30 10 10 10
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 9 0 2 10 -5 0 8 -8 10 -8
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 24 0 10 -5 0 -8 -6 -7 30 10
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 29 0 0 -1 -1 30 1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 -23 0 -9 5 -11 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 91 417600 1 8 29 3 20 30
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -7 0 2 -9 4 10 3 -10 -5 3 0 -8 3
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -1 0 -3 1 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 -17 0 2 -9 10 -4 3 -5 3 0 -8 -9
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 -6 0 1 1 -8 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 6 0 -6 1 -4 7 4 -6 0 8 -10 4 8 0
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 61 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 -22 0 -9 3 -5 3 0 -8 3 -9
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 -5 0 1 1 0 -8 0 0 0 1
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 7 0 2 10 3 0 -8
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 58 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 27 0 -5 30 0 -8 10
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 52 0 2 10 -5 30 0 -8 31 -8
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -13 0 2 -9 10 3 -5 3 0 -8 -9
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 58 0 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 29 0 21 0 0 8 0
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 5 0 -6 1 -4 7 4 -6 0 8 -11 4 8 0
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 37 0 0 8 0 0 21 0 0 8
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 5 0 2 1 4 0 8 -10
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 1 0 -10 0 7 2 2
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -13 0 1 1 -8 1 -8 0 0
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 75 0 10 -10 -5 30 -10 0 -8 11 30 -5 10 30 -8
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 44 0 8 8 20 0 0 0 8 0
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -23 0 1 -9 4 -11 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 23 0 -10 0 6 10 5 9 8 -5
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 3 0 1 1 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 95 1080000 2 30 10 3 20 30
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 112 0 10 -5 30 -10 0 -8 11 30 10 30 -8 0 30 -8
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 50 -6 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 22 -8100000 -10 1 10 5 9 8 -5 -5 9
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 -7 0 -6 -4 8 3 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 3 -4800 2 10 3 -5 2 -1 -8
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 0 0 -3 1 1 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 -5 0 1 1 -8 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 2 0 2 2 -4 3 -5 3 0 -6 -3 10
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 11 0 2 -9 4 10 3 -5 3 0 3
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 -7 0 1 0 -8 0 0 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 25 54000 10 9 1 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 -14 0 1 0 -8 0 0 0 1 -8 0
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 46 0 9 10 -5 -10 0 -8 30 10 10
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 2 -2 2 -1 1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 -11 0 2 -9 -5 10 -4 3 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 65 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 58 0 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 -1 0 2 -9 10 3 -5 3 0 -8 -9 10 2
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 -9 -200 -2 -10 5 -2
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 27 12000 -5 30 -8 10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 -4 0 0 2 5 8 -7 -3 -6 -3
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 60 0 1 2 -5 30 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 80 0 -5 30 0 -8 9 -6 30 10 10 10
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 63 28800 2 8 3 20 30
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 54 0 10 30 0 -8 30 -8
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 49 0 -1 20 30 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 1 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 63 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 10 0 -6 1 -4 7 4 -6 0 8 -10 4 8 0 4
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 62 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -11 -20412000 2 -9 10 3 7 -5 3 -8 -9 -5
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 62 0 5 -5 30 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 84 -864000000 10 30 -2 -8 -6 30 10 10 10
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 59 0 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 55 0 2 10 -5 -6 30 0 -8 30 10 -8
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 45 0 -2 31 5 -10 0 21
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 1 0 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 2 1 1 -1 1 -1 1 1
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 82 0 10 -5 30 -10 0 -8 11 30 10 30 -8 -8
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 94 -6480000 2 30 10 -3 3 20 30 2
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 15 40824000 2 -9 10 -5 3 21 -8 -9 10
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 81 0 10 -1 -5 30 -10 0 -8 11 30 10 30 -8 -8
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 52 16200 1 2 3 10 3 30 3
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 -19 103680 -9 4 -10 -6 8 -6
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 8 0 2 2 -4 3 -5 3 0 -3 10
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 11 0 20 0 0 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 -2 0 -10 0 5 8 -5
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 85 0 10 -10 -5 30 0 -8 11 30 -5 10 30 -8
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 57 0 2 10 -5 -6 30 0 -8 30 10 -8 2
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -13 0 -6 -4 8 3 -6 0 8 -10 -6
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 54 0 2 5 -5 30 0 -8 30
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 82 -9504000 2 8 3 20 30 -11 30
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 71 0 2 10 -5 30 0 -7 31 10
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 22 0 2 3 -5 0 20 2
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 48 -86400 2 3 10 -4 3 4 30
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 22 0 1 20 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 54 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 0 1 1 -7 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -18 0 2 4 -6 0 8 -10 -10 -6
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -13 -800 -2 5 -10 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 -10 0 -8 2 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 -11 400 -2 5 -10 -2 -2
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 64 0 2 10 -5 30 0 -7 -7 31 10
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 23 0 2 20 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -6 2000 -2 5 -10 5 -2 -2
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 10 8 1 1 8
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 14 0 2 -9 4 10 3 -5 3 0 3 3
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -6 0 -6 2 -4 8 4 -6 0 0 8 -10 4 -6
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 25 408240000 10 2 -9 10 -5 3 21 -8 -9 10
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 43 0 20 0 0 2 1 0 0 20
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -6 0 -10 0 2 2
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -4 0 -10 0 2 2 2
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 -14 0 -6 2 4 -6 0 8 -10 -6
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 36 0 0 7 0 0 21 0 0 8
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 9 -653184000 2 -9 10 -5 3 21 -8 -9 10 -8 2
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 59 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 59 0 2 -1 11 -5 30 0 -8 30
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 21 0 20 0 1 0 0
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -6 0 -6 -4 8 4 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 19 0 2 10 -6 3 0 10
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 19 0 8 -10 0 10 5 -5 -5 8 8
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -3 0 -8 2 4 -6 0 7 -10 8
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 69 162000 3 3 10 3 20 30
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -12 0 1 -1 0 -1 0 -11 0
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 20 0 6 2 10 -6 3 0 -8 10 3
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 68 172800 3 2 8 3 20 2 30
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -18 0 1 -9 4 -11 -6 0 8 4 -9
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 7 0 1 0 2 4 8 -3 -5
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 45 60 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 10 0 2 10 2 -4 3 -4 3 0 -8 -4 10
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 3 0 10 5 -10 0 -2
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 12 0 20 0 0 1 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 1 0 0 1 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 1 0 1 1 0 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 65 -216000 10 30 3 -8 30
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 64 -1080 1 1 1 1 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 9 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 -3 1920 4 -6 1 8 -10
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 -18 0 2 -9 -9 10 3 -5 3 0 -8 -5
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 -26 0 1 -9 4 -11 -6 0 -9 8 4 -9 1
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 14 0 1 1 -8 0 20 0 0 0
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 61 0 1 0 30 30
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 52 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 38 0 30 0 5 8 -5
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 62 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 14 0 0 8 0 -1 0 -1 0 8 0 0
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 22 -105000 -2 5 -10 21 5 -2 5
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 24 0 6 6 1 0 7 2 2
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 52 0 2 10 -5 30 0 -7 -7 -11 10 30
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 25 0 -10 0 10 5 9 8 -5 8
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 73 27000 10 30 3 30
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 7 0 -10 0 7 0 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 -14 0 2 -9 10 2 -4 3 -5 3 0 -8 -4 -4
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 29 0 21 8 0
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 16 0 2 20 -7 0 1 0 0
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 -8 0 0 1 0 0 0 -9 0 0
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 -3 0 6 -1 1 1 0 0 -10 0 0
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 48 0 -1 20 0 0 0 29 0 0 0
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 59 0 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 56 0 1 1 1 1 1 1 6 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 -18 864000 -9 4 -10 -6 5 8 -10
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 43 0 8 8 20 -1 0 0 8 0
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 -1 10000 -2 5 -10 5 -2 -2 5
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 -4 0 -6 1 -4 7 4 -6 8 -11 -5 4 8 0 -4
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 68 0 10 -5 30 -10 0 -8 30 11 10
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 0 0 1 0 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 9 0 8 -10 0 10 -5 -5 -5 8 8
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 -1 0 -6 2 4 -6 5 0 8 -10 2
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 64 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 47 0 2 10 -5 -6 30 0 -8 30 10 -8 -8
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 4 0 2 10 2 -4 3 -4 3 0 -8 -4 10 2 -8
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 92 0 10 -5 30 0 -7 -6 30 10 10 10 10
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -3 0 1 1 0 0 -4 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 65 -324000 -3 2 3 10 3 20 30
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 74 648000 1 2 3 3 10 3 20 30 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 -10 0 -6 -4 8 3 -6 0 8 -3 -10
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 -7 194400 2 3 10 -5 -9 3 -3 -8
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 14 0 20 -8 0 0 2 0
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 52 0 30 0 -8 30
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 -18 0 2 -9 10 2 -4 3 -5 3 0 -8 -4 -8
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -8 0 0 0 1 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -14 0 2 -9 10 2 3 -5 3 0 -8 -4 -8
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 44 0 -2 -1 31 5 -10 0 21
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 2 0 0 1 0 1 0
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 -2 4320 3 3 -6 8 -10
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 93 0 10 -1 -5 30 -10 0 -8 11 30 10 30 -8 12 -8
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 97 0 10 30 0 -7 -6 30 10 10 10 10
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 85 0 -5 30 0 30 30
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 50 0 0 1 10 20 0 8 10 0 1
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 58 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 19 0 2 10 -5 0 8 -8 10 -8 10
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 9 0 2 10 2 0 -4 3 -5 3 0 -8 -4 10
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 64 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 61 0 10 2 9 30 0 3 -8 10 -5 10 0
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 18 0 20 0 -2 0 0 0
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 50 0 0 1 10 20 0 8 10 0 0 1
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 11 0 0 0 -1 1 0 0 11 0
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 27 0 10 -5 -10 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 16 0 4 -1 -6 0 8 21 -10
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 -9 0 -6 2 3 -6 0 8 -10
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 8 0 1 1 0 0 -4 -1 0 0 11
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 41 0 -1 2 -5 30 0 -8 31 -8
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -32 0 2 -6 4 -6 0 -10 -10 -6
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 11 0 2 2 -4 3 -5 3 0 -3 10 3
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 95 4320 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 20 9 1 1 1 1 6 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 40 0 0 1 10 20 0 8 0 0 1
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 52 0 1 1 1 1 -6 1 1 0 1 1 1 7 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 65 0 2 10 -5 -6 30 0 -8 30 10 -8 10
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 60 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 -28 0 1 -9 4 -11 3 -6 0 -10
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 12 0 20 0 0 1 -9 0 0 0 0
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 96 812 1 1 1 7 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 29 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 50 0 10 0 -7 -6 30 -7 10 10 10
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 74 0 2 10 -5 30 0 -8 -7 -7 -11 10 30 0 30
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 7 0 -10 9 0 5 8 -5
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 16 0 10 -5 -8 0 -8 -6 -7 30 10
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 24 -9900000 1 10 5 9 8 -5 11 -5 -10
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -7 0 -10 0 2 1
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 452 -11 0 2 -9 10 -4 3 -5 0 -8
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 -4 0 -8 2 4 0 8 -10
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -9 0 0 0 0 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -20 0 2 -7 -9 10 3 -5 3 0 -8 -9
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 35 -7200 10 3 -8 30
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 49 0 20 0 0 2 1 6 0 20
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -16 0 -6 -4 8 3 -6 0 -3 8 -10 -6
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 89 0 10 -5 30 0 30 -8 30 10 -8
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 20 0 0 -1 -1 30 -8
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 49 0 0 1 10 20 0 8 10 0 0
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 68 0 20 0 0 2 1 0 13 0 12 20
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -18 0 -6 -4 8 4 -6 0 8 -10 4 -6 -10
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 2 0 1 1 0 0 0
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 30 0 1 1 0 0 0 29 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 86 3420000 1 2 3 10 19 30 10 10 1
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 68 0 -1 20 0 0 0 29 0 0 0 0 20
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 3 0 1 1 -1 0 0 0 1 1
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -3 0 -6 1 -4 7 4 -6 9 -11 -5 4 8 0 -4
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 77 0 1 1 1 1 1 1 6 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 21 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 3 0 8 -10 0 10 5 -5 -5
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 21 0 0 0 0 21 0 0
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 11 -20000 -2 5 -10 10 -2 10
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 60 0 10 0 -7 -6 30 -7 10 10 10 10
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 0 0 11 2 10 -4 3 -5 0 -8 -9
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 105 64980000 1 2 3 10 19 30 10 10 1 19
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 -1 0 2 4 -5 0 8 -10
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 7 0 2 10 -4 3 -5 3 0 -8 -4 10
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 56 -151200 10 21 3 -8 30
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 7 0 20 0 0 1 -9 0 -1 -4
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 14 -26 13 2 -1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 -2 0 8 -10 0 10 5 -5 -9 8 -9
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 29 0 21 0 8 0
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 11 0 20 0 0 -9 0 0 0 0
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -9 0 1 1 0 0 0 -11 0 0
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 -19 0 2 -9 10 2 -4 3 -5 3 0 -8 -4 -4 -5
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 1 0 0 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 6 0 -10 0 9 1 5 8 -2 -5
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 62 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 63 0 5 -5 30 0 -8 30 11
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 34 0 9 -5 8 -10 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 12 0 10 -4 -5 -8 0 -8 -6 -7 30 10
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 -39 0 -7 2 -6 4 -6 0 -10 -10 -6
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 -3 0 -6 1 -4 7 4 -6 0 -11 4 8 0
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 59 0 0 1 10 -1 20 0 8 0 0 1 20
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -13 0 1 1 -8 1 -8 0 0 0
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 30 0 21 1 0 0 8 0
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 4 0 4 4 -6 0 8 -10 4
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 115 0 -5 30 0 30 30 30
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 49 0 -1 20 30 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 501 8 0 -3 1 1 9 0 0 0
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 5 0 1 1 -1 0 0 2 0 1 1
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -12 0 1 1 -8 1 -8 0 0 1
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 1 0 -1 1 1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 -1 0 -9 4 -10 -6 6 0 8 -10 8 8
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 10 0 2 10 2 -4 3 -5 3 0 -7 -4 10
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 28 0 9 0 5 6 8
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 51 -299520 3 2 8 3 20 13 -2 2 2
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 30 -750000 10 -5 -10 30 10 -5
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 56 -480 1 1 2 2 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 -12 0 6 -1 1 1 0 0 -10 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 22 540 1 2 3 10 3 3
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -4 0 1 1 0 0 1 0 0 -7
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 50 0 21 0 8 0 21
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 40 0 0 10 -8 20 0 8 10 0 0
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 4 -36864000 2 10 -4 3 -3 -8 -8 10 10 -8
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -13 0 1 1 -8 1 -8 0
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 52 0 10 -5 30 -10 0 -8 11 30 10 -8 -8
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 20 0 0 0 0 21 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -29 0 1 1 -8 1 -8 0 0 0 -8 -8
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 96 4320 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 20 9 1 1 1 1 6 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 32 0 8 8 9 -1 0 0 8 0
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 41 -9000 -5 30 6 10
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 7 16 8 -1 1 -2 1
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 5 -112500 -10 1 10 5 9 -5 -5
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 31 0 0 0 0 31 0 0
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -3 0 0 -5 0 1 0 1
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 5 3072000 -8 2 -5 4 -6 8 20 -10
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 49 0 0 8 0 0 12 21 0 0 8
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 11 0 10 -5 0 -8 -6 -7 30 -3
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 39 0 21 -11 8 0 21
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -8 0 -6 1 -4 7 4 -6 8 -11 -5 8 0 -4
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -25 0 2 -9 10 2 -4 3 -5 3 0 -8 -6 -4 -4 -5
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -3 0 2 -9 10 -4 3 -9 -5 3 0 -8 -9 10 10 3
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 3 0 1 1 -1 0 -1 0 1 1 1 0
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 38 0 2 2 -4 3 -5 0 30 10
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 22 0 10 -5 -10 0 -8 30 10 -5
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 11 0 20 0 0 0 -9 0 0 0 0
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 0 0 0 0 0 1 -2 0 0 1
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 67 0 1 1 1 1 1 4 6 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 9 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1 0 -6 -4 -4 7 4 -6 0 8 -10 4 8 0
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -12 -400 -2 5 -10 -2 -1 -2
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 24 0 2 10 2 -4 3 3 0 -8 -4 10 10
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 2 -21600 2 10 -5 3 -3 -8 3
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -18 -2916000 2 -9 10 3 -5 3 -8 -9 -5
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 62 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 62 6 1 1 1 1 1 1 1 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 56 -120 1 1 1 1 1 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 10 0 20 0 -10 0 0
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 0 0 1 0 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 551 55 0 1 1 1 1 1 1 1 -7 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 26 0 9 10 -5 -10 0 -8 30
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 2 0 1 1 1 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 -22 0 -6 -9 -10 1 -4 7 4 -6 9 -11 -5 4 8 0 -4
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 14 0 2 10 2 -4 3 3 0 -8 -4 10
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 84 0 2 5 -5 30 0 -8 30 30
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 11 43200000 -10 1 10 5 -8 8 6 -5 -5 9
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 62 -72000 10 30 30 -8
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -3 0 0 6 0 -9 0 0 0
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 14 0 2 2 -4 3 -5 3 0 10 3
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 65 -93600 13 30 30 -8
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 29 0 21 0 0 8 0 0
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 80 0 10 6 30 0 -7 31 10
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 53 5760 1 1 -6 2 2 1 1 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 47 0 -5 30 -10 0 -8 30 10
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 20 0 2 10 -4 0 8 -8 10 -8 10
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 -13 0 -3 -7 1 -4 0 0 0 0
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 -18 0 -10 0 1 0 0 0 -9 0 0
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 -15 0 2 -9 10 2 -4 2 -5 3 0 -8 -4 -4
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 -14 0 -6 2 4 -6 0 8 -6 -10
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 34 0 6 1 0 30 -4 3 2 -4
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 56 0 1 1 1 1 1 6 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 20 0 20 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -7 0 3 4 -6 0 8 -10 -6
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 69 0 -4 30 0 -8 9 -6 30 10 8
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -23 0 2 -9 -5 10 -4 -3 3 -5 3 0 -8 -9 2
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 33 0 9 0 5 6 8 5
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 -6 800 -2 -10 10 -2 -2
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 68 0 -1 20 0 0 0 29 0 0 0 0 20 0 0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 1 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 -1 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 12 -18000 -2 5 -9 10 -2 10
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 1 0 0 0 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 26 0 9 0 5 4 8
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 94 31 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 31 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 47 -10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -10 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 42 0 2 -5 30 0 -8 31 -8
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 56 0 5 -5 30 0 -8 30 4
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 57 0 10 -5 30 -10 0 -8 30 10 10 -10
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 10 0 8 -10 0 10 5 -5 -5 8 -9 8
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 74 -144000 1 -8 1 20 30 30
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 50 0 0 20 -1 1 -1 30 1
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 8 0 8 0 0 0
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 10 0 -10 0 7 0 2 2 2 7
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 4 0 2 10 -5 0 8 -8 10 -8 -5
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -5 0 -3 -7 8 1 -4 0 0 0 0
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -24 0 -9 4 -10 -6 5 0 -10 8 -10 4
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 49 0 -1 20 30 0 0 0 0
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 601 47 0 0 9 1 10 19 0 8 10 -10
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 602 95 31 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 31 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 3 0 1 1 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -2 12960000 8 -10 10 5 -5 -9 8 -9
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 -1 0 -9 -2 4 -10 -6 5 0 8 9
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 141 0 -5 30 -4 0 30 30 30 30
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 99 -14400000 -3 2 10 20 20 20 30
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 77 0 10 -5 30 0 -8 30 10 10
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 79 0 10 6 30 0 -7 30 10
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -16 0 2 -9 10 2 -4 2 -5 3 0 -8 -4 -5
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 -6 0 -6 -4 7 4 -6 0 8 -11 -10 4 8
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0 0 0
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 1 0 1 0
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 10 0 0 1 2 3 4
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 1 1 1
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -1 0 2 0 -3
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 30 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 -1 -4611686016279904256 2147483647 -2147483648
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 30 0 6 1 0 4 7 3 7 2
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 23 0 6 1 0 4 3 7 2
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 61 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -8 0 2 3 10 -5 -10 0 -8
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 52 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 55 -18 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 32 0 6 1 0 4 7 3 7 2 2
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 52 0 6 30 0 4 3 7 2
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 47 108 1 1 1 1 1 1 1 1 1 -6 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 49 0 30 0 4 3 3 7 2
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 11 0 2 10 4 3 0 -8
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 27 0 6 0 7 3 7 2 2
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 8 0 2 4 -6 0 8
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 56 -36 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 2 0 0 2 0 0 0 0
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 9 0 1 2 4 -6 0 8
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 2 0 0 2 5 8 -3 -5 -5
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 2 0 2 4 -6 0 8 -10 4
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 44 0 6 1 0 4 8 4 7 3 7 2 2
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 16 0 1 2 4 0 8 1
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -3 0 0 0 0 0 1 -1 -3 0 0 0 0
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -3 0 0 0 0 0 0 1 -1 -3 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 22 0 5 1 0 4 3 7 2
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 13 0 1 2 4 -3 0 8 1
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 17 0 1 2 4 -6 0 8 8
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -1 0 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 6 0 2 10 -5 3 4 0 -8
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -2 0 1 -1 -1 0 -1
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 7 0 0 2 5 0 0 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 14 0 4 0 5 0 0 0 5
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 38 0 -1 6 1 0 4 8 4 7 3 7 2 -2 -1
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 652 9 0 1 2 4 -3 0 -3 8
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 -9 0 0 0 0 0 0 -6 1 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -3 0 0 -8 5 0 0 0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 39 0 6 7 1 0 4 7 3 7 2 2
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 7 0 1 2 -6 0 8 8 -6
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 69 72000 1 2 6 10 20 30
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 14 0 1 2 4 -6 0 5 8
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 50 0 6 20 1 0 4 7 3 7 2
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 5 6144 1 2 -8 8 8 -6
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -17 0 4 3 0 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 4 0 2 10 0 -8
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -20 0 0 0 0 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 33 0 5 3 1 0 4 6 7 3 2 2
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 63 12000 1 2 10 20 30
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 53 0 6 20 1 0 7 3 7 2 7
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 42 0 5 2 3 1 0 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 7 1200 2 5 8 -3 -5
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 65 -180 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -1 0 -3 0 2 5 8 -3 -5 -5
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -21 0 0 -1 0 0 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 -1 0 1 2 -6 -6 0 8
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -3 0 0 0 0 1 -1 -3 0 0 0 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 47 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 17 0 1 2 4 -3 0 -3 8 8
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 58 -72 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 36 0 3 7 1 0 4 7 3 7 2 2
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 53 360 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 12 0 0 2 0 10 0 0
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 53 0 0 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 66 -180 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 4 0 2 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 3 0 0 0 2 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 24 0 5 3 0 4 3 7 2
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 27 0 3 7 1 0 4 7 3 2
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 3 0 0 0 2 0 0 1 0
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -2 0 0 0 0 0 1 -3 0 0 0 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 12 -240 2 5 8 -3
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 49 216 1 1 1 1 1 1 1 2 1 -6 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 63 180 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 51 0 6 20 1 0 4 7 3 7 1 2
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 33 30240 5 3 1 4 6 7 3 2 2
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 28 0 3 7 1 0 4 7 3 7 2 2 -8
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -5 -1920 4 -6 -1 8 -10
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 11 0 1 2 4 -6 0 8 8 0 -6
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 58 0 1 1 1 1 1 1 1 1 0 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 58 -7200 1 2 6 -1 20 30
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 43 0 6 2 3 1 0 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 1 1 1 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 52 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 4 0 0 2 5 8 -3 -5 -5 2
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 702 4 0 2 0 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -2 0 0 0 0 0 1 -3 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 32 30240 5 3 4 6 7 3 2 2
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 25 0 6 1 0 4 7 3 2 2
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 33 0 3 7 1 0 4 7 3 3 2 0 3
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 24 0 3 7 1 0 4 7 3 7 -2 2 -8
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 9 0 0 2 5 8 -3 -5 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 -14 0 0 0 0 0 0 -6 -5 1 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 56 -18 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 58 0 1 1 0 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 7 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 1 -2400 2 10 -5 3 -1 -8
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 51 -2160 1 1 1 -2 1 1 1 1 2 1 -6 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 5
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 65 360 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -1 1 2 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 15 0 -2 0 2 5 7 8 8 -3 -5 -5
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -2 -12000 2 -5 3 1 -8 10 -5
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 1 0 2 4 -6 0 8 -5 -10 4 4
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 43 302400 5 3 4 6 7 3 1 2 2 10
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -13 0 0 0 0 1 0 0 -6 -5 1 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 25 0 3 7 1 0 4 7 4 7 -2 2 -8
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 -21 0 0 -1 0 0 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 5 5 1 5 -1 1 -1
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 5 0 2 0 10 -5 3 0 -7 2
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 57 -72 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 54 360 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 -14 -40 -2 -10 -2
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 4 -5 1 5 -1 1 -1 -1
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 33 0 6 1 0 4 10 3 7 2
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 41 -540 1 1 1 1 1 1 1 1 1 -6 -6 1 1 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 29 0 3 7 1 0 4 7 3 7 3 2 -8
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -2 0 2 4 0 -6 -10 4 4
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 12 0 0 2 5 8 -5 2
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 10 50400 4 -6 -7 -1 30 -10
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 1 1 1
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 52 0 5 1 0 4 30 3 7 2
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 11 0 1 4 -3 0 8 1
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 28 -7056 6 -1 4 7 3 7 2
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 44 0 6 2 4 1 0 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 42 0 6 2 4 1 0 4 6 7 3 2 7
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -10 0 0 10 0 0 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 24 840 5 1 1 4 3 7 2 1
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -15 0 0 -1 0 0 0 0 1 -1 -6 -8 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 2 0 2 10 0 -10
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 33 0 6 -2 1 0 4 10 3 7 2 2
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 92 0 -1 6 1 0 4 8 4 7 3 7 8 2 30 -1 6 8
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 51 0 6 20 0 2 4 7 3 7 2
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 6 0 1 2 4 -6 3 0 8 0 -6
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 58 72 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 3 1 1 1 1 1 1 1 1 1 2 1 1 1 -1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 53 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 49 0 6 30 0 4 7 2
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 11 0 1 2 -2 4 -3 0 8 1
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 752 55 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 1 -36000 2 -5 3 1 -8 10 -5 3
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 9 -108 6 6 -3
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 45 0 6 30 0 4 3 2
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 31 0 6 1 0 4 10 3 7
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 1 1 1 -1 1 -1 1 -1 1 1 -1
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 12 0 0 2 5 8 -3
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 27 0 6 1 0 4 3 7 2 4
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 20 576 6 6 4 4
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -4 0 2 10 0 -8 -8
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 48 0 6 30 0 4 7 1
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -19 0 1 2 -6 -6 0 -10
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -2 0 2 -6 0 8 -10 4
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 7 0 0 5 8 -3 -5 2
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -4 0 2 10 -5 -3 3 0 -8 -3
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -3 -12000 2 5 -10 8 -3 -5
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 52 25200 5 1 4 30 3 7 2
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 77 151200 1 4 30 3 7 2 30
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 29 0 3 7 1 0 4 7 3 2 2
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 7 -48 2 8 -3
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 18 0 1 2 4 -3 0 -2 8 8 0
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 0 0 2 4 0 -6 -10 4 4 2
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 -6 640 10 -8 -8
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 53 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 31 0 0 0 30 0 0 1 0
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 41 0 6 7 1 0 4 3 4 7 2 7
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 65 0 6 20 1 6 0 8 7 2 7 8
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0 0 2 4 -6 0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 58 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 7 1
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 -6 0 2 4 -6 0 -6
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -3 0 0 -8 5 0 0 0 0
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 13 -192 1 2 4 -3 8 1
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 23 840 5 1 1 4 3 7 2
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 31 0 0 30 0 0 1 0
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -19 0 0 0 1 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 -6 0 4 0 -6 -10 4 2
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 49 144 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 -8 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -16 0 4 0 -6 -10 4 2 -10
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 5 0 2 10 9 0 -8 -8
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 -9 0 0 0 0 0 0 -1 -6 1 -1 -3 1 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 6 0 1 2 4 -6 0 5
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 0 -504000 4 -6 -7 -1 30 -10 -10
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -32 0 0 0 1 0 0 -6 -6 1 -1 -6 -8 0 0 0 0 -7 0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 59 0 1 1 1 1 1 1 1 1 0 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 4 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 3 0 0 2 4 8 -3 -5 -5 2
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 59 176400 5 1 4 30 3 7 2 7
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 12 0 0 2 0 10 0 0 0
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -15 0 0 0 0 0 0 -6 -5 1 -1 -3 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 19 0 4 0 5 0 0 0 5 5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 31 0 3 7 2 1 0 4 7 3 2 2
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 802 4 -5 -1 1 5 -1 1 -1
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 10 0 3 7 0 -2 -3 3 2
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 0 0 2 0 -4 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 61 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 1 0 0 0 4 0 1 -1 -3 0 0 0 0
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -9 0 1 0 -10
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 23 0 -2 0 2 5 7 8 8 -3 -5 -5 8
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 54 0 6 20 1 0 7 3 7 2 7 1
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 30 0 6 1 0 4 3 7 2 4 3
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -3 2 -2 1 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 52 0 6 30 7 0 4 3 2 0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -2 -43008 1 2 -8 -7 8 8 -6
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 -6 0 -3 0 2 5 8 -3 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -1 0 1 2 -6 0 0 8 -6
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 11 50400 4 -6 -7 -1 1 30 -10
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 54 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 52 0 6 20 1 0 4 7 3 7 1 1 2
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -3 0 0 -8 5 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 5 0 0 5 0 0 0 0
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 66 0 3 7 1 0 4 7 3 7 2 30 2
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 26 3456 6 6 4 4 6
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 50 0 6 7 2 3 1 0 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 58 0 1 1 1 1 1 1 1 1 1 1 -6 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 3 1 1 1 1 1 1 1 1 1 2 1 1 1 -1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 6 0 2 4 0
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 6 9600 2 10 -5 3 4 -8
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -1 0 2 5 0 -6 -10 4 4
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -18 0 -1 0 0 0 0 0 -6 1 -1 -3 0 0 -8 0 0 0 0
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 7 12600 -6 -7 -1 1 30 -10
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 55 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 50 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -5
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 2 -245760 2 4 -6 -4 8 -10 4 4
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -9 0 0 0 0 0 0 -6 1 -1 -3 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 -3 0 -3 10 0 -10
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 1 0 0 4 8 -3 -5 -5 2
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 61 0 20 7 1 0 4 6 3 4 7 2 7
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 10 0 1 2 4 -3 0 -3 8 1
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 13 -8400 5 1 1 -10 4 3 7 2
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 -2 0 0 4 -3 -5 2
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 32 0 6 0 0 4 10 3 7 2
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 -24 0 2 4 -8 -6 -5 0 -6 -5
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 19 0 1 4 -3 0 8 1 8
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 46 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -5 1 1 1 1 0 1
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 12 0 2 10 4 3 3 0 -2 -8
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 42 16800 5 1 20 4 3 7 2
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 35 0 6 0 0 4 10 3 7 2 3
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 74 6300 5 1 1 7 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 -1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 18 -75600 5 1 3 -10 3 4 3 7 2
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 -1 0 1 2 -6 0 8 -6
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 56 -18 1 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 -14 0 0 0 0 0 0 0 -6 -5 1 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 852 14 0 2 10 0 -8 10
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 69 108000 1 2 3 10 20 30 3
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -9 14 -7 -2
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 6 0 0 -2 5 5 -2
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 25 0 6 0 0 4 3 7 2 3
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 21 864 3 1 4 6 3 2 2
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 -5 0 0 2 0 -7 0 0
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 52 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 56 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 55 0 6 20 1 0 7 3 7 2 7 1 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 51 8640 1 1 1 -2 1 1 1 1 2 1 -6 -6 1 1 1 1 1 1 1 1 1 1 -2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 5
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 12 0 2 0 10 0 0 0
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 -6 0 10 0 -8 -8
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 1 -1 1 -1 1 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 1 0 0 0 4 1 -1 -3 0 0 0 0
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 7 0 2 3 4 4 0 -6 -10 4 4 2
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 51 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 10 0 0 2 0 8 0
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 19 -840 5 1 1 4 3 7 -2
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 -9 0 0 0 0 0 0 0 -6 1 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -48 0 -8 0 0 1 0 0 -6 -6 1 -1 -6 -8 0 0 0 0 -7 0 -8
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 43 1440 6 1 4 30 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 10 0 0 2 0 8 0 0
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -13 0 0 0 0 0 0 0 -6 1 -4 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 17 -768 4 1 2 4 -3 8 1
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 7 7680 2 10 4 3 -4 -8
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 23 0 3 7 1 0 4 7 3 7 1 2 2 -6 -8
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 28 0 3 7 1 1 0 4 7 3 2
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 21 0 6 0 1 3 7 2 2
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 -21 0 0 0 -1 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -11 0 0 -6 2 0 -7 0 0
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 39 0 6 1 0 4 10 2 3 7 3 3
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -8 0 -10 0 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 23 840 5 1 4 3 7 2 1
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 13 0 1 2 0 10 0 0
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 36 0 3 7 1 0 4 7 3 7 2 0 2
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 -9 0 1 -2 -6 -1 0 -1
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 31 0 -2 0 2 5 7 8 8 -3 -5 -5 8 8
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 62 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 -3 0 -2 2 5 0 -6 -10 4 4
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 19 -768 1 4 -3 8 1 8
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 -32 0 0 0 1 0 0 -6 -6 1 -1 -6 -8 0 0 0 0 -7
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 11 0 1 4 -3 0 0 8 1 0
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 50 -5080320 6 20 1 -6 4 7 3 7 2 6
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 36 0 6 2 3 1 0 4 6 7 3 2 2
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 60 0 1 1 1 1 1 1 1 1 0 1 -6 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 4 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 54 0 6 6 1 7 0 4 10 3 7 10
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 0 0 2 4 0 -6
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 41 172872 3 7 1 4 7 3 2 7 7
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 40 0 -1 6 1 0 4 8 4 7 2 3 7 2 -2 -1
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 902 12 43008 1 2 -8 7 8 8 -6
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 68 72000 2 6 10 20 30
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 126 877442962556160 78 -77 91 -36 6 -2 -74 20 27 93
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -18 -160 -2 -10 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -14 0 10 0 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 65 0 1 1 1 1 1 1 1 1 0 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 4 1 1 1 1 1 1 1 3 1 1
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 14 0 2 0 10 -5 3 0 2 2
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 11 6144 -8 1 4 -3 8 1 8
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 41 0 3 7 1 0 4 7 3 7 3 2 4
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 53 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 2 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 54 -18 1 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 55 0 6 20 0 2 4 7 3 6 7
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 33 0 2 27 -6 6 0 8 -10 4 2
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 46 0 6 30 -3 0 4 7 2
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 4 5 5 1 -1 -1
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 12 0 1 1 4 -3 0 8 1 0
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 15 -192 1 -3 8 1 8
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 -3 0 0 0 0 0 1 -1 -3 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 31 0 0 0 30 0 1 0
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 57 0 1 1 1 1 1 1 1 1 0 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 -36 360 1 5 -1 -36 -1 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 126 0 6 0 0 4 10 3 7 91 2 3
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 8 0 -2 3 7 0 -2 -3 3 2 0
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 51 0 6 7 2 4 1 0 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 9 0 1 2 4 -6 3 0 8 0 -6 3
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 13 -120 5 1 1 4 3 -2 1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 12 0 1 2 -2 4 -3 0 8 1 1
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 5 0 1 -1 7 -1 -1 0
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 35 0 -1 6 1 0 4 8 4 7 7 2 -2 -1
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 14 0 2 1 2 -2 4 -3 0 8 1 1
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 69 27659520 3 7 1 4 20 8 3 2 7 7 7
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 14 0 0 4 8 -3 -5 8 2
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 4 0 0 -1 5 0 0 0 0
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 55 0 6 2 4 1 0 4 6 7 3 2 7 7 6
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 57 -72 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 11 0 1 4 -3 0 8 1 0
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -6 0 2 0 -4 -6 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 14 0 1 2 4 -3 0 8 1 1
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 9 0 4 0 0 0 0 5
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -6 3024000 4 -6 -7 -1 30 -10 -10 -6
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 33 0 6 1 0 4 10 -4 3 7 3 3
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 1 0 2 10 -5 2 0 -8
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 -77 0 0 0 0 0 0 1 -74 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 51 0 6 30 0 4 2 7 2
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 136 0 6 0 0 4 10 3 7 91 2 3 4 6
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 -11 0 0 -6 2 0 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 -37 0 0 4 2 0 -36 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 119 649957750041600 78 -77 91 -36 6 -2 -74 20 93 20
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 -2 0 1 -1 0 -2
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 -20 0 0 -1 1 0 0 0 0 -6 1 -1 -6 -8 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 952 49 -67563108116824320 78 -77 91 -36 6 -2 -74 20 27 93 -77
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 31 0 0 30 0 1 0
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 67 -360 2 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 10 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 6 1500 2 -5 3 1 10 -5
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 -2 0 2 0 -6 10 -5 3 0 -8 2
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 11 34560 2 10 3 3 -4 2 -8 3
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 14 -8400 5 1 1 -10 4 3 7 2 1
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 51 0 6 2 4 1 0 6 7 3 2 7 7 6
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 -3 0 0 0 0 0 0 -6 1 -1 -3 0 6 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 3 0 1 2 4 -3 0 1 1 0 -3
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 -1 0 0 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 5 1500 2 -5 3 10 -5
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 1 -307200 2 4 -6 8 -5 -10 4 4
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 -2 0 0 0 0 1 -3 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 82 -3276000 -9 2 5 -10 8 91 -5
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 38 0 2 5 27 -6 6 0 8 -10 4 2
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 3 10 5 1 -2 -1
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 35 22680 6 1 10 2 3 7 3 3
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 39 211680 5 3 4 6 7 3 2 2 7
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 24 0 4 0 5 0 0 0 5 5 5
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 49 0 -1 6 1 0 4 8 4 7 7 2 -2 -1 7 7
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 10 0 2 4 -6 0 8 -10 4 8
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 1 0 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 12 0 6 1 0 3 2 0
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 11 0 0 2 0 10 0 -1 0
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 -1 -1 1 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 18 0 1 2 4 -3 0 -2 8 8 0 0
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 2 0 0 2 4 7 -3 -5 -5 2
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 -2 -18000 3 5 -10 8 -3 -5
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 59 -72 1 1 1 1 1 1 1 1 1 -6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 4 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 2 -307200 2 4 -6 1 8 -5 -10 4 4
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 91 0 2 91 4 0 -6
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 3 0 5 0 1 -2 -1
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 62 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 56 0 6 7 2 3 1 0 4 6 7 3 2 2 7 6
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 -33 0 3 7 1 0 4 7 3 7 -74 3 2 4
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 45 1058400 5 3 1 4 6 7 3 2 2 7 5
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 34 0 0 3 0 30 0 0 1 0
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 57 0 6 20 1 0 4 7 3 7 2 7
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 -83 740 1 -74 -10
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 55 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 -24 400 -2 -10 -2 -10
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 52 25920 1 1 1 -2 1 1 1 1 2 1 -6 -6 1 1 1 1 1 1 1 1 1 1 2 -3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1 1 1 1 1 1 1 1 1 2 1 1 1 1 1 1 1 1 1 1 1 5
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 67 36000 1 2 3 10 20 30 1
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 -76 0 0 0 0 0 0 1 1 -74 -1 -3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 -86 0 2 -77 -6 10 -5 3 -7 0 -8 2
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 -6 0 10 -5 -3 3 0 -8 -3
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 6 0 0 2 -6 -6 0 8 8 0
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
  check 1000 -49 0 -8 0 0 1 0 0 -6 -6 1 -1 -6 -8 0 0 0 -1 0 -7 0 -8
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 11 -4200 5 1 1 -10 4 3 7
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1002 54 0 1 1 1 1 1 -5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 0 1 1 0 1 1 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 41 254016 3 7 1 8 4 7 3 2 3 3
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 2 0 1 2 -6 0 5
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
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
