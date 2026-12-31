source ./solution.sh

# check CASE EXPECTED CLASS_NAME EXTENSION...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  # The sentinel keeps the trailing newlines of the output.
  got=$(strongest_extension "$@"; printf x)
  got=${got%x}
  # One final newline ends the output line and is not part of the result.
  if [[ "$got" != "$expected" && "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "${got%$'\n'}" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Watashi.eIGHt8OKe' $'Watashi' $'tEN' $'niNE' $'eIGHt8OKe'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'Boku123.YEs.WeCaNe' $'Boku123' $'nani' $'NazeDa' $'YEs.WeCaNe' $'32145tggg'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'__YESIMHERE.NuLl__' $'__YESIMHERE' $'t' $'eMptY' $'nothing' $'zeR00' $'NuLl__' $'123NoooneB321'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'K.TAR' $'K' $'Ta' $'TAR' $'t234An' $'cosSo'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'__HAHA.123' $'__HAHA' $'Tab' $'123' $'781345' $'-_-'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'YameRore.okIWILL123' $'YameRore' $'HhAas' $'okIWILL123' $'WorkOut' $'Fails' $'-_-'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'finNNalLLly.WoW' $'finNNalLLly' $'Die' $'NowW' $'Wow' $'WoW'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'_.Bb' $'_' $'Bb' $'91245'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'Sp.671235' $'Sp' $'671235' $'Bb'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'Test1.UPPERCASE' $'Test1' $'UPPERCASE' $'uppercase' $'1111'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'Test2.capitalLETTERS' $'Test2' $'capitalLETTERS' $'lowercaseletters' $'mIxEdcAsE'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'Test3.TWoUPPERcaseletTErs' $'Test3' $'oneUPPERcaseletter' $'TWoUPPERcaseletTErs' $'threeUppercaseletters' $'fourlowercaseletters'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'Test4.12345' $'Test4' $'ALLUPPERcaseletters' $'ALLlowercaseletters' $'Nolettersatall123' $'12345'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'Test5.THREE' $'Test5' $'ZERO' $'one' $'Two' $'THREE' $'four' $'FIVE' $'six' $'seven' $'eight' $'nine' $'10'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'Person.AGE' $'Person' $'TEst' $'Name' $'naMe' $'AGE'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'Animal.CAMel' $'Animal' $'CAMel' $'hOrSE' $'DoG'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'Vehicle.CAR' $'Vehicle' $'Automobile' $'CAR' $'SuPerbIkE' $'Z'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'Computer.MONITOR' $'Computer' $'Laptop' $'DEsktop' $'TABLET' $'MONITOR' $'MOUSE' $'KEYboard'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'Book.NOVEL' $'Book' $'NOVEL' $'picturebook' $'COOkbook' $'Dictionary' $'Encyclopedia'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'Computer.MONITOR' $'Computer' $'Laptop' $'DEsktop' $'TABLET' $'MONITOR' $'MOUSE' $'KEYboard' $'KEYeightboard'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'Compter.MONITOR' $'Compter' $'Laptop' $'DEsktop' $'TABLET' $'MONITOR' $'MOUSE' $'KEYboard' $'KEYeightboard'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'Computer.MONITOR' $'Computer' $'Laptop' $'DEsktop' $'TABLET' $'MONITOR' $'MOUSE' $'KEYeightboard'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'Vehcice.CAR' $'Vehcice' $'Automobile' $'CAR' $'Vehicle' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'VehciceBook.CAR' $'VehciceBook' $'Automobile' $'CAR' $'Vehicle' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'Animaal.CAMel' $'Animaal' $'CAMel' $'hOrSE' $'DoG'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'Animal.capitalLETTERS' $'Animal' $'capitalLETTERS' $'lowercaseletters' $'mIxEdcAsE'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'Test1.UPPERCASE' $'Test1' $'UPPERCASE' $'uppercase' $'uppercasse' $'1111'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'Test1.UPPERCASE' $'Test1' $'UPPERCASE' $'uppercase' $'Animal'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'Vehcice.CAR' $'Vehcice' $'Automobile' $'CAR' $'Vehicele' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'T1e1st1.UPPERCASE' $'T1e1st1' $'UPPERCASE' $'uppercase' $'1111'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'Test3.oneUPPERcaseletter' $'Test3' $'oneUPPERcaseletter' $'threeUppercaseletters' $'fourlowercaseletters' $'threeUppercaseletters'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'Vehcice.CAR' $'Vehcice' $'bIkE' $'Automobile' $'CAR' $'Vehicle' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'eightTeste3.UPPERCASE' $'eightTeste3' $'UPPERCASE' $'uppercase' $'Animal'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'AniVehcicemal.CAMel' $'AniVehcicemal' $'CAMel' $'hOrSE' $'DoG'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'Test5.THREE' $'Test5' $'ZERO' $'one' $'Two' $'THREE' $'four' $'FIVE' $'six' $'FVIVE' $'seven' $'eight' $'nine' $'10'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'VehciceBo.CAR' $'VehciceBo' $'Automobile' $'CAR' $'Vehicle' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'Test1.UPPERSCASE' $'Test1' $'UPPERSCASE' $'uppercase' $'Animal'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'Test1.UPPERCASE' $'Test1' $'UPPERCASE' $'uppercase' $'uppercasse' $'1Test5111'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'Animal.ZERO' $'Animal' $'Do' $'CAMel' $'hOrSE' $'ZERO'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'eightTeste3.UPPERCASE' $'eightTeste3' $'aAnimal' $'UPPERCASE' $'uppercase' $'Animal'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'TeTst3CTest3omputer.TWoUPPERcaseletTErs' $'TeTst3CTest3omputer' $'oneUPPERcaseletter' $'TWoUPPERcaseletTErs' $'fourlowercaseletteNamers' $'threeUppercaseletters' $'fourlowercaseletters'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'Vehcpicturebccookoobk.CAR' $'Vehcpicturebccookoobk' $'Automobile' $'CAR' $'Vehicle' $'SuPerbIkE' $''
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'Test5.THREE' $'Test5' $'ZERO' $'one' $'Two' $'THREE' $'fur' $'four' $'FIVE' $'six' $'FVIVE' $'seven' $'eight' $'nine' $'10'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'AnimAnimaonelal.CAMel' $'AnimAnimaonelal' $'CAMel' $'hOrSE' $'DoG'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'_.GIMMETH3L00TZ!' $'_' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'ClassName.GHIJKLMN' $'ClassName' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLMN'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'My_class.HHHHHH' $'My_class' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'MYCLASS.ASDFGHJKL' $'MYCLASS' $'qwerty' $'asdfgh' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'testing1.TESTING2' $'testing1' $'TESTING2' $'TEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'AnotherClass.WORLD' $'AnotherClass' $'hello' $'WORLD' $'Python321' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'MyClass.UVWxYZ' $'MyClass' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'YetAnotherClass.DDDDDD' $'YetAnotherClass' $'1' $'BBB' $'ccc' $'DDDDDD' $'EEEeeeE' $'ffffff'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'OneMoreClass.AAAaA' $'OneMoreClass' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'s3cr3tK3y.AbCdEfG' $'s3cr3tK3y' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'MyCslass.UVWxYZ' $'MyCslass' $'hIjKlmn' $'OPqrst' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'AnotherClass_.WORLD' $'AnotherClass_' $'hello' $'WORLD' $'Python321' $'TEST' $'Python3yolo21' $'Extend'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'MExtendy_class.HHHHHH' $'MExtendy_class' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'MYCLASS.ASDFGHJKL' $'MYCLASS' $'qwerty' $'asdfgh' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'qweqrty' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'My_classMYCLASS.HHHHHH' $'My_classMYCLASS' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'ClassaName.GHIJKLMN' $'ClassaName' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLMN'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'ClassaName.GHIJKLN' $'ClassaName' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLN'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'otherClahellorss.WORLD' $'otherClahellorss' $'hello' $'WORLD' $'Python321' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'s3cr3tK3y.Z' $'s3cr3tK3y' $'Hijklmno' $'pqrstuvwxy' $'Z'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'s3cr3tK3y.Z' $'s3cr3tK3y' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'ClassaName.GHIHJKLN' $'ClassaName' $'GHIHJKLN' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLN'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'otherClahellorss.WORLD' $'otherClahellorss' $'hello' $'WORLD' $'ExtAbCdEfGend' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'My_classMYCLASS.HHHHHH' $'My_classMYCLASS' $'Aaa' $'ZZZZ' $'dddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'Python321_.GIMMETH3L00TZ!' $'Python321_' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'My_classLMYCLASS.HHHHHH' $'My_classLMYCLASS' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'s3cr3tK3y.AbCdEfG' $'s3cr3tK3y' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'YetAnotherClass.GIMMETH3L00TZ!' $'YetAnotherClass' $'1' $'BBB' $'GIMMETH3L00TZ!' $'ccc' $'DDDDDD' $'EEEeeeE' $'ffffff'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'MExtendy_class.HHHHHH' $'MExtendy_class' $'Aaa' $'ddd' $'E' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'My_class.ASDFGHJKL' $'My_class' $'qwerty' $'asdfgh' $'zxcvbn' $'ASDFGHJKL' $'qwewrty' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'Another_class.AbCdEfASDFGHJKLG' $'Another_class' $'AbCdEfG' $'Hijklmno' $'12345' $'AbCdEfASDFGHJKLG' $'pqrstuvwxy' $'Z' $'12345'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'dddd.Hijklmno' $'dddd' $'Hijklmno' $'pqrstuvwxy' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'ClassaNamse.GHIJKLMN' $'ClassaNamse' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLMN' $'XXXXXXx'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'MyClass.AbcDEFg' $'MyClass' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVotherClahellorssWxYZ'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'_.GIMMETH3L00TZ!' $'_' $'yolo' $'900000000' $'s3cr3tKK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'My_classLMYCLASS_.GIMMETH3L00TZ!' $'My_classLMYCLASS_' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'s3cr3tK3y.My__classMYCLASS' $'s3cr3tK3y' $'AbCdEfG' $'Hijklmno' $'My__classMYCLASS' $'pqrstuvwxy' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'_.900000000' $'_' $'yolo' $'900000000' $'s3cr3tK3y'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'s3cr3tK3y.Z' $'s3cr3tK3y' $'Hijklmno' $'pqrstuvwxy' $'Z' $'pqrstuvwxy'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'ClassaName.GHIJKLN' $'ClassaName' $'XXXXXX' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLN'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'MYCLASS.ASDFGHJKL' $'MYCLASS' $'qwerty' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'MyClasss.UVWxYZ' $'MyClasss' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'s3cr3tK3y.My__classMYCLASS' $'s3cr3tK3y' $'AbCdEfG' $'My__classMYCLASS' $'pqrstuvwxy' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'otherClahellorss.WORLD' $'otherClahellorss' $'ClassaNamse' $'WORLD' $'ExtAbCdEfGend' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'My_classMYCLASS.HHHHHH' $'My_classMYCLASS' $'Aaa' $'ZZZZ' $'dddd' $'E' $'HHHHHH' $'ZZZZ' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'MYCLASMyClasssS.ASDFGHJKL' $'MYCLASMyClasssS' $'qwerty' $'asdfgh' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'qweqrty' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345' $'AbCdEfG'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'AnotherClas_.WORLD' $'AnotherClas_' $'hello' $'WORLD' $'Python321' $'TEST' $'Python3nyolo21' $'Extend' $'Python3yolo21'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'ClassaNamse.XXXXXXx' $'ClassaNamse' $'XXXXXXx' $'AAA' $'bbBbB' $'Bbcde' $'MyClasss' $'XXXXXXx'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'ddGHIHJKLNdd.Hijklmno' $'ddGHIHJKLNdd' $'Hijklmno' $'pqrstuvwxy' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'qwewrty.900000000' $'qwewrty' $'ylo' $'yolo' $'900000000' $'s3cr3tK3y'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'OPqrst.AbCdEfG' $'OPqrst' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'MExtendy_class.HHHHHH' $'MExtendy_class' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'AnotAbCdEfASDFGHJKLGher_class.AbCdEfASDFGHJKLG' $'AnotAbCdEfASDFGHJKLGher_class' $'AbCdEfG' $'Hijklmno' $'12345' $'AbCdEfASDFGHJKLG' $'pqrstuvwxy' $'Z' $'12345'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'My_class.HHHHHH' $'My_class' $'Aaa' $'ZZZzxcvbnZ' $'ddd' $'E' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'otherClahellorss.WORLD' $'otherClahellorss' $'ClassaNamsse' $'WORLD' $'ExtAbCdEfGend' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'ys3cr3tK3y.Z' $'ys3cr3tK3y' $'Hijklmno' $'pqrstuvwxy' $'Z'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'YetAnotherClasUVWxYZs.DDDDDD' $'YetAnotherClasUVWxYZs' $'1' $'BBB' $'ccc' $'DDDDDD' $'EEEeeeE' $'ffffff' $'EEEeeeE'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'MnYetAnSlaassYCLASS.ASDFGHJKL' $'MnYetAnSlaassYCLASS' $'qwerty' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'My_class.ASDFGHJKL' $'My_class' $'ddddDDD' $'asdfgh' $'zxcvbn' $'ASDFGHJKL' $'qwewrty' $'ZXCVBNM' $'asdfgh'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass.ASDFGHJKL' $'nYetAnotherCMYCLASSlassnothGIM!METYoetAnoEEErClassH3L00TZ!yoloerClass' $'qwerty' $'zxcvbn' $'QWERTY' $'ASDFGHJKL' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'ClassaName.GHIJKLN' $'ClassaName' $'XXXXXX' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLN' $'GHIJKLN'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'Python321_.GIMMETH3L00TZ!' $'Python321_' $'yolo' $'nYetAnotherCMYCLASSlaass' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'test.AbCdEfG' $'test' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345' $'AbCdEfG'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'MMy_classMYCLASS.HHHHHH' $'MMy_classMYCLASS' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'x1UXXXXXXxVWxYZ.DDDDDD' $'x1UXXXXXXxVWxYZ' $'1' $'BBB' $'ccc' $'DDDDDD' $'EEEeeeE' $'ffffff' $'EEEeeeE'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'Another_css.AbCdEfG' $'Another_css' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'test.Z' $'test' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345' $'AbCdEfG'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'My_class.HHHHHH' $'My_class' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'E'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'MMy_classMYCLASS.HHHHHH' $'MMy_classMYCLASS' $'Aaa' $'ZZZZ' $'ddd' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'My_class.ASDFGHJKL' $'My_class' $'ddddDDD' $'asdfgh' $'Aaa' $'zxcvbn' $'ASDFGHJKL' $'qwewrty' $'ZXCVBNM' $'asdfgh'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'MYCLASS.HHHHHH' $'MYCLASS' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'My_classMYCLASS.HHHHHH' $'My_classMYCLASS' $'Aa' $'ZZZZ' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'AbCdEfG'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'ClassNaMqwertyy_classLMYCLA_e.GHIJKLMN' $'ClassNaMqwertyy_classLMYCLA_e' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLMN'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'My__classMYCLASS.HHHHHH' $'My__classMYCLASS' $'ZZZZ' $'dddd' $'E' $'HHHHHH' $'ZZZZ' $'ZZZZ' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'My_class.HHHHHH' $'My_class' $'Aaa' $'ZZZZ' $'HHHMeyOneMoreClassClass' $'ddd' $'E' $'HHHHHH' $'E' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'My_class.HHHHHH' $'My_class' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHH' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'ddGHIHJKLNdd.WORLD' $'ddGHIHJKLNdd' $'hello' $'WORLD' $'Python321' $'TEST' $'Python3yolo21' $'Extend'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'OPqrst.AbCdEfG' $'OPqrst' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'12345'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'ClassaNamse.GHIJKLN' $'ClassaNamse' $'XXXXXX' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLN' $'GHIJKLN'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'otherClahellorss.WORLD' $'otherClahellorss' $'ClassaNamsse' $'WORLD' $'ExtAbCdEfGend' $'Extend'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'ClassaNamse.HHHHHH' $'ClassaNamse' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'MExty_class.E' $'MExty_class' $'Aaa' $'ddd' $'E' $'HHYetAnotherClassHHHH'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'MMExtendy_classy_classMYCLASS.HHHHHH' $'MMExtendy_classy_classMYCLASS' $'Aaa' $'ZZZZ' $'dddd' $'AAaa' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'s3cr3tKK3y.AbCdEfG' $'s3cr3tKK3y' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'MExtendy_clasAnotherClasss.HHHHHH' $'MExtendy_clasAnotherClasss' $'Aaa' $'ZZZZ' $'ddd' $'E' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'My_class.ASDFGHJKL' $'My_class' $'qwerty' $'asdfgh' $'zxcvbHHHMeyOneMoreClassClassn' $'ASDFGHJKL' $'qwewrty' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'JDLRFD.AbcDEFg' $'JDLRFD' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVotherClahellorssWxYZ' $'hIjKlmn'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'test.AbCdEfG' $'test' $'AbCdEfG' $'Hijklmno' $'12345' $'pqrstuvwxy' $'Z' $'12345' $'AbCdEfG' $'pqrstuvwxy'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass.GIMMETH3L00TZ!' $'My_classLMYCLASS_nnYetAnotherCMYsCLASSUVWxYZlass' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'YoetAnoEEErClasslassaName.GHIJKLMN' $'YoetAnoEEErClasslassaName' $'XXXXXXx' $'AAA' $'ffffff' $'Bbcde' $'GHIJKLMN'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'MExtendyc_class.HHHHHH' $'MExtendyc_class' $'Aaa' $'ZZZZ' $'E' $'HHHHHH'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_.UVWxYZ' $'MyClasssnYetAnotherCMYsCLASMqwertyy_classLMYCLASS_' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ' $'OPqrst'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'My_class.ASDFGHJKL' $'My_class' $'qwerty' $'asdfgCcCcC' $'zxcvbHHHMeyOneMoreClassClassn' $'ASDFGHJKL' $'qwewrty' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'MMy_clasMEAAAaAxtendy_classsMYCLASS.HHHHHH' $'MMy_clasMEAAAaAxtendy_classsMYCLASS' $'Aaa' $'ZZZZ' $'HHHHHH' $'ZZZZ'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'.okIWILL123' $'' $'HhAas' $'okIWILL123'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'$pecial_&_Cl@ss_name.YoUReXt' $'$pecial_&_Cl@ss_name' $'YoUReXt'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'123ThisIsTheClassName456.EX4' $'123ThisIsTheClassName456' $'Ex1' $'ex2' $'ex3' $'EX4'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'ThisIsTheClassName.ThisIsTheExtension' $'ThisIsTheClassName' $'ThisIsTheExtension'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'NoExtensionHasUpperCaseOrLowerCase.1234' $'NoExtensionHasUpperCaseOrLowerCase' $'1234' $'5678' $'9987' $'hello'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'.DEF' $'' $'abc' $'DEF' $'gHi'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'SampleClass.eFG' $'SampleClass' $'Abc' $'ddD' $'eFG'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'SampleClass.AAA' $'SampleClass' $'AAA' $'BBB' $'CCC'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'SampleClass.aBc' $'SampleClass' $'aBc' $'dEf' $'Ghi'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'SampleClass.AbC' $'SampleClass' $'AbC' $'DeF' $'gHI'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'UVWxYZ.WORLD' $'UVWxYZ' $'hello' $'WORLD' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'AAA.UVWxYZ' $'AAA' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'testing1.TESTING2' $'testing1' $'TESTING2' $'TOPqrstEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'MyClass.AbcDEFg' $'MyClass' $'AbcDEFg' $'hIjKlmn' $'OPqrst'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'AbCdEfG.AAAaA' $'AbCdEfG' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'UVWxYZ.WORLD' $'UVWxYZ' $'WORLD' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'YetAnotherClass.DDDDDD' $'YetAnotherClass' $'1' $'BBB' $'ccc' $'DDDDDD' $'ffffff'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'MyClass.UVWxYZ' $'MyClass' $'AbcDEFg' $'hIjKlmn' $'Bbcde' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'My_class.ZZZZ' $'My_class' $'Aaa' $'ZZZZ' $'ddd' $'E'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'AbCdETESTING2fG.AAAaA' $'AbCdETESTING2fG' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'AbCdEfG.AAAaA' $'AbCdEfG' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop' $'ddddDDD'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'MYCLASS.WORLD' $'MYCLASS' $'hello' $'WORLD' $'Python321' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'Tg1.TESTING2' $'Tg1' $'TESTING2' $'TOPqrstEST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'fffffBbcdeAaaff.AAAaA' $'fffffBbcdeAaaff' $'AAAaA' $'bbBbB' $'CcCcC' $'ass' $'EEE' $'FgHiJ' $'kLMNop' $'ddddDDD'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'1235' $'Hijklmno' $'12345' $'vpqrstuvwxy' $'Z'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'Tg.TESTING2' $'Tg' $'TESTING2' $'TOPqrstEST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'TESTING2.AAAaA' $'TESTING2' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'M1235yClass.UVWxYZ' $'M1235yClass' $'AbcDEFg' $'hIjKlmn' $'Bbcde' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'T1.TESTING2' $'T1' $'TESTING2' $'TOPqrstESST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'MYCLASS.ASDFGHJKL' $'MYCLASS' $'qwerty' $'asdfgh' $'zxcvbn' $'QWERTY' $'MYCLASS' $'ASDFGHJKL' $'ZXCVBNM'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'1.TESTING2' $'1' $'TESTING2' $'TOPqrstEST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'TESTING2.AAAaA' $'TESTING2' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'hello' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'T1.WORLD' $'T1' $'hello' $'WORLD' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'TESTING2.AAAaA' $'TESTING2' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'OneMorCassNaame.AAAaA' $'OneMorCassNaame' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'testing1.GIMMETH3L00TZ!' $'testing1' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'M1235yClas.UVWxYZ' $'M1235yClas' $'AbcDEFg' $'hIjKlmn' $'Bbcde' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'T1.TESTING2' $'T1' $'TESTING2' $'TOPqrstEST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'T1.WORLD' $'T1' $'hello' $'WORLD' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend' $'WORLD'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'MCyClass.UVWxYZ' $'MCyClass' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'_.GIMMETH3L00TZ!' $'_' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'1234GHIJKLMN5.TESTING2' $'1234GHIJKLMN5' $'TESTING2' $'TOPqrstEST' $'TOPqrsttEST' $'test' $'tEstin3g'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'YetAtEstin3gnotherClass.DDDDDD' $'YetAtEstin3gnotherClass' $'1' $'BBB' $'ccc' $'DDDDDD' $'EEEeeeE' $'ffffff'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'Ye1234GHIJKLMN5tAnotherClass.DDDDDD' $'Ye1234GHIJKLMN5tAnotherClass' $'1' $'BBB' $'ccc' $'DDDDDD' $'ffffff'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'M1235yClass.UVWxYZ' $'M1235yClass' $'AbcDEFg' $'hIjKlmn' $'Bbcde' $'UVWxYZ' $'AbcDEFg'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'Tg.UVWxYZ' $'Tg' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'Ye1234GHIJKLMN5tAnotherClass.DDDDDD' $'Ye1234GHIJKLMN5tAnotherClass' $'HHHHHM1235yClassHExteand1' $'BBB' $'ccc' $'DDDDDD' $'ffffff'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'TESTINT2G2.AAAaA' $'TESTINT2G2' $'AAAaA' $'bbBbB' $'CcCcC' $'testiffffffngg1' $'EEE' $'kLMNop' $'bbBbB'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'_Exteasdfghnd.GIMMETH3L00TZ!' $'_Exteasdfghnd' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'T11.WORLD' $'T11' $'hello' $'WORLD' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'AbCEdEfG.AAAaA' $'AbCEdEfG' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'EEE' $'FgHiJ' $'kLMNop'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'YetAtEstin3gnotherClass.DDDDDD' $'YetAtEstin3gnotherClass' $'1' $'BBB' $'ccc' $'DDDDDD' $'bbBbBeeE' $'ffffff'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'AbCdEfG.AAAaA' $'AbCdEfG' $'AAAaA' $'bbBbB' $'CcCcC' $'ddddDDD' $'xcvbnAAAaA' $'EEE' $'FgHiJ' $'kLMNop' $'ddddDDD'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'MyClMasss.DDDDDD' $'MyClMasss' $'1' $'BBB' $'ccc' $'DDDDDD' $'bbBbBeeE' $'ffffff'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'TgTg1.UVWxYZ' $'TgTg1' $'AbcDEFg' $'hIjKlmn' $'OPqrst' $'UVWxYZ' $'UVWxYZ'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'Another_class.AbCdEfG' $'Another_class' $'AbCdEfG' $'1235' $'Hijklmno' $'12345' $'vpqrstuvwxy' $'Z' $'Hijklmno'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'YCBBBLASS.DDDDDD' $'YCBBBLASS' $'1' $'BBB' $'ccc' $'DDDDDD' $'ffffff'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'T1.TEST' $'T1' $'hello' $'Python321' $'Exteasdfghnd' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'M12ss.UVWxYZ' $'M12ss' $'AbcDEFg' $'hIjKlmn' $'Bbcde' $'UVWxYZ' $'AbcDEFg'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'BBBB.AAAaA' $'BBBB' $'AAAaA' $'bbBbB' $'CcCcC' $'testiffffffngg1' $'EEE' $'kLMNop' $'bbBbB'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'_Exteasdfghnd.GIMMETH3L00TZ!' $'_Exteasdfghnd' $'yMCyClassolo' $'yolo' $'900000000' $'s3cr3tK3y' $'GIMMETH3L00TZ!'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'T1.WORLD' $'T1' $'hello' $'WORLD' $'Python321' $'Exteasdfghnd' $'helHHHHHHEHxteasdkLMNopfBBBghndo' $'TEST' $'Extend'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
echo OK
