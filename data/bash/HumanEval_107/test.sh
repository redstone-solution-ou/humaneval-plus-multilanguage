source ./solution.sh

# check CASE N EVEN ODD
check() {
  local c=$1; shift
  local n=$1 expected="$2 $3" got
  got=$(even_odd_palindrome "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: even_odd_palindrome %s: got %q, expected %q\n' "$c" "$n" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 123 8 13
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 12 4 6
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 3 1 2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 63 6 8
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 25 5 6
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 19 4 6
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 9 4 5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 1 0 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 1000 48 60
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 500 28 30
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 777 38 48
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 10 4 5
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 15 4 6
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 27 5 6
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 35 5 7
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 50 6 7
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 89 8 9
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 201 8 20
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 51 6 7
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 11 4 6
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 26 5 6
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 778 38 48
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 88 8 9
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 202 9 20
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 28 5 6
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 200 8 20
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 31 5 6
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 30 5 6
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 999 48 60
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 32 5 6
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 36 5 7
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 87 7 9
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 779 38 48
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 998 48 59
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 203 9 20
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 86 7 9
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 33 5 7
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 14 4 6
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 29 5 6
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 34 5 7
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 24 5 6
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 204 9 20
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 13 4 6
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 23 5 6
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 780 38 48
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 85 7 9
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 781 38 48
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 206 9 20
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 16 4 6
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 499 28 30
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 84 7 9
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 207 9 20
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 17 4 6
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 205 9 20
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 997 48 59
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 199 8 20
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 498 28 30
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 37 5 7
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 776 38 47
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 775 38 47
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 22 5 6
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 52 6 7
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 83 7 9
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 774 38 47
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 782 38 48
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 78 7 9
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 21 4 6
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 208 9 20
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 773 38 47
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 98 8 9
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 209 9 20
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 497 28 30
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 772 38 47
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 996 48 59
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 18 4 6
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 8 4 4
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 53 6 7
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 7 3 4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 38 5 7
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 79 7 9
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 90 8 9
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 20 4 6
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 771 38 47
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 97 8 9
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 82 7 9
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 6 3 3
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 496 28 30
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 770 38 47
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 77 7 9
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 62 6 8
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 91 8 9
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 783 38 48
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 502 28 30
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 61 6 8
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 210 9 20
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 92 8 9
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 60 6 8
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 93 8 9
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 503 28 30
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 501 28 30
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 76 7 8
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 75 7 8
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 59 6 8
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 888 47 50
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 555 28 36
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 400 18 30
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 978 48 57
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 505 28 31
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 506 28 31
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 401 18 30
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 979 48 58
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 504 28 30
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 96 8 9
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 556 28 36
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 887 46 50
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 507 28 31
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 889 47 50
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 508 28 31
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 554 28 35
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 977 48 57
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 402 18 30
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 399 18 30
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 553 28 35
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 95 8 9
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 890 47 50
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 398 18 30
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 509 28 31
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 886 46 50
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 99 8 10
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 510 28 31
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 511 28 31
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 891 47 50
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 94 8 9
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 552 28 35
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 551 28 35
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 550 28 35
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 397 18 30
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 885 46 50
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 980 48 58
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 396 18 30
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 884 46 50
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 100 8 10
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 512 28 31
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 994 48 59
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 995 48 59
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 57 6 8
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 395 18 30
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 892 47 50
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 557 28 36
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 982 48 58
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 993 48 59
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 80 7 9
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 883 46 50
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 981 48 58
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 983 48 58
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 58 6 8
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 984 48 58
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 403 18 30
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 404 19 30
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 5 2 3
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 976 48 57
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 974 48 57
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 405 19 30
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 985 48 58
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 4 2 2
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 973 48 57
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 975 48 57
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 893 47 50
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 39 5 7
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 494 28 30
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 986 48 58
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 101 8 11
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
