source ./solution.sh

# check CASE STRING EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$2 status result
  ( is_happy "$1" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: is_happy %q: got %s, expected %s\n' "$c" "$1" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'a' false
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'aa' false
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'abcd' true
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'aabb' false
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'adb' true
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'xyy' false
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'iopaxpoi' true
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'iopaxioi' false
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'xyz' true
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'tim' true
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'abcabc' true
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'bjmpzkfak' true
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'cadbfe' true
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'agbebf' false
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $' this is a comment' false
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'yyyyy' false
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'xycxyz' true
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'bacbacb' true
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'xy' false
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'xxy' false
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'baacbacb' false
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'bjmzpzkfak' false
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'xxyzycxyz' false
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'bacacbacb' false
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'tibacacbacbm' false
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'bagbebf' false
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'tibaagbebfcacbacbmm' false
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'baaacbacb' false
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $' this is bacbacba comment' false
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'abbaacbacbcabc' false
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'abbaacbaccbcabc' false
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $' this is bacbacba commenst' false
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'baacbacbkfak' false
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'xx' false
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $' this is aao comment' false
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $' this is bat' true
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $' this is baacbacbbat' false
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'x' false
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'agbbebf' false
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $' thiis is hbat' false
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'abbaacbaccb' false
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $' thiis is hb' false
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $' this is baaacbacbbat' false
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $' this is baaacbaicbbat' false
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'cabcabc' true
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'XX' false
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $' this is bacbacba coxxmmenst' false
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $' this is bacbacba comnnt' false
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'xxbacbacbx' false
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'bjmzpzfak' false
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'yxycxyz' false
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'baacbacbbRxtTUe' false
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'baacbabbaacbaccbcabcacbbyxycxyzRxtTUe' false
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'agbebfx' false
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'aab this is bacbacba coxxmmenstcabc' false
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'bjmpzkafak' false
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'baacbagbebfxk' false
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $' this is bacbacba commbenst' false
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $' thiabcabcs is baaacbaicbbat' false
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'bjmzpzkf' false
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $' this is b abat' false
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $' this xxis baaacbaicbbatXXX' false
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'zxyxcxyz' false
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $' thish is b abat' false
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'aebfx' true
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'acbbaacbaccb' false
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'' false
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $' thish i s b abat' false
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $' this is bcba comment' false
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'yyyyyy' false
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $' this i bacbacba comme' false
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $' this is hb' true
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'xxxx' false
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $' t his   thish i s b abatis bat' false
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'bjmzf' true
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'gabgbbebf' false
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'bjmzpzkfamk' false
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $' thiibaacbacbkfaks is hbat' false
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $' this  i bacbacba comme' false
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'zbjmzpzfak' false
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'PQko' true
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'baacbacbbRxbtTUe' false
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'baUe' true
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $' this ics bacbacba comnnt' false
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $' t his   thish i  s b abatis bat' false
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $' this is bacst' true
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'bRxtTU this is baaacbaicbbate' false
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'abbRxtTU this is baaacbaicbbatebaabcbaccb' false
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'bjm this ics bacbacba comnntzkf' false
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $' this is bcba commentt' false
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'PQkaebfxo' true
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $' tat' false
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $' thish i sb abat' false
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'baacbagbbebfxk' false
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'cadbbjmzffe' false
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $' this isPQkaebfxo bacbacba comnnt' false
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $' thiagbebfsh i sb abat' false
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'caaaabcaabc' false
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'tiba t his   thish i s b abatis batcacbacbm' false
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'abbaacbaccbbcabc' false
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'baUee' false
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $' this  i ba t is baacbacbbatcbacba comme' false
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'xxx' false
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'yxycxyzxxy' false
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'abababababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'aaddbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' true
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcab' true
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'112233445566778899001122334455667788990011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'abcccaaabbddeefff' false
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg' true
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'11223344556677556677889900' false
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddc' false
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'aadadbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababddd' false
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'aaccccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'aaccccddddadaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'abcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'abcab' true
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'abcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'112233445566775565677889900' false
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'aabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'aaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddc' false
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'abcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'aabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'abcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddc' false
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'abcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'aabcab' false
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'aaaaabbbbccccdeeeddddccccbbbbaaacaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'aabcabcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'abcabcabcabcabcabcabcabcabcabcabcabc11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900abcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'DJjGkGk' false
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'aaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvb' false
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'aaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd' false
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'112283344556677556677889900' false
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'11223344556abcabcabcabcabcabcabcdabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'311223344556abcabb65677889900' false
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddcccckaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddc' false
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'aaaaabbbbccccdbcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'aabcabcabcabcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccca' false
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'1122334455667075565677889900' false
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'112233445356abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd' false
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'aaaaabbbbccccddddaaaaababababddd' false
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcabcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbcccacdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'aaaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd' false
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab' false
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'qwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaeeabcdabcabcabcabcabcabcabcabcabcabcabcabcabccabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabbcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabca11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcababcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'1122334455667755656777889900' false
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'aaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'aaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababddddd' false
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'abcdeffghijklmnopqrstuvwxyzabcdopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'abcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbbcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabc' false
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'aaaaabbdbbccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'abaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcbbbbccccdeeeddddccccbbbbaaaaeeeedddc' false
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'abcbcabcabcabcabcabcabcababcccaaabbddeefffcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'11223344577889900' false
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'aaaaabbbbccccdbcabcabcabcabbcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddccabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'11223344' false
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabcabcabcabeedddcab' false
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'abcdefghijklmnopqrstuvnwxyzabcdehijklmnopqrstuvwxyz' true
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'aabcabccabcabbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'aabcabcabcabcabcabcabcacbcabcabcabcabcabca' false
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'abcabcabcabcabcabcabcabcabcabcabcabc1122334455b6abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab65677889900abcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcab' false
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababababababababababababababcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabababababababddd' false
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaeaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'abcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaaabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'3112233aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900' false
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccabcabcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'abcabcabcaaaaaabbbbccccdaeeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'aaaaabbbbccccdeeeddddcccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbcccabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'aaaaabbbbccccdeeaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'aaaaabbbbccccdeee112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900ddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab' false
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'1122334455667775565677889900' false
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'1122334455667755667788990' false
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'aabcabcacabcabbcabcabcbcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcacbcababcab' false
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab' false
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'aaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaababcababbbbccccabababababababababababababababababaebababababababddd' false
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddcccca' false
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaacaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'abcabb' false
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvb' false
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'qaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddccccawertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'abcdefghijklmnopqrstuvwxyrzabcdefghijklmnopqrstuvwxyz' true
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabecabcab' false
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'11223344557667755656777889900' false
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'abcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'aadadbbccddeaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcbabcabcabcabcabcabcabcabcabbcabcabcabeaabcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabcddee' false
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'aaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvb' false
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaacabcababcab' false
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'11223634455667075565677889900' false
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'abcabcabcabcabbcabcabcabcadbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'abcdefgabcdefgcdefgabcdefgabcdefgcdeqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefg' false
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'aaaaabbbdddccccaaeeeedddccccaaaaaabbbbccccdeeeddddccccbbbbaaacaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'abcdefghijklmnopqrstuvwxyrzabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'aaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbabbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabbbbbccccdbcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeea112233445566775565677889900bcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'abcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabbcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900' false
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344' false
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'aabcabccabcabbcabcabcababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabacabcabcabbcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'aaaaabbbbccccdbcabcabcabcabcabcabeeddaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabdc' false
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddc' false
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'aaaaabbbbccccdeeededddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'aaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabc1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344abcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'aaaaabbbbccccdee45566775565677889900ccabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeabcdabcabcabcabcabcabcabcabcabcabcabcabcabccabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'aaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccca' false
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900' false
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'aaaaabbbbccccdeeededddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabeeabcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbeaaaaabbbbccccddddaaaacbbbbccdccddddaaaabbbbccccdddddddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'aaaaabbbbccccdeeeddddcccacbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeaeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaaccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbbaaaaeeeedddccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'kgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNR' false
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcacbcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccaaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccddddcaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'112233445356abcabcabcaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaabaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddcccca' false
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'abcbcabcabcabcabcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'aaaaaaabbbbccccbdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabc1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344abcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcaaabbbbccccdbcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefg' false
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcdefghijklmnopqrstuhijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'1121122334qwertyuiopasdfghjklzxcvbnmqwertyabacabuiopasdfghjklzxcvb4556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900' false
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900' false
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'112237344557667755656777889900' false
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcacbcabcabcabcabcabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'nOyfaZf' true
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'112233445356abcabcabcaaaaabbbbcbcccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'aaaaabbbbccceeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabeccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'aaaaabbbbccccdeeeddddcccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddcccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccdaabcabdeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'aaqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd' false
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900' false
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900' false
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccc11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc6677889900cddddeedddc' false
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'aabcabcabcabbcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabc112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdafghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccbaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900b' false
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabbcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'abcbcabcabcabcabcabcabcabcabcabcabcaabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaaabcabcabcabcabcabcabcabcabcabcabbcabcabcabbcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'aaaaabbbbccccdeeedaaaaabbbbccccdbcabcabcabcabcabcabeedddcdddccccbbbbaaaaeeabcabcabcabcabcabcabcababcabcabcabcabbcabcabcabcadbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcacabcabcabcabcabcabcabcabdcabcabcabeedddcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab5566775565677889900cabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'aaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeceedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'aaqwerty112233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbabababddd' false
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'aabcabcabcabcabcabcbabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'ab' false
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababaaaaabbbbccccdbcabcabcabcabbcabcabeedddccabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900' false
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'aaaaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbccccbbbbaaaaaaaaaabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabcabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccc112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbcocccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb89900cddddaaaababbbccccddddeedddc' false
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccabcabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'aaaaabbbdddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'11228334455667755aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccdddbdcababcabcabcabcabcabcabcabcabcaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabaeeeedabcdefghijklmnopqrstuvwxyrzabcdefghijklmnopqrstuvwxyzddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'aaaaabbbbccccdbcabcacabcabcabcabcabcabcabcabcabcabcabcabcabcabdc' false
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedaddc' false
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeedabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcdddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'abab' false
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'3112233445900' false
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'11223634455qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb667075565677889900' false
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44556abcabb65677889900' false
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'aaaaabbbbccccdbcabcabcabcabcabcaabeedddc' false
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'aaaaacbbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'11223634455qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnm9900' false
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbcccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'jZtrAVBJ' true
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'abcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'qwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasvdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'jDJjGkGk' false
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'abcbcabcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcbabcabcabeedddcabcabbcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababddd' false
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbca1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab' false
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddc4cccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'112233445356abcabcabcaaaaabbbbcbcccdeeeddddcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'aaaaabbbbccccdeeeddddccccdbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcaabcabcabcbabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabccabeedddc' false
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'aaaaaabbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcabdddcccqwerty112112233445566775565677889900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbbbbaaaaeeeedddc' false
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccd1122334455667775565677889900dddaaaabbbabcbcabcabcabcabcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccdddcdaaaabbbbccccababababababababababababababababaababababababababdddcabcabcabbcabcabcabbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcbcabeedddc' false
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'abcbcabcabcabcabcabcabcacabcab' false
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'abcdeffghijklmnpqrstuvwxyzabcdopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccaccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'qwerty1121122334455667755656778abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccca89900233445566775565677889900uiopasdfghjklzxcvbnmqwertyuiopasvdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd' false
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'aaaaabbbbccccdeeeddddccccecdbbbbaaaaeeabcabcabcabcabcabcabcacbcabcabcabcaaaaabbbbcccabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'aaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabbcabcabcababcabaeeeedddccccaaeeeedddccccaabcabbcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'qwertyuiopasdfghjklzxcvbnmwertlyuiopasdfghjkldzxcvb' true
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabujiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabababababababababababababababababddd' false
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbabbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dca1babcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedaddccabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'112223344556677556677889900' false
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'aaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddbaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwvertyuiopasdfghjklzxcvbfgabcdefg' false
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'abcdeffghijklmnpqrstuvwxyabcdeffghijklmnopqrstuvwxyzabcdopqrstuvwxyzzabcdopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'qwertyuiopasdfghjklzxcvbnmwaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcabertlyuiopasdfghjkldzxcvb' false
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'1121122334qwertyuiopasdfghjklzxcvbnmqwertyabacabuiopasdfghjklzxcvb4556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900' false
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccdaba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzzxcvb' false
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'pIyuFerT' true
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'aaaaabbbbccccdbcabcacabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabcabcabcabcabcabcabcabcabdc' false
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabbcacbcabcab' false
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbedddccccalzxcvbaaaaaaaabbbbcccab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'abcabcabcabcabcabcabcabccabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcacbcabcabcabcabcabcaabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'abcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabaaaaabbbbcbcccddddaaaabbbbccdccddddaaaabbbbccccabababababababcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabababababababababababaababababababababdddcabcabcabbcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'aaqwerty11223344556677556s5677889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcababababddd' false
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'abcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabujiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabababababababababababababababababdddbcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'rPlIP' true
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcaaabcabcabcabcabcabcbabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR' false
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcdefgaaabbddeefffbcabcaabcabbcabcabcabcabcabcabcabcabcabeecabcab' false
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'abcabcabcaaaaaabbbbccccdaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccabcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbcabcabeedddcaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'aabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcccaaabbddeefff' false
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababaaaaabbbbccccdddccccaabababababababababababababababababddd' false
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'abcdefghijklmnopqrstuvwxyzabcde' true
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'aabcabb' false
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddkeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'1122aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab4556677556677889900' false
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'abcabcabcabcabbcabcabcabcadbcabcabcabccaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabccabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababababababababababababababababababababababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'aaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddababababababababababababababaebababababababddd' false
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeedcdabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'aaaaabbbbccccdadeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdebeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddcddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'aaaaabbbbccccdeeeddcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcacabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'3112233aaccckgeaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcaboNtlLNRbcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd44551122334455667755656778899006abcabb65677889900' false
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbeccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4d11223634455667075565677889900bbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR' false
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'112233445778qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabceeeedddccccalzxcvb89900' false
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'aaaaabbbbccccddddaaaaababababdd' false
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeabcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabababaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabababababababababababababababababababababdddcabcabcabcabcabcabbedddcaaeeababcabcabcabcabcabeedaddc' false
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'aaaaabbbbccccddddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababaababababababababababababababababababababdddddaaaaababababdd' false
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'aaaaabbbbccccdeeeddddcccccdeeeddddccccaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccde1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900eedddadccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'abcabcaabccabcdefgabcdefgcdefgabcdefgabcdeaaccccddddadaaabbbbccccddddaaaabbbbccccddddfgcdefgabcccaaabbddeefffabcdefgaaabbddeefffbcabcaabcabbcabcabcabcabcabcabcabcabcabeecabcab' false
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'aaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'QlLJztg' true
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzzxcvb' false
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeqwertbabcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcababcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaopasdfghjklzxcvblzxcvbedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'lblEKueCZq' false
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'aaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccddddaaaaababababdddedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccdddd' false
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'112233445566778899001122334455667780011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'aaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabbcab' false
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddcccaaeeeedddccccabcabcabbcabcabcababcab5677889900aad4dbbccddeeaabbccddee67075565677889900' false
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbb6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'aaccaaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccaccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'511223344556677556586777889900' false
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'abcdefghijklmde' true
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'aaaaabbbbccccdeeeddddccaaadadbbccddaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'abcabcabcabcabcabcabcabcaddbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabbeedddc' false
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'aaaaabbbbccaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcccdeeeddddccccbbbbaaaaeea112233445566775565677889900bcabcabcabcabcabcabcabcabcabcabcabcabcabdcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'aaabbbbccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'IrPlIP' true
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'aabcabcabcabcabcabcbabcabcabcabcabcabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcab' false
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddcccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababaaaaabbbbccccdbcabcabcabcabbcabcabeedddccabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeedddbdccccbbbaaaaabbbdddccccaaeeeedddccccaabcabcabcababcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccabaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'aaaaabbbbccccdeeeddddccccbbbbqwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaabbcabcab' false
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'aaaaabbbbccccdeeeddddccaaaaabbbbccccdeeeddddccaaadadbbccddaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcabcabcabcabcabcabcadcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'FeQYRFWWU' false
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'aabcabccabcabbcabcabcababa11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeedddbbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'ab112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900ccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'112233abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddbcabcabcabeedddcab4577889900' false
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcab112423344556abcabcccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeecabcabcabcabcabcabbcabcabcababcabNuqZCZBVKR' false
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcacbcababcab' false
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'abcabcaaaaaabbbbccccdeeeddddccaaadadbbabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccddeeaaabcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccddddbcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'aaaaabbbbccccdeeeddddcccccdeeeddddccccbbbbaaaaeeeedddcccdca' false
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcababcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcababcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgcabcaaaaababbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeddcabcabcabcabcabcabeedddcbcabcabcabcabcabcadcabcabcabeedddcbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'abcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaababbbccccddddeedddcabcabcaaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccabaaaaeeeedddccccaabcabcabb' false
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'aaaaabbbbccccdbcabcacabcabcabcaaaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566bbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccabcabcabcabcabcabcabcabcabcabcabdc' false
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'11211223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeebddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcccqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbcaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddee67075565677889900' false
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'aaccccdabcabcaabcccaaabbddeefffcbcabcaabcabcabcabccabcabcabcabcabcabdddbaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcabU' false
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcnOyfaZfabuiopaDJjGkGksdfghjklzxcvbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'aaaaabbbdddccccaaeeeedddccccaaaaaabbbbccccdeeeddddccccbbbbaaacaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcccccarPlIPaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'abcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabaabcabcabcabcabcabcabcacbcabcabcabcabcabcacabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'qwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaabcdeffghijklmnpqrstuvwxyzabcdopqrstuvwxyzaeeeedddccccaklzxcvb' false
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddcccccccalzxcvb' false
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'aba11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeccccddddaaaabbbbccdccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabc11223344556abcabcabcabcabaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabccabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeeabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvb' false
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccdbdddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'aaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccdbdddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbabcdefghijklmnopqrstuvnwxyzabcdehijklmnopqrstuvwxyzbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabctabeedddcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'aaaacabbbbccccdbcabcabcabcabcabcaabeedddc' false
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcaeeddddccccbbbbaaaaaaaabbbaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'Ia' false
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddccccaccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedadqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvbdc' false
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'abcdefgabcdefgcdefga7889900uiopasdfghjklzxcvbwnmqwertyuiopasdfghjklzxcvbfgabcdefg' false
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddd1122aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd3344dcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaaaabbbbccccdeeeddddaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabcabcabcabeedddcedddccccaccccbbbbaaabaeeeedddcaaeeababcabcabcabcabcabeedadqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbacabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccbbbbaaaaeeeedddccccaaeeeedddccccqwe11223344556abcabcabcabbcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvblzxcvbdddccccalzxcvbdc' false
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'aaaaacbbbbccccddddaaaabbcbbccdccddddaaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcabaabbccddee' false
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'112233445356abcabcabcaaaaabbbbcbcccdeeeddddcaaaaabbbbccccbdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddaaaaabbbbccccddddaaaaababababdaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddddaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbabcabcabcabcabcabcabcabcabcabcabbcabcabcab6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccdddd900' false
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcaaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccddddabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'abcdeffghijklmnopqrstuvwxababxyz' false
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'aaaaabbbbccccdeeeddddcaaaaabbbbdccccddddaaaaaaaaaabbbbccccdeeeddddccccbbbbaaabaeeeedddcababababdddcccbbbbaaaaeeabcabcabcabcabcabcabcabcabcbabcabcabcabcabcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'abcabcaabccabcdefgabcddddfgcdefgabcdefgaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabecabcab' false
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmbcabcabcaabcabcabcabbcabcabcabU' false
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'aabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddccbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaabcabcabcabcabcabcabcabcaddbcabcabcabcaacceedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcccaaabbddeefff' false
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'abcabcabcabcabcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabca11223344556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabc6abcabcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaacaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65677aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeeddddccccaabcabcabcabcabcabcabcabcabcabcabcababcbca1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdaaaaabbbbccccdbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900bcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababcabcabcab889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'1abababababababababababababababababababababababaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcababcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeedddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcaaccccddddaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbabaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaaaabbbbccccddddaaaabbbbccaccddddabcabcabcabeedddcab12237344557667755656777889900' false
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'1aabcab11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab656aaccccdabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabdddaaaabbbbccccddddaaaabbbbccccdddd77889900aad4dbbccddeeaabbccddee1223344qwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertydeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabcabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbcdcccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvb556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900' false
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'puFerT' true
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'abcabcabcabcabbcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcaabcdefgabcdefgcdefga7889900uiopasdfghjcklzxcvbnmqwertyuiopasdfghjklzxcvbfgabcdefgbcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcaccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcacbcababcabaaabbbbccccddaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcadcabcabcabeedddcddabbcabcab' false
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'aaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccde1122334a4556abcabcabcabcabcabcabcabcabcabaaaaaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccaaaaabbbbccccdbcabcabcabcabcabcabeedddcdaaaaabbbbccccdbcabcabcabcabcabcabeedddceeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900eedaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcddadccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabeedddc' false
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'11223344556abcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcaaaaaabbbbccccdeeeddddccaaadadbbccddeeaabbccddeebcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeecedddccccaabcabcabcabcabcabbb6567788aaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaababbbccccddddeedddcdd900' false
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'abcabcabcaaaaaabcbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccabcabcabcabccabcab' false
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'aaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcacbcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccacabcabcabcabbcabcabcab65677889900aad4dbbccddeeaabbccddeebbbaaaaeeeedddccccaaeeeedddccccalzxcvbcccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabadbcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccdccccalzxcvbdccccaaeeeceddabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaaeeeedddccccaaeeeedddccccabcabcabbcabcabcababcabdccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcab' false
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'FeQYRFWWaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeeddqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddcqwertyuiopasdfghjklzxcvbnmqwertlabcabcabcaabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccabcabcaabcccaaabbddeefffbcabcaabcabcabcabcabcabcabcabcabcabcabcabcabccb11223344556abcabcabcabcabcabcabcabcabcaabcabcabcabbcabcabcabU' false
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'djZtrAaaccccddddadaaabbbbccccddddaaaabbbbccccddddVBJ' false
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'aaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddbddccccbbbbaaaaeeeqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghbjaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaklzxcvbeaaaaabbbbccccdddddaaaacbbbbccdccddddaaaabbbbccccdddddddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaqwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzzxcvbcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'qwertyuiopasdfghjklzxcaaaaabbbbccccdeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdbbaaaacabcababcabccccdeeeddddccadddcabcabcabcabcabcabeedddcvbnmqwertyabcabuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'112233444' false
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'112233445qwe11223344556abcabcabcabcabcabcabcabcabcabaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaceabcabcabcabbcabcabcab65h677889900aad4dbbccddeeaabbccddeertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb56677556677889900' false
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'Iabcbcabcabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccdccddddaaaabbbbccccababababababababababababababababababababababababdddcabcabcabcabcabcabb' false
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'aabcabcaaaaaabbbabccccdeeeddddccccbbabcbcabcabcabcabcabcabcabcdabcabaaaabbbbccccdeeeddddccccbbbbaaaaeabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeaeedddccccaaeeeedddcccabcabcabcabcabcacbcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'aabcabcabcabcabcabcbabcabcabcaaaaaabbbbccccdaeeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcababcabcabcabcabcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'lblqEKueCZq' false
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabbcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'qaaaaabbbbccccdeeedddaaaaabbbbccccddddaaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcadbcabcabcabcaaccccddddaaaabbbbccccddddaaaabbbbccccddddaababcababbbbccccabababababababababababababababababaebababababeababddddccccbbbbaaaaaaaabbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjklzxcvbbbccccdeeedaaaaabbbbccccdeeeddddccccbbbbaaaaeeaaccccddddaaaabbbbccccddddaaaabbbbccccddddeedddcdddccccbbbbaaaaeeeedddccccaajZtrAVBJedddccccawertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'abcbcabcabcabcabcabcabcabcabcabcabcaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcbbbbaaaaeeeedddccccaaeeeabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabqwertyuiopasdfghjklzxcvbnmqwertlyuiopasdfghjklzxcvbqwertyuiopasdfghjklzxcvbnmqwertyabcabuiopasdfghjkaaaaabbbdddccccaaeeeedddccccaabcabcabcabcabcabbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccalzxcvbcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabedddccccabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'aaaaabbbabccccdeeeddddccccbbabcbcaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddcaaaaaabbbcbccccdeeeddddccccbbbbaaaaeeeedddccccaabcabcabcabcabcabcaaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcab112233445566775565677889900cabecabcabcabeedddcbcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccaaaaacbbbbccccddddaaaabbbbccdccddddaaaaabbbbccccddddbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcabbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'zYKVb' true
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'abcbcabcabcabcabcabcabcabcabcabcabcabcaaaabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaeeabcabcabcabcabcabcabcabcaaabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabbcabcabcabcabcabcabcabcabeedddcaabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabaabbbbccaccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcacbcabcabcabcabcabcabcabcabcabcabcabbcabcabcababcab' false
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'Iabcbcabcaaaaabbbbccccdeeeddddccccbbbbaaaaaaaabbbbccccdeeeddaaaaabbbbccccdeeeddddccabcccaaabbddeefffccbbbbaaaaaaaaabbbbccccdeeeddddccccbbbbaaaaeeeedddccccaaeeeceddaabcbcabcabcabcabcabcabcabcabcabcabcabcaaaaacbbbbccccdeeeddabcabcabcaaaaaabbbbccccdaeeeddddccccbbbbaaaaeeabcabcabaaccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabcabcaaaaabbbbccccdeeeddddccccbbbbaaaaeeabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeedddcabcabcabcabcabcabeedddcbcabcabcabcabcabcabcabcabcabcabcabcabcabddccccbbbbaaaaaaaabbbaaaaabbbccdccddddaaaabbbbccccababababababbababababababababababababababababababdddbbddccccbbbbaaaaeeeedddccccaaeeeedddccccaabcabcabcabcabcabaaaaabbbbccccddddaaaabbbbccabb' false
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'qwertyuiopasdfghjklzdxcvbnmqwertyabcabuiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'aab' false
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'aaa' false
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'aacaa' false
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'aaabbbcccdddeeeffffgggghhhhiiiijjjjkkkkllllmmmmnnnnooooppppqqqqrrrrssssttttuuuuvvvvwwwwxxyyzzz' false
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab' false
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'aaddbbccddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'aaaaabbbbccccddddaaaabbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'aaaaaabbbbccccddddaaaabbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'abcdefgabcdefgcdefgabcdefgagbcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'ababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'abcdefgabcdefgcdefgabcababababababababababababababababababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'aaddbbccddeeddee' false
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'abcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'adddaaaabbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'abababababbababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'aaddbbccddedee' false
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'abcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'abcdefgabcdefgcdefgabcababababababababababababababababababadbabababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'IN' false
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000' false
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'aaddbbccdddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'aaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'aaddbbccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'aaaaaabbbbccccddddaaaabbbbcccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd' false
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcaaaaaaabbbbccccddddaaaabbbbcccccddddbccccddddbcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'abbcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'aadddbbccddedede' false
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'abcccaaabbdddeefff' false
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'abcccaaabbdqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babaababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddddbccccddddddee' false
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'abababababbabababababbabababababababab' false
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'11223344556677889900112233445900' false
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'aaaddbbccddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff89900' false
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'abcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'aadddbbccddeeddee' false
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'aaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'1122336445566778899001122334455667788990011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'abcdefgabcdefgcdefgabcdefgdefgcdefgabcdefg' true
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'adddaaaababbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'112233445566778899001312233445900' false
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'abcabcabcabcacabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab55667abcabcabcabcabcabcabcabcabcaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'112233344556677889900112233445900' false
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'aaddbbccddcdeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab' false
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'aaaddbbccddedee' false
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'aaaaabbbbccccddddaaaabbb' false
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'aaddbabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabbccddeeaabbccddee' false
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'1122336445566778899011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab' false
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'adddaaaabadbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'abcccaaabbd112233445566077889900112233aad3dbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'abcdefgabcdefgcdefgabcdefgdefgcdabcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900' false
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'abcdefgabcdabcccaaabbdddeefffefgcdefgabcdefgabcdefgcdababababababababababababbabababababababababgabcdefg' false
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112233445556607788992233445566778899001eefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'11223334455667788adddaaaabbbbccccddddbccccdddd9900112233445900' false
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaabbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'qwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900ab7889900defg' false
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe' false
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa11223344556677889900112233445566778899b00112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'abcccaaabbd11223344556607788990abcccaaabbd112233112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'abcdefgabcdegfgcdefga1122334abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg34455667abcab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900cabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'aaddbbccddedeae' false
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'aaee' false
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'112233445566077889900112233445566778899001122334455667aaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddbcabcabcabcabcabcabcabcaabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1bababaqwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklzxcvbbababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'11223364455667788990011223344556677889900112233445566778' false
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbababababab' false
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'aaaaabbbbccccdabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabdddaaaabbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'aaddbbccddeeaababccddee' false
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbababababcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'abcabcabcbabcabcabcabcabcabcabcabcababcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'aaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbb' false
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'aadddbbccddeedede' false
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'abaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'aaaddbbccddeeaabbcaabcccaaabbdddeefffcddee' false
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'aaddbbccddeeaabbccdde' false
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab' false
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd11223qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb3445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe' false
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'aaddbbccdddabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'aaddbbccddeabbccddee' false
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa' false
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000' false
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'qwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvb' true
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'qwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'o' false
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'11223364455667788990011223344556677889900191223344556677889900' false
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1bababaqwertyuiopasdfghjklzxcvbnmqwertyugiopasdfghjklz112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900xcvbbabababababababaqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbbababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bbddeefff' false
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaabbbbccccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcaaaddbbccddedeecddeeaabbccddeebcab7889900deefffa' false
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900' false
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'ZXocn' true
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'aaaddbbccddeddee' false
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'aaaddbbcdee' false
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'oqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'11223364455667788990011202334455667788990019122334455667788990' false
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'aabaaabbbbcccbcddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'abcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc7abcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'aabaaabbbbcccbcdbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'abab11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'aaddbabababababbabababababbababababababababddee' false
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445aaee566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'nbGgbXWEZ' true
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq' false
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'abcdefghijkplabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvabcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzwxyzabcdefghijklmnopqrstuvwxyz5667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000deefffdefgcdefgabcdefg23344556677889900' false
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdefg' false
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889900abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'abcccaaabbd11223344556607788990abcccaaabbbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcabcccaaabbd11223344556607d7889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdefg' false
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'ababa112233445566778899001122334abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefg4556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbababababababababababbabababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'aadddbbccddededde' false
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'11223cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'aaaaabbbbccccdeeeddddccccbbabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababccca' false
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'abababababbabababababbababababababababdd' false
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'abocccaaabbdddeefff' false
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcab' false
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'nbGgbXWEqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbZ' false
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbdabcccaaabbd11223344556607788990abcccaaabbd112233112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccd445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'abbcdefgabcdefgcdefgabcabaawbcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'aaaaaabbbbccccddddaaaabbdbbcccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'aaaaabbbbccccddddaaaaadbbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'abababdababbabababababbababababababababdd' false
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'abcoqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvbabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'aadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd11223qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklz112233445566778899001122334455667788990011223344556677889900xcvb3445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabe' false
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'abcdefgabcdefgcdefgabcabaabcdefghiabcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgcjklmnopqr0stuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'11112233447aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'112233164455667788990011223344556677889900112233443556677889900' false
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'abcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababcabcabcabcacabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab55667abcabcabcabcabcabcabcabcabcaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'aaddb112233164455667788990011223344556677889900112233443556677889900bccdddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'abababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccdabbababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'aaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeebcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'adddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'aabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'aaaaabbbbccccddddaaaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaabbbbccccdddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'abcccaaabbdefff' false
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'abababdababbabababababbababababababaINbabdd' false
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'aaaaaaaabbbbccccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvbjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab11223364455667788990011223344556677889900191223344556677889900cabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'11223cabcabcabaaddb1122334455667788990011223d3445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000' false
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'aaaaaaaabbbbcceccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'abababab112233445566077889900112233445566778899001c122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccdabbababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabc8abcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa' false
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'adddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa11223344556677889900112233445566778899b00112a2334455667abcabcabcabcabababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'aaaaabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcab3cabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'aaddbbccddeadeae' false
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq' false
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'abcdefghijkplabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbabababababaaddbbccddeeaabbccddeeabababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaa112233445566778899001312233445900bddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababagbababababababababababababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababdababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'aaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcab3cabcabcabcabcabcabcabcabaad11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900dbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbb' false
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'aaaaabbbaaddbbccddeeaabbccddebccccddddaaaabbb' false
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'f' false
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'abababdababbabababababaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccabababababababababdd' false
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'LJzRm' true
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'abcabcabcabcabcabc85abcabcabcabcaabcccaaabbd11abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbabababababababab22334455660778899001122233445566778899001eefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'aaaaaaaabaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefgabbbbcceccddddaaaabbbbccccddddbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccdddda4aaabbbbccccddddaaaabbbbccccddddq' false
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'aadddbbccdoqwertyuiopasdfaaaddbbccddeeaabbcaabcccaaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvbdeedede' false
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'1122334455ab7889900' false
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab788990qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvb0' false
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'abcdefghijklmnopqrstuvywxyzabcdefghijklmnopqrstuvwxyz' true
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'abcccabaabbdefff' false
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabca11223364455667788990011223344556677889900112233445566778baaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab0' false
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'aaaaaaaabaadddbbabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabecdefgabcdefgcdefgabcdefgddefgabcdefgabbbbcceccddddaaaabbbbccccdddabcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabdbccccddddaaaaaddbbccddedeebbbbccccddddaaaabbbbccccddbddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'abcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabca1b' false
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'abcccaaabbd112233445566077889900112233aad3dbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabca9bcabcabcabcabaaddbbccddeeaabbccddeebcab78899112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000efff' false
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'aaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'ByjXXpGj' false
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'abcaaaddbbccddeddeecabcaabcccaaabbd11223344556607788990011223344556677889900112233445566b7abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'aaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb' false
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'abcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg' false
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'aaaaabbbbcccacddd' false
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'adabcdefgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefgddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcabababababbabababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'abcdefgabcde11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900fgcdefgabcdefegagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'112233445566778899001122334145900' false
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'aaaaabbbbcccacddddaaaabbbbcccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'112233344556677889900112233445900aaaaaabbbbccccddddaabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbdbbcccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd11223344556607788990011223344556677889900112233445566' false
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'1122aaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb3cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbcc6ccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababab11223344556677889900112233445900babab' false
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'NIN' false
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'aaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababacababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccdddda4aaabbbbccccddddaaaabbbbccccddddq' false
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'22334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'abcabcabcabbcabcabcabcabcabccabcabaaddbbeccddeeaabbccddeebcab' false
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabaaddbbccddedeaefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'adddaaaabadbbbccccabcccaaabbddeefffddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccdddcdbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'DsrQgZMOa' true
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'abbcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdeg' false
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'aaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgzrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrnbGgbXWEqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvbZstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcaaaaabbbaaddbbadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbbabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'abcccaaabbcddeefff' false
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'abocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'oqwertyuiopasdfaaaddbbccddeeaabbcaabcccacaabbdddeefffcddeeghjklzxcvbnmqwertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg4455660778899001abcccaaabbddeefff12233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab7889901122334455660778899001122334455667788989001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000' false
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabaaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffacabcabcabc9900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'aaaaabbbbccccddddaaaaaaaabbbbabababababababababababaddd' false
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'abcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd233445556607788992233445566778899001eefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbababababcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcambcabababababababababababababababababdefgcbcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcaaddbbccddedeaeabcabaaddbbccddeeaab7bccd' false
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'abcdefgabcdefgcdefgabcabaabcdefghuvwxyzabcdefghijklmnopqrstuvwxyzbababababcabcabcabcacabcabcabcabcacbcabc8abcqwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasdfghjklzxcvbjklzxcvbababaubabababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'abcdeqwertyuiopasdfghjklzxcvbnmqaaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccdddddweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbfgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg' false
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'acaddbbccdddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'qwertyuiopasdfghljklzxcvbnmqgwertyugiovb' true
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'VXtSHThz' true
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaaaddbbccddeeaabbcacddeecddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'abcabcabcabcabcabcabcabcabcaabbccddeebcab' false
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'aaaaabbbbccccddddaaaabbbbccccddd' false
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'112233644556677889900112233445566778899050112233445568' false
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'11223364455667788990011223344555667788990011223344556677889900' false
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'aaaaabbbbccccdeeeddddccccbbabcccaaabcbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa' false
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'ababa1122334455667788990011223344556677889900112aabcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc7abcabcabcabacabcabcabaaddbb1ccddeeaabbccddeebcab7889900defg2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccdcdeeaabbccddeebcab7889900bbddeefff' false
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'abcdefgabcdegfgcdefga113223344556677889900112233445566778899001122334455667abcabcabcabc27abcabcabcabacabcabcabaaddbb1ccddeeaacddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'aaddbbccddee55667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'abcdefgabcdefgcdefgabaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbbcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'abaadaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddbbcacddeecccaaabbddeefff' false
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'aaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeeabcccaaabbddeefffbcab7889900bababababababababababababababbabababababababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccd0112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'aaaaabbbbccccdeaaaaabbbbccaaeeccddddaaaaaaaabbbbabababababababababababadddeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababbabababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'LJz' true
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvabcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaaabbccddeebcab7889900deefffabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzwxyzabcdefghijklmnopqrstuvwxyz5667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd1122334455669077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'aaaaabbbaaddbbadddaaabababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddcddddaaaabbb' false
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'aaddbbccddcdabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababababababababeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'abababababbababababababababababababaababababababab' false
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'abababbababbababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd112aaaaabbbbcccacddddaaaabbbbccccdadddaaaabbbbccccddddd233445556607788992233445566778899001eefffbcabcabcabcabcabcabstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasabocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcab4cabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdfghjklzxcvbjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff89900addbbccddedee' false
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbcabcabcabc9900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'1122334455667788990011223344j5566778899001122334455667abcabcabcabcabcabcabca112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabbd112233445566077889900112233445566778899aaaddbbcdeeb001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900bcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'abcdefgabcdefgcdefgabcdefgagbcabccccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'abababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900abababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzaaaaabbbbccccdeeeddddccccbbabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababcccaabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababab11223344556677889900112233445900babab' false
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'abab11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab78899babababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab11223364455667788990011223344556677889900191223344556677889900cabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmn5566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'abcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabb2ccddeebcab7889900deefffbcabcabcabcabcabcab' false
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'mm' false
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'abcdefgabcdefgcdeafgabcdefgagbcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'aabaaabbbbcccbcdbbccccdddabbcdefgabcdefgcdefgabcabaawbcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzfgabcdefgcdefcefgaaabbbbcccccdddd' false
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbcaaaaabbbbccccdddda1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900aaabbbbccccddddaaaabbbbccccdddddbababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'adddaaaaaaddbbccdddabcabcabcabcabcabc8abcabcabcabcaabcccaaabbd1122334455660778899001122233445566778899001eefffbcabcabcabcabcabcabeeaabbcacddeebabbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'abcdeaaaaabbbbccababa112233445abcdeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabbcabcabcabcabcabcabcabaaddbbcaaaaabbbbccccdddda1111223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd1122334455660778899d00112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee5566772334459002233445566778899001122334455667788990011223344556677889900aaabbbbccccddddaaaabbbbccccdddddbababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'aaaaabbbbccababa11223344556677889900112233344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'abcdefgabcdefgcdefgabcabaabcdefghicjklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbabababababababab112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab788990112233445566077889900112233445566778899001122334455667abcabcabcabcaabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddeeaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeeaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abaaaaabbbbccababa11223344556677889900112233abcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff44556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaababccdeeedddaaaaabbbbccccdeeeddddccccbbabcccaaabcbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffadccccbbbbaaaaeeeedddccccadddaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddq45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaddbbccddeeaab7bccddeebcab78899000ababababababababababababababdecfgabcdefgcdefefg' false
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'11223cabcabcabaaddb11223344556677889900112233445566778899001122334455667abcabcabcabaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeaabbccddeebcab7889900bccddeeaab7bccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'abcdefgabcdegfgcdefga11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbqwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1babababababababababababababababababababccdeeeddddabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvbccddeeaabbccddeebcab7889900ab7889900defg' false
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'ZXocaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn' false
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'qwertyuiopasdefghjklzxcvbnmq11223344556677889900112bcabcabaaddbbccddeeaabbccddeebcab7889900wertqwertyuiopasdefghjklzxcvbnmqwertyuiopasabocccaaabbdd11223344556677889900112233445566778899001122334455667abcabcaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabca1bb4cabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffdfghjklzxcvbjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'abcccaaabbd11223344556607788990abcccaaabbbccdabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab78abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff899abcccaaabbd112233aaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffa445566077889900112233aaddbbccddeebcab7889900deefff00addbbccddedee' false
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'aaaaabbbbccccdeeeddddccccbbabababababbababababfabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbababaabcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefgbabababababccca' false
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bcccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'ZXoaaaaabbbbccccddddaaaabbbbccccddddbccccddddcaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn' false
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'abcdefgabcdefgcdefgaabababababbabababababcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababab11223344556677889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbcrstuvwxyzabcdefghijklmnopqrsabcccaaabbddLJzRmeeffftuvwxyzabbababababababababbcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'DsrQgZMaaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccdddddOa' false
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee4556677889900abcdefgabcdefgcdefgabcagbaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgbbccddeeaabbccddddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'jyNwzIR' true
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdeffg' false
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccabcdefgabcdefgc112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaadcbbccddeeaabbccddeebcab7889900abcdefgcdefefgyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab112233644556677889900112233445566778899001915223344556677889900cabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'1122334455660778899001122334455667788990011b22334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaab7bcccddeebcab7b889900' false
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'abababababbabababababbababababababababcdefgabcdefgcdefgabcdefgagbcabccccaaabbddeefffdefgcdefgabcdefgab' false
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcadbcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'abcdefgabcde11223344aabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'aaddbbccdddeeddee' false
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'abababababbabababababqwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbbabababababababab' false
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'aaaaabbbbccccddddaaaabbbbaccccddddaaaadbbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'abcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqarstuvwxyzbababababababababababababababababababababababdecfgabcabababababbabababababababababababababababababababdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqraaaaabbbbccccddddaaaabbbbccccdddsabcccaaabbddeeffftuvwxyz' false
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'abababababbabababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'aaddbbccddeeaabbca33445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffccccddddddee' false
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'abcdefgabcdefgcdefgabaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbc2cddeebcab7889900deefffbcabcabcabcabcabcabaaabbbcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'qwertyuiopasdfghjklzxcvbnmqwaaaaabbbbccababa1122334455667788990011223344556g677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaertyuiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'aaddb1122331644556677488990011223344556677889900112233443556677889900bccdddeeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'aabaaabbbbabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccbcddddaaaabbbbccccddddaaaabbbbccccdddd' false
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'abcccaaa11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabca112233445566077889900112233445566778899001122334455667aaaaaabbbbccccddddaaaabbbbaccccddddaaaabbbbccccdddddbcabcabcabcabcabcabcabcaabcabcabaaddbbccddeeaabbccddeebcab7889900bcabcabcabcabcabaaddbbccdcdeeaabbccddeebcab7889900bbddeefff' false
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'abcdefgabcdefgcdefgabcdefgagbcabcccaaaabcabcabcabbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcabbbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg' false
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'1122334455667788990011223344j5566778899001122334455667abcabcabcabcabcabcabca112233445566077889900112233445566778899abcabcabcabcacbcabc8abcabcabcabcaabcccaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyaaaaabbbbccccddddaabcabcabcabcacbcabc8abcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcab3cabcabcabcabcabcabcabcabaad11223344556677889900112233445566778899001122334455667abcabccddd4daaaabbbbccccddddaaaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900dbbccddeeaabbccddeebcab7889900deefffbcabcabcabcabcabcabaaabbbzabbd112233445566077889900112233445566778899aaaddbbcdeeb001122334455667abcabcabcabcabcabcabcabcabcabcabaadbbccddeeaabbccddeebcab7889900bcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'aaaaabbbbccccdeaaaaabbabbccaaeeccddddaaaaaaaabbbbabababababababababababadddeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'aadddbbccdeeddee' false
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'abc11223344556677889900112233445900deqwertyuiopasdfghjklzxcvbnmqaaaaabbbbcccacddddaaaabbbbccccddddaaaabbbbccccdddddweraaaaabbbbcabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900d9eefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvbfgabcdefgcdefgabcdefgagbcabcccaaabbddeefffdefgcdefgaabcdefgabcdefgcdefgabcdefgdefgcdefgabcdefgbcdefg' false
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'abcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcabababababbababababababababababababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900bababababababababababababababababababababababababababababababab' false
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'cMcl' false
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'aaaaaabbbbccccddddaaaabbbbcccccdddaaddbbccdddeeaabbcacddeedbccccdddd' false
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'aaddbbccddeeaabbccaaeed' false
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtayugiopasdfghjklzxcvb' false
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabaaaaabbbbccccdeeeddddccccbbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffacabcabcabcdede' false
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'aaaaabbbbccababaabcabcabcabbcabcabcabcabcabccabcabaaddbbccddeeaabbccddeebcab1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddcccca' false
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'aaaaabbbbccccdabcabcabcabcabcabcabcabcabcabcaabcccaaabbd112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcaaaaaabbbbccccddddaaaabbbbcccccddddbccccdddd0deefffbcabcabcabcabcabcabdddaaaabbbbccccddddbccccdddd' false
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'ZXoaaaaabbbbccccddddaaaabbbbccccddddbccccddddcaaaaabbbaaaaabcdefghijklabcdefgabcdefgcdefgabcabaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababababababababababababdecfgabcdefgcdefgabcdefgrstuvwxyzabcdefghijklmnopqrsabcccaaabbddeeffftuvwxyzabbbbccccddddaaaababbbccccddddaaaabbbbccccdddddbccccddddaaaabbbbaccccddddaaaabbbbccccdddddn' false
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'aaaaabbbbccccddddaaaaabababababababababaddd' false
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'abababababbabababababbababababababababcdefgabcdefgcdefgabcdefgagbcabccccaaabbdgcdefgabcdefgab' false
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'1122334455667788990011223344556677889900112nbGgbXWEZ2334455667abcabcabcabaaaaabbbbcc6ccddddaaaabbbbccccddddaaabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzaabbbbccccddddcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'a112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcaaddbbccddedeaeabcabaaddbbccddeeaab7bccdaaaabbbbccccddddaaaabbb' false
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'WaaddbbccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabeeaabbcacddeeCfbiR' false
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'112233abcdefgabcdefgcdefgabcdefgabcdefgcdefgabcdefg4455660778899ddbbccddeeaab7bccddeebcab78899000' false
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'abcdefgabcdegfgcdefga1122334abcdefgabcdefgcdefgabcababababababababababababababababababadbababababbabdecfgabcdefgcdefgabcdefg34455667abcab11223344556677889900112233445566778899001122334455667abcabcabcagbcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900cabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900defg' false
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'abcdeaaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcaaaaaabbbbccababa1122334455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccaaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbcabcabcabc9900deefffccccddddddeepqrstuvwxyzabcdefghijklmnopqrstuvwxyzbababababababababababababaubabababababababababdecfgabcdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'112233445566077889900112233445566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab788990qwertyuiopasdfghjklzx8cvbnmqwertyuiopasdfghabcdefgabcde11223344aaddbbccddeeaabbcacaaaaaabbbbccccddddaaaabbbbcccccddcddbabcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabc9900deefffccccddddddee556677233445900fgcdefgabcdefegagbcabcccaaabbddeefffdefgcdefgabcdefg' false
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'abcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddddbccccddddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabca11223364455667788990011223344556677889900112233445566778baaddbbccddeeaabbccddeebcab7889900deefff' false
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'bddd' false
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'aaddbbcceeaabbcacddee' false
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'aaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccddddbddd' false
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'LJzmRLm' true
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'aabaaabbbbcccbcdbbaaaddbbccddeddeeccccddddaaaabbbbcccbcdddd' false
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'11223344556677889900112233445566778899001122334455667abcabcabca11223364455667788990011223344556677889900112abcdefgabcdefgcedefgabcdefgagbcabcccaaabbddeefffdefgcdefgabcdefg23344556677889900baaaaab112233644544556677889900191223344556677889900cabcabcabaadbbccddeeaabbccddeebcab7889900' false
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'abcccaaabbddeeffabababababbabababababababababababababababababababf' false
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'abcdeaaaaabbbbc3cababa1122334qwertyuiopasdfghjklzxcvbnmqweraaaaabbbbccccddddaaaabbbbccccddddaaaabbbbccccdddddtyugiopasdfghjklzxcvb455667788990011223344556677889900112a2334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900babababababababababababababababababababababccdeeeddddccccbbbbaaaaeeeedddccccafghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz' false
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'aaaaabbbbcccacddddaaaabbbbcaabaaabbbbabcccaaabbd11223344556607788990abcccaaabbd112233445566077889900112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcabcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefff0112233aaddbbccddeeaabbccddee45566778899001122334455667abcabcabcabcabcabcajyNwzIRbcabcabcabcabaaddbbccddeeaabbccddeebcab7889900deefffcccbcddddaaaabbbbccccddddaaaabbbbccccddddccabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabcabaaaabbbbccccddddd' false
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'abababababbabababababbabababababaadddaaaababbbccccdddaaaaabbbbccccddddaaaabbbbccccddddaaaaabbbbccccddddddbccccddddbaabaaabbbbcccbcdbbccccddddaaaabbbbccccddddababcdefgabcdefgcdefgabcdefgagbcabccccaaabbdgcdefgabcdefgab' false
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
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
echo OK
