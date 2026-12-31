source ./solution.sh

# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 got
  # The sentinel "x" protects the trailing newlines from the command substitution.
  got=$(remove_vowels "$text"; printf 'x')
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"$'\n' >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'' $''
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'abcdef\nghijklm' $'bcdf\nghjklm'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'fedcba' $'fdcb'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'eeeee' $''
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'acBAA' $'cB'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'EcBOO' $'cB'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'ybcd' $'ybcd'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'hello' $'hll'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'This is a Test!' $'Ths s  Tst!'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'i am using python' $' m sng pythn'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'The quick brown fox jumps over the lazy dog.' $'Th qck brwn fx jmps vr th lzy dg.'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'This sentence has vowels: aeiou' $'Ths sntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'strawberries and cream' $'strwbrrs nd crm'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'Programming is fun' $'Prgrmmng s fn'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'1234567890' $'1234567890'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'Python is awesome!' $'Pythn s wsm!'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'How are you today?' $'Hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'This is ai am using python Test!' $'Ths s  m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'1234561207890' $'1234561207890'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'1234561207890This is ai am using python Test!' $'1234561207890Ths s  m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'Thise sentence haaei:ou' $'Ths sntnc h:'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'The quick over the This sentence has vowels: aeioulazy dog.' $'Th qck vr th Ths sntnc hs vwls: lzy dg.'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'1234567890This sentence has vowels: aeiou' $'1234567890Ths sntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'st1234567890m' $'st1234567890m'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'123456789The quick over the This sentence has vowels: aeioulazy dog.0' $'123456789Th qck vr th Ths sntnc hs vwls: lzy dg.0'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'Pyt hon is awesome!' $'Pyt hn s wsm!'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'1234567890This sesntence has vowels: aeiou' $'1234567890Ths ssntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'hel' $'hl'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'hellhelloo' $'hllhll'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'hel12344567890This sesntence has vowels: aeiou' $'hl12344567890Ths ssntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'strawberries and creaPyt hon is awesome!m' $'strwbrrs nd crPyt hn s wsm!m'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'This is ahellhellooi am using python Test!' $'Ths s hllhll m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'This is a T1234561207890This is ai am using python Test!est!' $'Ths s  T1234561207890Ths s  m sng pythn Tst!st!'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'This sentence has vowels: a' $'Ths sntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'How are youy today?' $'Hw r yy tdy?'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'12345687890' $'12345687890'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'123456789The quick over the This sentence has vowels: aeioulazy dogThis is ai am using python Test!.0' $'123456789Th qck vr th Ths sntnc hs vwls: lzy dgThs s  m sng pythn Tst!.0'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'hel1234567890l' $'hl1234567890l'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'12345629890' $'12345629890'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'This sentt!: a' $'Ths sntt!: '
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'123465687890' $'123465687890'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0' $'123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'Pyt hon is awmesome!' $'Pyt hn s wmsm!'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'hel12344567890This sesntehellhelloonce has vowels: aeiou' $'hl12344567890Ths ssnthllhllnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'helloThis is ai am using python Test!' $'hllThs s  m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'i am using pyt12345687890hon' $' m sng pyt12345687890hn'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'1234Python is awesome!5629890' $'1234Pythn s wsm!5629890'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'Thhel12344567890This sesntehellhelloonce has vowels: aeioue quick brown fox jumps over azy dog.' $'Thhl12344567890Ths ssnthllhllnc hs vwls:  qck brwn fx jmps vr zy dg.'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'How are youyHow are you today? today?' $'Hw r yyHw r y tdy? tdy?'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'hel12344567890This sesntehellhelloonce has vowels: aei123465687890ou' $'hl12344567890Ths ssnthllhllnc hs vwls: 123465687890'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'123445691207890' $'123445691207890'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'This sent t!: a' $'Ths snt t!: '
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'Thise ence haaei:ou' $'Ths nc h:'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'This sentence has vowels: aeHow are you today?iou' $'Ths sntnc hs vwls: Hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'Progmming is fun' $'Prgmmng s fn'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'i am usinng python' $' m snng pythn'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'12314561207890' $'12314561207890'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'This senheltence has vowels: aeiou' $'Ths snhltnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'hel12344567890This sesntehellhelloonce has vowels: iou' $'hl12344567890Ths ssnthllhllnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'This is a T1234561207890This is ai am using pythomn Test!est!' $'Ths s  T1234561207890Ths s  m sng pythmn Tst!st!'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'123456789The quick  the This sentence has vowels: aeioulazy dog.0' $'123456789Th qck  th Ths sntnc hs vwls: lzy dg.0'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'172345678890' $'172345678890'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'The quick over the This senntence has vowels: aeioulazy dog.' $'Th qck vr th Ths snntnc hs vwls: lzy dg.'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'1234456912807890' $'1234456912807890'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'123456789The quick  sthe This sentence has vowels: aeioulazThis is a T1234561207890This is ai am using python Test!est!y dog.0' $'123456789Th qck  sth Ths sntnc hs vwls: lzThs s  T1234561207890Ths s  m sng pythn Tst!st!y dg.0'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'This is a Testi!' $'Ths s  Tst!'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'ProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeiou' $'PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'The quick over the This sentence has vowels: aeiouy dog.' $'Th qck vr th Ths sntnc hs vwls: y dg.'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'1234Python This is a Test!is awesome!5629890' $'1234Pythn Ths s  Tst!s wsm!5629890'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'strawberries an12345687890d cream' $'strwbrrs n12345687890d crm'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'Ths sent t!: a' $'Ths snt t!: '
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'Thstrawberriehs an12345687890d c a' $'Thstrwbrrhs n12345687890d c '
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'Thisa is a Testi!' $'Ths s  Tst!'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'This is ahellhellooi am This sentence has vowels: ausing python Test!' $'Ths s hllhll m Ths sntnc hs vwls: sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'123140' $'123140'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'This is ahellst1234567890mg python Test!' $'Ths s hllst1234567890mg pythn Tst!'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'12734567890' $'12734567890'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'How are you t oday?' $'Hw r y t dy?'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'123445691280789This sentence has vowels: aeHow are you today?iou0' $'123445691280789Ths sntnc hs vwls: Hw r y tdy?0'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'CX' $'CX'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'This senheltence has v1234568789s: aeiou' $'Ths snhltnc hs v1234568789s: '
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'1234656helloThis is ai am using python Test!0' $'1234656hllThs s  m sng pythn Tst!0'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'CCX' $'CCX'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'Progmminig is fun' $'Prgmmng s fn'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'121234Python This is a Test!is awesome!56298903445691207890' $'121234Pythn Ths s  Tst!s wsm!56298903445691207890'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'123456121234Python This is a Test!is awesome!562989034456912078901207890' $'123456121234Pythn Ths s  Tst!s wsm!562989034456912078901207890'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'Thisa This is a T1234561207890This is ai am using pythomn Test!est!is a Testi!' $'Ths Ths s  T1234561207890Ths s  m sng pythmn Tst!st!s  Tst!'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'1234This sentence has vowels: a561207890This is ai am using python Test!' $'1234Ths sntnc hs vwls: 561207890Ths s  m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'hel12344567890This sesntehThise sentence haaei:ouellhelloonce has vowels: waei123465687890ou' $'hl12344567890Ths ssnthThs sntnc h:llhllnc hs vwls: w123465687890'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'This is ahhellhellooellhellooi am using python Test!' $'Ths s hhllhllllhll m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'This sentence has vowels: aeiouC' $'Ths sntnc hs vwls: C'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'1232140' $'1232140'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'1234Python is awesome!123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0' $'1234Pythn s wsm!123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'1234562989012344569Programming is fun1207890' $'1234562989012344569Prgrmmng s fn1207890'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'123456789The quick e the This sentence has 3vowels: aeioulazy dog.0' $'123456789Th qck  th Ths sntnc hs 3vwls: lzy dg.0'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'1236912807890' $'1236912807890'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'This is ahhellhellooelThis sentt!: alhellooi am using python Test!' $'Ths s hhllhlllThs sntt!: lhll m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'This sentence has vowelss: aeHow are you today?iou' $'Ths sntnc hs vwlss: Hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'This senThis is a Test!t t!: a' $'Ths snThs s  Tst!t t!: '
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'This is ahhellhellooelThis sentt!helloThis is ai am using python Test!: alhellooi am using python Test!' $'Ths s hhllhlllThs sntt!hllThs s  m sng pythn Tst!: lhll m sng pythn Tst!'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'This 123445691280789This sentence has vowels: aeHow are you today?iou0ssentence has vowels: a' $'Ths 123445691280789Ths sntnc hs vwls: Hw r y tdy?0ssntnc hs vwls: '
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'i am 123140using python' $' m 123140sng pythn'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'Thais sentence has vowels: aeHow are you today?iou' $'Ths sntnc hs vwls: Hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'This sentence has vowels: aeHowThais sentence has vowels: aeHow are you today?iou are you today?iou' $'Ths sntnc hs vwls: HwThs sntnc hs vwls: Hw r y tdy? r y tdy?'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'This sentence hsas vowelss: aeHow are you today?iou' $'Ths sntnc hss vwlss: Hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'Thisa iProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeious a Testi!' $'Ths PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: s  Tst!'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'How ahelloThis is ai am using python Test!re you today?' $'Hw hllThs s  m sng pythn Tst!r y tdy?'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'AEIOUaeiouq' $'q'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'abcd\n\n\n\nefghijklmnopqrstuvwxyz' $'bcd\n\n\n\nfghjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'Hello, how are you today?' $'Hll, hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'aaaaAAAABBBCCCdddDEEEE!' $'BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'xXyYzZ' $'xXyYzZ'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'Hello world!' $'Hll wrld!'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz' $'12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'example@example.com' $'xmpl@xmpl.cm'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'Th!s' $'Th!s'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!' $'12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'Hello worlld!' $'Hll wrlld!'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'w!th' $'w!th'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'AE' $''
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'AxXyYzZE' $'xXyYzZ'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'abcd' $'bcd'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'Acaps.xXyYzZE' $'cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'AxZXyYzZE' $'xZXyYzZ'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'the' $'th'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'CaaaaAAAABBBCCCdddDEEEE!' $'CBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'are' $'r'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'ATh!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'caps.' $'cps.'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'worlld!' $'wrlld!'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'Hello' $'Hll'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'puuat!on,' $'pt!n,'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'abquickcd' $'bqckcd'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'The' $'Th'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'The quitoday?ck brown fo x jumps over the l azy dog.' $'Th qtdy?ck brwn f x jmps vr th l zy dg.'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'xXyYZzZ' $'xXyYZzZ'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'you' $'y'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'w!twh' $'w!twh'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'aaaaAAAABBBCCCdddDaEEEE!' $'BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'AEIOUaeioiuq' $'q'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'var!ous' $'vr!s'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'x' $'x'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'AxZX' $'xZX'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'vvar!ousar!ous' $'vvr!sr!s'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!' $'12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'dog.Hello' $'dg.Hll'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'w!wtwh' $'w!wtwh'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'over' $'vr'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'fo' $'f'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'Hello worldThe!' $'Hll wrldTh!'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'aaaaAAAABBBCCCfoxdddDaEEEE!' $'BBBCCCfxdddD!'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'world!' $'wrld!'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'doelloo' $'dll'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'ww!wtwh' $'ww!wtwh'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'Hello worlAcaps.xXyYzZEhe!!' $'Hll wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'vvar!world!ousar!ous' $'vvr!wrld!sr!s'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'vvar!ousar!aaaaAAAABBBCCCdddDaEEEE!' $'vvr!sr!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'oveHello worlAcaps.xXyYzZEhe!!' $'vHll wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'numb3rs,' $'nmb3rs,'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'1a2b3c4d5e6f7g8h9i10jklmnopqrstworldThe!zzzzzzz' $'12b3c4d56f7g8h910jklmnpqrstwrldTh!zzzzzzz'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'Hello worllquitoday?ck!' $'Hll wrllqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'how' $'hw'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'aAEIOUaeiouqndd' $'qndd'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'example@example.colm' $'xmpl@xmpl.clm'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'efghijklmnopqrstuvwxyz' $'fghjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'Helww!wtwhlo' $'Hlww!wtwhl'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'doelo' $'dl'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzz' $'12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'anopqrstuvwxyxXyYZzZz' $'npqrstvwxyxXyYZzZz'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXyYZzZ!s cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'anazyl' $'nzyl'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'thhe' $'thh'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'l' $'l'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'abcd\n\n\n\nefghlijklmnopqrstuvwxyz' $'bcd\n\n\n\nfghljklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'worllquitoday?ck!' $'wrllqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'lAxZX' $'lxZX'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'tworlAcaps.xXyYzZEhe!!hhhe' $'twrlcps.xXyYzZh!!hhh'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'caps.AYxXyYzZE' $'cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'brownAEIOUaeioiuq' $'brwnq'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'anorstuvwxyxXyYZzZz' $'nrstvwxyxXyYZzZz'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'ATh!s 1s @ strHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'caps.AEAYxXyYzZE' $'cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'exampletworlAcaps.xXyYzZEhe!!hhhe@example.colm' $'xmpltwrlcps.xXyYzZh!!hhh@xmpl.clm'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'Hello worhe!' $'Hll wrh!'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'lftoSCkoD' $'lftSCkD'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'vvar!worcaps.AYxXyYzZEld!ousar!ous' $'vvr!wrcps.YxXyYzZld!sr!s'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'and' $'nd'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'ll' $'ll'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'Hello wor' $'Hll wr'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'str!ng' $'str!ng'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'Hello,' $'Hll,'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!' $'vHll wstrHll,!ngrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'Hello worllquy?ck!' $'Hll wrllqy?ck!'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'quick' $'qck'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'strHello,!ng' $'strHll,!ng'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'@' $'@'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'punctuat!on,' $'pnctt!n,'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'sSsS' $'sSsS'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'pp' $'pp'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'AxXyYwzZEworllquitoday?ck!' $'xXyYwzZwrllqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'dog.' $'dg.'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'aaaaAAAABBBCCCfovvar!world!ousar!ousxdddDaEEEE!' $'BBBCCCfvvr!wrld!sr!sxdddD!'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'punctuat!oHello worlld!n,' $'pnctt!Hll wrlld!n,'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, AxZXand vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, xZXnd vvr!srxXyYZzZ!s cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'Th!s 1s @ str!ng wt!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE' $'Th!s 1s @ str!ng wt!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'CaaaaAAAABBBCCCdddDEEEEE!' $'CBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'vvar!ousar!ABBBCCCdddDaEEEE!' $'vvr!sr!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'HTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEello world!' $'HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZll wrld!'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz' $'vr12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'Th!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'doeloIZdDL' $'dlZdDL'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'AxZXyYzZbrownE' $'xZXyYzZbrwn'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'Hello wd!' $'Hll wd!'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!' $'12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'lazy' $'lzy'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'xXyYzdoeloIZdDLZ' $'xXyYzdlZdDLZ'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'lftoSCkotD' $'lftSCktD'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'quitoday?ck' $'qtdy?ck'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'Hello theworllquitoday?ck!' $'Hll thwrllqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'wor' $'wr'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'brown' $'brwn'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'caps.xXyYzZE' $'cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'abqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcd' $'bqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcd'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'1s' $'1s'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'thvvayYZzZ!ouse' $'thvvyYZzZ!s'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i' $'12b3c4d56fzxXyYzZ7gcps.8h9'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'Hlo wor' $'Hl wr'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'wd!' $'wd!'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'The quick brown fox jumps over the lazdog.' $'Th qck brwn fx jmps vr th lzdg.'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'xZXyYzZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'Hello  worlld!' $'Hll  wrlld!'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'AxZXyYzEZE' $'xZXyYzZ'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!' $'12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'vvar!ouusarxXyYZzZ!ous' $'vvr!srxXyYZzZ!s'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'aaaaAAAABBBCCCfEoxdddDaEEEE!' $'BBBCCCfxdddD!'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'w!h' $'w!h'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'howoveHello worlAcaps.xXyYzZEhe!!' $'hwvHll wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'worlAcaps.xXyYzZEhe!!' $'wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'AEIOHlo woroiuq' $'Hl wrq'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'ww!wtwth' $'ww!wtwth'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'aaaaACCCdddDaEEEE!' $'CCCdddD!'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'w!thHello wd!' $'w!thHll wd!'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'oveello worlAcaps.xXyYzZEhe!!' $'vll wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s cps.'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'wdoeloIZdDL' $'wdlZdDL'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'over1a2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz' $'vr12b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'mFjXdJWPBt' $'mFjXdJWPBt'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'The quick brown fox jumps ovelftoSCkoDr the lazdog.' $'Th qck brwn fx jmps vlftSCkDr th lzdg.'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'HTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!' $'HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'bHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!' $'bHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'anazylyou' $'nzyly'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'anopqrstuvwTh!sxyxXyYZzZz' $'npqrstvwTh!sxyxXyYZzZz'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!' $'Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'bHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!' $'bHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'tworlAcaps.xXyyYzZEhe!!hhhe' $'twrlcps.xXyyYzZh!!hhh'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'Hlww!wtwhlxZXyYzZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'worlld!n,' $'wrlld!n,'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'braaaaAAAABBBCCCfEoxdddDaEEEEn' $'brBBBCCCfxdddDn'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'anazaaaaAAAABBBCCCdddDEEEE!yl' $'nzBBBCCCdddD!yl'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE' $'cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'wd!aAAAAAxZXyYzEZEBBBCCCdddDEEEE!' $'wd!xZXyYzZBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello' $'12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'AEIOlHlo woroiuq' $'lHl wrq'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'eHello worllquy?ck!wdoeloIZdDL' $'Hll wrllqy?ck!wdlZdDL'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'worllquy?ck!wdoeloIZdDL' $'wrllqy?ck!wdlZdDL'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'mFjoveHello wstrHello,!ngorlAcaps.xXyYzYZEhe!!JWPBt' $'mFjvHll wstrHll,!ngrlcps.xXyYzYZh!!JWPBt'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!' $'12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll wd!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'AEE' $''
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'doeCaaaaAAAABBBCCCdddDEEEE!lloo' $'dCBBBCCCdddD!ll'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'caps.AYxXyYzZEAxZXyYzZE' $'cps.YxXyYzZxZXyYzZ'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'lAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoD' $'lxZXyYzZbrBBBCCCdddD!wnftSCkD'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!' $'wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'AEIOlHlo' $'lHl'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'AAxZX' $'xZX'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'vousar!ous' $'vsr!s'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'vvar!ousar!ABBBCCCdddDaEEBEE!' $'vvr!sr!BBBCCCdddDB!'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello' $'12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'AEIOlareHlo' $'lrHl'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'doworoiuqelo' $'dwrql'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'Hello theworllquitodacaps.AzZEy?ck!' $'Hll thwrllqtdcps.zZy?ck!'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'anorstuvwxyxXyYZzZzdoeloIZdDL' $'nrstvwxyxXyYZzZzdlZdDL'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'worlAcaps.xsXyYzZEheAxZXyYzZE!!' $'wrlcps.xsXyYzZhxZXyYzZ!!'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'lazyy' $'lzyy'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!' $'vHll wrlcHll wrllqy?ck!ps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'over1awt!th2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz' $'vr1wt!th2b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'HelAxZXyYzZbrownElo worldThe!' $'HlxZXyYzZbrwnl wrldTh!'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvCaaaaAAAABBBCCCdddDEEEEE!wxyzzzzzzz' $'vr12b3c4d56f7g8h910jklmnpqrstvCBBBCCCdddD!wxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'tIZdDLhvvayYZzZ!ouse' $'tZdDLhvvyYZzZ!s'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!caps.xXyYzZE!' $'vHll wrlcHll wrllqy?ck!ps.xXyYzZh!cps.xXyYzZ!'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!' $'12b3c4dmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr' $'Hl wlxZXyYzZbrBBBCCCdddD!wnftSCkDr'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello' $'Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'vvar!ous!ar!ous' $'vvr!s!r!s'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'yYzZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'yYzZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'ww!wtwefghijklmnopqrstuvwxyzuickvcdarr!oush' $'ww!wtwfghjklmnpqrstvwxyzckvcdrr!sh'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'wwor' $'wwr'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'punctuat!on,brown' $'pnctt!n,brwn'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'AxXyworlAxcaps.xXyYzZEhe!!YzZE' $'xXywrlxcps.xXyYzZh!!YzZ'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'mFjXdJWPBmt' $'mFjXdJWPBmt'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzz' $'12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzz'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello' $'12b3c4dmnpqrstvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'ww!wtwtwh' $'ww!wtwtwh'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'1a2b3c4dmnopqrstuvwxyzzzzzzzaabrownaHello' $'12b3c4dmnpqrstvwxyzzzzzzzbrwnHll'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'Hestsr!ngllo  worlld!' $'Hstsr!ngll  wrlld!'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'eT' $'T'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'ov' $'v'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'ofo' $'f'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'thanopqrstuvwTh!sxyxXyYZzZz' $'thnpqrstvwTh!sxyxXyYZzZz'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'AEIOHlo woroiuql' $'Hl wrql'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'efghijklmnopqrstuvwxyzuickvcdarr!ous' $'fghjklmnpqrstvwxyzckvcdrr!s'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'oveHeleHellolo worlAcaps.xXyYzZEhe!!' $'vHlHlll wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'oveHeleHellolo' $'vHlHlll'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'var!xXyYZzZous' $'vr!xXyYZzZs'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'vvar!ouosar!ous' $'vvr!sr!s'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAA1AABBBCCCdddDEEEE!' $'12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzz1BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'oveello' $'vll'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZ'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!lazy' $'vHll wstrHll,!ngrlcps.xXyYzZh!!lzy'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYEzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'Hellcaps.o,' $'Hllcps.,'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'over1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz' $'vr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'lftoSCkoDl' $'lftSCkDl'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'HellHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!' $'HllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'over1a2b3c4d5e6f7rstuvwxyzzzzzzz' $'vr12b3c4d56f7rstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'anzazylyou' $'nzzyly'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'caps.AYxXyYzZEworllquy?ck!AxZXyYzZE' $'cps.YxXyYzZwrllqy?ck!xZXyYzZ'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'AEIOlHlEo' $'lHl'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEhe!!YzZE' $'xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'@anazyl' $'@nzyl'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'c1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!apZE' $'c12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!pZ'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'quitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!' $'qtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'AxZXyYzZbrotIZdDLhvvayYZzZ!ousewnE' $'xZXyYzZbrtZdDLhvvyYZzZ!swn'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'aHello,nazylyou' $'Hll,nzyly'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'Helww!wtwhloAxZXyYy?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'Hlww!wtwhlxZXyYy?ck!zZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'ATh!s 1s @ stsr!ng w!th numb3rs, punworllquy?ck!wdoeloIZdDLctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnwrllqy?ck!wdlZdDLctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'vvar!ouusarxXZE' $'vvr!srxXZ'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'Hello worl!' $'Hll wrl!'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'efghistuvwxyz' $'fghstvwxyz'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'hthe' $'hth'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'1a2b3cvvar!ouusarxXyYZuzZ!ous4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello' $'12b3cvvr!srxXyYZzZ!s4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvBCCCdddDEEEtE!' $'12b3c4d56fz7g8h910jklmnpqrstvBCCCdddDt!'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'IZdDL' $'ZdDL'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'tworlAcaps.xyyYzZEhe!!hhhe' $'twrlcps.xyyYzZh!!hhh'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'dog.HelllftoSCkoDlo' $'dg.HlllftSCkDl'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'efghijklmnopqrsttuvwxyz' $'fghjklmnpqrsttvwxyz'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'Hello theworllquritoday?ck!' $'Hll thwrllqrtdy?ck!'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'Hlo' $'Hl'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'worlld!ln,' $'wrlld!ln,'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'andbrown' $'ndbrwn'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'Hl' $'Hl'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'anorstuvwxyxXyYZzZzzdoeloIZdDL' $'nrstvwxyxXyYZzZzzdlZdDL'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'abquicckcd' $'bqcckcd'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownE' $'Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wn'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'Helww!wtwhloAxZXyYzZbraaaaworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!AAAABBBCCCdddDaEEEE!ownE' $'Hlww!wtwhlxZXyYzZbrwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!BBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'howoveHello worl!!' $'hwvHll wrl!!'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'mFjoveHello' $'mFjvHll'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'AAxcaps.AYxXyYzZEAxZXyYzZEZX' $'xcps.YxXyYzZxZXyYzZZX'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'abqabcd\n\n\n\nefghijnklmnopqrstuvwxyzuickvcd' $'bqbcd\n\n\n\nfghjnklmnpqrstvwxyzckvcd'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'ae' $''
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'HelllAxZXo worlAcaps.xXyYzZEhe!!' $'HlllxZX wrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'AxZXand' $'xZXnd'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, a nd vvar!ousar!ous caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n,  nd vvr!sr!s cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'1a2b3cz4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz' $'12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'ATh!s 1s @ str!ng w!th anazylyounumb3rs, punctuat!on, and var!ous caps.xXyYzZE' $'Th!s 1s @ str!ng w!th nzylynmb3rs, pnctt!n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'exaemple@exaHelAxZXyYzZbrownElomple.com' $'xmpl@xHlxZXyYzZbrwnlmpl.cm'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'ATh!s 1s @ straHello,!ng w!tATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!tTh!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'abcd\n\nww!wtwh\n\nefghlijklmnopqrstuvwxyz' $'bcd\n\nww!wtwh\n\nfghljklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'vousarr!sous' $'vsrr!ss'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'oHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo' $'Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wnvlvl'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'ppAcaps.xXyYzZE' $'ppcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'oveello worlAcaps.xXyYzZEhhe!!' $'vll wrlcps.xXyYzZhh!!'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'strHo,!ng' $'strH,!ng'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'stsr!ng' $'stsr!ng'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'efghijklmnopqrstuvwxyzhow' $'fghjklmnpqrstvwxyzhw'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'Th!s 1s @ str!ng w1!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE' $'Th!s 1s @ str!ng w1!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'numb3randsAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE,' $'nmb3rndsxZXyYzZbrBBBCCCdddD!wn,'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'ofoo' $'f'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzz' $'12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'tworlAcaps.xXyyYzZEhe!h!hhhe' $'twrlcps.xXyyYzZh!h!hhh'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'AxZXyYzAcaps.xXyYzZEZE' $'xZXyYzcps.xXyYzZZ'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'efghistvuvwxyz' $'fghstvvwxyz'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'Th!s 1s @ str!ng w1!th nuHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!mb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE' $'Th!s 1s @ str!ng w1!th nHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!mb3rs, pnctt!n, nd vvr!sr!s cps.zZ'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'The quick brown fox jumps overppAcaps.xXyYzZE lthe lazdog.' $'Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'lAxazyZX' $'lxzyZX'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous ca.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s c.'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhe!!mb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ousand caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZh!!mb3rs, pnctt!n, nd vvr!srxXyYZzZ!snd cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'worll1a2b3c4d5e6f7g8h9iworlld!ln,10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!' $'wrll12b3c4d56f7g8h9wrlld!ln,10jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'twhabcd\n\n\n\nefghijklmnopqrstuvwxyz' $'twhbcd\n\n\n\nfghjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'wdd!' $'wdd!'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'aefghistvuvwxyzbcd' $'fghstvvwxyzbcd'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vv' $'HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vv'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'UVzMKnT' $'VzMKnT'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'w!thh' $'w!thh'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'Th!s 1s @ stsr!ngworlld! w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE' $'Th!s 1s @ stsr!ngwrlld! w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'dodeloIZdDL' $'ddlZdDL'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'1a2b3c4d5e6fzAxXyYzZE7gcap5s.8h9i' $'12b3c4d56fzxXyYzZ7gcp5s.8h9'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, ' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, '
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'vanorstuvwxyxXyYZzZzzdoeloIZdDLousarr!sous' $'vnrstvwxyxXyYZzZzzdlZdDLsrr!ss'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'capaov.' $'cpv.'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'AEIOlHlo uq' $'lHl q'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'Thn!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE' $'Thn!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'efgijklmnopqrstuvwxyzhow' $'fgjklmnpqrstvwxyzhw'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'quitodayd?ck' $'qtdyd?ck'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'YFx' $'YFx'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'dodeloIZd' $'ddlZd'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'wwworlld!or' $'wwwrlld!r'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'anoorstuvwxyxXyYZzZz' $'nrstvwxyxXyYZzZz'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'apuncabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdtuat!on,brown' $'pncbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdtt!n,brwn'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'Thn!s 1s @ ouusavrxXZE' $'Thn!s 1s @ svrxXZ'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'AEIOlHlo wo' $'lHl w'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'w!thHello' $'w!thHll'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'wt!th' $'wt!th'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'tworlAcaps.xXyyYzZEhe!!hdog.Hellohhe' $'twrlcps.xXyyYzZh!!hdg.Hllhh'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'efghijnklmnopqrstuvwxyzuickvcd' $'fghjnklmnpqrstvwxyzckvcd'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'HepllHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!' $'HpllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'vvar!ouusavrxXZE' $'vvr!svrxXZ'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'Thn!s 1ss @ ouunsavrxXZE' $'Thn!s 1ss @ nsvrxXZ'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'theworllquitodacapwdd!s.AzZEy?ck!' $'thwrllqtdcpwdd!s.zZy?ck!'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'eww!wtwhT' $'ww!wtwhT'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyz' $'fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'braaaaAAAABBBCCCHello worldThe!fEoxdddDaEEEEn' $'brBBBCCCHll wrldTh!fxdddDn'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'1a2b3c4dmwnopqrstuvwxyzzzzzzzaabrownaHello' $'12b3c4dmwnpqrstvwxyzzzzzzzbrwnHll'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'1a2b3c4d5e6fworldThe!pstworldThe!zzzzzzz' $'12b3c4d56fwrldTh!pstwrldTh!zzzzzzz'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'AxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDE' $'xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZD'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'bHTh!s 1s @ str!ng w!th numb3vvar!ouusarxXZErs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!' $'bHTh!s 1s @ str!ng w!th nmb3vvr!srxXZrs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'Thn!s 1s @ ouussavrxXZE' $'Thn!s 1s @ ssvrxXZ'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!.on, and var!ous caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'vousar!o' $'vsr!'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'eHello worllquy?ck!wdouunsavrxXZEloIZdDL' $'Hll wrllqy?ck!wdnsvrxXZlZdDL'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'Th!s 1s @ str!ng w1!th numb3rs, puzZE' $'Th!s 1s @ str!ng w1!th nmb3rs, pzZ'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'AxXyYwzZEworllquitoday?ck!xcaps.xXyYzZEhe!!YzZE' $'xXyYwzZwrllqtdy?ck!xcps.xXyYzZh!!YzZ'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'vv' $'vv'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'twporlAcaps.xXyyYzefgijklmnopqrstuvwxyzhowhe' $'twprlcps.xXyyYzfgjklmnpqrstvwxyzhwh'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'dog.Hellworhe!o' $'dg.Hllwrh!'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'twhawbcd' $'twhwbcd'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'ouunsavrxXZE' $'nsvrxXZ'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'f1a2b3c4d5e6fz7g8h9i10jklmnopqrTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZEstuvBCCCdddDEEEtE!' $'f12b3c4d56fz7g8h910jklmnpqrTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZstvBCCCdddDt!'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'ndoveHello worlAcaps.xXyYzZEhe!!d' $'ndvHll wrlcps.xXyYzZh!!d'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'Hello1a2b3c4d5e6fz7g8h9i10jklHelww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownEdoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello' $'Hll12b3c4d56fz7g8h910jklHlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wndlZdDLmnpqrstvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'exampletworlAycaps.xXyYzZEhe!!hhhe@example.colm' $'xmpltwrlycps.xXyYzZh!!hhh@xmpl.clm'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'anorstuvwxyxXHello theworllquitodacaps.AzZEy?ck!L' $'nrstvwxyxXHll thwrllqtdcps.zZy?ck!L'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'ooveello' $'vll'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvl' $'HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'mpYworld!rownw!thHelloSq' $'mpYwrld!rwnw!thHllSq'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'wwwstrHello,!ngorlAcaps.xXyYzZEhe!!lazy!wtwth' $'wwwstrHll,!ngrlcps.xXyYzZh!!lzy!wtwth'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyzAE' $'fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'anorstuvwxyxXHello theexample@example.comworllquitodacaps.AzZEy?ck!L' $'nrstvwxyxXHll thxmpl@xmpl.cmwrllqtdcps.zZy?ck!L'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'mFjoeHello' $'mFjHll'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'oworlAcaps.xsXyYzZEheAxZXyYzZE!!fo' $'wrlcps.xsXyYzZhxZXyYzZ!!f'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdarr!oush' $'ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdrr!sh'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'Th!s 1s @ str!ng w!th num.b3rs, punctuat!on, and vvnar!ousar!ous caps.' $'Th!s 1s @ str!ng w!th nm.b3rs, pnctt!n, nd vvnr!sr!s cps.'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'vvnar!ousar!ous' $'vvnr!sr!s'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'vstsr!ngar!xXyYZzZous' $'vstsr!ngr!xXyYZzZs'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'oveHelworlAcaps.xXyYzZEhe!!' $'vHlwrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'ppAcquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!aps.xXyYzZE' $'ppcqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!ps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'dw!thHello wd!' $'dw!thHll wd!'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'evvar!ouusarxXyYZzZ!ousandfghijnklmnopqrstuvwxyzuickvd' $'vvr!srxXyYZzZ!sndfghjnklmnpqrstvwxyzckvd'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'efghijklmnwopqrstuvwxyz' $'fghjklmnwpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'1amnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!' $'1mnpqrstvwxyzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'efghijklmnopqtaaaaACCCdddDaEEEE!ouserstuvwxyz' $'fghjklmnpqtCCCdddD!srstvwxyz'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'AAx1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzzZX' $'x12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzzZX'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyY zZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyY zZ'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'Ththeworllquritoday?ck!n!s 1ssThn!s 1s @ str!ng w!th numb3rs, punctuat!onHello worldThe!, and vvar!ouusavrxXZE @ ouunsavrxXZE' $'Ththwrllqrtdy?ck!n!s 1ssThn!s 1s @ str!ng w!th nmb3rs, pnctt!nHll wrldTh!, nd vvr!svrxXZ @ nsvrxXZ'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'AxZXyYzZbraaaaAAAABBBCCCdAEIOHlo woroiuqddDaEEEE!ownE' $'xZXyYzZbrBBBCCCdHl wrqddD!wn'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'mFjX1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt' $'mFjX12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'Hellwo world!' $'Hllw wrld!'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'w!wwtwh' $'w!wwtwh'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE' $'xZXyYzZbrBBBCCCdHl wrqddD!wn'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'The quick brown fox juumpos ovelftoSCkoDr the lazdog.' $'Th qck brwn fx jmps vlftSCkDr th lzdg.'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'xXCaaaaAEEEE!yYzdoeloIZdDLZ' $'xXC!yYzdlZdDLZ'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'Hellcaabcdps.o,' $'Hllcbcdps.,'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'oHlabquickcdo' $'Hlbqckcd'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'Th!s 1s @ stsr!ngworlld! w!and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE' $'Th!s 1s @ stsr!ngwrlld! w!nd vvr!sr!s cps.YxXyYzZxZXyYzZ'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'worl!' $'wrl!'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'He!llwo world!' $'H!llw wrld!'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'punctuat!oHello' $'pnctt!Hll'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!' $'12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'1a2b3c4d5e6fz7g8hC9i10jklmnopqrstuvBCCCdddDEEEtE!' $'12b3c4d56fz7g8hC910jklmnpqrstvBCCCdddDt!'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'a' $''
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!owusar!ous ca.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!wsr!s c.'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'oo' $''
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'aaaaACCCquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!dddDaEEEEC!' $'CCCqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!dddDC!'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'world!rownw!thHello' $'wrld!rwnw!thHll'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'anoorstuvwxyxXYZzZz' $'nrstvwxyxXYZzZz'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'anopqrstvvar!ZouusavrxXZEXyYZzZz' $'npqrstvvr!ZsvrxXZXyYZzZz'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'The quick brown fox jumpos overppAcaps.xXyYzZE lthe lazdog.' $'Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'anazzylyou' $'nzzyly'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'JmFjXdJWPBt' $'JmFjXdJWPBt'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'yYzATh!s 1s @ stsr!ng AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEw!th numb3rs, punctuat!on, ZbraaaaAAAABBBCCCdddDaEEEE!ownE' $'yYzTh!s 1s @ stsr!ng xZXyYzZbrBBBCCCdddD!wnw!th nmb3rs, pnctt!n, ZbrBBBCCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqr!stuvwxyzzzzzzuitoday?ck!' $'wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqr!stvwxyzzzzzztdy?ck!'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'The quick brown fox jumpos overptworlAcaps.xXyyYzZEhe!!hhheaps.xXyYzZE lthe lazdog.' $'Th qck brwn fx jmps vrptwrlcps.xXyyYzZh!!hhhps.xXyYzZ lth lzdg.'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'aapuncabqabcd' $'pncbqbcd'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'wdorld!' $'wdrld!'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'eeT' $'T'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'punctuwat!oHello worlld!n,' $'pnctwt!Hll wrlld!n,'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'exww!wtwthampletwortlAycaps.xXyYzZEhee!!hhhe@example.colm' $'xww!wtwthmpltwrtlycps.xXyYzZh!!hhh@xmpl.clm'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'HbHTh!s 1s @ stur!ng w!th numb3rs, punctuat!on,brown and vvl' $'HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'aaaaAAAABBBCCCfoxdddDaEEEEoveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!' $'BBBCCCfxdddDvHll wstrHll,!ngrlcps.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'caps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE' $'cps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'anorstuvwxyxXyYZzZzdoelTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZEoIZdDL' $'nrstvwxyxXyYZzZzdlTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZZdDL'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'vxXyYZzZvar!ousar!ABBBCCCdddDaEEBEE!' $'vxXyYZzZvr!sr!BBBCCCdddDB!'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEohe!!YzZE' $'xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'1a2b3c4d5e6f7g8h9i110jklmnopqrstworldThe!zzzzzzz' $'12b3c4d56f7g8h9110jklmnpqrstwrldTh!zzzzzzz'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'andbrow1a2b3c4d5e6f7g8h9i110jklmnotworlAcaps.xXyyYzZEhe!h!hhhepqrstworldThe!zzzzzzz' $'ndbrw12b3c4d56f7g8h9110jklmntwrlcps.xXyyYzZh!h!hhhpqrstwrldTh!zzzzzzz'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'worll!quy?ck!wdoeloIZdDL' $'wrll!qy?ck!wdlZdDL'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'He!llwo' $'H!llw'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'over1awt!th2b3c4d5anopqrstuvwxyxXyYyZzZzvwxyzzzzzzz' $'vr1wt!th2b3c4d5npqrstvwxyxXyYyZzZzvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'f1a2b3c4d5e6fz7g8h9i10jklm6nopqrTh!s' $'f12b3c4d56fz7g8h910jklm6npqrTh!s'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'doeloIIIZdDL' $'dlZdDL'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AxZXyYzZEcaps.xXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.xZXyYzZcps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'HHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEellwo world!' $'HHlww!wtwhlxZXyYzZbrBBBCCCdddD!wnllw wrld!'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'AEIq' $'q'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwx0yzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwx0yzzzzzzzqckBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'mFjX1wd!aAAAABBBCCCdddDEEEE!dJWPBmmta2b3cd4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt' $'mFjX1wd!BBBCCCdddD!dJWPBmmt2b3cd4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'ATh!s 1s @ straHello,!ng w!th nwumb3rs, punctuat!.on, and var!ous caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!th nwmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'wdooelo' $'wdl'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'worldThe!fEoxdddDaEEEEn' $'wrldTh!fxdddDn'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!on, anhd vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nhd vvr!srxXyYZzZ!s cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'efghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous' $'fghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlompYworld!rownw!thHelloSq' $'xZXyYzZbrBBBCCCdHlmpYwrld!rwnw!thHllSq'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'oHelww!wtwhloAxZXover1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzzyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo' $'Hlww!wtwhlxZXvr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzzyYzZbrBBBCCCdpt!n,ddD!wnvlvl'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'Hell' $'Hll'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'abqabcd\n\n\n\nefghvijnklmnopqrstuvwxyzuickvcd' $'bqbcd\n\n\n\nfghvjnklmnpqrstvwxyzckvcd'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'AEIOHlo' $'Hl'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr' $'wlxZXyYzZbrBBBCCCdddD!wnftSCkDr'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo' $'xZXyYzZbrBBBCCCdHl'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'theworllquitoday?ck!' $'thwrllqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'wAxZXyYzAcaps.xXyYzZEZE!thHello wd!' $'wxZXyYzcps.xXyYzZZ!thHll wd!'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'azy' $'zy'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'dFymXw' $'dFymXw'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'ATh!s 1s @ stsr!ng w!th numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE, ' $'Th!s 1s @ stsr!ng w!th nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ, '
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHello' $'Hll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHll'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'He!llxXyYZzZwo' $'H!llxXyYZzZw'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'1a2b3c4d5zz' $'12b3c4d5zz'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'braaaaAAAABBBCCCHello' $'brBBBCCCHll'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdsarr!oush' $'ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdsrr!sh'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'mFjX1a2b31a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzzc4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wdw!aAAAABBBCCCdddDEEEE!dJWPBmmt' $'mFjX12b312b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzzc4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wdw!BBBCCCdddD!dJWPBmmt'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'ATh!s' $'Th!s'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'w!aaaaAAAABBBCCCdddDaEEEE!hHello' $'w!BBBCCCdddD!hHll'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'AxZXyYzZbraaaaHe!llwoAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE' $'xZXyYzZbrH!llwBBBCCCdHl wrqddD!wn'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'abquiccUVzMKnTvvar!ousar!ouscd' $'bqccVzMKnTvvr!sr!scd'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'HelllAxZXo wHellwooexampletworlAcaps.xXyYzZEhe!!hhhe@example.colms.xXyYzZEhe!!' $'HlllxZX wHllwxmpltwrlcps.xXyYzZh!!hhh@xmpl.clms.xXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'cpaps.' $'cpps.'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'theworllqouitoday!' $'thwrllqtdy!'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'quitoday?cworll1a2btheworllqouitoday!3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!' $'qtdy?cwrll12bthwrllqtdy!3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhrxXyYZzZ!ousand caps.AYxXyYzZE' $'Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZhrxXyYZzZ!snd cps.YxXyYzZ'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'AEIOUaeoHlabquickcdoioiuq' $'Hlbqckcdq'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'AAxcaps.AYxXyYzZEAxZZEZX' $'xcps.YxXyYzZxZZZX'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'1a2b3cz4d5e6f7g8h910jklmnopqrstuvwxyzzzzzzz' $'12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'oveHelleHellolo worlAcaps.worlAcaps.xXyYzZEhXyYzZEhe!!' $'vHllHlll wrlcps.wrlcps.xXyYzZhXyYzZh!!'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'doHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHelloeCaaaaAAAABBBCCCdddDEEEE!lloo' $'dHll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHllCBBBCCCdddD!ll'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'vvar!ouar!ous' $'vvr!r!s'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'1seuvwxyz' $'1svwxyz'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'bHTh!s' $'bHTh!s'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'Th!s 1s @ stsr!ng w!th numb3rs, punctuatThe!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE' $'Th!s 1s @ stsr!ng w!th nmb3rs, pncttTh!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCIZdDLCCdddDaEEEE!ownE' $'Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCZdDLCCdddD!wn'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'aHlnd' $'Hlnd'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'HelAxZXyYzZbrownElo wrorldThe!' $'HlxZXyYzZbrwnl wrrldTh!'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'vopunctuwat!!oHellousar!ous' $'vpnctwt!!Hllsr!s'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'w!wvar!xXyYZzZouswtwh' $'w!wvr!xXyYZzZswtwh'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'worllquy?ck!' $'wrllqy?ck!'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE,' $'nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ,'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'theworllquitodacaps.AzZEy?ck!L' $'thwrllqtdcps.zZy?ck!L'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'vvar!ouarr!ous' $'vvr!rr!s'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'f1a2b3c4d5e6fzrTh!s' $'f12b3c4d56fzrTh!s'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'vvar!oAxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDEuusarxXyYZzZ!ous' $'vvr!xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZDsrxXyYZzZ!s'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'aHlbHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!nd' $'HlbHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!nd'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'dogg.' $'dgg.'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'@@' $'@@'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'varos' $'vrs'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'abqabcd' $'bqbcd'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'qquick' $'qqck'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'wworhow' $'wwrhw'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'punctluwat!oHello worlld!jumposp,' $'pnctlwt!Hll wrlld!jmpsp,'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'aefghistvuvwxyz' $'fghstvvwxyz'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqBBBCCCddidDEEEE!' $'12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'ATh!s 1s @ straHello,!ng w!th numb3ros, punctuatThe!on,punctuat!.on, and var!ous caps.xXyYzZE' $'Th!s 1s @ strHll,!ng w!th nmb3rs, pncttTh!n,pnctt!.n, nd vr!s cps.xXyYzZ'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'AlftoSCkoDEIOlHlo wo' $'lftSCkDlHl w'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'xx' $'xx'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'mFjoemHello' $'mFjmHll'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEoveHelworlAcaps.xXyYzZEhe!!EE!ownEftoSCkoDr' $'Hl wlxZXyYzZbrBBBCCCdddDvHlwrlcps.xXyYzZh!!!wnftSCkDr'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'Thn!s 1worlAcaps.xXyYzZEhrxXyYZzZ!ousands @ ouusavrxXZE' $'Thn!s 1wrlcps.xXyYzZhrxXyYZzZ!snds @ svrxXZ'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'dog.Hellwor' $'dg.Hllwr'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'xXCaaaaAEEEE!yYzdoeloIZdDLZvar!ous' $'xXC!yYzdlZdDLZvr!s'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'theworllquitodacaps.AzZEy?ack!L' $'thwrllqtdcps.zZy?ck!L'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'puzZE' $'pzZ'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'fLDZzeBh' $'fLDZzBh'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'fox' $'fx'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'apuncabqabcd' $'pncbqbcd'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'efghijklmnopqtIZdDLoveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz' $'fghjklmnpqtZdDLvHll wrlcHll wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz' $'wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'wt!thvvar!ousar!ABBBCCCdddDaEEEE!' $'wt!thvvr!sr!BBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'wdw!aAAAABBBCCCddDEEEE!dJWPBmmt' $'wdw!BBBCCCddD!dJWPBmmt'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'AAxXyzZE' $'xXyzZ'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'EjGkZwKvO' $'jGkZwKv'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'anazylyounumb3rs,' $'nzylynmb3rs,'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'oveello worlAcaps.xXyYzZEhhe!!lftoSCkoDl' $'vll wrlcps.xXyYzZhh!!lftSCkDl'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'AEIOUaeiou' $''
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'.' $'.'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'0123456789' $'0123456789'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'AbCdeFGHiJklmnOPqRsTuVwXYz' $'bCdFGHJklmnPqRsTVwXYz'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'AAaaBBbbCCccDDddEEeeFFff' $'BBbbCCccDDddFFff'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'akdj nsoirewqabfj nal kjaks kdas' $'kdj nsrwqbfj nl kjks kds'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'\n' $'\n'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'    ' $'    '
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'\t' $'\t'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'\r' $'\r'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'Hello worldd!' $'Hll wrldd!'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'AEIOUaeHello worldd!iouq' $'Hll wrldd!q'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'The quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.' $'Th qck brwn fx jBBBCCCdddD!vHll,dg.'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'AEIOUeiouq' $'q'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'examplle@example.com' $'xmpll@xmpl.cm'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'Hello, how tare you today?' $'Hll, hw tr y tdy?'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'example@example.comThe quick brown fox jumps over the lazy dog.' $'xmpl@xmpl.cmTh qck brwn fx jmps vr th lzy dg.'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'aaaaAAdDEEEE!' $'dD!'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'Hello, h tare you today?' $'Hll, h tr y tdy?'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'str!ngand' $'str!ngnd'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'The quick brown fox jumps over the lazy  dog.' $'Th qck brwn fx jmps vr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'punctuat!oHellolazyn,' $'pnctt!Hlllzyn,'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'aaaaaAAdDEEEE!' $'dD!'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'aaaaAAdDEEaaaaAAdDEEEE!EEE!' $'dDdD!!'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'The quick brown foxy  dog.' $'Th qck brwn fxy  dg.'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'examplle@example.copm' $'xmpll@xmpl.cpm'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'The quick brown foxy g.' $'Th qck brwn fxy g.'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'AEIOUeoiouq' $'q'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'1a2b3c4d5e6f7g8h9i10Hello, h tare you today?jklmnoprstuvwxyzzzzzzz' $'12b3c4d56f7g8h910Hll, h tr y tdy?jklmnprstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'worl' $'wrl'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'str!!ng' $'str!!ng'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'aaexample@example.comTheaaAAAABBBCCCdddDEEEE!' $'xmpl@xmpl.cmThBBBCCCdddD!'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'The quick brown fox jumps over the lazyog.' $'Th qck brwn fx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'str!ngandlazy' $'str!ngndlzy'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'punctuat!oHellon,' $'pnctt!Hlln,'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'tokday?jklmnoprstuvwxyzzzzzzzz' $'tkdy?jklmnprstvwxyzzzzzzzz'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?' $'Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'The quick brown fox jumps over the lazy dog.h' $'Th qck brwn fx jmps vr th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'str!ngl' $'str!ngl'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'The quiver the lazy dog.h' $'Th qvr th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'today?jklmnoprstuvwxyzzzzzzz' $'tdy?jklmnprstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?' $'Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'Hello, how tare youexample@example.comThe today?' $'Hll, hw tr yxmpl@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'lazyog.' $'lzyg.'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'eHello,' $'Hll,'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'AEIOUaeHello worlaaaaAAdDEEEE!dd!iouq' $'Hll wrldD!dd!q'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'jyJiBLGfRP' $'jyJBLGfRP'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'The quick brown fox jumps odver the lazy dog.h' $'Th qck brwn fx jmps dvr th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'efghijklmnopqrstuvwxyztare' $'fghjklmnpqrstvwxyztr'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'The quick brown fox jumps ovner the lazy  dog.' $'Th qck brwn fx jmps vnr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'abcd\n\n\n\nefghijklmnopquickyz' $'bcd\n\n\n\nfghjklmnpqckyz'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'efghijklmnopqrstuvwxyzytaredog.hday?' $'fghjklmnpqrstvwxyzytrdg.hdy?'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'aaaaAAAABBBCCdDEEEE!' $'BBBCCdD!'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'aaaaAAdEexample@example.comTheDEEaaaaAAdDEEEE!EEE!' $'dxmpl@xmpl.cmThDdD!!'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'The qThe quick brown fox jumps over the lazy  dog.uick brown foxy g.' $'Th qTh qck brwn fx jmps vr th lzy  dg.ck brwn fxy g.'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'foxy' $'fxy'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'Hello,  h tare you today?' $'Hll,  h tr y tdy?'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'lazzyog.' $'lzzyg.'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'Hellay?' $'Hlly?'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'Th!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.' $'Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'Hellobrown world!' $'Hllbrwn wrld!'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'Hello,  hh  tare you today?' $'Hll,  hh  tr y tdy?'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'g.' $'g.'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'aaaAEIOUeiouqquiveraAAdDEEaaaaAAdDEEDEE!EEE!' $'qqvrdDdDD!!'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'aaaaaAAAABBBCCdDEEEE!' $'BBBCCdD!'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'woyourl' $'wyrl'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'MBSXebBdc' $'MBSXbBdc'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'efghijklmnogpqrstuvwxyztare' $'fghjklmngpqrstvwxyztr'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'1a2b3c4d5e6f7g8h9i10Hello,' $'12b3c4d56f7g8h910Hll,'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxkyzzzzzzz' $'12b3c4d56f7g8h910jklmnpqrstvwxkyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'ayoubcd\n\n\n\nefghijklmnopqrstuvwxyz' $'ybcd\n\n\n\nfghjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'HelThe qThe quick brown fox jumps over the lazy  dog.howuick brown foxy g.lay?' $'HlTh qTh qck brwn fx jmps vr th lzy  dg.hwck brwn fxy g.ly?'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'abcdHello, how tare youexample@example.comThe today?' $'bcdHll, hw tr yxmpl@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'worlefghijklmnopqrstuvwxyztare' $'wrlfghjklmnpqrstvwxyztr'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'dog.hday?' $'dg.hdy?'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'lazzyaoog.' $'lzzyg.'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'s1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzztr!ngl' $'s12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzztr!ngl'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'1a2b34c4d5e6f7g8h9i10Hello,' $'12b34c4d56f7g8h910Hll,'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'xkfHeZTld' $'xkfHZTld'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'foy' $'fy'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'str!gngnandlazy' $'str!gngnndlzy'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'str!n' $'str!n'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'g.lay?' $'g.ly?'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'efghredog.hday?' $'fghrdg.hdy?'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'jumps' $'jmps'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Helleo wtoday?jklmnoprstuvwxyzzzzzzzorld!' $'Hll wtdy?jklmnprstvwxyzzzzzzzrld!'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'Th!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'Helleo' $'Hll'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'andd' $'ndd'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'anThe quick brown fox jumps over the lazyog.dd' $'nTh qck brwn fx jmps vr th lzyg.dd'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'tare' $'tr'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'xkfHeZTldAEIOUaeHello worldd!iouq' $'xkfHZTldHll wrldd!q'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'str!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zy' $'str!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zy'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.' $'ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'w!!h' $'w!!h'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'aaaaAAAABBBnumb3rs,CCCdddDEEEE!' $'BBBnmb3rs,CCCdddD!'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'wayoubcdorl' $'wybcdrl'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'abcd\n\n\nc\nefghijklmnopquickyz' $'bcd\n\n\nc\nfghjklmnpqckyz'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'aaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE!' $'BBBnmb3rs,CCCdddDw!!h!'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'AEIOUThe quick brown fox jumps over the lazy  dog.' $'Th qck brwn fx jmps vr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'Hello wefghijklmnopqrstuvwxyztareorldd!' $'Hll wfghjklmnpqrstvwxyztrrldd!'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'AEIcaps.zyOUaeiouq' $'cps.zyq'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'lo,' $'l,'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'ovner' $'vnr'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'str!caps.zyngcand' $'str!cps.zyngcnd'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.' $'jBBBCCCdddD!vHll,dg.'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'worol' $'wrl'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'xkfHeZTldAEIOUaeHello worpunctuat,!hoHellon,ldd!iouq' $'xkfHZTldHll wrpnctt,!hHlln,ldd!q'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'The quick brown fox jaaaaAAAAeBBBCCCg.' $'Th qck brwn fx jBBBCCCg.'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'strTh!s' $'strTh!s'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'example@example.comThe' $'xmpl@xmpl.cmTh'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'The qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.' $'Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'wtoday?jklmnoprstuvwxyzzzzzzzorld!' $'wtdy?jklmnprstvwxyzzzzzzzrld!'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'dHello,  hh  tare you today?og.h' $'dHll,  hh  tr y tdy?g.h'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'abcd\np\n\nc\nefghijklmnopquickyz' $'bcd\np\n\nc\nfghjklmnpqckyz'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.' $'ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'MBSXebnumb3rs,Bdc' $'MBSXbnmb3rs,Bdc'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'oHello,  hh h tare you today?' $'Hll,  hh h tr y tdy?'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'Th!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.' $'Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'wlo,!h' $'wl,!h'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'AEIOUaeiojyJiBLRGfRP' $'jyJBLRGfRP'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'hHello, how are you today?' $'hHll, hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'The quick brown fox jaaaaAAAAeBBBCCtoday?og.hCg.' $'Th qck brwn fx jBBBCCtdy?g.hCg.'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'abcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz' $'bcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'worldd!' $'wrldd!'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEE!EEE!' $'dDHll wfghjklmnpqrstvwxyztrrldd!dD!!'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'The qThe quick brown fox jumpseThe qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.xample@example.comThe over the lazy  dog.uick brown foxy g.' $'Th qTh qck brwn fx jmpsTh qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.xmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'AEEIOUaeHelHlo' $'HlHl'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'abcd\n\n\njc\nefghijklmnopquickyz' $'bcd\n\n\njc\nfghjklmnpqckyz'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'The quiTh!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.ck brown fox jumps odverlazy dog.h' $'Th qTh!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.ck brwn fx jmps dvrlzy dg.h'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'Helle' $'Hll'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'efghijklmnTh!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.opqrstuvwxyztare' $'fghjklmnTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.pqrstvwxyztr'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'gh.' $'gh.'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'c' $'c'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'xkfHeZld' $'xkfHZld'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'jaaaaAAAAeBBBCCCg.' $'jBBBCCCg.'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'1a2b3c4d5e6f7g8h9i10Hejcllocaps.ck,' $'12b3c4d56f7g8h910Hjcllcps.ck,'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'xkfHld' $'xkfHld'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'worlefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzzdd!' $'wrlfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzzdd!'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'abcd\np\n\nc\nefghijlazzyog.klmnopquickyz' $'bcd\np\n\nc\nfghjlzzyg.klmnpqckyz'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'caps.zy' $'cps.zy'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'aaexamDEEEE!' $'xmD!'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'punctuat!uoHellon,' $'pnctt!Hlln,'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'Hexample@example.comello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?' $'Hxmpl@xmpl.cmll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'lThe quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.' $'lTh qck brwn fx jBBBCCCdddD!vHll,dg.'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'dog.hoday?' $'dg.hdy?'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'examplle@example..copm' $'xmpll@xmpl..cpm'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'The quick brown AEEIOUaeHelHlofox jumps over the lazyog.' $'Th qck brwn HlHlfx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'lazyog.dd' $'lzyg.dd'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'example@example.comThe quick brown fvawr!ousox jumps over the lazy dog.' $'xmpl@xmpl.cmTh qck brwn fvwr!sx jmps vr th lzy dg.'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'dog.howuick' $'dg.hwck'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'quiefghijklmnopquickyzck' $'qfghjklmnpqckyzck'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'AEIcaps.zyOUpaeiouq' $'cps.zypq'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'abcdHelloanThe, how tare youexample@example.comThe today?' $'bcdHllnTh, hw tr yxmpl@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'1a2b3c4d5e6fTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.7g8h9i10jklmnopqrstuvwxyzzzzzzz' $'12b3c4d56fTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.7g8h910jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'Hello, hTh!sare you today?' $'Hll, hTh!sr y tdy?'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'Hstr!caps.zyngcandllo, how are you today?' $'Hstr!cps.zyngcndll, hw r y tdy?'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'The quick kbrown fox jumps overt the lazyog.' $'Th qck kbrwn fx jmps vrt th lzyg.'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'punctuat!ocn,' $'pnctt!cn,'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'efgxkfHeZTldAEIOUaeHellohijklmnopqrstuvwxyz' $'fgxkfHZTldHllhjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'aaaEaAAdDEEEEE!' $'dD!'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'AEIOUe' $''
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'The quick brown fosx jumps over the lazyog.' $'Th qck brwn fsx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'eThe quickare brown fe' $'Th qckr brwn f'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'examplxHello,le@example.com' $'xmplxHll,l@xmpl.cm'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'xkfHeZTldAEIOUaeHello worpunctuat,!hoiHellon,ldd!iouq' $'xkfHZTldHll wrpnctt,!hHlln,ldd!q'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'youexample@examcaps.ckple.comThe' $'yxmpl@xmcps.ckpl.cmTh'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'xkfHeZTldAEIOUaeH worlddd!iouq' $'xkfHZTldH wrlddd!q'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'1a2b3c4d5e6f7g8h9i1ja0jklmnopqrstuvwxyzzzzzzz' $'12b3c4d56f7g8h91j0jklmnpqrstvwxyzzzzzzz'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'The qThe quick brown fox jumpsexample@example.comThe overfosx the lazy  dog.uick brown foxy g.' $'Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vrfsx th lzy  dg.ck brwn fxy g.'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'MBSXaaaaAAAABBBnumb3rs,CCCdddDEEEE!ebBdc' $'MBSXBBBnmb3rs,CCCdddD!bBdc'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'The quick brown fox jumps over the  lazy dog.h' $'Th qck brwn fx jmps vr th  lzy dg.h'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'sexamplxHello,le@example.comtr!!ng' $'sxmplxHll,l@xmpl.cmtr!!ng'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'lazzyaooog.' $'lzzyg.'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'examplle@examle.com' $'xmpll@xml.cm'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'Helllay?' $'Hllly?'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'puncotuat!oHellon,' $'pnctt!Hlln,'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'eample.com' $'mpl.cm'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'worlaaaaAAdDEEEE!dd!iouq' $'wrldD!dd!q'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'MBSXaaaaAAAABBdc' $'MBSXBBdc'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'laovnerzyog.' $'lvnrzyg.'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'fe' $'f'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'The quick kbrown fox jumpThe quick brown fox jumqTheps over the lazyog.s overt the lazyog.' $'Th qck kbrwn fx jmpTh qck brwn fx jmqThps vr th lzyg.s vrt th lzyg.'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'examplle@examexamplle@example.copm.com' $'xmpll@xmxmpll@xmpl.cpm.cm'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'xkfHeZTldAEIOUaeHello worpunctua t,!hoiHellon,ldd!iouq' $'xkfHZTldHll wrpnct t,!hHlln,ldd!q'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'He' $'H'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'yoo' $'y'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'The quick brown fox jumps odver the l azy dog.h' $'Th qck brwn fx jmps dvr th l zy dg.h'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'caps.ck' $'cps.ck'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'laovnerzyog.jyJiBLGfRP' $'lvnrzyg.jyJBLGfRP'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'laovnerzhyoHelTheg.jyJiBLGfRP' $'lvnrzhyHlThg.jyJBLGfRP'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'punctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,' $'pnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'t,!hoiHellon,ldd!iouq' $'t,!hHlln,ldd!q'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'aaexample@example.comTheaaAAAABabcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!' $'xmpl@xmpl.cmThBbcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'worrol' $'wrrl'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'xkfHeZTldAEIOUaeHello wdd!iouq' $'xkfHZTldHll wdd!q'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'Th!s 1s @ str!ngctuat,!oHellon, and var!ous caps.' $'Th!s 1s @ str!ngctt,!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'aaaaAAdEexample@example.comTheaDEEaaaaAAdDEEEaE!EEE!' $'dxmpl@xmpl.cmThDdD!!'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'Hellodog. world!' $'Hlldg. wrld!'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'The quick brown fox jumps over the lazy do.' $'Th qck brwn fx jmps vr th lzy d.'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'aaexample@example.comTheaaAAAABabcd' $'xmpl@xmpl.cmThBbcd'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!' $'dDHxmpl@xmpl.cmll,D!!'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'ww!h' $'ww!h'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'Hello, how tare youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe today?' $'Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'strTh!hpunctuat!oHellon,s' $'strTh!hpnctt!Hlln,s'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'The quick brown AEEIOUaeHdo.elHlofox jumps over the lazyog.' $'Th qck brwn Hd.lHlfx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'aaaaAAdEexample@aexample.comTheaDEEaaaaAAdDEEEaE!EEE!' $'dxmpl@xmpl.cmThDdD!!'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'totokday?jklmnoprstuvwxyzzzzzzzzThe' $'ttkdy?jklmnprstvwxyzzzzzzzzTh'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'wtoday?jklmnoprstuvwxHstr!caps.zyngcandllo,yzzzzzzzorld!' $'wtdy?jklmnprstvwxHstr!cps.zyngcndll,yzzzzzzzrld!'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'wefghijklmnogpqrstuvwxyztare' $'wfghjklmngpqrstvwxyztr'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'HelThe qThe quick brown strTh!hpunctuat!oHellon,ss over the lazy  dog.howuick brown foxy g.?' $'HlTh qTh qck brwn strTh!hpnctt!Hlln,ss vr th lzy  dg.hwck brwn fxy g.?'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'caps.t!on,' $'cps.t!n,'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'!h' $'!h'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'Th!s 1s @' $'Th!s 1s @'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'XbFTQMiAwt' $'XbFTQMwt'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'MBSXaaaaBAAAABBdc' $'MBSXBBBdc'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'eThe quicykare blazzyaoog.rown fe' $'Th qcykr blzzyg.rwn f'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'Hello,worldd!iouq   hh  tare you today?' $'Hll,wrldd!q   hh  tr y tdy?'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'Hello, h tarAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqe you today?' $'Hll, h trHll wrldD!dd!q y tdy?'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'today?og.h' $'tdy?g.h'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'aaaaaAAAABBBCCdDEEEE!Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.' $'BBBCCdD!Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'laovnerzyog.jyJiBLGfRsngandP' $'lvnrzyg.jyJBLGfRsngndP'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'The quick brown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.' $'Th qck brwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'tokday?jklmnoprstuvwxyzzztzzzzz' $'tkdy?jklmnprstvwxyzzztzzzzz'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'xkfHeZTldAHexample@example.comello,EIOUaepHello wdd!iouq' $'xkfHZTldHxmpl@xmpl.cmll,pHll wdd!q'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'xkfHeZTldAEIOUaeH' $'xkfHZTldH'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'punt!on,' $'pnt!n,'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'MBSXadHello,  hh  tare you today?og.hEEEE!ebBdc' $'MBSXdHll,  hh  tr y tdy?g.h!bBdc'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'eHellHellodog. world!o,' $'HllHlldg. wrld!,'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyog.' $'Th qHllbrwnck brwn HlHlfx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'xkfHeZTldAHexample@examllo,EIOUaepHello wdd!iouq' $'xkfHZTldHxmpl@xmll,pHll wdd!q'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'Hexample@example.comello, how efge you totokdayzzzzzday?' $'Hxmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'CpCOvCPPy' $'CpCvCPPy'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'wefghijklmnopqrstuvwxyztareorldd!' $'wfghjklmnpqrstvwxyztrrldd!'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzczzz' $'12b3c4d56f7g8h910jklmnpqrstvwxyzzzczzz'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'The quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.h' $'Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'tokday?jklumnoprstuvwxyzzztzzzzz' $'tkdy?jklmnprstvwxyzzztzzzzz'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'abcdHelloanThe,' $'bcdHllnTh,'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'AEEIOUaeHdo.elHlofox' $'Hd.lHlfx'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'aaaaAAAABBBCCCdddDElazzyaoog.EE!' $'BBBCCCdddDlzzyg.!'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngandlazyE!EEE!' $'dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngndlzy!!'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'str!!ngstr!!ng' $'str!!ngstr!!ng'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'AThe quiver the lazy dog.heiou' $'Th qvr th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'lago.' $'lg.'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'worlefghijklmnopqrstuvwxyztareyoo' $'wrlfghjklmnpqrstvwxyztry'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'watoday?jklmnoprstuvwxyzzzzzzzyoubcdorl' $'wtdy?jklmnprstvwxyzzzzzzzybcdrl'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?' $'Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'quiver' $'qvr'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'t,!hoiHellon,ldd!liouq' $'t,!hHlln,ldd!lq'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'txkfHeZTldAEIOUaeHare' $'txkfHZTldHr'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'xXyjcYzZ' $'xXyjcYzZ'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'taree' $'tr'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'caayoubd' $'cybd'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'Hello, how tare youexamplefghijlazzyog.klmnople.comTheyze@example.comThe today?' $'Hll, hw tr yxmplfghjlzzyg.klmnpl.cmThyz@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.' $'Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous caps.' $'Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s cps.'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'HelloanThe worldd!' $'HllnTh wrldd!'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'aa@example.comTheaDEEaaaaAAdDEEEaE!EEE!' $'@xmpl.cmThDdD!!'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'abcd\n\n\nc\novertfghijklmnopquickyz' $'bcd\n\n\nc\nvrtfghjklmnpqckyz'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'watodayhow?jklmnoprstuvwxyzzzzzzzyoubcdorl' $'wtdyhw?jklmnprstvwxyzzzzzzzybcdrl'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'pun!t!on,' $'pn!t!n,'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous .' $'Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s .'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'AEIxkfHeZldOUThe quick brown fox jumps over the lazy  dog.' $'xkfHZldTh qck brwn fx jmps vr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'cpunctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,aayoubd' $'cpnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,ybd'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'The quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.h' $'Th qck brwn fx jmps dvr .cmll,D!!th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.xample@example.comello, how efge you totokdayzzzzzday?' $'Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'The quick brown AEEIOUaeHdo.elHlofoxHelloanThe jumps over the lazyog.' $'Th qck brwn Hd.lHlfxHllnTh jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'abcd\np\n\nc\nefghijklmnopquickytoworld!day?jklmnoprstuvwxyzzzzzzzz' $'bcd\np\n\nc\nfghjklmnpqckytwrld!dy?jklmnprstvwxyzzzzzzzz'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'efghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz' $'fghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'tkokday?jklmnoprstuvwxyzzztzzzzz' $'tkkdy?jklmnprstvwxyzzztzzzzz'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'worlefghijklmnopquickytoday?jklmnoprstuvwxzzzzdd!' $'wrlfghjklmnpqckytdy?jklmnprstvwxzzzzdd!'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'jumqTheps' $'jmqThps'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'worlaaaaAAd!dd!iouqe' $'wrld!dd!q'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caps.' $'Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'punt!Hello wefghijklmnopqrstuvwxyztareorldd!,' $'pnt!Hll wfghjklmnpqrstvwxyztrrldd!,'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'aand' $'nd'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'The quick brocaayoubcdwn foxr jumps ovner the lazy  dog.' $'Th qck brcybcdwn fxr jmps vnr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'xkfHeZTldAHexample@XbFTQMiAwtexample.comello,EIOUaepHello' $'xkfHZTldHxmpl@XbFTQMwtxmpl.cmll,pHll'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'lazzy' $'lzzy'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'odverlazy' $'dvrlzy'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'wMdE' $'wMd'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'Hellobrowntare' $'Hllbrwntr'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caexample@example.comTheps.' $'Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cxmpl@xmpl.cmThps.'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'trstuvwxyzzztzzzzz' $'trstvwxyzzztzzzzz'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'examplle@Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.exameamplle@example.copm.com' $'xmpll@Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmmpll@xmpl.cpm.cm'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyAEIOUe' $'Th qHllbrwnck brwn HlHlfx jmps vr th lzy'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'strTh!hpunctuat!oHel' $'strTh!hpnctt!Hl'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'eTheaaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE! quicykare blazzyaoog.rown fe' $'ThBBBnmb3rs,CCCdddDw!!h! qcykr blzzyg.rwn f'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand quivervar!ous caps.xample@example.comello, how efge you totokdayzzzzzday?' $'Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd qvrvr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'jyJJiBLGfRP' $'jyJJBLGfRP'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'The quick br ocaayoubcdwn foxr jumps ovner the lazy  dog.' $'Th qck br cybcdwn fxr jmps vnr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'aa@example.comTheaaDEEaaaaAThe quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.hAdDEEEaE!EEE!' $'@xmpl.cmThDTh qck brwn fx jmps dvr .cmll,D!!th lzy dg.hdD!!'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'Hellodog. worstr!nld!' $'Hlldg. wrstr!nld!'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps. str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps. str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'dHello,' $'dHll,'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'aa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!' $'@xmpwl,!hl.cmThDdD!!'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'jumpsexamplecaps.xample@example.comello,@example.comThe' $'jmpsxmplcps.xmpl@xmpl.cmll,@xmpl.cmTh'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'p,unc,' $'p,nc,'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e quick brown hfox  jumps over the lazy  dog.' $'Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz! qck brwn hfx  jmps vr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'lagoTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.' $'lgTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'br' $'br'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'Hellodog. worstr!nltoday?og.hd!' $'Hlldg. wrstr!nltdy?g.hd!'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'AEEIayoubc' $'ybc'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'caaydoubd' $'cydbd'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'dog.howuoverfosxick' $'dg.hwvrfsxck'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zyandlazyE!EEE!' $'dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zyndlzy!!'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'AEIOUaThe quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.heiou' $'Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'!!anThehwayoubcdorl' $'!!nThhwybcdrl'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'lazHellod1a2b3c4d5e6f7g8h9i10Hello,og.zcaexample@example.comTheps.' $'lzHlld12b3c4d56f7g8h910Hll,g.zcxmpl@xmpl.cmThps.'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, an d var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, n d vr!s cps.'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'wdThe quick brown fox jumps over the  lazy dog.hd!iouq' $'wdTh qck brwn fx jmps vr th  lzy dg.hd!q'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'thHello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!se' $'thHll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'hHellodog.ow' $'hHlldg.w'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'caps.exameamplle@example.copm.com' $'cps.xmmpll@xmpl.cpm.cm'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'AEIxkfHeZldOUThe quick bzy  dog.' $'xkfHZldTh qck bzy  dg.'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'wlazzyayoubcdorl' $'wlzzyybcdrl'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'The quick brown foHello, how tare you today?x jumps over txXyYzZhe lazy dog.h' $'Th qck brwn fHll, hw tr y tdy?x jmps vr txXyYzZh lzy dg.h'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'caps.zyandlazyE!EEE!' $'cps.zyndlzy!!'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'efgxkfHeZTldAEIOUaeHellohijklmnopqrustuvwxyz' $'fgxkfHZTldHllhjklmnpqrstvwxyz'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'jyJHellobrown world!iBLGfRP' $'jyJHllbrwn wrld!BLGfRP'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'Tver the  lazy dog.h' $'Tvr th  lzy dg.h'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e' $'Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'foxx' $'fxx'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'The quick br ocaayoubcdwn foxr jukmps ovner the lazy  dog.' $'Th qck br cybcdwn fxr jkmps vnr th lzy  dg.'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'AThe' $'Th'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'AEIOUae' $''
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'quiefghijklmnopquick' $'qfghjklmnpqck'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'caps.exameamplAEIOUaele@example.copm.com' $'cps.xmmpll@xmpl.cpm.cm'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'jumpseThe' $'jmpsTh'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'lagoTh!s 1s @ str!ngl w!th numb3rs,wdd!iouq' $'lgTh!s 1s @ str!ngl w!th nmb3rs,wdd!q'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'xkflazyog.ddHld' $'xkflzyg.ddHld'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'quiefghijkulmnopquick' $'qfghjklmnpqck'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'dHello,  hh  taare you today?og.h' $'dHll,  hh  tr y tdy?g.h'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'examplle@examexamplle@exampaa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!le.copm.com' $'xmpll@xmxmpll@xmp@xmpwl,!hl.cmThDdD!!l.cpm.cm'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'dog.hAdDEEEaE!EEE!' $'dg.hdD!!'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ojyJHellobrown world!iBLGfRPus caps.' $'Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!jyJHllbrwn wrld!BLGfRPs cps.'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'aaaaAAAxkfHeZTldAHexample@example.comello,EIOUaepHelloABBBCCdDEEEE!' $'xkfHZTldHxmpl@xmpl.cmll,pHllBBBCCdD!'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'HellTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous.o,' $'HllTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s.,'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'worlefghijklmnopqrstuvwxyzt' $'wrlfghjklmnpqrstvwxyzt'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'jummps' $'jmmps'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'quiefghijkulmnAEIOUaeiojyJiBLRGfRPopqpuick' $'qfghjklmnjyJBLRGfRPpqpck'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aar!ous caps.ps.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, r!s cps.ps.'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'pun!t!onworld!iBLGfRPus,' $'pn!t!nwrld!BLGfRPs,'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe' $'yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'HHe' $'HH'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'caps.ps.' $'cps.ps.'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'aaexamDEEE!' $'xmD!'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'aaaaAAAABBBnumb3t,!hoiHellon,ldd!liouqrs,CCCdddDEEEE!' $'BBBnmb3t,!hHlln,ldd!lqrs,CCCdddD!'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'foHello,worlaaaaAAdDEEEE!dd!iouq' $'fHll,wrldD!dd!q'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.1a2b34c4d5e6f7g8h9i10Hello,' $'Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.12b34c4d56f7g8h910Hll,'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'lworldd!azzyog.' $'lwrldd!zzyg.'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'Hello, how tare youexamplefghijlazzyog.klmnopquickexamplle@example.comTheyze@example.comThe today?' $'Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpll@xmpl.cmThyz@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'!!anThcehwayoubcdorl' $'!!nThchwybcdrl'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'todTh!s 1s @ str!ng at,!jyJJiBLGfRPoHellon, and var!ous caps.ay?og.h' $'tdTh!s 1s @ str!ng t,!jyJJBLGfRPHlln, nd vr!s cps.y?g.h'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'Hello, how tare youexamplefghijlazzyog.klmnopayoubcd\n\n\n\nefghijklmnopqrstuvwxyzle.comTheyze@example.comThe today?' $'Hll, hw tr yxmplfghjlzzyg.klmnpybcd\n\n\n\nfghjklmnpqrstvwxyzl.cmThyz@xmpl.cmTh tdy?'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'1xkfHeZTldAEIOUaeHelloa2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzz' $'1xkfHZTldHll2b3c4d56f7g8h910jklmnpqrstvwxyzzz'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'w' $'w'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'aaaaAAdDEEaaaaHEexample@example.comello,DEEEE!EEE!' $'dDHxmpl@xmpl.cmll,D!!'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'cpunctuaTh!s' $'cpnctTh!s'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'strtokday?jklmnoprstuvwxyzzztzzzzz!ng' $'strtkdy?jklmnprstvwxyzzztzzzzz!ng'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous cappun!t!onworld!iBLGfRPus,s.' $'Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cppn!t!nwrld!BLGfRPs,s.'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'caps.worlefghijklmnopqrstuvwxyztareyoot!on,' $'cps.wrlfghjklmnpqrstvwxyztryt!n,'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'The quick tbrown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.' $'Th qck tbrwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'hHello,' $'hHll,'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'jaaaaAAAAeBBBCCtoday?og.hCg.' $'jBBBCCtdy?g.hCg.'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'Th!s 1s @ str!ng w!th numb3Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?rs, punctuat,!oHellnumb3rs,on, and var!ous caps.' $'Th!s 1s @ str!ng w!th nmb3Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'The quick brown ox jumps over the  lazy dog.h' $'Th qck brwn x jmps vr th  lzy dg.h'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'tokday?jkxkfHeZTldAEIOUaeHlmnoprstuvxwxyzzzzzzzz' $'tkdy?jkxkfHZTldHlmnprstvxwxyzzzzzzzz'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'gefghredog.hday?' $'gfghrdg.hdy?'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'aaaaAAAAABBBCCCdddDElazzyaoog.EE!' $'BBBCCCdddDlzzyg.!'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'Hello,  hh  tare you tod?' $'Hll,  hh  tr y td?'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'dog.hoAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqwuick' $'dg.hHll wrldD!dd!qwck'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'str!ngctuat,!oHellon,' $'str!ngctt,!Hlln,'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'xXyjcYzZwntare' $'xXyjcYzZwntr'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'The qexamplle@example.comuick brown foxw!!hy g' $'Th qxmpll@xmpl.cmck brwn fxw!!hy g'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'eThe' $'Th'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'caps.efghijklmnTh!szy' $'cps.fghjklmnTh!szy'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'aaexamDEE!' $'xmD!'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'trstuvwxHello world!yzzztzzzzz' $'trstvwxHll wrld!yzzztzzzzz'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'w!hthAEEIOUaeHelHlo' $'w!hthHlHl'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'qexamplle@example.comuick' $'qxmpll@xmpl.cmck'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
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
