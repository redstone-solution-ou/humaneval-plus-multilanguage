source ./solution.sh

check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(fibfib "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: fibfib %s: got %q, expected %q\n' "$c" "$n" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 $'1'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 1 $'0'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 5 $'4'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 8 $'24'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 10 $'81'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 12 $'274'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 14 $'927'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 20 $'35890'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 0 $'0'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 15 $'1705'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 23 $'223317'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 21 $'66012'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 25 $'755476'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 13 $'504'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 19 $'19513'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 57 $'222332455004452'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 22 $'121415'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 24 $'410744'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 56 $'120879712950776'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 18 $'10609'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 0 $'0'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 1 $'0'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 58 $'408933139743937'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 11 $'149'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 26 $'1389537'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 60 $'1383410902447554'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 4 $'2'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 59 $'752145307699165'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 16 $'3136'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 27 $'2555757'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 28 $'4700770'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 3 $'1'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 17 $'5768'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 61 $'2544489349890656'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 62 $'4680045560037375'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 29 $'8646064'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 30 $'15902591'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 31 $'29249425'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 32 $'53798080'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 48 $'922906855808'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 47 $'501774317241'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 46 $'272809183135'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 55 $'65720971788709'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 49 $'1697490356184'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 50 $'3122171529233'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 51 $'5742568741225'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 52 $'10562230626642'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 53 $'19426970897100'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 54 $'35731770264967'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 33 $'98950096'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 73 $'3814116544533214284'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 34 $'181997601'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 63 $'8607945812375585'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 45 $'148323355432'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 72 $'2073693258389777176'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 98 $'15762679542071167858843489'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 100 $'53324762928098149064722658'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 97 $'8569995677610263592944752'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 71 $'1127444240280152749'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 43 $'43844049029'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 9 $'44'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 35 $'334745777'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 44 $'80641778674'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 99 $'28992087708416717612934417'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 102 $'180396380815100901214157639'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
echo OK
