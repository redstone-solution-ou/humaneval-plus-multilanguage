source ./solution.sh

# check CASE N [FACTOR...]
check() {
  local c=$1; shift
  local n=$1; shift
  local got want
  got=$(factorize "$n")
  printf -v want '%s\n' "$@"
  want=${want%$'\n'}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: factorize %s: got %s, expected %s\n' "$c" "$n" "${got@Q}" "${want@Q}"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 4 2 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 8 2 2 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 57 3 19
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 3249 3 3 19 19
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 185193 3 3 3 19 19 19
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 20577 3 19 19 19
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 18 2 3 3
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 10 2 5
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 15 3 5
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 28 2 2 7
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 1024 2 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 131 131
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 33 3 11
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 1000 2 2 2 5 5 5
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 100 2 2 5 5
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 123456789 3 3 3607 3803
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 987654321 3 3 17 17 379721
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 1025 5 5 41
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 11 11
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 1026 2 3 3 3 19
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 29 29
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 1027 13 79
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 14 2 7
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 34 2 17
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 13 13
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 99 3 3 11
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 132 2 2 3 11
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 123456790 2 5 37 333667
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 1023 3 11 31
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 123456788 2 2 7 13 17 71 281
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 32 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 31 31
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 1022 2 7 73
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 987654320 2 2 2 2 5 37 333667
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 123456791 123456791
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 1028 2 2 257
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 123456787 31 31 128467
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 123456792 2 2 2 3 59 87187
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 27 3 3 3
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 39 3 13
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 12 2 2 3
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 30 2 3 5
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 2147483647 2147483647
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 1207943 11 11 67 149
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 112234369 13 8633413
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 999983 999983
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 1003001001 3 31 10784957
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 43121192843 26731 1613153
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 1073741789 1073741789
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 9999999967 9999999967
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 1003001000 2 2 2 5 5 5 1003001
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 112234370 2 5 11223437
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 56 2 2 2 7
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 9999999966 2 3 11 457 331543
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 2147483646 2 3 3 7 11 31 151 331
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 1003000999 7 11 13 41 24439
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 1207942 2 41 14731
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 999984 2 2 2 2 3 83 251
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 79 79
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 80 2 2 2 2 5
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 1003001002 2 181 631 4391
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 78 2 3 13
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 77 7 11
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 112234368 2 2 2 2 2 2 2 3 19 15383
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 9999999965 5 29 1327 51971
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 83 83
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 76 2 2 19
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 75 3 5 5
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 112234367 7 16033481
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 52 2 2 13
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 112234371 3 37411457
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 2147483645 5 19 22605091
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 53 53
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 9999999964 2 2 17 17 31 173 1613
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 112234372 2 2 28058593
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 1003001004 2 2 3 3 27861139
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 101 101
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 6 2 3
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 1003001005 5 200600201
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 1073741788 2 2 7 2341 16381
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 67 67
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 123456786 2 3 20576131
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 1003001003 17 59 101 9901
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 47 47
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 58 2 29
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 26 2 13
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 51 3 17
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 55 5 11
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 38 2 19
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 37 37
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 17 17
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 125 5 5 5
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 7919 7919
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 987654322 2 701 704461
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 43121192841 3 3 131 1237 29567
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 43121192844 2 2 3 3593432737
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 987654323 987654323
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 43121192842 2 7 13 5717 41443
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 123456785 5 24691357
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 112234366 2 56117183
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 999982 2 79 6329
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 112234365 3 3 5 23 108439
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 43121192845 5 8624238569
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 2147483644 2 2 233 1103 2089
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 1207944 2 2 2 3 3 19 883
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 1073741790 2 3 5 11 47 107 647
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 1073741791 29 97 381707
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 9999999969 3 3333333323
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 2147483643 3 715827881
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 1207945 5 241589
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 43121192840 2 2 2 5 11 98002711
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 1207946 2 31 19483
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 1003000998 2 3 167 1000999
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 43121192839 239 180423401
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 112234364 2 2 11 643 3967
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 9999999968 2 2 2 2 2 7 7 6377551
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 987654324 2 2 3 443 185789
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 1207947 3 13 47 659
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 999980 2 2 5 49999
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 999979 999979
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 999981 3 3 111109
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 43121192838 2 3 7186865473
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 987654319 987654319
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 999985 5 7 28571
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 2147483642 2 23 46684427
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 2147483641 2699 795659
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 46 2 23
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 43121192837 769 2383 23531
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 999987 3 257 1297
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 987654325 5 5 7 337 16747
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 1003000997 23 317 137567
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 987654326 2 131 3769673
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1207948 2 2 7 7 6163
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 999986 2 13 38461
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 987654327 3 11 31 163 5923
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 50 2 5 5
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 999978 2 3 7 29 821
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 999988 2 2 11 22727
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 999977 11 90907
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 999989 19 52631
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 9999999963 3 3 3 370370369
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 44 2 2 11
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 43 43
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 42 2 3 7
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
echo OK
