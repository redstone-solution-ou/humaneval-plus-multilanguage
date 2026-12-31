source ./solution.sh

# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 actual
  actual=$(sum_to_n "$n")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: sum_to_n %s: got %q, expected %q\n' "$c" "$n" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 1 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 6 21
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 11 66
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 30 465
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 100 5050
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 2 3
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 3 6
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 4 10
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 7 28
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 15 120
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 20 210
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 25 325
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 50 1275
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 75 2850
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 1000 500500
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 14 105
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 5 15
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 16 136
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 26 351
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 92 4278
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 19 190
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 93 4371
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 94 4465
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 999 499500
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 51 1326
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 17 153
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 21 231
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 22 253
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 8 36
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 74 2775
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 52 1378
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 23 276
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 91 4186
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 76 2926
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 24 300
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 90 4095
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 18 171
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 13 91
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 27 378
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 998 498501
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 55 1540
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 65 2145
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 66 2211
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 73 2701
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 89 4005
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 56 1596
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 57 1653
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 997 497503
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 996 496506
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 77 3003
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 28 406
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 87 3828
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 88 3916
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 72 2628
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 54 1485
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 53 1431
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 86 3741
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 85 3655
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 78 3081
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 67 2278
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 29 435
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 58 1711
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 79 3160
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 995 495510
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 49 1225
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 71 2556
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 994 494515
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 59 1770
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 37 703
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 80 3240
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 48 1176
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 47 1128
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 38 741
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 64 2080
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 60 1830
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 992 492528
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 40 820
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 993 493521
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 81 3321
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 12 78
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 84 3570
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 39 780
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 9 45
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 63 2016
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 10 55
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 83 3486
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 62 1953
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 991 491536
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 61 1891
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 36 666
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 45 1035
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 35 630
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 68 2346
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 990 490545
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 1001 501501
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 69 2415
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 95 4560
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 34 595
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 70 2485
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 96 4656
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 1000000 500000500000
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 500000 125000250000
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 532178 141606977931
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 215 23220
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 217 23653
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 214 23005
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 216 23436
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 499998 124999250001
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 532179 141607510110
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 499995 124997750010
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 213 22791
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 499997 124998750003
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 499999 124999750000
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 43 946
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 212 22578
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 532177 141606445753
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 499996 124998250006
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 999999 499999500000
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 500001 125000750001
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 499994 124997250015
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 1000001 500001500001
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 532180 141608042290
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 999998 499998500001
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 44 990
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 532181 141608574471
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 500002 125001250003
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 42 903
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 1000002 500002500003
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 999997 499997500003
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 218 23871
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 532182 141609106653
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 1000003 500003500006
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 46 1081
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1000004 500004500010
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 41 861
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 211 22366
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 999996 499996500006
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 532176 141605913576
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 219 24090
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 220 24310
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 500003 125001750006
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 532183 141609638836
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 499993 124996750021
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 532184 141610171020
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 532175 141605381400
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 500004 125002250010
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 1002 502503
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 532174 141604849225
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 210 22155
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 209 21945
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 499992 124996250028
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 532173 141604317051
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 1003 503506
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 532185 141610703205
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 221 24531
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 82 3403
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 1000005 500005500015
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 1000006 500006500021
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 1004 504510
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 1005 505515
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
