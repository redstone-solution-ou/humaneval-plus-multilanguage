source ./solution.sh

# check CASE EXPECTED [INT...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(sum_squares "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'6' 1 2 3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'14' 1 4 9
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'0'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'9' 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'-3' -1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'0' 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'-126' -1 -5 2 -1 -5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'3030' -56 -99 1 0 -2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'0' -1 0 0 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'-14196' -16 -9 -2 36 36 26 -20 25 -40 20 -4 12 -26 35 37
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'-1448' -1 -3 17 -1 -15 13 -1 14 -14 -12 -5 14 -14 6 13 11 16 16 4 10
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'1090' 2 4 6 8 10 12
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'1' 0 0 0 0 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'1039' 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'23709' 3 6 9 12 15 18 21 24 27
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'-460' -2 5 -6 7 -8
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'7534' 2 4 6 8 10 12 14 16 18 20
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'1007' 1 -2 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'24609' 3 6 9 12 15 18 21 24 27 30
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'5' 0 1 0 1 0 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'0' 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'0' 0 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'999' 1 -2 3 -4 5 -6 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'15301' 3 6 9 12 6 19 18 21 24 27
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'465' 1 -2 3 -4 5 -6 7 -8 6 9 -10
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'21510' 3 9 12 5 19 18 2 21 24 27
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'23703' 3 3 6 12 15 18 21 24 27
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'24630' 3 6 9 12 15 18 21 24 27 30 21
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'0' 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'1004' 1 -2 3 -4 5 -6 7 -8 9 -10 -8 5
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'6624' 3 6 9 12 18 21 24 27
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'33747' 6 18 12 15 18 21 24 27 30
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'1200' 2 4 6 8 10 12 10 10
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'6625' 3 6 9 12 18 21 24 28
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'-793' 1 -2 3 -4 5 -6 -8 6 -10
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'16681' 3 3 -8 6 12 15 18 21 24 27
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'2719' 3 6 9 22 12 18 21 24
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'2' 0 0 0 0 1 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'27' 0 0 0 0 3 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'20781' 3 9 12 5 19 18 2 21 24
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'-224' 1 -2 3 -4 5 -6 -9 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'24654' 3 6 9 12 15 18 21 24 27 30 21 24
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'0' 0 0 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'31167' 3 6 9 12 15 21 24 27 30
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'1031' 1 -2 4 -4 5 -6 7 18 9 -10 -8 5
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'23853' 3 6 9 12 15 18 21 24 27 12
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'2720' 3 6 9 22 12 18 21 25
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'998' 1 -2 2 -4 5 -6 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'1952' 2 4 6 10 12 10 10
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'17195' 3 6 14 10 15 21 24 27 23 30
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'986' 1 -2 2 -2 5 -6 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'-207' 1 -2 3 -4 5 -6 -9 7 -8 9 7 -8
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'-1049' 1 -2 3 -4 -6 7 -8 9 -10 -8 5
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'8466' 6 9 12 15 18 21 24 27 12
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'862' 7 1 -2 3 -4 -6 7 -8 9 -10 5
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'2481' 23 6 8 10 12 10 10
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'931' 1 -2 4 -4 5 -6 7 18 9 0 -8 5
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'35' 0 0 0 0 3 0 0 8 0 0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'10458' 9 12 15 18 21 24 27 12
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'6634' 21 6 22 12 18 21 12 24
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'1067' 0 0 0 0 3 0 23 0 8 0 -1 0
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'4023' 3 3 6 12 15 18 21 27
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'0' 0 0 0 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'25068' 2 30 6 9 12 18 21 24 28 28
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'6' 0 0 0 0 0 0 0 6 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'28565' 2 30 6 12 18 21 24 0 28
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'-1028' 1 19 3 -4 -6 7 -8 9 -10 -8 5
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'9' 0 0 0 3 0 0 0
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'-171' 1 -2 3 -4 5 -6 -9 7 -8 9 7 -8 -6
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'1002' 1 -2 3 -4 5 -6 7 -8 9 -10 -8 3
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'14865' 3 6 9 12 -6 15 18 21 24 27
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'2756' 0 0 0 3 14 0 0 3
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'28590' 2 30 6 13 18 21 24 0 28
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'34149' 3 6 12 15 18 21 24 27 30 21
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'10460' 9 14 15 18 21 24 27 12
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'410' -2 5 -6 -6 7 -8 -6
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'247' 1 2 -2 3 5 -7 7 -8 1 9 -10 -8 3 5
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'939' 1 -2 4 -4 5 -6 7 18 9 0 5
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'9534' 1 -2 3 -4 5 -6 7 -8 21 -10 -8 3
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'28589' 2 30 6 13 18 20 24 0 28
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'28433' 3 6 9 12 18 16 21 24 28
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'1005' 1 -2 3 -4 5 -6 7 -8 9 -10 -7 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'9302' 2 4 6 8 10 12 14 16 20
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'27' 0 0 0 0 3 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'10556' 30 6 13 18 21 24 0 28
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'6641' 2 30 6 12 18 21 24 28
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'24' 0 0 0 0 0 0 0 24 0 0 0 0
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'3147' 0 0 0 3 14 24 19 0 0 3
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'1796' 0 0 0 27 3 0 23 0 8 0 -1 0
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'-168' 1 -2 3 -4 5 -6 -9 7 -8 9 7 -8 -6 3
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'16921' 3 6 9 8 12 15 18 21 24 30 21
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'2322' 3 6 9 22 11 18 21 24
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'25024' 2 -9 6 8 12 18 21 24 28 28 12
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'10761' 3 10 6 9 8 12 15 18 21 24 30 21
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'2713' 3 6 2 22 12 18 21 25
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'-742' 1 -2 2 -4 5 -6 7 9 -10 -8
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'16841' 13 3 -8 6 12 15 18 21 24 27
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'9539' 1 -2 3 -4 5 -6 7 -8 21 -10 -8 8
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'-626' 1 2 -4 5 -6 7 9 -10 -8
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'17012' 10 6 9 8 12 15 18 21 24 30 21
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'30' 0 0 3 0 3 0 0 0
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'959' 1 -2 4 -4 5 -6 7 18 9 5
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'1952' 0 0 0 3 11 14 24 19 0 0 3 0
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'1004' 1 -3 3 -4 5 -6 7 -8 9 -10 -7 5
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'36' 0 0 0 0 0 0 6 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'1195' 2 4 6 13 10 12
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'274' 1 -2 4 -4 5 -6 7 18 0 -8 5 0
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'-1052' 1 -2 -4 5 -6 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'6030' 3 2 22 12 18 21
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'6633' 21 5 22 12 18 21 12 24
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'1674' 2 3 4 5 6 7 8 9 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'1161' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'288' 2 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'-915' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'167' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'-2851' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'1272' 3 6 1 7 0 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'722682' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'-718' -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -11
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'5817' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'1392' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'-552' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'5817' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'-106' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'-105' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 -14 1
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'-451' 2 2 2 2 2 3 3 3 -9 3 3 4 4 4 4 4 5 5 5 5 3
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'315' 1 -2 3 -4 -2 5 -6 7 -5 -8 9 -10 11 -12 13 -14 1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'4197' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'1912' 3 6 1 7 8 -9 -3 4 11
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'847682' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'-136' 1 -2 -5 2 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'263' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'-1492' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'484' 1 1 1 1 1 2 2 2 2 -15 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'783899' 1 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'839219' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 -1 94 50
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'310' 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'5407' 1 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'7304' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 18 19 -16 20
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'2038' 3 -16 6 19 7 -9 -3 4 11
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'565' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'1287' 3 6 1 8 0 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'328' 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'7109' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'-311' 1 -2 -5 2 -4 5 -6 7 -8 9 5 -10 -12 13 -14
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'4204' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'38' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 -14 -12
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'47449' 0 -6 14 -1 33 6 -4 50 -4 4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'316' 1 -2 3 -4 -2 5 -6 7 -5 -8 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'549' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 -16
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'2033' 3 6 1 7 8 -9 -3 4 11 11
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'13374' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 -11 5 6 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'614' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 49
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'50771' 6 7 8 9 37 10 11 -13 -14 -15 -16 -17 49 19
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'-4601' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'-241' 1 -2 -5 2 -4 5 -6 7 -8 9 5 -10 -12 13 20 -6
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'561' 3 6 1 8 7 0 8 -9 -3 10 10
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'55805' 0 0 0 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 -11 5 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'-1131' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 20 19
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'2054' 3 -16 6 19 7 -9 -3 4 11 4
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'-211' 1 -2 3 -4 -2 5 7 -5 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'-1700' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 49
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'-2646' 1 -2 3 3 -4 5 -6 7 -5 -8 9 11 -12 13 -14 1 -14
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'1092' -2 -5 2 -4 5 -6 7 -8 9 5 -10 -12 13 20 -6
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'1961' 3 6 1 7 8 -9 -3 4 11 7
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'924' 3 6 1 7 8 -9 -3 4 7
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'595' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 49
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'6076' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'1404154' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 88
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'2549' 37 3 -4 -2 5 7 -5 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'7005' 6 7 8 9 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'793983' 70 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 1 1 72
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'291' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'288' 2 2 2 2 2 3 3 3 3 4 4 4 3 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'1149' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 13 -14 -12
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'10548' 3 6 1 8 21 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'1494139' -12 -15 -17 20 33 37 49 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'-991' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'-5019' 6 7 8 9 10 11 12 -13 -14 -14 -15 -16 0 -17 18 19 -16 20
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'1975' 3 6 15 7 8 -9 -3 4 11 7
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'-90' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 -14 -4
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'6529' 6 7 8 9 10 11 12 -13 -14 -14 -15 12 -16 0 -17 18 19 -16 20
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'55926' 0 0 0 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 1 2 3 4 -11 5 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'218' 1 -2 3 -14 5 -6 7 -5 -8 9 -10 11 -12 13 -14 -12
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'192890' -15 1 -2 3 -14 5 -6 7 -5 -8 9 -10 11 -12 13 -14 58 -15
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'6156' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -9 0 2 16 0
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'-1123' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -11 20
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'10539' 3 6 1 8 21 8 -9 -3 10 11 -9
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'323' 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'-595' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'864' 1 -2 -5 2 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14 10
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'678' 3 6 -10 1 8 21 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'-800' 1 -2 3 -3 -6 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'5408' 1 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1 1
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'1466' 2 3 4 5 6 7 8 9 10 11 13
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'7129' 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'-115' 3 94 6 1 -4 8 21 8 -9 -3 10 11 -9
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'-3257' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 -15 49 19 49 -16
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'10994' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 3 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'13790' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 20 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'2220' 40 -18 6 1 7 8 -9 -3 4 11 11 6
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'-1921' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 11 19 49
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'1060' 1 -2 3 -4 -2 5 -5 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'643' 3 6 2 1 7 8 -9 -3 4 11 11
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'-2112' 6 7 8 9 10 11 -14 -15 -16 -17 -17 18 19 -11 20
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'320' 1 -2 3 -4 -2 9 -6 7 -5 -8 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'1494227' -12 -15 -17 20 33 37 49 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50 88
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'1494226' -12 -15 -17 20 33 37 49 39 45 48 49 50 58 70 64 72 80 82 88 92 94 50 88
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'5797' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 21 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'1493213' -13 -15 -17 20 33 73 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50 45
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'7305' 6 7 8 9 10 12 12 -13 -14 -15 -16 -17 -17 18 19 -16 20
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'875701' -12 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'841719' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 -1 94 50 50
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'-2818' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 17 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'7162' 3 -16 0 6 19 7 -9 -3 4 11 4
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'1268' 3 6 8 7 0 8 -9 -3 10 10 10
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'-89' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 13 -14 1 -2
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'5405' 1 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1 1 -3
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'1420' 37 3 -4 -2 5 7 -5 -8 -7 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'7920' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'12709' 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0 2
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'-117' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'-4673' 6 7 8 -3 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'778561' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 -12 13 -14 92 -10
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'778590' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 17 13 -14 92 -10
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'48890' 6 7 45 9 37 10 11 -13 -14 -16 -17 49 19 45
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'47553' 0 -6 14 -1 33 6 -4 50 -4 4 -4 4 11 12 13 14 16 16 17 18 19 20 -20 -19 51 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'1547381' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 9 92 94 50
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'7920' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'926354' -12 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50 37
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'6156' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -9 0 2 16 0 0
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'6593' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'1723' 3 -16 0 6 7 -9 -3 4 11 4
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'-784' 1 -2 3 5 -6 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'1493235' -13 -15 -17 20 33 73 37 40 45 48 49 72 58 70 64 72 80 82 88 92 94 50 45
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'778007' 1 1 1 1 -9 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'1118516' -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50 37 50 50
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'7269' 1 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 18 19 -16 20
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'10968' 0 0 0 -5 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 0 -11 0 0 1 2 3 4 -11 5 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'9765' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'7051' 3 6 15 80 7 8 -9 -3 4 11 7
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'5804' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'1421' 3 6 1 8 0 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'1494271' -12 -15 -17 20 33 82 49 39 45 48 49 50 58 70 64 72 80 82 88 92 94 50 88
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'48935' 6 7 45 9 37 10 11 -13 -14 -16 -17 49 19 45 45
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'315' 1 -2 3 -4 -2 9 -6 7 -5 -8 9 -10 11 -12 14 -14 1 -5
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'47' 1 -2 3 -4 5 -6 7 -5 -8 9 -12 -10 11 -12 13 -14 1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'951' 7 8 9 10 11 48 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'335' 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'302' 2 16 2 2 2 3 3 3 3 4 4 4 3 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'-213' 1 7 8 9 10 11 12 -13 -14 -16 -17 -17 18 19 -16 20 7
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'304' 2 2 2 2 2 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'-6034' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 20 19 -17 10
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'-1392' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 -16 -16 -13
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'778845' 1 6 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'5820' 6 7 8 9 10 11 12 -13 -14 -14 -15 -16 20 0 -17 18 18 -16 20 -14 6
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'-2716' 0 -6 14 -1 -11 -4 -4 -4 -4 -15 -4 11 12 13 14 15 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'663' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 49 7
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'836748' -12 -15 -17 20 33 37 49 40 45 48 49 58 70 64 72 80 82 88 92 94 50 88 58 33
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'6077' 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'6877' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -11 20 20
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'-32' 6 7 8 9 10 11 -13 -15 -16 -17 -17 94 49
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'6132' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 3 3 4 5 6 7 8 9 10 11 12 12 14 15 16 17 18 19 20 21 -9 0 2 16 0 0
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'1509640' -12 -15 -17 20 33 37 40 45 48 49 50 58 0 70 64 72 80 82 88 92 94 50 88
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'784094' 73 1 1 1 1 -9 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 92 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'489' 1 1 1 1 1 2 2 2 2 -15 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'1898' 1 -2 3 -3 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'396' 2 2 2 2 2 3 3 3 4 4 4 72 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'778817' 1 6 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 1 -3
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'973146' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 82 88 -1 33 94 50 50
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'-1620' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 4 -14 -12
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'865' 1 -2 -5 2 -4 6 -6 7 -8 9 5 -10 11 -12 13 -14 10
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'1306988' -12 -15 -17 20 33 37 49 40 45 49 48 49 50 58 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'-2111' 1 7 -2 3 -4 -2 5 -6 7 -5 -8 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'7175' 3 -16 0 6 19 7 -9 10 4 11 4
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'2684' 2 3 4 5 12 6 7 8 9 10 11 13 2
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'10740' 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 14 15 16 17 18 19 21 -1 0 2 16 0
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'1096417' -12 -15 -17 20 33 37 49 40 45 49 48 49 -7 58 82 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'-3249' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 -15 49 19 49 -16 8
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'2395' 13 -2 3 -4 5 -13 -6 7 -8 9 -10 11 -12 13 -14 -12 13
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'1419' 37 3 -4 -2 5 7 -5 -8 -7 9 -10 -13 14 -14 1
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'-1420' 6 7 8 9 10 11 -13 -14 -15 -16 -17 18 19 20 19
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'483' 1 1 1 1 1 2 2 1 2 -15 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'13374' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 -11 5 6 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'204' 2 2 2 2 3 3 3 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'-555' 1 -2 3 5 -6 7 -8 9 -10 -13 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'1403' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 20 -14 11
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'-2647' 1 -2 3 3 -4 5 -6 6 -5 -8 9 11 -12 13 -14 1 -14
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'1493246' -12 -15 -17 20 33 37 40 41 45 48 49 50 58 70 64 72 80 82 88 -1 94 50
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'57' 1 1 1 1 1 73 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'7281' 73 6 1 7 8 -9 -3 4 11 7
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'778938' 1 6 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 11 5 5 5 1 -3
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'-2881' 1 -2 3 -4 5 -6 7 -5 -8 9 -3 -10 11 -12 13 4 -14 -12
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'778558' 1 16 -5 2 -4 5 -6 7 -8 10 5 -10 10 11 17 13 92 -10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'778616' 1 -2 -5 2 -4 5 -6 7 -8 10 -4 -10 11 -12 13 -14 92 -10 -8
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'783907' 1 1 1 1 1 2 1 2 2 2 -3 -3 72 -3 -2 -3 -3 -4 -4 -4 92 5 5 5 1 1 -3
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'-1672' 7 8 9 10 11 -13 -14 -15 -16 -17 49 11 19 49
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'1519891' -12 -15 -17 20 33 49 40 45 49 48 49 50 58 64 82 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'8608' 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'1463' 3 6 1 8 0 -9 -3 10 11 6 6
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'-2329' 6 7 8 9 10 -13 -14 -15 -16 -17 18 19 -11 20
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'793922' 70 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -5 -4 -4 -4 92 5 5 5 5 1 1 72
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'6629' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 17 18 19 20 21 0 6
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'763' -9 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 -16 -13
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'5392' 1 -14 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'1425107' -15 -17 20 33 37 40 45 48 49 50 58 70 -15 64 72 80 82 88 92 94 88 50
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'115734' 6 7 8 9 49 10 11 -13 -14 -15 -16 -17 -17 49 49
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'6110' 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 17 0
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'-950' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 17 18 19 20 -20 -19 13 -18 -17 -16 -15 -14 -13
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'4756' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'-1267' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 20 -15
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'973' 1 -2 3 5 -6 7 -8 -7 9 -10 -13 11 -12 20 -14 11
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'118569' 6 7 8 9 49 -13 10 11 -13 -14 -15 -16 -17 -17 49 49
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'-1589' -2 -3 -4 -5 -7 -8 -9 -10 -11
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'-396' 1 -2 3 5 -6 7 -8 9 -10 -13 11 -12 20 -14 -2 -6 5
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'1288' 3 6 1 8 0 8 -9 -3 10 11 1
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'-1623' 7 8 9 10 11 -13 -14 -15 -16 -17 49 11 19 49 49
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'8039' 1 1 1 1 -9 1 2 2 2 2 2 -3 -3 -3 92 -3 -4 4 -4 -4 -4 92 5 5 5 5 5 5 5 92
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'1084' 1 -2 3 -4 -2 5 7 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'778938' 1 6 1 1 1 1 1 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -5 92 11 5 5 5 1 -3 2
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'5819' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 -1 0 2 16 0
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'1199' 3 6 8 7 0 8 -3 10 10 10
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'-1437' -15 1 -2 3 -14 5 -6 -8 9 -10 11 -12 13 -14 58
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'6662' 0 0 0 0 0 0 0 0 0 0 0 33 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 17 18 19 20 21 0 6
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'431' 2 2 2 12 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'54' 1 -2 3 -4 5 -6 7 -14 -8 9 -10 11 -12 13 -14 13
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'976855' -12 -17 20 33 37 40 45 48 50 58 70 64 72 80 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'343' 1 -2 3 -4 -2 9 -6 7 -5 -8 9 -10 12 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'1733' 2 6 -10 1 8 21 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'1259' 1 -2 -5 -4 6 -6 7 -8 9 5 -10 11 -12 13 -14 10
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'-4910' 0 -6 14 -1 -11 -4 -4 -4 -4 -12 -4 11 12 13 14 15 17 18 19 20 -20 -19 13 -18 -17 -16 -15 -14 -13 -4
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'1251128' -12 -15 -13 -17 20 33 82 49 39 45 48 49 50 58 70 64 72 80 82 88 92 94 88
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'728' 6 7 8 9 10 11 -13 -14 -15 -17 -17 -17 49 19 49 9
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'852811' -12 -15 -17 20 33 37 40 45 48 50 58 70 64 72 80 82 88 92 94 88
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'841783' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 -1 94 50 50 64
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'-3416' 1 -2 -5 2 -4 5 -6 7 -10 -8 9 5 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'2310' 6 7 8 9 14 11 -13 -14 -15 -16 -17 -17 49 13 7
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'-1096' 6 7 8 9 10 11 -13 -14 -15 -16 -17 18 19 20 19 18
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'606' 3 6 2 1 7 8 -9 -3 3 11 11
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'2963' 2 3 4 5 12 6 7 8 10 11 13 2
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'811766' -12 -15 -17 20 33 49 40 45 49 48 49 50 58 21 82 72 80 82 88 94 50
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'7960' 0 0 0 0 0 0 0 0 0 0 40 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'9511' 94 6 1 -4 8 21 8 -9 -3 10 -9
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'-4297' 6 7 8 9 11 -16 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'-1230' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 19 19 20 -15
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'-2128' 6 7 8 9 10 -13 -14 -15 -16 -17 -17 49 19 -14
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'283' 11 4 6 2 1 7 8 -9 -3 3 11 11 -9
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'-240' 6 15 7 8 -9 -3 4 11 7
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'316' 1 1 1 1 2 48 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'809' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 19 -15
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'852750' -12 -15 -17 20 33 37 40 45 48 50 58 9 64 72 80 82 88 92 94 88
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'839' 1 -4 -2 5 -6 7 -5 -8 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'567' 3 6 -10 1 8 21 8 -9 -3
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'-5248' 6 7 8 9 10 12 12 -14 -15 -16 -17 -17 18 19 -16 20 -16
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'10989' 0 0 0 -5 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 0 -11 0 0 1 2 3 4 -11 5 7 9 0 9 10 11 12 13 14 15 16 17 18 19 20 21 2
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'4568' 0 0 0 0 0 0 0 0 0 0 40 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'3365' 1 -2 -5 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14 10 13
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'123' 3 6 1 -9 -3 4 7
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'950912' -12 -15 -17 20 33 37 40 45 48 50 9 64 72 80 82 88 92 94 88
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'2219' 40 -19 6 1 7 8 -9 -3 4 11 11 6
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'13845' 73 1 1 1 1 -9 1 2 2 2 2 45 2 -3 -3 -3 -3 -3 -4 -4 -4 92 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'6437' 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 -1 0 0 0 0 0 0 0 0 0 0 0 0 1 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0 0 19
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'13818' 73 1 1 1 1 -9 1 2 2 2 2 45 2 -3 -3 -3 -3 -3 -4 -4 -4 92 5 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'3378' 1 -2 -5 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14 10 13 13
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'1259' 3 7 8 7 0 8 -9 -3 10 10
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'-2685' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 -12 11 13 -14 92 -10 13
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'1468798' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 9 72 80 82 88 9 92 94 50
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'6213' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 20 0 0 0 0 0 0 1 2 20 4 5 6 7 8 9 10 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'1378' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 20 -14 -14
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'7110' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0 1
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'-33' 6 7 8 9 10 10 -13 -15 -16 -17 -17 94 49
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'7288' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 18 19 -16 20 -16
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'-345' 2 2 2 2 2 3 3 3 -9 3 3 4 4 4 4 4 5 5 5 4 5 3
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'5389' 1 -14 1 1 1 2 2 2 2 1 -3 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'-1790' 6 7 8 9 5 11 12 -13 -14 -15 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'-3414' 1 -2 -5 2 -4 5 -6 7 -10 -8 9 5 -10 11 -12 13 -14 2
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'5803' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'977750' -12 -15 -17 20 33 37 40 45 48 50 58 9 64 72 80 82 88 92 94 88 50
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'852561' -12 -15 -17 20 33 37 40 45 48 49 50 58 64 72 80 82 88 -1 94 50
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'-799' 1 -2 3 -4 -2 5 7 -8 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'-777' 1 -2 3 -4 -2 -5 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'1502257' -12 -15 -17 20 33 37 40 45 48 49 50 58 0 70 64 72 80 82 19 92 94 50 88
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'5395' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'1452' -3 3 6 8 7 8 -3 10 10
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'1552' -3 3 6 8 7 8 -3 10 10 10
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'238' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'-5465' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 18 19 20 -17
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'2332' 1 -2 3 40 -6 7 -8 -7 9 -10 -13 11 -12 20 -14 11 -6
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'1307016' -12 13 -17 20 33 37 49 40 45 49 48 49 50 58 70 64 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'9950' 6 -10 1 8 21 8 -9 -3 8
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'17078' 0 0 0 0 0 0 0 0 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'7975' 3 -16 0 6 19 1 7 6 10 4 11 4
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'1247' 2 1 3 4 5 6 7 8 9 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'8346' 0 -5 14 -1 -11 -15 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 3 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 14
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'-2836' 1 -2 3 -4 5 -6 7 39 -8 9 -3 -10 11 -12 13 4 -14 -12 1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'778626' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 17 13 -14 92 -10 -6
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'1447656' -12 -15 -17 20 33 37 49 39 45 48 49 50 58 70 64 72 80 46 82 88 92 94 50 88
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'1943' 1 16 3 -6 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'1468855' -12 -15 -18 20 33 37 40 45 48 49 50 58 70 64 9 72 80 82 88 9 92 94 50 58
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'985494' -12 -15 -17 20 33 37 40 45 48 50 58 9 64 72 80 82 88 92 94 88 50 88
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'778842' 1 6 1 1 -3 1 1 2 2 2 2 2 -3 72 20 -3 -3 -4 -4 -4 92 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'6109' 6 7 8 9 10 11 12 -13 -14 -14 -15 -16 20 0 -17 18 18 -16 20 -14 6 -17
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'-417' 1 -4 -2 5 -6 20 7 -5 -8 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'13566' 0 0 5 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 2 16 0 12
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'2003' 2 -9 2 2 12 2 4 3 3 3 4 4 4 4 4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'11010' 0 0 0 -5 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 0 -11 0 0 1 2 3 4 -11 5 7 9 0 9 10 11 12 13 14 15 16 17 18 19 20 21 2 21
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'-3273' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 -15 49 19 49 -16 -16
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'-605' 3 6 1 0 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'-1625' 1 -2 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 4 -14 -12 -5
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'847962' -12 -17 87 20 33 37 40 45 48 50 58 70 64 72 80 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'6537' 6 7 8 9 10 11 12 -13 -14 -14 -15 12 -16 0 -17 18 19 -16 20 8
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'55805' 0 0 0 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 -11 5 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'1273668' -12 -15 -17 20 -1 33 49 40 45 49 48 49 50 58 64 82 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'6552' 6 7 8 -15 9 10 11 12 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'15' 1 -2 3 -4 5 -12 -6 7 -8 9 -10 11 -12 20 -14 11
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'484' 1 1 1 1 1 2 2 1 2 -15 -3 -3 -3 -3 -3 -4 -4 -3 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'110' 3 6 1 -9 -3 4 6
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'309' 1 1 1 1 2 48 2 2 1 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'-1763' 6 7 8 9 9 11 -13 -14 -15 -16 -17 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'781050' 1 1 2 1 2 14 48 2 2 1 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'173' 6 7 8 -3 -18 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'1468870' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 9 72 80 82 88 9 92 94 50 72
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'847822' -12 -15 -17 20 33 37 40 45 48 49 50 58 71 64 72 80 82 88 92 93 50
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'1417524' -15 -17 20 33 37 41 40 45 48 50 58 70 -15 64 72 80 82 88 92 94 88 49
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'976767' -12 -17 20 33 37 40 45 48 50 58 -18 64 72 80 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'2062' 3 0 6 19 7 -9 -3 -4 11 4
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'973147' -12 -14 -17 20 33 37 40 45 48 49 50 58 70 64 72 82 88 -1 33 94 50 50
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'2039' 3 6 1 7 8 -9 -3 4 11 11 6
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'3288' 1 7 -2 3 -4 -2 5 -6 7 -5 -8 3 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'-4313' 6 7 8 9 11 -16 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10 -16
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'646' 3 6 2 1 7 8 -9 -3 4 11 11 3
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'18895' 0 0 5 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 73 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 2 16 0 12
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'1153' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 13 -14 -12 -2
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'163' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -4
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'296' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'5844' 0 0 40 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'666' 1 -2 3 -4 5 -6 7 -8 5 9 -10 11 -12 7 -14 -12
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'-2350' 1 -2 3 -4 -2 9 -6 7 -5 -8 88 9 -10 11 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'808' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 18 19 -15
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'-316' 13 -2 3 -4 5 7 -8 9 -10 11 -12 13 -14 -13 -12
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'6675' 0 0 0 0 0 0 0 0 0 0 0 33 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'366' 2 16 2 2 2 3 3 3 3 4 4 4 3 4 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'7108' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 14 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'819' 1 -2 3 -4 -6 7 -5 -8 9 -10 11 -12 13 -4
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'-75' 5 -2 3 -9 -4 5 -6 7 -14 -8 9 -10 11 -12 13 -14 13
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'5819' 6 7 8 9 10 11 12 -13 -14 -14 -15 -16 20 -1 -17 18 18 -16 20 -14 6
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'2932' 1 -2 -5 -4 5 -6 7 -8 5 -10 11 -12 13 -14 10 13 13 7
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'874750' -12 -17 20 33 37 40 45 48 50 58 -18 64 1 -4 80 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'-1512' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'1502242' -12 -15 -17 20 33 37 40 45 48 49 50 58 0 -15 64 72 80 82 19 92 94 50 88 70
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'115991' 6 7 8 9 49 10 11 -13 -14 -15 -16 71 -17 49 49 -13
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'-1158' -2 -3 -4 -5 -7 -12 -8 -10 -10 -11
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'1103' -12 -4 -2 5 -6 7 -5 -8 9 -10 11 -12 14 -14 1 11
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'-460' 2 2 2 2 2 3 3 3 -9 3 3 4 4 4 4 4 5 5 4 5 3
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'949' 3 46 94 6 1 -4 8 21 8 -9 -3 11 -9
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'874927' -12 -15 -17 20 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'-1212' 1 -2 -5 2 -4 5 -6 7 -10 -8 9 5 48 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'9123' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 -17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'787111' -13 -15 -17 20 33 73 37 40 45 48 49 50 58 70 64 72 80 82 88 94 50 45
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'6878' 6 8 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -11 20 20
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'1350103' -12 -17 20 33 37 40 45 48 50 58 70 64 72 80 82 88 92 94 50 -17 72
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'3572' 6 7 -17 50 8 9 10 11 12 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'382088' 1 1 1 1 1 1 1 2 2 2 -3 -3 18 72 -3 -2 -3 -3 -4 -4 -4 92 5 5 5 1 1 -3 72
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'1554989' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 33 88 92 94 50
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'1443936' -12 -15 -17 20 33 36 49 39 45 48 49 50 58 70 64 -13 80 46 82 88 92 94 50 88 36
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'2038' 3 -16 6 19 7 -9 -3 4 11 4 -16
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'950210' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 82 87 -1 33 94 50 50 33
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'392' 1 -2 3 -4 5 -6 7 5 -5 -8 9 -10 11 -3 13 -14 -4
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'325' -3 3 6 8 6 8 -3 10
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'-2128' 1 7 8 9 10 12 -13 -14 -16 -17 -17 18 19 -16 20 7
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'48873' 6 7 45 8 37 10 11 -13 -14 -16 -17 49 19 45
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'-3053' 1 -2 3 -4 5 -6 7 39 -9 9 -3 -10 11 -12 13 4 -14 -12 1
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'7180' 3 -16 6 -8 19 7 -9 -3 4 11 4 -16
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'2229' 1 -2 -5 -4 5 -6 7 -8 9 2 5 -10 11 -12 13 -14 10 13
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'10549' 3 6 1 8 21 8 -9 -3 10 11 1
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'-4331' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 -20 20 10
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'-4910' 6 7 8 9 11 12 -13 -14 -15 -16 -17 -17 -15 -15 18 19 -16 20 10
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'-2479' 6 7 8 9 10 10 -13 -15 -16 -17 -17 49
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'848132' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 81 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'1287' 3 6 1 8 0 8 -9 -3 10 11 0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'781050' 1 1 2 2 2 14 48 2 2 1 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'-5442' 0 -6 14 -1 -11 -4 -4 -4 -4 -16 -4 11 12 13 14 15 17 18 19 20 -20 -14 -19 13 -18 -17 -16 -15 -14 -13 -4
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'1779' 1 -2 -5 2 -4 6 -6 87 7 -8 9 5 -10 11 -12 -14 10
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'-463' 7 8 9 10 11 -14 -15 -16 -17 -17 49 19 49
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'-2381' 6 7 8 9 10 10 -13 -15 -16 -17 -17 94 -2 49
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'5368' 3 6 1 7 16 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'65119' 3 -16 0 6 40 19 7 -9 10 4 11 4
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'-1371' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -11 20 20
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'7128' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 21 0
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'-4614' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10 -13
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'-1681' -2 3 -3 7 -8 9 -10 11 -12 20 -14
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'355' 1 -2 3 -4 -2 9 -6 7 -5 -8 9 -10 12 -12 14 -14 1 12
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'7204' 0 0 73 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 0 2 16 0 2
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'874587' -12 -17 20 33 37 40 45 48 50 58 -18 -6 1 -4 -13 82 88 92 94 50 -17
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'50772' 6 7 8 9 37 11 11 -13 -14 -15 -16 -17 49 19
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'742033' -12 -15 -17 20 33 37 40 45 4 49 50 58 64 72 80 82 88 -1 94 50
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'778724' 1 1 1 1 1 2 2 2 2 2 -7 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'1468859' -12 -15 -17 20 33 36 40 45 48 49 50 58 70 64 9 72 80 82 88 9 92 94 72 40
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'-313' 1 -2 -5 2 -4 5 -6 7 -8 10 5 -10 11 -12 13
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'1275' 3 6 8 7 0 8 -9 -3 10 10 10 7
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'404' 2 2 2 2 2 39 3 4 3 3 -9 3 3 4 4 4 4 4 5 5 5 5 3 4 3 5
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'866501' -15 -17 20 33 37 40 45 48 49 50 58 70 -15 64 72 80 82 88 94 88 50
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'1090559' -12 -15 -17 20 33 37 49 40 45 49 48 49 -7 58 82 70 64 72 80 82 88 -8 92 94 50
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'-465' 2 2 2 2 2 3 3 3 -9 2 3 4 4 4 4 4 5 5 4 5 3
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'1422' 0 0 0 0 0 0 0 0 0 0 40 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 0 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 14 21 0 7 0
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'722597' -12 -15 -17 20 33 37 39 45 48 49 50 58 70 64 72 80 82 88 92 88
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'859' 6 -12 7 8 9 10 11 -13 -14 -15 -16 -17 49 19 49
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'6143' 6 7 8 9 10 11 12 21 -14 -14 -15 -16 20 0 -17 18 18 -16 20 -14 6 -17
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'-906' 1 -2 3 5 -6 7 -8 9 -10 -13 11 20 -2 -6 5
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'5650' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 73 11 19 49
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'6132' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 3 3 4 5 6 7 8 9 10 11 12 12 14 15 16 17 18 19 20 21 -9 0 2 16 0
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'-4357' 1 -2 -6 3 -4 5 -6 7 -5 -8 9 -10 11 -12 13 4 -14 -12 -5 4 -12 -6
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'2339' 6 1 8 21 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'622' 6 7 8 9 10 11 41 -13 -14 -15 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'964' 3 6 -10 21 8 -9 -3 6
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'3015' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 19 49 49
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'902' 6 8 9 10 11 12 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'275' 1 1 1 1 1 2 2 1 2 -4 -3 -3 -3 -2 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'8465' 1 1 1 -3 1 1 2 2 2 2 2 -7 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'1199' 1 -2 3 5 -5 7 -8 -7 9 -10 -13 11 20 -14 11 3
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'2962' 2 3 4 5 12 6 7 8 10 11 12 2
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'722' 1 -2 -5 -3 2 -4 5 -6 7 -8 9 5 -10 -12 13 20 -6 -10
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'4420' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -4 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -9 0 2 16 0
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'778606' 1 -2 -5 7 -4 5 -6 7 -8 10 5 -10 11 -12 13 -14 92 -10
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'-1739' 6 7 8 9 10 11 -13 -15 -16 -17 -17 18 19 -11 20 20
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'-3923' 6 7 8 -3 -18 10 11 12 -13 -14 -15 -16 -17 -17 -15 18 19 -16 20 10 -16
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'1328293' -12 -15 -17 20 33 49 40 45 48 49 48 49 50 58 64 82 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'218' 3 6 1 8 0 -1 8 -9 -3 10 11 0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'783979' 1 6 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 11 5 5 5 1 -3 71
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'-1370' 6 7 8 9 10 11 -13 -14 -12 -16 -17 -17 -15 49 19 49 -16 -16 -16
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'-4923' 6 7 8 9 11 12 -13 -14 -15 -16 -17 -17 -15 -15 18 19 -16 20 10 -13
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'876701' -12 -17 20 33 37 40 45 48 49 50 58 70 64 72 80 82 88 92 94 50 10
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'2961' 2 3 4 5 12 6 7 8 10 11 13
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'-1445' 1 -2 3 -6 7 -8 9 -10 -13 11 -12 -4 -14 7
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'535' 2 2 2 12 2 3 3 3 3 11 4 4 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'-4373' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 19 19 20 -15 -15 7 -15
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'3043' 1 -2 3 -4 -2 9 -6 7 -5 -8 -12 88 9 -10 11 -12 14 -14 1 9
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'2987' 2 3 4 5 12 6 7 8 10 11 12 2 5
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'273' 2 2 2 2 3 3 3 -9 2 3 4 4 4 4 4 5 5 4 5 3
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'1875' 3 6 7 0 8 -9 -3 10 11
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'7395' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 2 4 5 6 7 8 -16 9 10 11 12 13 14 15 16 17 18 19 21 0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'7040' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'7135' 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -1 -1 2 17 0
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'853' 2 3 11 4 5 12 6 7 8 10 11 12 2
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'1403708' -12 -15 -17 20 33 37 40 45 48 50 58 9 64 72 80 64 82 88 92 94 88 50 88
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'-13' 1 14 1 1 1 2 2 2 2 2 -3 -3 -3 -2 -3 -4 -4 -14 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'10245' 0 0 0 -5 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 0 -11 0 0 1 2 3 4 -11 5 7 8 0 9 10 11 12 13 14 15 16 17 18 19 20 21 1
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'1506' 1 -2 3 -4 -2 9 -6 7 -8 9 -10 12 -12 14 -14 1 12
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'-1588' -2 -3 -4 -5 -7 -8 -9 -9 -11
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'7176' 6 7 8 9 11 12 -13 -14 -15 -16 -17 -15 -15 18 19 -16 20 10 -13
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'203' 1 1 37 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'9' 1 -2 3 -4 -2 9 -6 7 -8 9 -10 12 -12 14 9 -14 1 12
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'398574' 70 0 0 0 0 0 0 0 0 0 0 0 33 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 73 10 11 12 13 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'15391' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 20 0 0 0 0 0 1 2 20 4 5 6 7 8 9 10 12 13 14 15 16 17 18 19 20 21 0 0 0
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'604' 1 -2 -5 2 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14 9 11
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'-2157' 1 7 8 9 10 7 12 -13 -16 -17 -17 18 19 -16 20 7
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'18980' 70 0 0 0 0 0 0 0 0 0 0 0 33 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 73 10 11 12 13 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'-1373' -15 1 -2 3 -14 5 -6 -8 9 11 -12 13 -14 58
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'314' 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'-619' 3 6 7 8 -9 -3 4 11
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'6575' 19 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 20 0 0 0 0 0 0 1 2 20 4 5 6 7 8 9 10 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'-867' 6 7 8 9 10 11 -13 19 -15 -16 -17 19 19 20 -15 -15 7 -15
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'794387' -13 -15 -17 20 33 73 37 40 45 48 49 50 70 64 72 80 82 88 94 50 45
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'783908' 1 1 1 1 1 2 1 2 2 2 -3 -3 72 -3 -2 -3 -3 -4 -4 -4 92 5 5 5 1 1 -3 1
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'-2639' 1 -2 3 3 -4 5 -6 7 -5 -8 9 11 -12 13 -14 1 -14 7
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'1421572' -15 -17 20 33 37 41 40 45 48 50 58 70 -15 64 72 80 82 88 92 94 88 80 49
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'-155' 1 -2 -5 2 -4 5 -6 7 -8 -8 9 5 -10 -12 13 -14
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'1527' 1 6 1 1 1 1 1 2 2 2 2 -3 -3 72 -3 -3 -4 -4 -5 92 11 5 5 5 1 -3 2
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'1724' 1 -2 3 -4 -2 9 -6 7 -8 9 -10 12 -12 14 9 -14 12
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'7919' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -18 -1 0 1 2 3 4 5 6 7 8 9 10 0 11 12 13 14 15 16 17 18 19 20 21 0 7 0
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'3403' 1 -2 -5 -4 5 -6 7 -8 9 5 -10 11 -12 13 -14 10 13 13 5
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'498030' -12 -12 -15 -17 20 33 36 40 45 48 49 50 58 70 64 9 72 80 82 88 9 92 94 72 40 49
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'-1218' 1 -2 -5 2 -4 5 -6 7 -10 -8 9 5 48 11 -12 13 -14 -6
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'3194' 2 3 4 5 12 6 16 8 10 11 12 2 5
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'6880' 6 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -8 20 20
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'8665' 1 1 1 1 1 2 2 2 2 2 -3 72 -3 -3 -3 -4 -4 -4 92 5 5 5 5 1 1 -3 -3
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'2981' 2 3 4 5 12 6 7 8 10 11 12 -16 5 12
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'-12092' 6 7 8 9 -18 -13 19 -15 -16 -17 19 19 20 -15 -15 7 -15
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'-475' 6 15 7 8 -9 4 11 7
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'1425127' -15 -17 20 33 37 40 45 48 49 50 58 70 -15 64 72 80 82 88 92 94 88 50 20
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'7055' 1 -2 3 -4 -2 9 -6 7 -5 -8 -10 -12 88 9 -10 11 -12 14 -14 1 9
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'836749' -12 -15 -17 20 33 37 49 40 45 48 50 58 70 64 72 80 82 88 92 94 50 88 58 33
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'-6211' 6 7 8 10 -13 -14 -15 -16 -17 -17 49 19 -14
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'6164' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -9 0 2 16 0 2
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'11004' 0 0 0 -5 0 37 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -11 0 0 0 -12 0 0 1 2 3 4 -11 5 7 9 0 9 10 11 12 13 14 15 16 17 18 19 20 21 2 16
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'6981' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 49 73 11 19 49 11
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'646' 1 -2 3 5 -6 7 -8 -6 9 -10 -13 11 -12 20 -14 -2 -6 5
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'1519890' -12 -15 -17 20 33 49 40 44 49 48 49 50 58 64 82 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'6157' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 -9 0 2 16 0 0
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'-1347' 6 7 8 9 10 11 -13 -14 -15 -16 18 19 20 19 18
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'1336142' -12 -15 -17 20 33 49 40 44 49 48 49 50 58 82 64 82 72 80 82 88 92 94 50
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'-430' 1 -2 3 5 -6 7 -8 9 -10 -13 82 11 20 -2 -6 5
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'-2638' 1 -2 3 3 -4 5 -6 7 -5 -8 9 11 -12 13 -14 1 -14 7 1
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'-1692' 1 -2 3 -4 5 -6 7 -5 -8 -3 -10 11 -12 13 4 -14 -12
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'14114' 0 0 0 0 0 0 0 0 0 0 0 0 18 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 20 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'784066' 1 6 1 1 1 1 2 2 2 2 2 -3 -3 72 -3 -3 -3 -4 -4 -4 92 11 5 92 5 1 -3 71
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'-1494' 6 7 8 9 10 11 -13 -14 -15 -16 -13 -17 -17 49 19
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'-451' 2 2 2 2 2 3 3 3 -9 3 3 4 4 4 4 5 5 5 4 5 3
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'9512' 94 6 1 -4 8 21 8 -9 -3 10 -9 1
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'-2818' 0 -6 14 -1 -11 -4 -4 -4 -4 -12 -4 -7 12 13 14 15 17 18 19 20 -20 -19 13 -18 -17 -16 -15 -13 -4
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'18980' 70 0 0 0 0 0 0 0 0 0 0 0 33 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 73 10 11 12 13 15 16 17 18 19 20 21 0 7 0 0
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'-4714' 0 -6 14 -1 -11 -4 -4 -4 -4 -12 -4 11 12 13 14 15 17 18 19 20 -20 -19 13 -18 -17 -16 -15 -14 -13 -4 14
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'-664' 3 6 -10 5 1 8 3 8 -9 -3
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'-353' 7 8 9 10 3 48 -13 -14 -15 -16 -17 -17 49 -16 19
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'1554' 1 6 1 1 1 1 1 2 2 2 2 -3 -3 72 -3 -3 -4 -4 -5 92 11 5 5 5 -5 1 -3 2
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'7243' 6 7 8 6 10 11 12 -13 -14 -15 -16 -17 -17 18 19 -16 20 -16
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'2693' 6 7 8 9 10 12 12 -13 -14 87 -15 -16 -17 -17 18 19 -16 20 7
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'-838' 1 -2 -3 3 3 -4 5 -6 7 33 -5 -8 9 11 -12 13 -14 1 -14 -6
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'141' 1 -2 3 -4 -2 5 -6 7 -5 -8 9 -10 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'284' 1 1 1 1 2 48 2 2 1 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'1422' 3 6 1 8 0 -9 -3 11 11
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'-3568' 7 8 9 10 11 -13 -14 -15 -16 -17 -17 18 19 -11 20 20 -13
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'-1347' 6 7 8 9 10 12 -13 -14 -15 -16 -17 -17 18 19 20 12
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'7764' 1 1 1 1 -9 1 2 2 2 2 2 5 -3 -3 -3 -3 -3 -4 -4 -4 -4 92 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'848180' -12 -15 -17 20 33 37 40 45 48 49 50 58 70 64 72 81 82 88 92 94 50 -17 48
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'-835' 6 7 8 9 10 12 -13 -14 -15 -16 -17 -17 18 19 20 12 8
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'-275' 1 -2 -5 3 -4 -2 5 -5 -8 9 -12 14 -14 1
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'65480' 3 -16 0 6 40 19 7 -9 10 4 11 4 19
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'1168' 3 6 1 8 0 8 -9 -2 10 1
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'4' 2
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'25' 5
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'1' 1
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'-113' -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'143' 1 -2 3 -4 5
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'27000000004999999998000000000' 1000000000 -1000000000 2000000000 -2000000000 3000000000 -3000000000
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'1' 0 0 1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'20' 0 -5 0 -5 0
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'1000001000002' 1000000 2 1000000
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'56' 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'-237' 3 6 1 7 0 8 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'169' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'353' 2 2 3 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'151' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'5227' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'5825' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 10 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'-719' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'5113' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14 18
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'5227' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'-2523' 6 7 8 9 10 11 19 12 -13 -14 -15 -16 -17 19 19 20 -14 10
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'160' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'182' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 10 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'-107' 1 -2 3 -4 5 -6 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'1196' 1 -2 3 -4 5 -6 7 -8 9 -10 11 -12 14 8 -14
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'-236' 3 6 1 7 0 8 -9 -3 -8 11 4
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'174' 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'1421' 3 6 1 7 0 8 -3 -8 11 4
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'1852' 2 3 4 5 6 7 9 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'-108' 0 -2 3 -4 5 -6 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'-599' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 -16
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'514' 1 7 0 8 -3 -8 11 4 7 -3
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'-2379' 6 7 8 9 10 11 19 12 -13 -14 -15 -16 -17 19 19 20 -14 10 12
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'413' 2 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'159' 1 1 1 1 1 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'864' 0 -2 -4 5 -6 -6 7 -8 9 -10 -12 13 -14
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'852723' -12 -15 -17 20 33 37 40 45 48 50 58 70 64 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'-760' 6 7 8 9 11 12 -13 -14 -15 -16 -17 18 19 20 -14 19
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'-5127' 6 7 8 9 -16 10 11 12 -13 -14 -15 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'405' 2 2 3 2 2 3 3 3 3 3 4 4 0 4 4 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'410' 1 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'1909' 6 1 7 0 8 1 -3 -8 11 4 3 1
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'5088' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'11401' 6 -16 7 8 9 -16 10 11 12 -13 -14 -15 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'1432' 2 3 4 5 6 88 7 8 9 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'-697' -1 -2 -3 -4 -5 -6 -7 -8 -9 -11 -11
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'1883' 3 6 1 0 8 -9 5 -8 11 4
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'169' -3 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3 -3
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'6106' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 17
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'5792' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 12 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'-2848' 6 9 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14 18 -14
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'162' 1 1 1 1 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'1089' 6 7 8 9 10 11 19 12 -13 -14 -16 -17 19 19 20 -14 10 11
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'5088' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'-547' 1 -2 3 -4 5 -6 7 -8 12 9 -10 11 -12 -13 14 8 -14
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'11492' 6 9 -16 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14 18 -14
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'171135' -12 -15 -8 20 33 37 40 45 48 50 58 70 64 72 80 82 -5 92 94
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'1164' 1 1 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'159' -3 -5 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'1325' 40 3 6 1 0 8 -9 5 -8 11 4 8
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'154' 1 1 1 1 1 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'-5546' 6 9 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14 18 -16 -14 -14
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'-133' 1 -2 3 -4 5 -6 -6 -19 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'59' 1 20 3 -4 5 -6 -6 7 -8 9 -10 11 -12 13 -14 -12
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'86' 1 20 3 -4 5 -6 -6 7 -8 9 -10 11 -12 13 -14 -12 3
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'-238' 3 6 1 7 0 7 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'3479' 40 3 1 0 8 -9 5 -8 11 4 8
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'515' 1 7 0 8 -3 -8 11 4 7 -3 1
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'-238' 3 6 1 7 -1 8 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'115231' 1 20 5 3 -4 5 -6 -6 49 7 -8 9 -10 11 -12 13 -14 -12 3 5
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'-267' 4 3 6 1 0 8 -9 5 -8 11 4
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'170' 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'-237' 3 6 2 7 0 7 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'1210' 1 -2 3 -4 5 -6 7 -8 9 -10 11 37 13 -14
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'146' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'-5120' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'-858' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -16
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'6380' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'356' 2 2 3 2 2 3 3 3 3 4 4 0 4 4 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'2765' 6 7 8 9 -16 10 11 12 -13 -14 -15 -16 -16 -17 18 19 20
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'1739' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 18 19 20 19
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'3923' 6 7 8 9 -16 10 10 12 -13 -14 -15 -9 7 -17 18 50 19 20 19
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'5154' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'-4' 1 1 6 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 6 -4 -4 -4 -4 5 5 5 5 5 2 1
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'5158' 72 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'1421' 3 6 1 7 0 8 -3 -8 11 4 0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'29' 0 -2 3 -4 5 -6 -6 7 -8 -8 9 -6 -10 11 -12 -14
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'984729' -12 -15 -17 20 33 37 40 45 48 48 50 58 70 64 72 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'1431' 3 6 1 7 0 8 -3 -8 11 4 10 0
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'445' 1 2 2 5 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'196' 1 1 33 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'511' 1 7 0 8 -3 -8 11 4 7 -3 -3
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'-416' 1 7 0 8 -8 11 4 -3 0
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'7108' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'171' 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'1441' 3 6 1 7 0 8 -3 -8 11 6
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'683105' 2 4 5 6 88 8 8 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'102' 1 13 1 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'2772' 6 7 8 9 -16 10 11 12 -13 -14 -15 -16 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'-698' -1 -2 -3 -4 -5 -6 -7 -8 -9 -11 -11 -1
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'1148' 1 -2 -4 5 -6 -6 -19 -8 9 -10 11 -12 13
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'-2487' 6 7 8 9 10 11 19 12 -13 -14 -15 -16 -17 19 19 20 -14 10 6
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'1443' 2 3 4 5 6 88 7 8 9 10 11 12 13 14 11
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'1397' 3 6 1 7 0 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'245' 1 1 1 1 1 2 2 2 2 2 -3 -3 10 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'-535' 1 -2 3 -4 5 -6 7 -8 -10 11 -12 -13 14 8 -14 1
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'294' 4 -9 3 6 1 0 8 -10 5 -8 4
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'5890' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'173' 6 1 7 0 8 2 1 -3 -8 11 4 3 1
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'3924' 6 7 8 9 -16 10 10 12 -13 -14 -15 -8 7 -17 18 50 19 20 19
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'5162' 72 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3 2
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'1673' 2 3 3 5 6 7 8 9 10 11 12 13 14
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'852591' -12 -15 -17 20 33 37 40 45 48 48 58 70 64 72 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'173' 1 1 1 1 1 2 2 16 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'-22' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'1901' 2 3 4 5 6 7 9 10 11 12 13 14 7
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'-236' 3 6 1 7 0 8 -9 -3 -8 11 3 1
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'-448' 1 -2 -7 -4 5 -6 7 9 -10 11 37 13 -14
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'1224' 1 -2 3 -4 5 -6 7 -8 9 -10 11 37 13
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'5108' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 6 10 11 12 13 14 15 15 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'1107' 1 3 -4 5 -6 7 -8 12 9 -10 11 -12 -13 14 8 -14
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'5869' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 9 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 21 0
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'114719' 1 20 5 3 -4 5 -6 -6 49 7 -8 9 -10 11 -12 13 -14 -12 3 5 -8
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'-1414' 7 8 9 11 12 -13 8 -15 -16 -17 18 19 20 -14 19
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'1515669' -12 -15 -17 20 33 37 40 45 48 48 50 58 70 64 72 70 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'373524' 3 6 1 7 0 8 -9 -3 72 11 3 1
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'1249597' -12 -15 48 -17 20 33 37 40 45 48 48 50 58 70 64 72 70 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'174' 1 1 1 1 1 2 2 16 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3 1
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'-2' 1 1 6 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 6 -4 -4 -4 -4 5 5 5 5 5 2 1 2
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'690849' 2 4 5 6 88 8 8 10 11 12 13 14 88
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'-5317' 6 7 8 9 -16 10 11 12 -13 -14 -16 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'170' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'1411' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -17 -19 -18 -17 -16 -15 -14 -16
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'-3911' 6 7 8 9 10 11 12 -14 -15 -16 -17 18 19 20 -14 18 -14 -13
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'429' 1 2 2 5 2 2 3 3 3 3 3 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'2639' 0 -6 14 -1 -11 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 -16 -4
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'378708' 3 6 1 7 0 8 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'-4391' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 18 19 20 9
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'174' 1 1 1 1 1 2 2 16 2 -3 -3 -3 -3 0 -4 -4 -4 -4 5 5 5 5 5 -3 1
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'101' 1 1 21 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'1404' 3 6 1 7 0 -9 -3 -8 11 3 7
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'-457' 1 -2 3 -4 5 -6 7 -8 -10 11 -12 -13 14 8 1 -8
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'-727' 1 -2 -4 5 -6 -6 -19 -8 -10 11 -12 13
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'422' 2 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5 3
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'664' 3 1 7 0 8 -4 -8 11 4
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'1886' -7 2 4 5 6 88 8 8 10 11 12 13 14 88
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'-823' 6 7 8 9 10 11 12 -13 -14 -16 -17 18 19 20 9
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'3318' 6 7 8 9 10 11 19 12 -13 -14 -15 20 -16 -17 19 19 20 -14 10 6 -17
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'1145' 1 1 -18 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'201' 1 1 33 1 1 1 3 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'-243' 3 6 1 7 0 8 -9 -3 -8 11 -7 4
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'5230' 6 7 8 9 10 -16 11 12 -14 -15 -16 -17 18 19 20 -14 18 -14 -13 -13
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'-1337' 6 7 8 9 12 -13 -14 -15 -16 -17 18 19 20 -14 19
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'288' 2 2 3 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'5234' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 11 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'167' 1 1 33 1 1 1 3 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 -20 5
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'1611' 2 3 4 5 6 88 7 8 9 10 11 12 13 58 14 11
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'1865' 49 -2 3 -4 5 -6 7 -8 -10 11 -12 -13 14 8 -14 1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'2062' 3 6 1 7 8 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'8168' 6 7 8 9 10 11 19 12 -13 -14 -15 20 -16 -17 19 19 20 10 6 -17
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'7545' 1 -2 3 80 5 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'-729' -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -11 -11
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'683574' 2 4 5 6 88 8 8 10 11 12 18 13 14 88 12 13
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'373615' 3 6 1 7 0 8 -9 -3 72 11 94 1
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'4649' 3 6 7 8 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'266' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'298' 4 -9 3 6 1 0 8 -10 5 -8 4 4
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'826' 1 3 -4 5 -6 7 -8 12 8 -10 11 -12 -13 14 8 -14 -4
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'5419' 3 6 1 7 0 8 -9 9 -3 72 6 11 3 1 72
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'487' 1 1 1 18 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'6285' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 10 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 40 20 21
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'7754' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'15940' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'293' 3 2 3 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'-350' 1 1 1 18 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 -9 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'-276' 3 6 1 7 0 -9 -3 40 -8 11 3 7
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'4015' 0 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 -16
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'148' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 2 2
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'126' 1 1 21 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'373594' 3 6 1 7 0 8 -9 -3 72 11 70 3 1
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'-2958' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 15 -19 -18 -17 -16 -15 -13
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'989064' -12 -15 -17 20 33 37 40 45 48 48 58 70 64 72 -1 80 82 88 92 94 64 72
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'967719' -12 -15 20 33 37 40 45 48 50 58 70 64 72 80 82 33 92 94
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'6282' 3 6 1 70 0 8 -3 -8 11 4 10 0
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'1405' 3 6 1 7 0 8 -3 -8 11
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'567' 1 1 1 1 2 2 16 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3 1
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'1452' 3 6 1 7 0 -9 -3 40 11 3 7
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'673' 3 1 7 0 8 -4 -8 11 4 -3
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'331' 2 2 2 2 2 3 3 3 3 3 4 4 4 4 4 5 3 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'1389' 40 3 6 1 0 8 -9 5 -8 11 4 8 8
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'7554' 1 -2 3 80 5 -6 7 -8 9 -10 9 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'167' 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'493' 1 1 1 1 8 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'955738' -12 -15 -17 20 33 37 45 48 49 58 70 64 72 80 82 88 92 94 64 64
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'1165' 1 -2 3 -4 5 -6 7 -8 9 -10 4 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'292' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 5 -3
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'-320' 3 6 2 7 0 7 -9 -3 -8 -6 3 2
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'-3243' 6 7 8 9 10 11 12 -13 -14 -15 -16 18 -17 18 19 20 -14 18
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'13317' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -7 0 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 6 10 11 12 13 14 15 15 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'240' 3 6 1 0 8 13 -9 5 -8 11 4
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'-872' 40 3 6 1 -13 8 -9 5 -8 11 4 8
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'75' 1 13 1 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5 -3 -3
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'749' 3 6 1 7 8 -9 -3 72 3 1 72
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'163' 1 7 0 8 1 -8 11 4 -3 0
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'10375' 6 7 -18 -15 9 -16 10 11 12 -13 -14 -15 -16 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'903' 0 -2 3 -4 5 -6 7 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'-349' 1 1 1 18 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 6 5 5 -9 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'958504' -12 -15 -17 20 33 37 40 48 50 58 70 64 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'813' 3 6 1 7 8 -3 -8 11 4 10 0
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'309' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 5 15
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'13353' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -7 0 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 6 10 11 12 13 14 15 15 17 18 19 20 21 0 6
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'-1023' 6 7 -15 8 9 10 -16 11 12 -14 -15 -16 -17 18 19 20 -14 18 -14 -13 -13
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'423' 2 2 3 2 2 3 3 3 3 4 4 0 4 4 3 4 5 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'4211' 0 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 -16 14
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'-4892' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 18 19 20 6 12
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'2818' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 -4 18 19 20
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'1222' 1 -2 3 -4 5 -6 7 -8 9 -10 11 37 13 -2
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'730' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'746' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14 -4
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'411' 3 6 1 7 0 8 -3 -8 6 11
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'8047' 88 4 3 6 1 0 8 -9 5 -8 11 4
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'6875' 3 6 1 7 0 8 -9 9 -3 82 11 4
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'5380' 0 0 0 16 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'5350' 72 1 1 1 1 1 2 2 2 14 2 -3 -3 -4 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'-1023' 1 -2 -4 5 -6 -6 -19 -8 -11 11 -13 13 -6
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'-31' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 5 5 4
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'168' 1 1 33 1 1 1 3 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 -20 5 1
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'682972' 2 4 5 6 88 8 2 9 10 11 12 13 14 88
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'200' 3 6 1 0 8 13 -9 5 -8 -9 4
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'420' 3 6 1 7 -3 -8 6 11 7
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'417' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 15 -19 -18 -17 -16 -15 -13 15
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'-982' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14 -4 -12
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'-4043' 6 7 8 9 10 11 -14 -15 -16 -17 18 19 20 -14 18 -14 -13
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'-647' 8 -2 -4 5 -6 -6 -19 9 -10 11 -12 13
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'5234' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 11 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'436' 1 1 1 1 1 2 2 2 2 -17 -3 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'2053' 3 6 1 7 8 -9 -3 72 11 1 72
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'-225' 3 6 1 7 0 8 -9 -3 -8 11 4 11
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'167' 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 4 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'352' 2 2 2 2 4 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'682953' 2 4 5 6 88 8 2 9 10 11 7 12 13 14 88
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'561' 1 -2 3 7 5 -6 -8 9 -2 -10 11 37 13 9
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'1658' 2 3 3 5 6 7 8 9 10 11 11 12 13 14
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'189' 3 6 1 7 0 -9 -3 -8 2 11 3
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'-969' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14 -4 -12 13
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'1515925' 20 -15 -17 20 33 37 40 45 48 48 50 58 70 64 72 70 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'4488' 6 7 8 9 10 11 19 12 -13 -14 -15 -16 -17 19 19 20 -14 10 12 8 19
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'139' 1 1 1 1 1 2 2 1 2 2 -3 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 5 5 4
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'480' 1 1 1 18 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 -1 5 5 -3
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'-3580' 6 7 8 9 10 11 12 -14 -15 -16 -17 18 19 20 -14 18 -14 -13 18 7
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'1458' 3 6 1 7 0 -9 -3 40 11 3 7 6
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'1240931' -12 -15 48 -17 20 33 37 40 45 48 48 50 58 70 64 72 70 80 82 88 92 10 64 70
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'426' 3 6 7 7 -3 -8 6 11 7
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'-5446' 6 9 7 8 9 10 11 12 -13 -14 -15 -16 -17 18 19 20 -14 18 -16 -14 -14 10
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'2578' 1 -2 -7 5 -6 7 9 -10 11 37 13 -14
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'5101' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -7 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 6 10 11 12 13 14 15 15 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'1165' 1 1 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'9179' 2 4 14 5 6 88 8 2 9 10 11 7 12 13 14 88
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'-5318' 6 7 8 9 -16 10 11 12 -13 -14 -17 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'-1643' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 13 -20 -19 -18 -17 -16 -15 -14 -16
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'-720' -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -11 -11 -3
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'360' 2 2 2 2 4 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'-51' 3 1 7 -3 -8 45 6 11 7
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'5966' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 14 10 11 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'11007' 3 6 1 7 8 8 -9 -4 -3 72 3 1 72
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'478' 1 1 1 18 1 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 4 5 -3
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'-29' 1 1 1 1 1 2 2 -10 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'270' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'-34' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 5 5 4 -3
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'835' -1 3 -4 5 -6 7 -8 12 8 -10 11 -12 -13 14 8 -14 -4 8 -1
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'-4715' 6 7 8 9 -16 10 11 12 -13 -14 -15 -9 -17 18 19 20 6 45 12
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'197' 1 1 1 1 1 2 2 16 2 -3 21 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'-7754' 6 8 9 10 11 19 12 -13 -14 -15 20 -16 -17 19 19 20 -14 10 6 11 -17
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'9000' 1 1 1 1 1 2 2 16 2 94 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'155' -20 6 1 7 0 8 -9 -3 -8 11 4
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'-4' 1 1 1 1 1 2 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 -4
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'379198' 3 6 1 7 8 -14 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'375581' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 21 0 0 0 0 1 2 3 4 5 6 7 8 6 10 11 12 13 72 14 15 15 18 19 20 21
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'-1234' 1 13 45 1 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -11 -4 -4 -4 -4 5 5 5 5 5 5 -3 -3
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'-565' 6 7 8 -16 10 11 12 -13 -14 -15 -16 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'779' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14 7
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'867990' -12 -15 -17 20 33 37 40 48 50 58 50 70 64 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'185' 1 1 33 1 1 1 3 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'1741' 3 6 2 7 7 -9 -3 -8 11 3
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'-21' 1 1 1 1 1 2 2 2 2 2 -3 -4 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 5 2 5 5
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'-1572' 8 -2 -4 5 -6 9 -10 11 -12 13
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'166' -3 -5 1 -4 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 5 5 -3 -3 -4 -3
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'229' 1 1 1 1 1 2 2 2 2 2 2 -3 -3 -3 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 5 15
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'1389' 40 3 6 1 0 8 -9 5 -8 11 4 8 -8
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'-3390' 6 7 8 9 10 11 12 -14 -15 -16 -17 18 19 -19 -14 18 -13
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'-2900' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 15 -19 -18 -17 -16 -13 15
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'-2744' 6 7 8 9 10 -13 11 19 -13 -14 -15 -16 -17 19 19 20 -14 10 6
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'5163' 72 1 1 1 1 1 2 2 2 2 2 -3 -3 -4 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3 2 1
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'5830' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 14 0 0 0 0 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'191' 1 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 5
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'1931' -8 2 4 5 6 88 8 8 10 11 12 13 14 88 5 5
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'-110' 1 -2 17 3 -4 5 -6 7 -8 9 -10 4 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'5490' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'373784' 3 6 1 7 0 8 -9 -3 72 11 3 94 1 72 94
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'-5485' 6 7 8 9 -16 10 11 12 -13 -14 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'1429' 3 6 1 7 0 8 -3 -8 11 4 0 8
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'-2141' 0 18 -2 3 -4 5 -6 -6 7 -8 -8 9 -6 -10 11 -12 -14 18
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'1927' 3 1 7 0 8 -3 -8 6 11
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'5952' 0 0 0 0 0 0 -12 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'427' 2 6 3 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5 3
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'1269' 0 -2 3 -4 5 -6 7 -6 7 -8 -10 11 -12 13 -14 -14 7
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'683035' 2 4 5 6 88 12 8 8 10 11 12 13 14 88
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'517' 3 6 2 7 7 -9 -3 -8 -2 11 3
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'427' 4 2 2 3 2 2 3 3 3 3 3 4 4 4 4 5 5 5 5 4 5
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'494' 1 1 1 1 8 1 2 2 2 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 6 5 5 2
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'8063' 88 4 3 6 1 0 8 -9 5 -8 11 4 4
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'85189' 6 7 8 9 -16 10 11 12 -14 -15 -9 -17 18 19 20 6 45 12 6 -17
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'1442' 3 7 1 7 0 8 -3 -8 11 6
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'179' 1 1 1 1 1 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'5106' 6 7 8 9 10 11 12 -20 -14 -15 -16 -17 18 19 20 -14 18
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'-2392' 6 7 8 9 10 11 19 12 -13 -14 -15 -16 -17 19 19 20 -14 10 12 -13
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'2454' -3 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 48 5 5 -3 -3 2
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'-3508' 6 8 9 10 11 12 -14 -15 -16 -17 18 19 20 -14 18 -14 -13 -14 -14
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'378713' 3 11 1 7 0 8 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'674' 1 1 1 1 8 2 2 2 2 -3 -3 -4 -3 -3 -4 -4 -4 -4 -4 5 5 5 5 5 -3
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'190' 1 1 1 1 1 2 2 16 2 -3 -3 -3 -3 0 -4 -4 -4 -4 5 5 5 6 5 -3 1 5
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'681941' 1 1 1 1 8 1 2 2 88 2 2 -3 -3 -3 -3 -3 -4 -4 -4 -4 -4 5 5 6 1 5 5 2
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'234' 1 1 1 1 1 2 2 2 2 2 2 -3 -3 -3 -4 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 5 15 5
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'-1405' 6 7 8 9 10 11 12 -14 -15 -16 18 19 20 -14 18
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'2019' 3 6 7 0 8 -9 -3 72 11 3 1 72
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'289' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 3 5
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'690855' 2 4 5 6 88 8 8 10 11 12 13 14 88 6
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'5890' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'683129' 2 4 5 6 88 12 8 8 10 11 18 13 14 88 88
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'328' 2 2 3 2 2 3 3 3 3 3 4 4 0 4 4 4 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'896' -8 1 3 -4 7 5 -6 7 -8 12 9 -10 11 -12 -13 14 8 -14
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'240' 1 1 1 2 1 1 2 -5 2 2 -3 -3 10 -3 -4 -4 -4 -4 -4 5 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'-1534' 7 8 9 11 12 -13 8 -15 -16 13 18 19 20 -14 19
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'1514436' -12 -15 -17 20 33 37 40 45 48 48 79 50 58 70 64 72 80 82 88 92 94 64
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'51288' 1 -2 -7 5 7 9 -10 11 37 13 -14
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'8643' 6 7 8 9 10 11 19 12 -11 -13 -14 -15 20 -16 -17 19 19 20 -14 10 6 -17
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'1940' 3 6 1 7 8 5 -3 -8 11 4 10 0
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'1184' 1 17 3 -4 5 -6 7 -8 9 -10 4 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'9187' 2 4 14 5 6 88 8 2 9 10 11 7 12 13 14 88 2
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'4648' -7 2 4 5 -16 6 88 8 8 10 11 12 13 14 88
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'-1044' 6 7 8 9 10 11 12 -14 -15 -16 18 19 20 -14 18 19
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'5950' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 9 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 21 0 9
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'3933' 6 7 8 9 -16 10 10 12 -13 -14 -15 -9 7 -17 18 50 19 20 19 10
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'282' 2 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 4
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'3334' 6 7 -1 8 9 -16 10 11 12 -13 -14 -16 -10 18 19 20
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'8157' 72 1 1 1 1 2 2 2 14 2 -3 -3 -4 -4 -3 10 -4 -4 -4 -4 5 5 5 5 -3 -3
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'1413' 3 6 1 7 0 8 -3 -8 11 4 0 -8
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'563' 2 2 2 2 2 3 3 3 3 -17 4 4 4 4 4 5 5 5 5
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'-231' 3 6 1 7 0 8 -9 -3 -8 11 3 6
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'779' 3 6 1 0 8 -9 -8 11 4 11
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'2637' 0 -6 14 -1 -11 -4 -4 -4 11 12 13 14 15 16 18 18 19 20 -20 -19 -18 -17 -16 -15 -14 -16
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'-954' -1 -2 -3 -4 -5 -6 -8 -9 -10 -11 -11
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'1099964' -12 -15 -17 33 37 40 48 50 58 70 14 72 80 82 88 92 94
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'5881' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 10 3 4 5 6 7 8 9 10 11 12 13 70 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'6251' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 19
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'371' 2 2 3 2 2 3 3 3 3 3 4 4 4 4 4 5 5 5 5 5 4 4 2
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'1887' 4 3 1 0 8 -9 5 -8 11 4
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'6' 1 -2 3 -4 2 5 -6 7 -8 9 -10 11 -12 14 8 -14
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'232' -4 -3 1 1 1 1 2 2 2 2 2 -3 -3 -3 -3 -4 -4 -4 -4 5 5 5 48 5 5 -3 -3 2
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'208' 1 7 64 8 -3 -8 11 4 -3 -3
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'5994' 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 10 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'-1930' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 -20 -19 -18 -17 -16 -15 -14 -13 -16 -11
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'364' 2 2 3 2 2 3 3 3 3 4 4 0 4 4 3 4 4 5 5 5 5 4 2
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'332' 1 1 1 1 1 2 2 2 2 2 2 -3 -3 -3 -4 -3 -4 -4 -4 -4 5 5 5 5 5 2 -3 2 5 15 5
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'4532' 0 -6 14 -1 -11 -4 -4 -4 -4 11 12 13 14 15 16 17 18 19 20 79 13 -20 -19 -18 -17 -16 -15 -14 -16
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'890' 0 -2 3 -4 5 -6 6 -6 7 -8 9 -10 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'1404' 2 3 1 7 0 8 -4 -8 11
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'-1007' 0 -2 -4 5 -6 -6 7 -8 -10 13 -14
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'5830' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 14 0 0 0 0 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 0 0
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'4955' 1 1 21 70 1 1 1 2 2 2 10 2 -3 -3 -3 -3 -3 -4 -2 -4 -4 -4 5 5 5 5 5 5
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'211' 1 1 1 1 1 2 2 16 2 -3 21 -3 -3 -4 -3 -4 -4 -4 5 5 5 -5 5 5 -3
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'1420' 2 3 1 7 0 8 -4 -8 11 -4
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'15907' 0 -6 14 -1 -11 -4 -4 -4 -4 -4 11 12 13 14 15 19 16 17 18 19 20 -20 15 -19 -18 -17 -16 -13 15
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'11008' 3 6 1 7 8 8 -9 -4 -3 72 3 1 72 1
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'1476' 1 17 3 -4 5 -6 7 -8 10 -11 4 11 -12 13 -14
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'3553' 1 1 1 1 1 2 2 16 2 -3 21 -3 58 -3 -4 -3 -4 -4 -4 5 5 5 -5 5 5 -3
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'1171' 3 1 7 8 -3 -8 11 4 10 0
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'-26' 1 1 1 1 1 2 2 2 2 2 -3 -4 -3 -3 -3 -4 -4 -4 -4 -4 -4 5 2 5 5
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'1322806' -12 -15 -17 20 33 37 40 45 48 48 79 50 58 70 64 21 72 80 82 88 92 94 64 -17
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'-911' 6 7 8 9 10 11 12 -13 -14 -15 -16 -17 19 20 -14
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'5593' 0 0 0 0 0 0 -12 0 0 0 0 0 0 0 0 0 0 -9 0 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 19 10 11 12 13 14 15 16 17 18 19 20 21 0
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'14412' 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 94 0 0 0 0 0 0 0 0 0 0 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 19 17 18 19 20 21
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'984123' -12 -15 -17 20 33 37 40 45 48 -10 48 58 70 64 72 80 82 88 92 94 64 40
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'934415' -12 -15 -8 20 33 37 40 45 48 50 58 70 64 72 80 -5 92 94
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'346' 2 64 2 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 2
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'9705' 3 6 1 7 -9 -3 72 3 1 72
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'690325' 2 4 5 6 88 12 8 8 8 10 11 18 13 14 88 88 4
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'-1341' 6 7 8 9 10 11 12 -14 -15 -16 18 19 20 -14 18 8
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'2965' 40 3 6 1 0 -9 5 -8 11 4 8 -8
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 $'722' 1 -2 -4 5 -6 -6 -8 9 9 11 -12 13
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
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
