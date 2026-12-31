source ./solution.sh

# check CASE EXPECTED [KEY VALUE]...
# EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1 expected=$2 status result
  shift 2
  ( check_dict_case "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    echo "case $c: got $result, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 true $'p' $'pineapple' $'b' $'banana'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false $'p' $'pineapple' $'A' $'banana' $'B' $'banana'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 false $'p' $'pineapple' $'5' $'banana' $'a' $'apple'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 false $'Name' $'John' $'Age' $'36' $'City' $'Houston'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 true $'STATE' $'NC' $'ZIP' $'12345'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true $'fruit' $'Orange' $'taste' $'Sweet'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 true $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'NEW YORK' $'INCOME' $'$50,000'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new york' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 false $'1' $'apple' $'2' $'banana' $'3' $'cherry'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true $'orange' $'fruit'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 false $'8' $'banana'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true $'yellow' $'color'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 false $'2019' $'year'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 true $'PI' 3.14159
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New York' $'FIRST_NAME' $'cherry'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 false $'2019' $'yeyar'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false $'1' $'apple' $'2' $'banana' $'3' $'cherry' $'Income' $'chINCEOMEerry'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 true $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'NK' $'INCOME' $'$50,000'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new york' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 true $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'NEW YORK' $'INCOME' $'$50,000' $'COME' $'$50,0000'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false $'1' $'apple' $'2' $'banana' $'3' $'cherry' $'Income' $'New York'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 true $'yellow' $'color' $'yell' $'clor'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 36
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 true $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'INCOME' $'$50,000'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false $'2' $'banana' $'3' $'cherry' $'Income' $'New York' $'$50,000' $'chrerry' $'Inconme' $'bana'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$50,000' $'ageage' $'Dooe'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'NK' $'INCOME' $'$50,000' $'1' 35
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'LASTNAE' $'new yorAgeIncIomek'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false $'2' $'banana' $'3' $'cherry' $'Income' $'New York'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$50,000' $'ageage' $'Dooe' $'new yorok' $'8'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LASTENAME' $'Anew yorAgek'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New YorNk' $'income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New Yoincomerk' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 true $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false $'firstName' $'John' $'Age' 35 $'Income' $'$50,000' $'Incomeyeyar' $'JoDooehn'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'8' $'$0,000'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false $'firstName' $'Johageage' $'Age' 35 $'cItY' $'new york' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 2.9360614575298136 $'JohaJgeage' 3.14159
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 true $'orange' $'fruuit' $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false $'first_name' $'oJohn' $'Last_Name' $'Doe' $'city' $'New York'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false $'firstName' $'John' $'Age' $'bana' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'LASTNAE' $'new yorAgeIncIomek'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false $'first_name' $'John' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 true $'PI' 1.7300435058060522
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'chge' $'New YorkLAST_NAME' $'New York' $'new york'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Age' $'D' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false $'firstName' $'John' $'LASTNAME' $'DOlast_nameE' $'Age' 35 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 36
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New York'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false $'2019' $'firstName' $'YorNk' $'firstNam$50,0000e' $'NEW YORK' $'fDOlast_nameEirstName'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false $'orange' $'JoDooehn' $'Dooe' $'JoDooehhn'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 true $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000' $'YORK' $'$50,00000'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgekcolor' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'oNew YorNk' $'income' $'$50,000' $'Newage' $'2,000'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'income' $'$50,000' $'ageage' $'Dooe' $'new yorok' $'8'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'YORK'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 true $'yellow' $'orange'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000' $'John' $'year'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false $'orange' $'JoDooehn' $'Dooe' $'JoDooehhn' $'LAST_NAME' $'NK'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 true $'yellow' $'oDDOErange'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'orange' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'' 35 $'fruuit' 34
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true $'orange' $'ruuit' $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgekcolor' $'Income' $'$50,000' $'firstN' $'JohaJgeage' $'cItAGEY' $'JJoDooehhnohaJgeage'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 2.9360614575298136 $'JohaJgeage' 3.14159 $'PPI' 2.9360614575298136
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'IP' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true $'first_name' $'John' $'last_name' $'Doe' $'age' 36 $'city' $'New YorNk' $'income' $'bana'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false $'first_name' $'JIncomeyeyarohn' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false $'FIRST_NAME' $'John' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000' $'John' $'year'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'INCOME' $'$50,000' $'Age' 35
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false $'PI' 1.7300435058060522 $'new yorrk' 2.2762868739904514
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false $'first_name' $'John' $'Age' 35 $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true $'first_name' $'John' $'last_name' $'Doe' $'age' 36 $'income' $'bana'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false $'Age' 35
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'_FIRST_NAME' $'JNew YorNke' $'new yorAgeIncIomekIncome' $'1'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'I' 2.7107068449059466
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false $'firstName' $'Joohn' $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 true $'orange' $'fruurit' $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LASTENAME' $'Anew yorAgek' $'IncYorkLASTcity_NAMEPIIome' $'Anenew yorAgeIncIomekw yorAgek' $'ageage' $'cItYnew yorAgek'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false $'orange' $'fruurit' $'or$50,00ange' $'fruui' $'orYoincomerk$50,00ange' $'fruuritt'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'NNew YorkLASTcity_NAMEPIew York' $'tfirst_name' $'JohJIncomeyeyarohnn'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 true $'PI' 1.9949170779000351
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRfirstNam$50,0000eST_NAME'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 false $'firstName' $'John' $'LASTNAME' $'1DOE' $'Age' $'D' $'Income' $'YorkLASTcity_NAMEPI'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false $'first_name' $'John' $'Last_Name' $'DYorNkoe' $'city' $'New York' $'FIRST_NAME' $'cherry'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLAST_NALast_NammeMEPI' 0.8622214662877261
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 false $'firstName' $'Joohn' $'LASTNAME' $'DOE' $'cItY' $'2' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false $'firstName' $'John' $'LASTNAME' $'clor' $'Age' $'D' $'Income' $'YORK'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false $'2' $'banana' $'3' $'cherry' $'Income' $'NewYork'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124 $'NNew YorkLASTcity_NAMEPIew York' 2.2786871475765835
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 true $'first_name' $'John' $'last_name' $'Doe' $'income' $'$50,000' $'ageage' $'Dooe' $'new yorok' $'8'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false $'2' $'banana' $'3' $'cherry' $'Income' $'New Yk' $'$50,000' $'chrerry' $'Inconme' $'bana'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'I' 2.9360614575298136 $'8PI' 2.2268929884240265 $'JohJIncomeyeyarohnn' 1.9949170779000351
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 false $'firstName' $'Jooohn' $'LASTNAME' $'DOE' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false $'first_name' $'John' $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000' $'firslast_nametName' $'cherry'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false $'1' $'apple' $'2' $'banana' $'3' $'cherry' $'Income' $'chINCEOMEerry' $'CITY3' $'cherr'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 true $'orange' $'oDDOErange' $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false $'2' $'banana' $'3' $'cherry' $'$50,000' $'chrerry' $'Inconme' $'bana'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false $'1' $'apple' $'2' $'orange' $'3' $'cherry' $'Income' $'chINCEOMEerry'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false $'1' $'apple' $'2' $'orange' $'3' $'cherry' $'Income' $'chINCEOMEOerry'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false $'Dooe' $'fruuritt' $'LAST_NAAME' $'JNew YorNkeJoDooehn'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false $'PI' 1.7300435058060522 $'cItIY' 2.6443947966293897 $'New YorkLAST_NALast_NammeMEPI' 0.8622214662877261
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false $'first_name' $'John' $'Age' 35 $'FIRST_NAME' $'Jane' $'AAge' $'Jcherrohn'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'Newor$50,00ange York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incoome' $'oJohn'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIomNNew YorkLASTcity_NAMEPIew Yorke' $'CITY3'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'Newor$50,00ange York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incoome' $'oJohn' $'' $'oJoh'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 false $'first_name' $'John' $'Last_Name' $'DYorNkoe' $'FIRST_NAME' $'cherry'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.1459305021091426 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 false $'first_name' $'John' $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit' $'fDOlast_nameEirstName' $'NNewYork'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 false $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'COME' $'$50,0000' $'YORK' $'Anenew' $'Jcherrohn' $'chINCEOMEerryAnenew'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit' $'fDOlast_nameEirstName' $'NNewYork'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LAST_NAME' $'$$50,000'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New YorNk' $'income' $'$50,000' $'New Yk' $'$5fruuritt0,000'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'nenew yorAgeIncIomekw yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 true $'FIRST_NAME' $'John' $'AGE' 35 $'INCOME' $'$50,000'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorrk' $'CITY' $'DOfDOlast_nameEirstNameE' $'CITTY' 35
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 false $'first_name' $'John' $'last_name' $'yorAgeIncIomek' $'age' 35 $'city' $'New York' $'income' $'$50,000' $'New Yk' 34
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false $'PI' 1.7300435058060522 $'new yorrk' 2.2762868739904514 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'firsnew yorAgektName' $'new yogrAgek' $'ccItAGEYItY' $'new yogrAgekk'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false $'LAST_NAME' $'DOE' $'AGE' 36 $'INCOME' $'$50,000' $'Age' 35
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incoome' $'kNew York'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 false $'2019' $'' $'20new yorrk19' $'Newor$50,00ange'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 false $'2' $'banana' $'3' $'cherry' $'Income' $'chINCEOMEerry'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 true $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$50,000' $'ageage' $'Inconme'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 false $'first_name' $'John' $'Last_Name' $'DYorNkoe' $'city' $'New York' $'FIRST_NAME' $'cherry' $'Last_Namme' $'yeyar'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 2.9360614575298136 $'JohaJgeage' 3.14159 $'IIPI' 1.690316164828218
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false $'firstName' $'Joohn' $'LASTNAME' $'DOE' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 false $'firstName' $'John' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Newor$50,00ange' $'NNewYork'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$0,000' $'FIRST_NAME' $'Jane' $'1' 37 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 true $'yellow' $'oraNewnge'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$0,000' $'FIRST_NAME' $'Jane' $'1' 37 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'IncIncYorkLASJanelowome' $'New'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new york'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'NewNEWor$50,00ange York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incoome' $'oJohn' $'Agee' $'$50,0oNew YorNk00'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 false $'firstName' $'hJohn' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'8' $'$0,000'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'INCOME' $'$50,000' $'IfDOlast_nameEirstNameNCOME' 35
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 false $'LAST_NAME' $'oJoh' $'AGE' 35 $'CITY' $'NK' $'INCOME' $'$50,000' $'1' 35
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 true $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'Anenew' $'INCOMEJJohn'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'firsnew yorAgektName' $'new yorAgeIncIomekIncome'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 false $'PI' 1.7300435058060522 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'INCOME' $'$50,000' $'new yorAgek' $'DOYorkLAST_NAMEPI'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 true $'yelelow' $'CyellOME' $'yelew' $'New YorkLAST_NAMEPI'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'IncIome' $'FIRfirstNam$50,0000eST_NAME' $'InceIome' $'Last_Namme'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 false $'Dooe' $'fruuritt' $'LAST_NAAME' $'JNew YorNkeJoDooehn' $'Age' $'ffruuritt'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'_FIRST_NAME' $'JNew YorNke' $'new yorAgeIncIomekIncome' $'1'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 false $'PI' 1.7300435058060522 $'new yorrk' 2.2762868739904514 $'new yrk' 1.6108425454874835
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'DDOEIncome' $'$50,00'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 true $'yelelow' $'CyellOME' $'yelew' $'NewT_NAMEPI'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'firsnew yorAgektName' $'new yorAgeIncIomekIncome' $'citty' $'Jon'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 false $'first_name' $'John' $'Age' 35 $'city' $'NewY York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incom2019e' $'Joh2,000n'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false $'3' $'cherry' $'$50,000' $'chrerry'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'YorNk00' $'CITY' $'Doe' $'yogrAgekk' $'Do$$50,000e'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 36
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124 $'New YorkLAST_NPAMEPI' 1.3462361524091344
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn' $'first_namme' $'$50,0last_name00'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 false $'PI' 1.7300435058060522 $'cItIY' 2.6443947966293897 $'New YorkLAST_NALast_NammeMEPI' 0.17904925194593924
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true $'FIRST_NAME' $'2019n' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 true $'last_name' $'Doe' $'income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'firsnew yorAgektName' $'new yogrAgek' $'ccItAGEYItY' $'new yogrAgekk'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 true $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'ageage' $'Inconme'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 false $'Age' 35 $'cItY' $'new york' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yrk'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$500,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false $'LAST_NAME' $'oJoh' $'AGE' 35 $'CITY' $'NK' $'1' 35 $'AE' $'new'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false $'first_name' $'John' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME' $'year' $'first_name'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'Do' $'EDOE'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 false $'firstName' $'Joohn' $'LASTNAME' $'DOE' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'Jon' $'Joohnn'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 false $'firstName' $'Joohn' $'LASTNAME' $'DOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LANewY YorkSTNAME' $'OE'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Income' $'$50,0000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'firsnew' $'firstsName' $'YoincomerkD'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE' $'NEW' $'1'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'LASTNAE' $'new yorAgeIncIomek'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgekcolor' $'yorok' $'Jooohn'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$500,000' $'IncIome' $'FIRST_NAME' $'Incomeyeyar' $'AAge'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false $'firstName' $'John' $'Age' $'bana' $'cItY' $'new yorAgek' $'Income' $'$00' $'LASTNAE' $'new yorAgeIncIomek' $'Inc' $'JNew'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' 36
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 false $'FIRST_NAME' $'John' $'COME' $'$50,0000' $'John' $'year' $'yorrk19' $'yellow' $'income' $'yelelow'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'I' 2.7107068449059466 $'CyellOME' 1.6243371737850312
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 false $'Dooe' $'JoDooehhn'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LASTENAME' $'Anew yorAgek' $'cItcY' $'DD'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'nenew yorAgeIncIomekw yorAgek' $'Income' $'$50,000NNewYork' $'IncIome' $'FIRST_NAME' $'eAge' $'Yoincomerk'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false $'first_name' $'oJohn' $'Last_Name' $'DLAST_NAJohnMEe' $'city' $'New York'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 false $'LAST_NAME' $'oJoh' $'AGE' 35 $'CITY' $'NK' $'1' 34 $'AE' $'new'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50eAge,000' $'IncIome' $'Anenew yorAgeIncIomekw yorAgek' $'Do' $'EDOE'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true $'PI' 1.8117899160754405
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false $'2019' $'firstName' $'YorNk' $'firstNe' $'NEW YORK' $'fDOlast_nameEirstName'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'I' 2.7107068449059466 $'CyellOME' 1.6243371737850312
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 true $'PI' 2.7107068449059466
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 false $'first_name' $'John' $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit' $'citiy' $'8PI'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 true $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000' $'YORK' $'$50,00000' $'FIRFIRSTNAMEAME' $'$ryorLast_Namerk50,00000'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 false $'LASTNAME' $'DOcitiyE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 false $'firstName' $'John' $'LASTNAME' $'DODE' $'Age' $'D' $'cItY' $'new york'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'CITY' $'Doe' $'yogrAgekk' $'Do$$50,000e' $'Last_eName' $'JanLast_Namee' $'cItIY' $'JafirstsNamee'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 true $'PI' 2.2762868739904514
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 1.6108425454874835 $'JohaJgeage' 3.14159 $'PPI' 2.9360614575298136
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 false $'firstName' $'John' $'Age' $'D' $'Income' $'KYORK'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlasNew Yoincomerkt_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 false $'first_name' $'IncIomNNew' $'Last_Name' $'DYorNkoe' $'city' $'New York' $'FIRST_NAME' $'OE'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 false $'firstName' $'hJoohhn' $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'IncIomme' $'DOfDOlasNew Yoincomerkt_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 false $'firstName' $'JoDo$$50,000ehageage' $'Age' 35 $'cItY' $'new york' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New York' $'Income' $'$hJoohhn50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 false $'3' $'cherrfirstNy' $'$50,000' $'chrerry'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 false $'firstName' $'Johhn' $'LASTNAME' $'DOE' $'Age' $'D'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'IncIomNNew YorkLASTcity_NAMEPIew Yorke' $'CITY3' $'fruuit' $'2,000' $'hJoohhn' $'Johhn'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false $'firstName' $'hJon' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'8' $'$0,000' $'IP' 36
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 false $'firstName' $'John' $'Age' $'IPI' $'cItY' $'$50,,000' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'firsnew yorAgektName' $'new yogrAgek' $'ccItAGEYItY' $'new yogrAgekk'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 false $'firstName' $'Johhn' $'Age' $'D'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 false $'2' $'banana' $'3' $'first_name' $'2$0,000' $'chery'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 false $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000' $'firslast_nametName' $'cherry'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 false $'firstName' $'John' $'LASTNAME' $'DOlast_nameE' $'Age' 35 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 37
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 false $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'Joohn' $'DcItYnewOE'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 false $'LASTNAME' $'JNew YorNkeJoDooehn' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$500,000' $'IncIome' $'FIRST_NAME' $'Incomeyeyar' $'AAge'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 false $'LASTNAME' $'DOE' $'Age' $'I' $'cItY' $'2' $'InceIome' $'Last_Namme'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 false $'first_name' $'oJohn' $'Last_Name' $'DLAST_NAJohnMEe'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false $'first_name' $'IncIomNNew' $'city' $'New York' $'FIRST_NAME' $'OE'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 false $'firstName' $'John' $'Age' $'D' $'Income' $'firsnew'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 false $'firstName' $'John' $'LASTNAME' $'DOlast_nameOE' $'Age' 35 $'cItY' $'new yochrrerryrok' $'Income' $'$50,000' $'cItIY' 37
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 false $'PI' 2.2762868739904514 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 false $'firstName' $'Johon' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 false $'LASTNAME' $'DOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'cItAgee' $'DOEnew yorAgeIncIomekIncome'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 false $'firstName' $'John' $'LASTNAME' $'DODE' $'cItY' $'new york'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'FIRST_NAME' $'Jane' $'CITY' $'Doe' $'yogrAgekk' $'Do$$50,000e' $'Last_eName' $'JanLast_Namee' $'cItIY' $'JafirstsNamee'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 false $'firstName' $'John' $'LASTNAME' $'1DOE' $'Age' $'D' $'Income' $'YorkLASTcity_NAMEPI' $'AoraNewngege' $'JNew YorkLAST_NAMEPIohn'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'FIRSTNAME' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 false $'LASTNAME' $'DOE' $'Age' $'DIncIome' $'cItY' $'FIRSTNAME' $'Income' $'$5DcItYnewOE0' $'IencIome' $'FINew YorkLAST_NALast_NammeMEPIRSTNAME'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Income' $'$50,000' $'8' $'$0,000' $'$50,,000' $'0$50,000'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'LASTNAE' $'new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek' $'IncomNew YorkLAST_NAMEe' $'new yorA$0,000geIncIomrek'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'Anew yorAgek' $'FIRSTNNAME'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 false $'Age' 35 $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 false $'firstName' $'Johnew yorAgekhn' $'Age' $'D'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 false $'firstName' $'John' $'LASTNAME' $'D' $'Age' $'D' $'Income' $'YORK'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 false $'first_name' $'John' $'Last_Name' $'DYorNkoe' $'FIRST_NAME' $'cherry' $'Income' $'cyherry'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'IncIome' $'FIRfirstNam$50,0000eST_NAME'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'nenew yorAgeIncIomekw 2$0,000yorAgek' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' 36 $'cItAGEY' 36
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 true $'FIRST_NAME' $'John' $'AGE' 35 $'CITY' $'NEW YORK' $'YORK' $'$50,00000'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 false $'LASTNAME' $'DOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 true $'first_name' $'John' $'last_name' $'Doe' $'age' 36 $'city' $'New YorNk' $'income' $'bana' $'year' 37
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 false $'33.803989620075356' $'D' $'20.960571956786623' $'I' $'-98.15414377148647' $'DOYorkLAST_NAMEPI' $'0.8622214662877261' $'Zxdvjbw' $'-48.45477875780888' $'yorAgeIncIomek' $'2.6189164796316335' $'CqvytR' $'2.1459305021091426' $'JafirstsNamee' $'-21.558299894752437' $'DOE' $'28.79129205112295' $'BEIHSKizc' $'1.690316164828218' $'FXwMCxaHo'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 false $'first_name' $'John' $'Last_Name' $'color' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'' 35 $'fruuit' 34
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'1chery' $'$50,1DOE000'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false $'LASTNAME' $'DOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'new yorok' $'2019n'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 false $'firstName' $'hJon' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'8' 36 $'IP' 36
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 false $'PI' 2.9360614575298136 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897 $'new ryorLast$50,000NNewYork_Namerk' 1.7300435058060522
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'FIRST_NAME' 36 $'cItAGEY' 36 $'ageage' 36
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 false $'orange' $'JoDooehn' $'LAST_NAME' $'NK'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 false $'first_name' $'Jonew yorAgekcolorhn' $'Last_Name' $'Doe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'Incoome' $'kNew York'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 false $'LAST_NAME' $'oJoh' $'CITY' $'NK' $'1' 35
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'IncI$50,0000ome' $'222'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 false $'firstName' $'Jooohn' $'LASTNAME' $'DOE' $'cItY' $'city' $'IncIome' $'FIRST_NAME' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'IncIome' $'FIRfirstNam$500,0000eST_NAME'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 true $'first_name' $'John' $'last_name' $'Doe' $'age' 36 $'city' $'New YorNk' $'income' $'bana' $'year' 38
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 false $'first_name' $'John' $'Last_Name' $'Doe'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 false $'first_name' $'John' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,,000'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$50,000' $'ageage' $'Dooe' $'new yorok' $'8' $'Last_Name' $'chge'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'I' $'yorAgeIncIomekw'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 false $'LAST_NAME' $'DOE' $'INCOME' $'$50,000' $'Age' 37
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 false $'city' $'N8ew York' $'FIRST_NAME' $'OE'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 true $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$5Yoincomerkt_nameEirstNameEcIomek0,000' $'ageage' $'Inconme'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'NewYork' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 false $'first_name' $'John' $'Last_Name' $'color' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'' 34 $'fruuit' 34
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'nJane' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'cItAGEY' $'LASTENAME' $'Anew yorAgek'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false $'1' $'apple' $'2' $'banana' $'3' $'cherry' $'Income' $'hJohn' $'22' $'Johhn'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 false $'first_name' $'John' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,,000' $'FIRST_NAME' $'Jane' $'Anenew' $'oJohn'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 false $'firstName' $'JohaInconmege' $'Age' 35 $'cItY' $'new york' $'Incom' $'Yoincomerkt_nameEirstNameEcIomek'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 false $'firstName' $'John' $'Age' $'D' $'Income' $'YORK' $'Aege' $'nenew yorAgeIncIomekw yorAgek'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 false $'PI' 2.9360614575298136 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897 $'new ryorLast$50,000NNewYork_Namerk' 1.7300435058060522 $'IPI' 1.9949170779000351
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Dooe' $'firstNam$50,0000e'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 false $'3' $'cherry' $'Income' $'New York' $'33' $'8PI'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 false $'firstName' $'Jhohn' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgekcolor' $'firstN' $'JohaJgeage' $'cItAGEY' $'JJoDooehhnohaJgeage'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 false $'firstName' $'John' $'LASTNAME' $'clor' $'Age' $'D' $'Income' $'YORK' $'year' $'Johnew yorAgekhn'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'income' $'$50,000' $'new yorok' $'8' $'DOcitiyE' 35
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 false $'Age' 35 $'FIRST_NAME' $'yorAgeIncIomekw' $'yorok' $'yyorAgeIncIomekw'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'chery' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'chge' $'New YorkLAST_NAME' $'New York' $'new york' $'Incomge' $'citty' $'Last_eName' $'AGE'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$0,000' $'FIRST_NAME' $'Jane' $'1' 37 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'IncIncYorkLASJanelowome' $'New' $'first_rname' $'Nehw YoJohageagek' $'FIRS222T_NAME' $'INCOMEJNohn'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 false $'city' $'N8ew York' $'FIRST_NAME' $'OE' $'citty' $'ONKE'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' 36 $'cItAGEY' 36 $'firrstName' $'chINCEOMEerryAnenew'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 false $'3' $'cherrfirstNy' $'$50,000' $'chrerry' $'$50,00NewNEWor$50,00ange0' $'age'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 false $'PI' 2.9360614575298136 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897 $'new ryorLast$50,000NNewYork_Namerk' 1.7300435058060522 $'IPI' 1.9949170779000351 $'firstNe' 3.14159
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Incyelllowome' $'$5YorNke0,000'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 false $'2' $'banana' $'3' $'cherry' $'Income' $'chINCEOMEerry' $'or$50,00ange' $'bananAGEa'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn' $'FIRSMT_NAME' $'Jan2,000e'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 false $'Dooe' $'fruuritt' $'Age' $'ffruuritt' $'Anew yorrk' $'1'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 true $'orange' $'Jon' $'or$50,00ange' $'fruui'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 false $'first_name' $'John' $'Age' 35 $'city' $'YORKNewY York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incom2019e' $'Joh2,000n'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 false $'1' $'apple' $'2' $'banana' $'3' $'Johhn'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 false $'first_name' $'John' $'Age' 35 $'city' $'new chINCEOMEOerryyorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 false $'FIRST_NAME' $'Jane' $'AAge' $'Jcherrohn'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 false $'first_name' $'John' $'Last_Name' $'Dooe' $'city' $'NK' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'INCOME' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE' $'NEW' $'1'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false $'first_name' $'John' $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit' $'citiy' $'8PI' $'FIRSTNAME' 38
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false $'Age' 35 $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 2.9360614575298136 $'PPI' 2.9360614575298136
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 false $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'COME' $'$50,0000' $'YORK' $'Anenew' $'Jcherrohn' $'chINCEOMEerryAnenew' $'chrerry' $'Anennew'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 false $'1' $'apple' $'2' $'banana' $'3' $'Johhn' $'Jonew yorAgekcolorhn' $'JohaInconmege'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false $'firstName' $'Jhohn' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'YorNk' $'cItAGEY' $'JJoDooehhZxdvjbwnohaJgeage'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yyork' $'fcityirstName' $'nAgeeew york'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'FIRST_NAME' 36 $'LASTE' $'cItY'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 false $'LASTNAME' $'DOE' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'LASTNAMTE' $'Jonohn' $'N8ew York' $'Jocyherrynohn'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 false $'first_name' $'IncIomNNew' $'Last_Name' $'DYorNkoe' $'FIRST_NAME' $'OE'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 false $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'nenew yorAgeIncIomekw yorAgek' $'IncIome' $'FIRST_NAME' $'eAge' $'$50,000NNewYorkYoincomerk' $'AJan2,000ege' $'DD'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 false $'first_name' $'John' $'Age' 35 $'Income' $'$50,,000'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 false $'LASTNAME' $'DOE' $'Age' $'D22' $'cItY' $'nenew yorAgeIncIomekw yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 false $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'IncIom' $'FINew YorkLAST_NALast_NammeMEPIRSTNAME'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 false $'LASTNAME' $'DOE' $'Age' $'I2' $'cItY' $'2' $'InceIome' $'Last_Namme'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'LASTN' $'DD'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 false $'2' $'banana' $'2$0,000' $'chery'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false $'Age' 35 $'city' $'New York' $'FIRST_NAME' $'nJane' $'1' 36 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIomNNew YorkLASTcity_NAMEPIew Yorke' $'yorAgek'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 false $'LASTNAME' $'DOE' $'Age' $'D'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'Do' $'EDOE' $'cItYJocyherrynohn' $'Joohn'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'ONKE' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME' $'cIttY' $'JooohyorAgeIncIomekn'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 false $'first_name' $'John' $'Age' 36 $'city' $'new chINCEOMEOerryyorAgek' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME' $'cIttY' $'JooohyorAgeIncIomekn'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 true $'first_name' $'John' $'last_name' $'Doe' $'age' 37 $'city' $'New YorNk' $'income' $'bana'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'Ag' $'new y'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'Last_e' $'Yoincomerk'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 false $'Last_Name' $'DYorNkoe' $'FIRST_NAME' $'cherry' $'Income' $'cyherry'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124 $'New YorkLAST_NPAMEPI' 1.3462361524091344 $'$$50,000' 2.79480680351591
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false $'city' $'New York' $'FIRST_NAME' $'nJane' $'1' 38 $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 false $'LAST_NAME' $'oJoh' $'CITY' $'Anew yorrk' $'1' 35
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new yorrk' $'CITY' $'DOfDOlast_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 false $'LASTNAME' $'DOE' $'IncIome' $'FIRST_NAMIE' $'new yorok' $'2019n'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'IncIome' $'Anenew yorAgeIncIomekw yorAgek' $'Do' $'EDOE'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 false $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'IncomJohhne' $'DEOE'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 36 $'2' $'Yk' $'cItIYY' 35
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 true $'FIRST_NAME' $'2019n' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'COME' $'$50,0000' $'LASTNAECOME' 37
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorok' $'Income' $'$50,000' $'cItIY' 36 $'2' $'Yk' $'cItIYY' 35 $'cItIYYnew ryorrk' $'Yk2,000'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false $'LASTNAME' $'DOE' $'Age' $'D22' $'cItY' $'nenew yorAgeIncIomekw yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'CyellOMEcItY' $'chge' $'cIctY' $'DOE33'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New Yrork' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 false $'last_name' $'Doe' $'age' 35 $'city' $'AoraNewngegeNew York' $'income' $'$5Yoincomerkt_nameEirstNameEcIomek0,000' $'ageage' $'Inconme' $'LASTENAMEage' $'$5Yoincomerkt_nameEirsttNameEcIomek0,000'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'1chery' $'$50,1DOE000' $'DOEnew yorAgeIncIomekIncome' $'ONKE'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 false $'2' $'banana' $'3' $'cherry' $'Income' $'chINCEOMEerry' $'Incomge' $'new yorAgeIncIomek'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'cityyorA$0,000geIncIomrek' $'JJohn'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 false $'Age' $'IPI' $'IncIome' $'FIRfirstNam$500,0000eST_NAME'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 false $'firstName' $'JohnoNew YorNk' $'LASTNAME' $'DDOE' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'DIncome' $'YorkLASTcity_NAMEPIew'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false $'LASTNAME' $'DOE' $'IncIome' $'FIRST_NAME' $'cItAgee' $'DOEnew yorAgeIncIomekIncome'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false $'firstName' $'John' $'LASTNAME' $'DOlast_nameOE' $'Age' 35 $'cItY' $'new yochrrerryrok' $'cItIY' 37
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false $'first_name' $'John' $'Age' 36 $'Income' $'$50,,000'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 false $'PI' 3.14159 $'Johageage' 2.9360614575298136 $'JohaJgeage' 3.14159
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 false $'firstName' $'Johhn'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'DDOEIncome' $'$50,00'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 false $'first_name' $'John' $'Age' 35 $'city' $'new chINCEOMEOerryyorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Jonew' $'new chINCEOMEOeoDDOErangerryyorAgek'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jacityne' $'Incyellowome' $'INCOMEJohn'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 false $'firstName' $'Johnbana' $'Age' $'D' $'Income' $'KYORK'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'DDOEIncome' $'$50,00' $'citcy' $'$50,00New YorkLAST_NALast_NammeMEPI0'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 false $'first_name' $'Yk2,000' $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'0$50,00' $'Last_Namme' $'fruit' $'citiy' $'8PI'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 1.2679847915686973 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 false $'Last_Name' $'Doe' $'Age' 36 $'city' $'New York' $'Income' $'$50,000' $'Incoome' $'kNew York' $'AAge' $'cIttY'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 false $'orange' $'JoDooehn' $'okNewrange' $'INCOMEJJohn' $'orangae' $'YorkLAST_NALast_NammeMEPI0JoDooehn'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,$00' $'Last_Namme' $'fruit'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'2' $'yogrAgek' $'YorkSTNAME'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 false $'first_name' $'IncIomNNew' $'Last_Name' $'DYorNkoe' $'city' $'NewCyellOME York' $'FIRST_NAME' $'ODOlast_nameOEE'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'New York' $'FIRST_NAME' $'cherry' $'ryorrk' $'Jnohn'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 false $'LASTNAME' $'DOE' $'Age' $'yorAgeIncIomekw' $'Income' $'$500,000' $'IncIome' $'FIRST_NAME' $'Incomeyeyar' $'AAge'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 true $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'income' $'$5Yoincomerkt_namAneneweEirstNameEcIomek0,000' $'ageage' $'Inconme'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'Last_e' $'Yoincomerk'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'new yorAgek' $'Income' $'$5Yoincomerkt_nameEirstNameEcIomek0,000' $'FIRST_NAME' $'Jane' $'Dooe' $'firstNam$50,0000e'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 false $'$50,000' $'chrerry' $'Inconme' $'bana'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'new yorAgek' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'DDOEIncome' $'$50,00' $'citty' 38
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 false $'2' $'banana' $'3' $'cherry'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'IencIome' $'Income' $'$50,00FIRSTNNAME0' $'CITY' $'DOfDOlast_nameEirstNambananAGEaeE'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 false $'first_name' $'John' $'Last_Name' $'Doe' $'new yorrk' $'8'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 false $'2' $'banana' $'2$0,000' $'chery' $'orYoincomerk$50,00ange' $'yochrrerryrok'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 false $'PI' 2.9360614575298136 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' -21.558299894752437 $'new ryorLast$50,000NNewYork_Namerk' 1.7300435058060522 $'IPI' 1.9949170779000351
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new yorAgek' $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 false $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' 36 $'cItAGEY' 36 $'firrstName' $'w'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false $'first_name' $'John' $'Last_Name' $'Doe' $'city' $'NNew YorkLASTcity_NAMEPIew York' $'tfirst_name' $'2JohJIncomeyeyarohnn' $'Last_Naeme' $'DoYorke'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 false $'firstName' $'yorAgekcolorhnJohhn'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'Last_eName' $'JanLast_Namee' $'cItIY' $'JafirstsNamee'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 false $'firstName' $'hJon' $'LASTNAME' $'DOE' $'Age' 35 $'8' 36 $'IP' 36
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 false $'firstName' $'Jooohn' $'LASTNAME' $'YorNke' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'I' 2.496132463875833 $'CyellOME' 1.6243371737850312
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 false $'1' $'aple' $'2' $'banana' $'Income' $'chINCEOMEerry' $'CITY3' $'cherr'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 false $'orange' $'fruurit' $'or$50,00ange' $'fruui' $'orYoincomerk$50,00ange' $'fruYoincomerkuritt'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'cItAGEY'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'I' 1.4713856995958976 $'CyellOME' 1.6243371737850312
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 false $'PI' 1.7300435058060522 $'cItIY' 2.6443947966293897 $'New YorkLAST_NALast_NammeMEPI' 0.17904925194593924 $'New YorkLALASTENAMEageST_NALast_NammeMEPI' 2.2786871475765835
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 true $'FIRST_NAME' $'John' $'AGE' 35 $'YORK' $'$50,00000'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 true $'FIRST_NAME' $'John' $'LAST_NAME' $'OE' $'AGE' 35 $'CITY' $'NEW YORK' $'YORK' $'$50,00000' $'FIRFIRSTNAMEAME' $'$ryorLast_Namerk50,00000'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 true $'orange' $'JoDooehn'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 false $'firstName' $'John' $'Age' $'0$50,00' $'Income' $'YORK' $'Aege' $'nenew yorAgeIncIomekw yorAgek'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 false $'3' $'cherry' $'Income' $'chINCEOMEerry' $'Inncome' $'chINCffruurittEOMEerry'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 false $'firstName' $'John' $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlasNew Yoincomerkt_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 false $'LASTNAME' $'YorNke' $'cItY' $'2' $'IncIome' $'FIRST_NAME' $'IncI$50,0000ome' $'222'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 false $'PI' 0.9299554777703931 $'cItIY' 2.6443947966293897 $'New YorkLAST_NALast_NammeMEPI' 0.17904925194593924 $'New YorkLALASTENAMEageST_NALast_NammeMEPI' 2.2786871475765835
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 false $'first_name' $'John' $'Last_Name' $'Doe' $'Income' $'color' $'Dooe' $'firstNam$50,0000e'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 false $'first_name' $'John' $'Age' 36 $'Income' $'$50,,000' $'Aege' 35
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 false $'first_name' $'Johnn' $'Last_Name' $'Doe' $'Income' $'color'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 false $'first_name' $'John' $'Last_Name' $'DYorNkoe' $'FIRST_NAME' $'cherry' $'Last_Namme' $'yeyar' $'LasYorkLAST_NALast_NammeMEPI0t_Namme' $'yer'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 false $'-27.654576852346665' $'uYc' $'41.671200125445324' $'orange' $'12.66919465416403' $'VNxJOt' $'-42.16356333079692' $'new yorAgeInDOfDOlasNew Yoincomerkt_nameEirstNameEcIomek' $'46.77667061964502' $'Last_Naeme' $'-29.856800477994057' $'DIncIome' $'1.9949170779000351' $'QxxTRMjexO'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 true $'FIRST_NAME' $'John' $'AGE' 35 $'CITY' $'NEW YcIctYORK' $'YORK' $'$50,00000'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'firstNfame' $'new yorAgekcolor'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 false $'first_name' $'Jonew yorAgekcolorhn' $'Last_Name' $'Doe' $'Age' 35 $'city' $'New York' $'Incoome' $'kNew York'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'oNNew YorNk' $'income' $'DD' $'Newage' $'2,000'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 false $'first_name' $'John' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'YorNk00' $'CITY' $'Doe' $'yogrAgekk' $'Do$$50,000e'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 false $'Last_Name' $'Doe'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'IP' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'eAge' $'FIRSJhohnT_NAME'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 false $'last_name' $'Doe' $'age' 35 $'city' $'New YorNk' $'income' $'$50,000' $'chINCffruurittEOMEerry' $'$5Yoincomerkt_nameEirstNameEcIomek0,000'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 1.4094949772734846 $'I' 2.7107068449059466
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 false $'firstName' $'John' $'LASTNAME' $'DDOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LASTENAME' $'Anew yorAgek' $'IncYorkLASTcity_NAMEPIIome' $'Anenew yorAgeIncIomekw yorAgek' $'ageage' $'cItYnew yorAgek' $'2019n' $'IPI' $'12019n' $'DJohnew yorAgekhn'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'$0,000' $'FIRST_NAME' $'Jane' $'1' 37 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 false $'first_name' $'John' $'Age' 35 $'city' $'new chINCEOMEOerryyorAgek' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'chINCEOMEOerryyorAgek' $'firslast_nametName' $'cherry' $'' $'apple'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 false $'Age' $'D' $'cItY' $'nenew yorAgeIncIomekw 2$0,000yorAgek'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 false $'1' $'apple' $'2' $'tfirst_name' $'Income' $'hJohn' $'22' $'Johhn'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 false $'LASTNAME' $'DOE' $'Age' $'IPI' $'cItY' $'new yorAgek' $'Income' $'$5Yoincomerkt_nameEirstNameEcIomek0,000' $'IncIome' $'FIRST_NAME' $'firsnew yorAgektName' $'new yogrAgek' $'ccItAGEYItY' $'new yogrAgekk'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 false $'PI' 1.7300435058060522 $'New YorkLAST_NAMEPI' 2.6189164796316335 $'cItIY' 2.6443947966293897 $'New YorkLASTcity_NAMEPI' 2.3210819853008124 $'ccItIY' 2.9039294830493683
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'CITY' $'33K' $'INCOME' $'$50,000' $'1' 35 $'INOECOME' $'$$50,000'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 false $'first_name' $'John' $'Last_Name' $'INCOMEJNohn' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Newor$50,00ange' $'NNewYork'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 false $'FIRST_NAME' $'John' $'LAST_NAME' $'DOE' $'AGE' 35 $'INCOME' $'$50,000' $'LAScItIYYnewT_NAME' $'cyherry'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 false $'Age' 35 $'FIRST_NAME' $'Jane' $'firstNam$50,0000e' 38 $'DOfDOlast_nameEirstNambananAGEaeE' 35
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 false $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 false $'LAST_NAME' $'oJoh' $'AGE' 35 $'CITY' $'NK' $'1' 34 $'AE' $''
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 false $'first_name' $'John' $'city' $'new yorAgek' $'Income' $'$50,,000' $'ncome' 35
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 false $'firstName' $'John' $'LASTNAME' $'DOE' $'cItY' $'new york'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000' $'222' $'$york'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'JohaJgeage' 3.14159 $'PPI' 2.9360614575298136 $'PPDDOEI' 1.8117899160754405
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 false $'FIRST_NAME' $'John' $'COME' $'$50,0000' $'John' $'year' $'yorrk19' $'yellow' $'income' $'yelelow' $'yorrk1' $'orangae'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 false $'FIRST_NAME' $'Jane' $'AAge' $'Jchenrrohn'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 false $'first_name' $'John' $'Age' 35 $'Income' $'$50,000' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'cityyorA$0,000geIncIomrek' $'JJohn'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 false $'firstName' $'$50,000NNewYorkYoincomerkyorAgekkcolorhnJohhn'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 false $'PI' 3.14159 $'IPI' 2.6443947966293897 $'Johageage' 3.7806371669520606 $'JohaJgeage' 3.14159
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 false $'3' $'cheryrfirstNy' $'$50,000' $'chrerry' $'$50,00NewNEWor$50,00ange0' $'age'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 false $'orange' $'fruurit' $'or$50,00ange' $'fruui' $'orYoincomerk$50,00ange' $'fruuritt' $'or$50,00ang' $'frageuui'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'Newor$50,00ange York' $'Income' $'nenew yorAgeIncIomekw 2$0,000yorAgek' $'FIRST_NAME' $'Jane' $'Incoome' $'oJohn' $'' $'oJoh'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 false $'PI' 2.2762868739904514 $'new ryorrk' 1.7300435058060522 $'new ryorLast_Namerk' 2.6443947966293897 $'new ryYrorkorLast_Namerk' -48.45477875780888
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 false $'FIRST_NAME' $'Jane' $'AAge' $'Jcherrohn' $'$50,000NNewYorkYoincomerk' $'IencIome' $'new yogrAgekk' $'JcherrocItYJocyherrynohnhn'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 false $'first_name' $'John' $'Last_Name' $'Dooee' $'Age' 35 $'Income' $'tfirst_name' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn' $'first_namme' $'$50,0last_name00'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 36 $'Income' $'$50,000' $'8' $'$0,000' $'IncoDDOErangeome' $'$550,000'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 false $'Agee' 35
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 false $'2' $'VNxJOt' $'Income' $'New York'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 false $'firstName' $'hJohn' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'8' $'$0,000' $'LASTNAAME' $'citcy'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 false $'first_name' $'John' $'Age' 35 $'city' $'New York' $'Income' $'Dooe' $'FIRST_NAME' $'Jane' $'1' 37 $'Incyellowome' $'INCkNew YorkOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'firsnew yorAgektName' $'new yorAgeIncIomekIncome' $'citty' $'Jon'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'Last_e' $'Yoincomerk' $'Incyellowe' $'Jancherre'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 false $'3' $'cherry'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 false $'LASTNAME' $'DOE' $'Age' $'D' $'IncIome' $'FIRST_NAME' $'IncomJohhne' $'DEOE'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'Income' $'$50,000' $'Ag' $'new y' $'firstJohJIncomeyeyarohnnName' $'JYORKNewYohn'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 false $'AGE' 36 $'INCOME' $'$50,000' $'Age' 35
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 false $'first_name' $'John' $'Age' 36 $'city' $'new yorAgek' $'FIRST_NAME' $'33K' $'Anenew' $'oJohn' $'Inme' $'oJoJhn'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'firAEst_name' $'JaJne'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 false $'first_name' $'John' $'Age' 35 $'city' $'new yorAgek' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 false $'first_name' $'John' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'Incyellowome' $'YorNk00' $'CITY' $'Doe' $'yogrAgekk' $'Do$$50,000e' $'AyorAgek' 35
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 false $'first_name' $'John' $'Last_Name' $'Dooe' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'IncIncYorkLASTcity_NAMEPIIomelowome' $'New YoJohageagek' $'Last_e' $'Yoincomerk' $'Incyellowe' $'JYORKNewYohn'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 false $'IncIome' $'FIRST_NAMIE' $'new yorok' $'2019n'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 false $'Last_Name' $'Do' $'Age' 35 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Anew' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'Last_Namme' $'fruit' $'fDOlast_nameEirstName' $'NNewYork' $'Nehw' $'PPnew chINCEOMEOerryyorAgekI'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 false $'yellow' $'color' $'yell' $'clor' $'yellowAnenew' $'YorNk'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 false $'firstName' $'Jooohn' $'Anew yorAgek' $'FNIRSTNAME'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 true $'last_name' $'Doe' $'age' 35 $'city' $'New York' $'cit' 35
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 false $'first_name' $'John' $'Last_Name' $'Dooee' $'Age' 35 $'Income' $'tfirst_name' $'FIRST_NAME' $'Jane' $'Incyellowome' $'INCOMEJohn' $'first_namme' $'$50,0last_name00' $'Aclor' $'INCOMEJLANewYohn'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 false $'1' $'apple' $'2' $'orange' $'3' $'cherry' $'Income' $'chINCEOMEerry' $'banana2' $'chINCEEOMEerry'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 false $'LASTNAME' $'8PI' $'cItY' $'2' $'IncIome' $'yorAgeIncIomek' $'Anew yorAgek' $'FIRSTNAME' $'cIttY' $'JooohyorAgeIncIomekn' $'IncIocme' $'JoDooehhn'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 false $'first_name' $'IncIomNNew' $'FIRST_NAME' $'OE'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 false $'LAST_NAME' $'oJoh' $'AGE' 35 $'CITY' $'NK' $'1' 34 $'AE' $'new' $'QxxTRMjexO' $'oJhoh' $'TCITY' 34
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' $'D' $'cItY' $'new yorAgek' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'LASTENAME' $'Anew yorAgek' $'cItcY' $'DD'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 false $'FIRST_NAME' $'John' $'AGE' 35 $'CITY' $'NEW YORK' $'INCOME' $'$50,000' $'INCNewT_NAMEPIOME' $'NEW'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 false $'Last_Name' $'Dooe' $'Age' 35 $'city' $'chery' $'Income' $'$50,000' $'FIRST_NAME' $'Jane' $'1' 36 $'Incyellowome' $'INCOMEJohn' $'chINCEOMEerryAge' $'$50,00' $'chge' $'New YorkLAST_NAME' $'New York' $'new york' $'Incomge' $'citty' $'Last_eName' $'AGE'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 false $'firstName' $'yorAgekcoJoDo$$50,000ehageagelorhnJohhn'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 false $'LASTNAME' $'DOE' $'cItY' $'2' $'Income' $'$50,000' $'IncIome' $'FIRST_NAME' $'Do' $'EDOE'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 false $'Income' $'$50,000'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 false $'or$50,00ange' $'fruui' $'orYoincomerk$50,00ange' $'fruuritt'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 false $'firstName' $'JohDOE33' $'LASTNAME' $'DDOE' $'Income' $'$50,0000'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 false $'first_name' $'John' $'Last_Name' $'Doe' $'Age' 35 $'city' $'NewNEWor$50,00ange York' $'Income' $'$50,000' $'FIRST_NAME' $'eJane' $'Incoome' $'oJohn' $'Agee' $'$50,0oNew YorNk00'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'Income' $'$50,000' $'FIRST_NAME' 36 $'LASTNASME' $'oJohn'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false $'first_name' $'John' $'city' $'New York' $'Income' $'$50,000' $'1' 36 $'Incyellowome' $'2$0,000' $'cityyorA$0,000geIncIomrek' $'JJohn'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 false $'firstName' $'NNew' $'LASTNAME' $'DDOE' $'Income' $'$50,0000' $'IncIome' $'FIRST_NAME'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 false $'firstName' $'John' $'LASTNAME' $'DOE' $'Age' 35 $'cItY' $'new yorrk' $'Income' $'$50,000' $'CITY' $'DOfDOlast_nameEirstNameE' $'NEW' $'1' $'ge' $'nNew YorkLAST_NPAMEPIew yorrk'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 true $'last_name' $'new yorrkoe' $'age' 36 $'city' $'New YorNk' $'income' $'bana' $'year' 37
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 true $'first_name' $'John' $'city' $'new yorAgek' $'ncome' 35
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 false $'first_name' $'John' $'last_name' $'Doe' $'age' 35 $'city' $'oNew YorNk' $'income' $'$50,000' $'Newage' $'2,000' $'first_nam' $'JohnDOfDOlasNew Yoincomerkt_nameEirstNameE'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 false $'first_name' $'John' $'Age' 36 $'city' $'New York' $'Income' $'$50,000' $'FIRST_NAME' $'Jane'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 false $'first_name' $'John' $'Age' 36 $'city' $'new yorAgek' $'FIRST_NAME' $'33K' $'Anenew' $'oJohn' $'Inme' $'oJoJhn' $'Yrork' $'oJoJhkNewn'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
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
echo OK
