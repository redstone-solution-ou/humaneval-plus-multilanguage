source ./solution.sh

# check CASE EXPECTED STRING
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(digit_sum "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 0 $''
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 131 $'abAB'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 67 $'abcCd'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 69 $'helloE'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 131 $'woArBld'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 153 $'aAaaaXa'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 151 $' How are yOu?'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 327 $'You arE Very Smart'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 0 $'123'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 266 $'ABCD'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 0 $'abcd'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 372 $'HELLOworld'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 0 $':;<=>?@[\\]^_`{|}~'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 414 $'ABC123def456GHI'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 266 $'  A  B C  D  '
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 396 $'UPPER'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 0 $'lowercase'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 65 $'Ab56'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 0 $'lowrcase'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 414 $'ABC123def45l6GHlowrcaseI'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 0 $'1123'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 414 $':;<=>?@[\\]^_`{ABC123def456GHI'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 372 $'HELLOworrld'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 0 $'lowercalowercasese'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 266 $'  A  B C  D '
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 266 $'  A   B  C  D '
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 65 $'1Ab56cacbcd23'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 372 $'HELrLOworrld'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 266 $'1123ABCD'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 414 $'12:;<=>?@[\\]^_`{|}~ABC123def456GHI3'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 65 $'Ab556'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 0 $'112lowercalowercasese3'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 0 $':;<=>?@[\\]^_`{_|}~'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 0 $'lowercase123'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 266 $'  A   B  C  D 23'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 200 $'  A  C  D '
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 65 $'1Ab56caacbcd23'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 200 $'   A  C  D '
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 638 $'HELLOworld  A  B C  D  '
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 372 $'HELLrOworrld'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 0 $'112lowercalowercasese31123'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 680 $'abcd1123A12:;<=>?@[\\]^_`{|}~ABC123def456GHI3BCD'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 266 $'  A   B  C   D '
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 65 $'abc1Ab56cacbcd23d'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 744 $'HELrLOworrlHELLOworld'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 478 $'UPPRER'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 549 $'abcd1123A1C123def456GHI3BCD'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 333 $'  A  B CC  D '
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 0 $':;<=>?@[]\\]^_`{|}~'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 0 $'lowercasese31123'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 466 $'  A  B   A  C  D  C  D  '
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 266 $'  A   B C  D '
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 638 $'  AHELrLOworrld   B C  D '
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 200 $'  A   C  D '
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 65 $'abc1Ab56cacd23d'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 466 $'  A   B    A  C  D C  D 23'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 529 $'  A   B       A  B C  D A  C 3'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 334 $'DABCD'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 599 $'  A    A   B C  D B CC  D '
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 680 $'abcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def456GHI3BCD'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 65 $'lowercalowe1Ab56caacbcd23casese'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 686 $'AB  A  C  D C123def456GHHI'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 0 $'lowrcacse'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 0 $':;<=>?@[]\\]^_`{|'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 904 $'  AHELrLOwo  A   B  C  D d   B C  D '
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 266 $':;<=>?@[]\\]^_`  A  B C  D  {|}~'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 1209 $'  :;<=>?@[\\]^_`{ABC123def456G  A   B       A  B C  D A  C 3HIA  B C  D '
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 680 $'abcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def4lowercase56GHI3BCD'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 487 $'ABC123deIf456GHI'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 904 $'  AHELr1123ABCDLO   B C  1D '
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 414 $':;<=>?@[\\]^:_`{ABC123def=456GHI'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 478 $'  :;<=>?@lC 3HIA  B C  D '
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 0 $'112lowercaercasese31123'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 247 $'UPR'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 0 $'alowerwercasese'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 904 $'  AabcdHELr1123ABCDLO   B C  1D '
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 946 $'abcd1123A12  A  B C  D  :;<=>?@[\\]^_`{|}~ABC123def456GHI3BCD'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 414 $'ABC123def:;<=>?@[\\]^_`{|}~456GHI'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 482 $':;<:;<=>?@[\\]^:_`{ABC123def=456GHID  {|}~'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 638 $' HELLOworrld A   B  C   D '
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 904 $'  AabcdHELr1123ABCDLO   BC  1D '
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 437 $'abc1HELLOworrldAb56cacbcd23d'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 904 $':;<=>?@[]\\]^_`{  AabcdHELr1123ABCDLO   BC  1D |}~'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 65 $'1Ab56ca1cbcd23'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 554 $'H:;<:;<=>?@[\\]^:_`{ABC123def=456GHID  {|}~'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 466 $'  A   B    A  C  D  C  D 23'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 1318 $'abcd1123A12:;<=>?@[\\]^_ HELLOworrld A   B  C   D `3{|}~ABC123def456GHI3BCD'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 0 $'lowercasese23'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 1540 $'  :;<=>?@[\\]^_`{ABC123def456G  A   B    A   A  B C  A   B  C  D 23  D A  C 3HIA  B C  D '
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 638 $'112lowercalow HELLOworrld A   B  C   D ercasese3'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 200 $'   A abcd C  D '
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 902 $':;<:=>?@AB  A  C  D C123def456GHHI6GHI'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 1167 $'ABC123deabcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def4lowercase56GHI3BCDIf456GHI'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 878 $':;<:;<=>?@[\\]^:_`{ABC123def=456GHID  UPPER{|}~'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 466 $'  A   B   A  C  D  C  D  '
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 638 $'112lowercalrow HELLOworrld A   B  C   D ercasese3'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 560 $'URPPRER'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 1475 $'l    :;<=>?@[\\]^_`>{ABC123def456G  A   B       A  B C  D A  C 3HIA  B C  D A   B  C  D 23owercase'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 266 $'  A   B  C   D'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 414 $'12:;<=>?@[\\`]^_`{|}~ABC123def456GHI3'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 1382 $'  :;<=>?  AabcdHELr1123ABCDLO   BC  1D lC 3HIA  B C  D '
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 0 $'lowercalowesle'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 572 $'HELL   A  C  D Oworld'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 479 $'ABC123def1Ab56ca1cbcd23456GHI'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 1383 $'ABC123def1Ab56ca1cbcd  AabcdHELr1123ABCDLO   BC  1D 23456GHI'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 0 $':;<=>?@[\\]^_`{;_|}~'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 1165 $'  A   B    AHELr1123ABCDLO   B C  1D   AAb556'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 1276 $'HEL  AHELrLOwo  A   B  C  D d   B C  D LOworld'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 269 $'1A$Bc&Def3@F'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 1197 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 3975 $'THISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 2015 $'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 5624 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 2262 $'HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 8118 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 2089 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 1401 $'tHisIsaCrazyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 84 $'This\nis\ta\ttest\twith\nnewlines\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 0 $'with'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 686 $'tHisIeLENTERS'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 0 $'and'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 0 $'tabs'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 3975 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 1483 $'tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 6325 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 8202 $'witWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 0 $'is'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 6064 $'THISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 2603 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 0 $'newlines'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 2015 $'ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 0 $'a'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 6970 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 7371 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 0 $'ttabs'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 9454 $'tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 10945 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESACES'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 4865 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 9974 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 84 $'This'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 2330 $'aHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 8498 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 10207 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 1736 $'tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERS'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 84 $'Thhis'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 10785 $'ABCDEtHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSFGQRSTUVWXYZnewlines'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 13826 $'witWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 6954 $'12345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 2015 $'ABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesand'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 2189 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 2603 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 7639 $'aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 3212 $'ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 7887 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 5542 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesandY?IHopDeYOURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 84 $'Thshisd'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 1734 $'tHisRIsaCrazyMiXofUPwitWOWTHIttabs.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 8586 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 0 $'newlwines'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 7042 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 7054 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 9232 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 84 $'newlinThhis'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 10058 $'ThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 4932 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTCODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 4865 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 84 $'This\nis\ta\ttest\twith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 11728 $'aaaaaABCDEFGHIJKLMNOPQRWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.STUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRZ'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 7279 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 14182 $'THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890RINGWITHMANYUPPERCASELETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 1818 $'tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2015 $'iABCDEFGHIJKLMNOPQRSTUVWXYZs'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 10293 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 10133 $'ABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesand'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 2099 $'ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 5701 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 9798 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 12736 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5tABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesand4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 8655 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 4382 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thRy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sis5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 10300 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 15355 $'aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 8122 $'aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 11951 $'tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 11660 $'tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 3813 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 371 $'JZApAM'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 14342 $'nWOWTHISISSUCHALONGSLTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESASELETTERS.ewlinThhis'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 11404 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 6414 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 4552 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 0 $'newines'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 2092 $'ABCDEFGHIJKLMNOPMQRSTUVWXYZnewlines'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 448 $'JZMApAM'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 1401 $'tHisIsaCrazyMiXofUPPERandloWercaseLENaTERS'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 4570 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 2272 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 131 $'12345AB0'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 6718 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 10473 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.PPER1A$Bc&Def3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 1314 $'tHisIsaCrazyMiXofUPPERandseLENTERS'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 1736 $'tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaseLENTERS'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 2189 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n55t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 6426 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 233 $'weeZIF'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 84 $'This\nis\ta\ttest\twith\nnewlines\tasns'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 525 $'12345UVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 2195 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5n'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 1705 $'ABCDEFGHIJKPQRSTUVWXYZnewlines'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 2272 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 3813 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 1481 $'tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERS'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 10056 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 7890 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 4688 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 9541 $'tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVEWRFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 240 $'bsSPbpM'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 2173 $'12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 10384 $'THISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 84 $'isThis\nis\ta\ttest\twith\nnewlines\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 612 $'12345UVWXYZ678W90'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 10544 $'newlinThhiTHISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 11254 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 17254 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOS12345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890PACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 15779 $'WOWTHISIStHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 1267 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 6809 $'T12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesandOSPACES'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 1680 $'ansFGHIJKLMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 10377 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOMWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 84 $'Thhihs'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 1571 $'tHisRIsaCraXzyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 84 $'This\nis\ta\ttest\twith\nnewleines\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 131 $'12345AB20'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 1736 $'tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLaENTERS'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 7971 $'TtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 4841 $'witWOWTHISISSUCHALOOREVENALARGBUFFER.ITASJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 14268 $'THISISALONGSTRIN12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890GWITHMANYUPPERCASELETTisERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 5617 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTUUVVVVWWWXXXYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 11399 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.QQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 84 $'newiThhisnes'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 10547 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 8528 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGiABCDEFGHIJKLMNOPQRSTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 5802 $'tHisOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 379 $'rpaKTAnTG'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 5699 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 4082 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 4447 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 1680 $'ansFGHIJKLMNOPQRSTUVWXYZnewind'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 243 $'bsPSPbp'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 4422 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis\nis\ta\ttest\twith\nnewlines\tasnsZ67890'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 390 $'mPZHOE'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 3986 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 0 $'ans'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 84 $'isThis'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 4942 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 11254 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 9981 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 10625 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 2167 $'ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQDRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 1748 $'ansFGHIJKLMNOPQDRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 444 $'rpaKTAnTAG'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 8362 $'aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 3121 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 3714 $'ABCDEThis\nis\ta\ttest\twith\nnewliTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 454 $'rpaKKTAnTG'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 84 $'This\nis\ta\ttest\twith\nnewleidnes\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 4332 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 11729 $'tHisIsaCrazyMABCDEFGHIJKLEMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 612 $'new12345UVWXYZ678W90ines'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 0 $'whitth'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 269 $'1A$Bc&Dandef3@F'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 6249 $'aaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 7279 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 6499 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 4949 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nThhis'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 13770 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERaTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACESseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 11385 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 267 $'1XYZ67890'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 5882 $'newlinThhiTHISITh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.s'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 21716 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 4060 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNJOTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 16589 $'12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 84 $'Thhhihs'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 2272 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 1799 $'aaaaabbbbbbccccccddKdePQQQQVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 1483 $'tHisRIscaCrazyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 6173 $'ansFGHIJKLaHELLOthereWHATareYOUdoingTODAABCDtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dYZnewlind'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 10447 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOMWFTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 4552 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5S5T5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 10056 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 6505 $'12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 2262 $'HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELtL.'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 6800 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFRUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 1512 $'ABCDMNOPMQRSTUVWXYZnewlines'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 84 $'This\nis\ta\ttest\tw\tith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 0 $'ad'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 10360 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIrpaKTAnTGsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 0 $'newleidnes'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 4499 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 6984 $'Th!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 9911 $'aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 10952 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 2089 $'whitth12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 2942 $'12345ABCDEFGH12345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 4082 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.d'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 10731 $'12345UVtHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.PPER1A$Bc&Def3@FandloWeBrcaseLENTERRS78W90'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 7418 $'newlinThhiTHISISALONThis\nis\ta\ttest\twith\nnewlines\tasnsSWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 131 $'wh12345AB20itth'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 10367 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISCISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 4408 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 3769 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 3440 $'whitth12345ABCDEThis\nis\ta\ttest\twith\nnewlines\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 8650 $'ansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewind'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 5641 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 3458 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5tERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 3927 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 5421 $'tHisOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 1285 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 4694 $'12345UVWXYZaHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.dW90'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 2099 $'ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 10046 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5tH5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 11353 $'tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 8239 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5tTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 199 $'1A$Bc&Dandef3'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 27214 $'12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 90 $'asnsZ67890'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 1820 $'tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsLENTERS'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 0 $'neewines'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 0 $'neewinees'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 11931 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.eLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 5701 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 10187 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 244 $'ZGxrhSo'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 5574 $'WOWLONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 5765 $'12345B20aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 2351 $'HELLOthereWHATareYOUdoingTODAY?IHYopeYOURdayISgoingWELtL.'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 1220 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 10367 $'THISISALONGSTRandINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISCISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 13484 $'ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 4499 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 5304 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKisKKKLLLLMMMMNNNNOOOOPPPQTTUUVVVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 84 $'Thins\nis\ta\ttest\twith\nnewlines\tasns'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 6173 $'ansFGHIJKLaHELLOthereWHATareYOUdoingTODAABCDtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm55g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dYZnewlind'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 6148 $'This\nTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESis\ta\ttest\twith\nnewleidnes\tdand\ttabss'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 1279 $'tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaisThis'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 11458 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATIareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 66 $'1234B20'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 6102 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYTansFGHIJKLiMNOPQRSTUVWXYZnewlindhis\nis\ta\ttest\twith\nnewlines\tasnsZ67890'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 84 $'newisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsines'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 8026 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPTHISISALONGCESACES'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 84 $'nenewiThhisneswlwines'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 6064 $'THISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESis'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 0 $'test'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 2272 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 12321 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANmPZHOEYUPPERCASELETTERS.eLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 12299 $'ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 2262 $'HELLOthereWHATareYOUdoingTODAY?IHopeYOURdaeyISgoingWELL.'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 1401 $'tHisIsaCroazyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 5701 $'newlwineaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZs'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 10366 $'12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 14543 $'12345ABCDEFGHJIJKLMNOPQRSTUVTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nsn5t5M5t5nTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 2272 $'newlinesTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5neewinesthytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 4955 $'1X6YZ6789ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n0'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 4678 $'aaaaabbbbbbccccccisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 16373 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPWOWLONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.ACESWOWTHISCISSUCHALONGSTRINGIWONDEABCDMNOPMQRSTUVWXYZnewlinesLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 15062 $'THISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFaaaaabbbbbbccccccisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 24613 $'tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 2358 $'1A$Bc&Dand12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890f3@F'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 1925 $'HELLOthereWHATODAY?IHopeYOURdayISgoingWELtL.'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 3847 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dans'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 4644 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 1750 $'tHisIsaCrazyMiXofUPPER1A$Bcef3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 3769 $'whitth12345ABCDEFGHJIJansFGHIJKLMNOPQRSTUVWXYZnewlindKLMNOPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 32866 $'12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890bbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 2966 $'tHisRIscaCrazyMiXofUPPERandloWetHisRIsaCrazyMiXofUPPERandloWercaseLENTERSrcaseLENTERS'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 0 $'ithwlwiwnes'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 4644 $'aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 7371 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5ncm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 37365 $'tHisIeLENTERTh!s!s$0nly4t3s12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890bbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890t!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 3558 $'aaaaabbbbbtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSVVVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYYYZZMZ'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 1007 $'ABCDEFGHIJKLMisThiswlinesand'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 10719 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2whitth12345ABCDEThis\nis\ta\ttest\twith\nnewlines\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 6850 $'tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlindTSJUSTSOMANYELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 24686 $'tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 14291 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 4091 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dansZGxrhSo'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 1398 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t12345AB05Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 0 $'w'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 0 $'dad'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 29955 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5tTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OSPACESNDNOSPACES5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 6585 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 4165 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5tS5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.d'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 21792 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 2099 $'ABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesThis'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 24770 $'tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPEThinsRCATERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 444 $'rpaKTAnnTAG'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 20184 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESt5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 3296 $'ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5Tn5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 0 $'ww'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 10418 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 419 $'ABCDEThis'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 7279 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 541 $'tabsLENTERS'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 0 $'neweines'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 3192 $'Th!s!HELLOthereWHATODAY?IHopeYOURdayISgoingWELtL.s$0nly42t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 11426 $'tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITIWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 8586 $'newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSes'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 16692 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCH12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890ALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 6500 $'12345ABCDEFGHJIJKLMNOPQRSTUVJWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 7673 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5S5T5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 0 $'ii'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 9992 $'THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWO1NDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 445 $'JZAJpAM'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 7097 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t12345AB05Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 8601 $'tHisRIzyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 9645 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 5542 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJ2345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890NNNNJOTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 84 $'Tishhhihs'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 13782 $'tHisRIsaCrazyMiXofUPPERandABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 11404 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t123454ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 12283 $'aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHaaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 80 $'xP'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 12695 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 84 $'Thinsn\nis\ta\ttest\twith\nnewlines\tasns'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 622 $'12345ABCDEFGHJ'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 8662 $'tHisRIsaCrazyMiXofLUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 3021 $'whitth1s\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 11804 $'ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 16667 $'12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISNISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 16390 $'newl12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisines'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 24696 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERTS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 853 $'12345ABCDEFGHJIJThis'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 131 $'212345AB20'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 4499 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sns5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 6146 $'THISISALONGSTRINGWITHMANYUPPERCASEL12345ARBCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 5039 $'Tishhhih1X6YZ6789ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n0s'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 32082 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZ12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890ZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 12140 $'12345ABCDEFGHJIJKLMNOPQRSTU12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 87 $'1678W90'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 3035 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 9714 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVEENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 518 $'123FGHJIJThis'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 6229 $'tHisIsaCraaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZThisERS'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 0 $'btabs'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 15508 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITIWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 488 $'ABCEDEThis'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 1483 $'tHisRIscaCrazyMiXofUPPERandloWercaseLENTERSd'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 25088 $'ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5Tn5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 4408 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn15t5M5t5nUVWXYThis'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 2195 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TdadS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5n'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 1182 $'tHitWOWTHIttabs.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 2272 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m55t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 3021 $'whitth1s\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$-0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 5664 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENtHisRIscaCrazyMiXofUPPERandloWercaseLENTERSdeLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 244 $'ZGxrhS'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 24697 $'This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 26466 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5newlinThhiTHISITh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.sCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 84 $'Thshissd'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 313 $'dmFWhHwdrnenewiThhisneswlwines'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 13123 $'aaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nYYYZ'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 4013 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 7870 $'newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 14367 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPLPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 7981 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWCELLTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 13938 $'THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890RINGWITHMANYUPPERCASELETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 9536 $'tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYRUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 14026 $'tHisRIsaCrazyMiXofUPPERandABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDZGxrhSoeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 8065 $'tHisRIzyMiXofUPHALONGSTRINTGIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 525 $'112345UVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 9790 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVEENALARGBUFFER.ETef3@FaLndloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 10546 $'WOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 0 $'tabsines'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 7639 $'wwaaaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZd'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 2271 $'ansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 7279 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SithS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 4932 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nZGxrhS'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 320 $'bPsSPbpM'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 7727 $'wwaaaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggXHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZd'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 695 $'12345ABCDEFGHJIs'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 84 $'Tishs'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 1862 $'rpaKTtHisRIscaCrazyMiXofUPPERandloWercaseLENTERSdAnTG'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 4773 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5Ut5n'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 2284 $'ABCDEFGHIJKLMNOPQRSTUVWXYZn1A$Bc&Def3@Fewlinesand'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 4091 $'aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5nn5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dansZGxrhSo'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 66 $'12345B20'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 5926 $'aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSSTTTTUUVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nZZ'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 1512 $'ABCDMNOPMQRSTUVWXYZinewlines'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 0 $'newleines'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 0 $'dand'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 18750 $'12345Th!s!s$0nly4t3st!sng-1&2d%3*4@5_c@5ESnWOWTHISISSUCHALONGSLTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESASELETTERS.ewlinThhis.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 15236 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5WmaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 6585 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t55Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 21312 $'THISISALONGSTRINGneewinesWITHMThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 9645 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdaoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@eFandloWeBrcaseLENTERRS'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 10881 $'12345ABCDEFGHJIJKLMNOIGPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASErpaKTAnnTAGLETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 8102 $'tHisRIscaCrazyMiXofUPPtHisIsaCraaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZThisERSloWercaseLENTERSrcaseLENTERS'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 419 $'whitth12345ABCDEThis'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 20602 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRIWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.NGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 12600 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL1ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SithS5t5v5t5sn5t5M5t5nVWXYZ67890ETTERSANDNOSPACESNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 25422 $'ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tanaaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nYYYZsFGHIJKLiMNOPQRSTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 15635 $'1A$Bc&Dandef3aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHQHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 13836 $'12345Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERaTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACESseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nB20'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 12873 $'aaaaaABCDEFGHIJKLMtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThisNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 12479 $'aaaaaABCDEFGHIJKLMtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThisNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 11084 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sTh!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 5645 $'aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 1680 $'ansFGHIJKLMNOPQRSTUVnWXYZnewind'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 17441 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5WmaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nzyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 4725 $'aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 2554 $'aaaaNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 2279 $'HELLOthereWHATareYOUdoingTODAY?IHYopeYOURdayThinsgWELtL.'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 1812 $'tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandlLoWeBrcaseLaENTERS'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 13938 $'Th!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn512345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890t5M5t5n'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 240 $'MSrP'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 1751 $'ansFGHIJKLMNOPQRSTUVWXYZnewliGnd'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 7954 $'newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5tT5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 2189 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5a_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 7583 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLtabsLENTERSMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 13412 $'newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPaHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesandY?IHopDeYOURdayISgoingWELL.dPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 18179 $'12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISNISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMAABCDMNOPMQRSTUVWXYZinewlinesNYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 5367 $'tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloansFGHIJKLiMNOPQRSTUVWXYZnewlindXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisinesWeBrcaseLaENTERS'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 0 $'mw'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 6847 $'123O45Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nABCDMNOPMQRSTUVWXYZinewlinesOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 34342 $'This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4KtHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 3897 $'newTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M!5t5nlinThhis'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 6934 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5nENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 602 $'Tihshhhi123FGHJIJThishs'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 3562 $'tabsLEasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890NTERS'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 17071 $'THISISALONGSTRINGWITHMANYUPaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nSTTTTUUVVZZPERCASEL12345ARBCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 4942 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLfENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 454 $'rpaKnKTAnTG'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 24775 $'This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTNERS\ta\ttest\twith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 0 $'btab'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 84 $'This\nis\ta\ttelst\twith\nnewlines\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 1896 $'tHisIsaCrazyMiXofUPPLER1A$Bc&Decf3@FandloWeBrcaisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsLENTERS'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 6469 $'THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLtabsLENTERSMNOPQRSTUVWXYZ67890ETTHERSANDNOS'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 244 $'rZGxrhS'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 17281 $'newlinThhiTHISITh!s!s$0nly4t3sHELLOthaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.QQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.s'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 197 $'12345BAB0'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 4877 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TSt5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 5616 $'aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJJ2345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890NNNNJOTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 3146 $'THISISALONGSTRINGWITHMANYweeZIFRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 3769 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJKLMNOPQRSTUVWXYZ678'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 538 $'rTpaKnKTAnTG'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 14555 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALOtHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sns5t5M5t5nv5t5sn5t5M5t5nSNGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 463 $'aHSgoingWELL.d'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 6484 $'asnsSWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 11235 $'ansFrpaKTAnnTAGGHIJKLMNOPQRSTUVnWXYZne12345UVWXYZ678newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSes90wind'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 10262 $'tHisRIsaCrazyMiXofUPwitWOWTHIttabs.Wercas12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGiABCDEFGHIJKLMNOPQRSTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890eLENTERS'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 0 $'rnao'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 20184 $'THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATarteYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESt5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 9974 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t55n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 10221 $'aaaaMaABCDEFGHIJKABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlindLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 3021 $'asnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 0 $'tabss'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 7489 $'tHisIsaCrazyMABCDEFGHIJKLMNWOWTROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 285 $'rpAnTAG'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 7379 $'tHisRaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLSSTTTTUUVVVVWWWXXXYYYZZZIsaCrazyMiXofUPwitWOWTHIttabs.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 5417 $'12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTER7890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 2347 $'tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATarERRS'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 7672 $'witWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCERS.'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 13851 $'T12345ABCDEFGHJIJKLMTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACESNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesandOSPACES'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 11846 $'aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHaaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 84 $'Thins\nis\ta\ttest\twith\nnewlisnesns'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 9483 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 7234 $'tHisRIzyMiXofUPHALONGSTRINTGIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRER.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 2798 $'aaaaNNZGxrhSOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 609 $'rGTpaKnKTAnTG'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 3446 $'12345B20aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 15068 $'aaaaMaABCDEFGHIJKABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5Ut5nUVWXYZnewlindLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZJZ'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 15045 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.S'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 3119 $'aaaaabbbbbbccccccdddeThis\nis\ta\ttest\twith\nnewleines\tand\ttabseefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 24697 $'This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOW5THISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 20268 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGABCDEtHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSFGQRSTUVWXYZnewlinesSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 2167 $'ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQDRSiTUVWXYZnewlind'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 1266 $'aaaaMaABCDEFGHIJKABCDEThis'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 84 $'hTiishhhihs'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 6847 $'123O45Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nABCDMNOPMQRSTUVWXYZinesOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 11798 $'tHisERIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIsaCrazyMiXofansFGHIJKLMNOPQDRSiTUVWXYZnewlindUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 7426 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 24561 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITORORTHISISALONGSTRIN12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890GWITHMANYUPPERCASELETTisERSANDNOSPACESEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 15432 $'aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNMNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 25964 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5tThis\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 10636 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmY5g55gn5t5Th5t5yn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 84 $'Thins'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 1975 $'aaaYaabbbWbbbccccccddKdePQQQQVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 4097 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnThins\nis\ta\ttest\twith\nnewlisnesnsewindIJRKLMLNOPQRSTUVVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 2633 $'aaaaNNOOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 10750 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n512345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONG5STRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 14088 $'ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5ABCDEFGHIJKLMNOPQRSTUVWXYZn1A$Bc&Def3@Fewlinesandt5v5t5sn5t5M5t5nRSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 4688 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t25v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 153 $'nRGf'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 1113 $'tHitWOWTHIttabs.WercaseLENTRS'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 10157 $'Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0 $'an'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 17112 $'ThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nv5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 2633 $'aaaOaNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 7107 $'ansFrpaKTAnnTAGGHIJKLMNOPQRSTUVnWXYZne12345UVWXYZ678newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLPERCASELETTERS.WercaseLENTERSes90wind'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 32166 $'Th!s!s$0nly4t3sTt!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZ12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890ZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 538 $'TrpaKnKTAnTG'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 4396 $'12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVWXYZ67890mOPZHOE'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 168 $'ThshissTd'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 1267 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSbtab5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 4849 $'ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nZGxrhttabs'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 12070 $'12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHATh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 5708 $'hTiishhhiaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZhs'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 463 $'LjZfMMKsDj'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 0 $'aithand'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 14923 $'Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 15123 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th55t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNONOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.S'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 32556 $'tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYnewasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnesWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 15845 $'tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sTh!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5sThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnIewlines5shr5t5SS5t5v5t5sn5t5M5t5nhr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 22500 $'12345ABCDEFGHJIJKLMNOPQRSTU12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIrpaKTAnTGsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSt5n5t5Ar5t5pn5t5shr55t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 84 $'Ths'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 686 $'ABCDEwhitthXYZnewlinesThis'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 2437 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar55t5M5t5n'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 0 $'bans'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 20030 $'WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t55n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 0 $' '
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 204 $' aBcDeF12* '
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 198 $'ABCabc'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 65 $'A'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 0 $'hellothere'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 0 $'abc'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 198 $'ABC'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 2099 $'AThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 4059 $'THISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 2034 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 3822 $'THISISALONGSTRINGWITHMANYUPPERCASELERSANDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 1197 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 5311 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 9798 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 1725 $'ABCDEFKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 1680 $'tabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 3231 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 1197 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 3551 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 3500 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\n1A$Bc&Def3@Fnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 354 $'tabsWXYZ'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 1045 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 11897 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 1483 $'tHisIsaCrazyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 9798 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 0 $'witwh'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 1411 $'ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 7714 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSALONGSTRINGWITHMANYUPPERCASELETTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThisERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 9868 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 2183 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 1411 $'ttestsIsaCrazyMiXofRUzPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 1940 $'ABCDEFGHIJLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 1411 $'wittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSth'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 2183 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 2252 $'witwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 846 $'ttestsIsaCrazyMiXLENTERS'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 9881 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 1197 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 9959 $'withWOWTHISISSUCHALONGSTRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 7261 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 6852 $'WOWTHISISSUFCHALtabsBCDEFGHIJKLMNOPQRSTUVThisONGSTRINGIWONDERIFFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 299 $'uidRKhwDoJ'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 5624 $'witaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZh'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 4044 $'THISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 1804 $'ABCDEFKLMONOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 1844 $'tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 9881 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASESLETTERS.'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 890 $'12345ABCSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 2102 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 1314 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 4473 $'tabsWXTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThisAThisZ'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 10152 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 0 $'wiwth'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 0 $'dgtm'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 1759 $'ittabsBCDEFGHIOJKLMNOPQRSTUVThish'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 3946 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 4221 $'THISISALONGSTRINGWITHMANYUPPERCASSELETTOERSANDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 628 $'tteWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 2511 $'tHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERS'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 4030 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 2089 $'12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZ67890'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 503 $'tabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 451 $'ttestsIsaCrazyMiERS'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 2634 $'tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 149 $'AThis'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 798 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 1749 $'witwhtabsBCDEFGHIJKLMNOPQRESTUVThis'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 846 $'tettestsIsaCrazyMiXLENTERSstestt'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 1420 $'ittabsBCDEFGHIOJKLMNOPQRSsh'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 9952 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMTANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 2181 $'ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXYZThish'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 84 $'iThis'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 340 $'tabsbBCDEFs'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 2249 $'ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXDYZThish'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 2269 $'VtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 1933 $'tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 10390 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 4009 $'THISISALONGSTR12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890NDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 7183 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSDNOSPACES'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 1341 $'tabsBCDEFGHIJKLMNOPQRS'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 881 $'ittabsBCDEFGHIOQRSsh'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 5513 $'tabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 672 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 1562 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 5262 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 2269 $'VtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 12268 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 2877 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 7755 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUtabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 12758 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 681 $'wittestsIsaCrazyrcaseLENTERSth'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 2294 $'antabsWXYABCDEFGHIJLMNOPQRSTUVWXYZZd'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 7261 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELEcTTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 3946 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 5429 $'tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 2403 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 506 $'This\nis\ta\ttest\twith\nntestewlines\tand\ttabsWDXYZtabs'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 15652 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 5578 $'tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 10107 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 756 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 3694 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 9636 $'THISItHisIsaCrazyMiXofUPPERanAdloWerca12345ABCSTUVWXYZ67890seLENTERSStabsBCDEFGHIJKLMNOPQRSTUittabsBCDEFGHIOJKLMNOPQRSshVWXYZALONGSTRINGWITHMANYUPPERCASELEcTTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 503 $'stabsWXYAThisZa'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 10400 $'tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZ'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 4639 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 349 $'stabsWXThisZ'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 4540 $'tabsWXTHICSISALONGSTRINGWITHMANYUPPERCASELETTERSANDNhOSPACESThisAThisZ'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 5956 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 464 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 756 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5tt5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 1847 $'tabsWDXYZsaCrazyMiXofRUPPEWRandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 4025 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttOesst\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 1425 $'tabiThissBCDEFGHIJKLMNOPQRS'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 3247 $'tabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 1491 $'ttestsIsaCrazyMiXofRUPPERPandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 712 $'tteWeTrcaseLENTERS'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 12137 $'VtabsBCDEFGHIJKLMNOPQRSTUVThis\niWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 1764 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 798 $'wiTh!s!s$0nly4t3s5t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 2403 $'wiwtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 7329 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 269 $'1A$Bc&Def3@Fnewlines'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 12608 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 4792 $'tettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZazyMiXLENTERSstestt'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 2824 $'tabsBCDEFGHIJKLMNOPtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSQRS'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 712 $'tteWeTrcaseLeENTERS'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 349 $'stabsWXTisZ'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 3041 $'tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twitTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nh\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 7186 $'witaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nRRRSSSSTTTTUUVVVVWWWXXXYYYZZZh'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 2325 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZazyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 2877 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5tn5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 1197 $'witTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nh'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 2308 $'ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 5429 $'tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCraMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 13941 $'ABCDEFKLMONOPQRSTUVWXYVtabsBCDEFGHIJKLMNOPQRSTUVThis\niWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZZ'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 625 $'dgtmtteTrcaseLeENTERSm'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 0 $'tabstest'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 2193 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 14080 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 2081 $'ABCDEFGHIJKLMNOPQBRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 5459 $'ttestsIsaTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESCrazyMiXofRUzPPERIandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 846 $'tettsestsIsaCrazyMiXLENTERSstestt'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 968 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vn'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 1869 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nt5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 1128 $'tabsWDXYZazyMiXLENTERSstestt'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 10035 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 2634 $'ttabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZbs'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 1950 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 9877 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 1258 $'ttestsIsaCrazyMiXofRUPPERandloWercaseLENRS'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 12319 $'stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 3314 $'CtabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 13537 $'stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 11349 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5hwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.t5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5ts5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 2136 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewl5ines\tand\ttabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 10509 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 763 $'tettsestsIsaCrazyMiXLENTERtt'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 380 $'Th!s!s$0nly4t3st!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 2131 $'tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 2511 $'tetHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERSt'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 16024 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZZZ'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 957 $'12345ABCSTUVWCXYZ67890'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 269 $'1A$eBc&Def3@Fnewlines'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 2640 $'ittabsBCDEFGHIOJKLMNOPQRSTUVThishittabsBCDEFGHIOQRSsh'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 5143 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 3258 $'tabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 2114 $'tabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZ'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 1680 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 10406 $'withWOWTHISISSUCHALONGSTTh!s!s$0nly4t3st!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5nRINGIWONDMERIFITWILLOVERFLOWMYCTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 4116 $'tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZWRandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 21187 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 17499 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPEERCASELETTERS.THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVaWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 12219 $'VtabsBCDEFGHIJKLMNOPQRSTUVTRhis\nis\ta\ttest\twitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 0 $'s'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 7337 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 13311 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 7402 $'THISItHisIsaCrazyMiXoIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 3558 $'tabsWXTHICSISALONGSTRINGWITHMANYUPPERCASELETTERisAThisZ'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 5511 $'tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twiRth\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCraMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 6420 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 1053 $'ABCQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 3361 $'ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWABCQRSTUVWXYZercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 11631 $'tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 0 $'ntestewlines'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 2178 $'12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 7475 $'THISItHisIsaCrazyMiXoIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 12947 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 11065 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 1390 $'witabsiYWXYAThisZTh!s!s$0nly4t3s5t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 3839 $'tabsBCDEtHisIsaCraztabsiYWXYAThisZyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 593 $'tabsWXYAThisZZ'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 914 $'This\nis\ta\ttest\twith\nntestestabsWXThiAThiswlines\tand\ttabsWDXYZtabs'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 2250 $'12345AHBCDEFGHJIJKLMN0OPQRSTUVWXYZY67890'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 1197 $'Th!s!s$0tnly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 2461 $'TATihiABCDEFKLMNOPQRSTUVWXYZstabsWXYAThisZa'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 5484 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5mstabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 11737 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 7416 $'THISItHisIsaCrazyMWiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 1830 $'witwhtabsBCDEFGHIJKLMNOPQRESQTUVThis'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 14590 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITtettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZazyMiXLENTERSstesttSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 9558 $'tetHTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSaaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ5t5v5t5sn5t5M5t5nLENTERSt'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 7438 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 7175 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNPACES'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 9598 $'THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 13301 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZ'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 82 $'wiRth'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 475 $'tabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 4639 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 10290 $'tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 5578 $'tHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 25208 $'AThis\nis\ta\ttest\twithtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTaERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 13381 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSFTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 12308 $'VtabsBCDEFGHIJKLMNOPQRSTUVTRhis\nis\ta\ttest\twitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVYERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 14707 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQitAThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 5552 $'tabsWXYAThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 8402 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVEaCrtabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 2325 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZazyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5ttest5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 11349 $'tabsTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5hwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.t5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5ts5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 4625 $'tabsWDXYZsaCtetHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERStrazyMiXofRUPPERandloWercaseLENTERSsWXYZ'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 3919 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5ttabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1148 $'tabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 13530 $'twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.twitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWABCQRSTUVWXYZercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 17676 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCAtetHTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSaaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ5t5v5t5sn5t5M5t5nLENTERStSELETTERS.'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 289 $'tabsbBiThisEFs'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 18032 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThtabsbBCDEFsissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\tWOWTHISISSUFCHALtabsBCDEFGHIJKLMNOPQRSTUVThisONGSTRINGIWONDERIFFFER.ITSJUSTSOMANYUPPERCASELETTERS.a\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttetHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSst\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 2718 $'ttabsttestsIsaCrTazsyMiERSBCDEFGHIJKLMNOPQRSTUVThiest\twith\nnewlines\tand\ttabsWXYAThisZbs'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 4112 $'itTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIOQRSsh'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 13461 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSFPTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 11409 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 337 $'1A$Bc&Def3@FnewliDnes'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 592 $'tabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 879 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5n5t5Ar5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 4079 $'tabsWDXYCZsaCraMiXofRUPPERandloWercaseLEwitwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZNTERS'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 5636 $'tabsWXYATThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 6403 $'THISISALONGSTRINEGWITHMANYUPPERCAtabsBCDEFGHIJKLMNOPtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSQRSERSANDNOSPACES'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 784 $'ittabsBCDEFGHIOJKh'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 11631 $'wtabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwth'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 340 $'atabsbBCDEFs'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 7012 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nt5yn5thy5ht5t5S5t5b5t5m5t5nm5tK5t5ms55t5m5t5n5t5r5testt55s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 503 $'tabsWXYAThisZa'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 12491 $'wiTh!s!s$0nly4t3st!ng-1&2%tteWercaseLENTERS3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 1197 $'Th!s!s$0tnly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5nff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 640 $'tabiThissBCDEFGHI'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 12886 $'THISItHisIsaCrazyMiXoTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5mstabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 10460 $'tabsWXYAThisZwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVYERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 10461 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFGER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 2816 $'tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 5288 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQitAThis'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 1082 $'HELLOthereOURdayISgoingWELL.'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 2083 $'itTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 3227 $'tabsBCDEFGHIJKLJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 11209 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVwittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSthThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 672 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55v5t5sn5t5M5t1A$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 2451 $'tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 8683 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttTHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 8471 $'12345ABCDEFGHJIJKLMN0OPQRSTUVWtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThisXYZY67890'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 503 $'tabsWXYAThisZwlines'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 4742 $'tabsBCDEFThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 11514 $'ABCQRSTUVWwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFGER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZXYZ'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 9511 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITtettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 11148 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 19877 $'stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 1999 $'ABCDEFGHIJKLMNOPQBSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 10290 $'tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwth'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 3314 $'CtabsBCDEtHisIsaCrazyMiXofRUPPERawitestthndloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 1825 $'tHisItabbsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 2370 $'tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\tteAThisZ'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 14707 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILAThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 3946 $'tabsBCDEFGsHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 11409 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 1411 $'ttestsIsaCrarzyMiXofRUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 4807 $'tabsABCDEFThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 4759 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\ta\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 11720 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 327 $'WpMhOT'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 3966 $'tabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 12055 $'WOWTHISISSUCHALONGSTRINGI12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890WONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 11108 $'tabswithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTEROS.WXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 217 $'yxGNyD'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 11956 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEABCDEFKLMONOPQRSTUVWXYZFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 6854 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0ttabsttestsIsaCrTazsyMiERSBCDEFGHIJKLMNOPQRSTUVThiestnly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 17221 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGwitaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nRRRSSSSTTTTUUVVVVWWWXXXYYYZZZhIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 19961 $'stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOTPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 32824 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 1830 $'witwhtabsBCDEFGHaIJKLMNOPQRESQTUVThis'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 14583 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMtabsWXYAThisZaNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 2294 $'antabsWXYABCDEFGHIJLMaNOPQRSTUVWXYZZd'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 22045 $'tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwth'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 899 $'tabsWXYAThisZNTERS'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 84 $'Thiwitestths'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 5793 $'witwhtabsBCDEFGHITHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESJKLMNOPQRESTUVThis'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 11277 $'tabsBCDEtHisIsaCraztabsiYWXYAThisZyMiXofRUPPERastabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZndloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 2020 $'atabstabsBCDEFGHIJKLMNOPQRSTUVThisbBCDEFs'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 84 $'This\nis\ta\ttestnes\tand\ttabs'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 13381 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONFDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 2798 $'witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 3767 $'tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDX'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 11643 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZCDEFGHIJKLNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 82 $'wiRith'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 1176 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5tteWercaseLENTERSDef3@F5n'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 17702 $'tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThisUVThisLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 2104 $'ttestsIsaCrazyMiXofRUzPPERandloWercaseLENtettestsIsaCrazyMiXLENTERSstesttRS'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 2632 $'Th!s!s$0nly4t3switwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZt!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 4258 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabAThis'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 11970 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 2947 $'witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!nng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5mAThis5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 299 $'uidRKohwDoJ'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 14325 $'withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPEERCASELETTERS.THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVaWXSPACES'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 2798 $'witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TSn5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 456 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t$Bc&Def3@F5n'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 15037 $'12345ABCSTUVWCXAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZYZ67890'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 4029 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 14812 $'THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 8585 $'tabwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t55M5t5ns\tand\ttabsWXYAThisZstest'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 846 $'tettestsIsaCrazyMiXLENTERSsteestt'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 3315 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 10157 $'tabsiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbBiThisEFs'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 8628 $'tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 7951 $'tabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 9433 $'tabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 2129 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYZYZ67890'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 3637 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmV5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 3258 $'stabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 4639 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\tt5est\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 623 $'tettrazyMiXLENTERtt'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 2022 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYHZ'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 8760 $'witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttTHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5Mn5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 4362 $'withWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 0 $'newl5ines'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 8230 $'Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5tTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONOGSTRINGWITHMANYUPPERCASELETTERSDNOSPACES5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vn'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 0 $'t5est'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 3814 $'wittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSthwiwtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 5377 $'ttestsIsaCrazyMtabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZiXofRUzPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 14177 $'stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDtabiThissBCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 1095 $'tabstabsWXYAThisZiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 0 $'i'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 1045 $'tabsWDXYZazyMiXLENTERstestt'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 12591 $'WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsWXTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThisAThisZ'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 4790 $'witwhtabsBCDEFGHIJKLMNOPQRESTUVThistabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 19684 $'THISItHisIsaCrazyMWiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 9486 $'aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBSTUVThis'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 14073 $'withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENtabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 16506 $'tabsBCtabiThissBCDtAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZabiThissBCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 4845 $'tabstabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZWDXYZsaCrazyMiXofRUPPEVtabsBCDEFLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 1766 $'VtabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 23725 $'tabsBCDEFGHIJKLMNOPtesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwthQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 451 $'tteststIsaCrazyMiERS'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 17784 $'tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDRIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThisUVThisLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 11148 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 5498 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYZabiThissBDCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 14164 $'ThAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZis'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 11817 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 3644 $'tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twiRNTERS'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 3906 $'THISISALONGSTRINGWITHMANYUPPERCTASELERSANDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 340 $'tabsbBCDEF'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 1184 $'tabstabsWXYAThisZiYWYXYAThisZ'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 2325 $'wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZarzyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 3971 $'ATHISISALONGSTRINGWITHMANYUPPERCTASELERSANDNOSPACESThis'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 2710 $'tabsWDXYZ5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5tn5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t55M5t5ns'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 4209 $'wittestsIsaCrazyMiXofRUPPERandloWercawitwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TSn5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThisseLENTERSth'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 16660 $'newlintabstesteTh!s!s$THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 2572 $'Th!s!s$0nly4t3st!Sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmV5g55gn5t5ThTh!s5!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 18821 $'AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNTHISItHisIsaCrazyMiXofUPPEHRandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 2186 $'HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWEL.'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 503 $'tabsWXYAThisZwli'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 6349 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 2084 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 21489 $'tHisIstesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTaERS.aCrazyMiXofUPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 2077 $'ABCDEFGHIJNKLMNOPQBSTUVWXYZ'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 9467 $'tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5nt5v5t5sn5t5M5t5n\ta\ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZest\twiEth\nnewlines\ta\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 6634 $'tabsBCDEFGHIJKLMttestsIsaCrazyMiXofRUPPERPandloWercaseLENTERSNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5tt5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 8108 $'tabsWDXYZWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 10988 $'ittabsBCDwithWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.EFGHIOQRSsh'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 21438 $'Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwthM5t5'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 1364 $'tabsBCDEFTGHIJKLMbsWDXYZ'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 32824 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALA\nRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 6031 $'WOWTHISISSUCHALONGSTRINisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 305 $'ttestsIsaCrazRS'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 27060 $'newlintabstesteTh!s!s$THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSttabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 33327 $'stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALA\nRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYAThisZaZ'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 12139 $'WOWTHISISSUCHATLONGSTRINGI12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890WONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 2317 $'ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXDDYZThish'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 6406 $'tabsBCDEFGHIJKLMNOPQRSTUVWXYZOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 9868 $'iWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 24604 $'tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERStabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThisabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwth'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 5377 $'ttestsIsaCrazyMtabsBCDEFGsHIJKLMwitwhhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZiXofRUzPPERandloWercaseLENTERS'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 1946 $'tabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n'
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 9187 $'witwhtabsBCDEFGHIJKLMNOPQRESTUVTstabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZhis'
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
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
