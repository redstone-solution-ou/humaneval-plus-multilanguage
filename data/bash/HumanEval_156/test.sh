source ./solution.sh

# check CASE NUMBER EXPECTED
check() {
  local c=$1; shift
  local number=$1 expected=$2 actual status
  actual=$(int_to_mini_roman "$number")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: int_to_mini_roman %s: exit status %s, got %q, expected %q\n' \
      "$c" "$number" "$status" "$actual" "$expected"
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: int_to_mini_roman %s: got %q, expected %q\n' \
      "$c" "$number" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 19 $'xix'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 152 $'clii'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 251 $'ccli'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 426 $'cdxxvi'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 500 $'d'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 1 $'i'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 4 $'iv'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 43 $'xliii'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 90 $'xc'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 94 $'xciv'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 532 $'dxxxii'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 900 $'cm'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 994 $'cmxciv'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 1000 $'m'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 111 $'cxi'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 888 $'dccclxxxviii'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 2 $'ii'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 10 $'x'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 39 $'xxxix'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 100 $'c'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 399 $'cccxcix'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 871 $'dccclxxi'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 3 $'iii'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 5 $'v'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 37 $'xxxvii'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 870 $'dccclxx'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 38 $'xxxviii'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 889 $'dccclxxxix'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 400 $'cd'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 872 $'dccclxxii'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 110 $'cx'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 6 $'vi'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 8 $'viii'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 7 $'vii'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 101 $'ci'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 109 $'cix'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 40 $'xl'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 36 $'xxxvi'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 41 $'xli'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 35 $'xxxv'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 102 $'cii'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 34 $'xxxiv'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 112 $'cxii'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 113 $'cxiii'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 114 $'cxiv'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 9 $'ix'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 873 $'dccclxxiii'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 874 $'dccclxxiv'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 33 $'xxxiii'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 891 $'dcccxci'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 103 $'ciii'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 42 $'xlii'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 108 $'cviii'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 868 $'dccclxviii'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 11 $'xi'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 869 $'dccclxix'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 99 $'xcix'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 22 $'xxii'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 51 $'li'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 887 $'dccclxxxvii'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 52 $'lii'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 890 $'dcccxc'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 63 $'lxiii'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 12 $'xii'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 62 $'lxii'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 55 $'lv'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 54 $'liv'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 14 $'xiv'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 21 $'xxi'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 45 $'xlv'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 107 $'cvii'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 13 $'xiii'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 20 $'xx'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 398 $'cccxcviii'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 106 $'cvi'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 98 $'xcviii'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 53 $'liii'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 23 $'xxiii'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 115 $'cxv'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 105 $'cv'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 44 $'xliv'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 56 $'lvi'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 32 $'xxxii'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 104 $'civ'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 97 $'xcvii'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 57 $'lvii'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 892 $'dcccxcii'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 31 $'xxxi'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 397 $'cccxcvii'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 886 $'dccclxxxvi'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 875 $'dccclxxv'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 64 $'lxiv'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 30 $'xxx'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 26 $'xxvi'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 50 $'l'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 96 $'xcvi'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 91 $'xci'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 46 $'xlvi'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 867 $'dccclxvii'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 885 $'dccclxxxv'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 866 $'dccclxvi'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 18 $'xviii'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 89 $'lxxxix'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 88 $'lxxxviii'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 883 $'dccclxxxiii'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 15 $'xv'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 884 $'dccclxxxiv'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 29 $'xxix'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 276 $'cclxxvi'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 388 $'ccclxxxviii'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 877 $'dccclxxvii'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 935 $'cmxxxv'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 999 $'cmxcix'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 864 $'dccclxiv'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 923 $'cmxxiii'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 603 $'dciii'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 843 $'dcccxliii'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 936 $'cmxxxvi'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 934 $'cmxxxiv'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 865 $'dccclxv'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 878 $'dccclxxviii'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 937 $'cmxxxvii'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 389 $'ccclxxxix'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 933 $'cmxxxiii'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 876 $'dccclxxvi'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 95 $'xcv'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 932 $'cmxxxii'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 998 $'cmxcviii'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 924 $'cmxxiv'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 997 $'cmxcvii'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 938 $'cmxxxviii'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 386 $'ccclxxxvi'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 925 $'cmxxv'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 385 $'ccclxxxv'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 922 $'cmxxii'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 387 $'ccclxxxvii'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 602 $'dcii'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 842 $'dcccxlii'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 921 $'cmxxi'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 275 $'cclxxv'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 863 $'dccclxiii'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 840 $'dcccxl'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 277 $'cclxxvii'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 931 $'cmxxxi'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 930 $'cmxxx'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 844 $'dcccxliv'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 274 $'cclxxiv'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 927 $'cmxxvii'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 384 $'ccclxxxiv'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 928 $'cmxxviii'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 845 $'dcccxlv'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 841 $'dcccxli'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 27 $'xxvii'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 996 $'cmxcvi'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 926 $'cmxxvi'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 28 $'xxviii'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 604 $'dciv'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 279 $'cclxxix'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 601 $'dci'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 278 $'cclxxviii'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 273 $'cclxxiii'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 929 $'cmxxix'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 272 $'cclxxii'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 280 $'cclxxx'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 281 $'cclxxxi'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 600 $'dc'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 271 $'cclxxi'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 605 $'dcv'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 93 $'xciii'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 879 $'dccclxxix'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 24 $'xxiv'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 995 $'cmxcv'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 383 $'ccclxxxiii'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 25 $'xxv'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 839 $'dcccxxxix'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 382 $'ccclxxxii'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 606 $'dcvi'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 390 $'cccxc'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 599 $'dxcix'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 598 $'dxcviii'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 939 $'cmxxxix'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 48 $'xlviii'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 391 $'cccxci'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 78 $'lxxviii'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 392 $'cccxcii'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 992 $'cmxcii'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 79 $'lxxix'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 76 $'lxxvi'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 71 $'lxxi'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 862 $'dccclxii'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 77 $'lxxvii'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 861 $'dccclxi'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 75 $'lxxv'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 80 $'lxxx'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 993 $'cmxciii'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 70 $'lxx'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 72 $'lxxii'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 61 $'lxi'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 282 $'cclxxxii'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 81 $'lxxxi'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 69 $'lxix'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 73 $'lxxiii'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 859 $'dccclix'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 74 $'lxxiv'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 846 $'dcccxlvi'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 393 $'cccxciii'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 860 $'dccclx'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 920 $'cmxx'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 847 $'dcccxlvii'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 858 $'dccclviii'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 49 $'xlix'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 82 $'lxxxii'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
echo OK
