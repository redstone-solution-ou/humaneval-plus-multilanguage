source ./solution.sh

# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 got
  got=$(get_max_triples "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: get_max_triples %s: got %q, expected %q\n' "$c" "$n" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 5 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 6 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 10 36
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 100 53361
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 1 0
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 2 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 3 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 4 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 7 10
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 12 60
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 15 130
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 20 321
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 25 736
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 30 1260
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 29 1089
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 16 175
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 19 306
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 18 240
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 17 185
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 21 399
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 26 764
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 31 1450
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 11 39
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 22 490
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 8 11
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 27 900
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 24 616
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 32 1495
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 28 1053
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 33 1705
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 23 511
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 9 21
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 14 94
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 13 88
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 34 1936
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 35 1991
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 36 2244
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 49 6016
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 37 2520
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 73 20448
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 77 23425
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 50 6136
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 74 20724
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 75 21900
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 76 23125
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 38 2586
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 78 24700
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 48 5520
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 51 6664
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 52 7225
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 98 49136
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 79 26026
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 53 7361
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 72 19320
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 42 3640
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 41 3289
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 99 51216
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 80 26351
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 54 7956
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 40 3211
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 68 15961
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 39 2886
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 81 27729
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 67 15730
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 69 16951
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 43 4018
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 61 11800
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 70 17986
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 65 13881
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 71 18239
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 102 56100
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 101 53889
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 82 29160
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 47 5055
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 46 4950
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 66 14784
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 45 4515
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 57 9405
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 60 11020
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 58 10108
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 59 10279
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 103 58378
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 97 48640
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 56 8739
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 104 58939
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 96 46624
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 44 4109
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 105 61285
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 83 29511
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 95 44671
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 94 44206
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 64 13671
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 84 30996
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 85 32536
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 63 12810
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 86 32914
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 55 8586
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 87 34510
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 62 11990
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 200 431211
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 199 429066
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 201 439989
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 198 420420
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 202 448900
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 90 38280
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 91 40050
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 92 40485
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 203 451111
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 93 42315
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 197 411905
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 196 409825
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 195 401440
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 194 393184
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 204 460156
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 88 36163
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
echo OK
